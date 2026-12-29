# Builds the bundled CPI and GDP deflator series and saves them as .rda files.
#
# Most come from the World Bank's World Development Indicators:
#   CPI           FP.CPI.TOTL     https://data.worldbank.org/indicator/FP.CPI.TOTL
#   GDP deflator  NY.GDP.DEFL.ZS  https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS
#
# The UK's do not. What the World Bank calls the UK's consumer price index is
# the Retail Prices Index up to 1987 and CPIH after that. Its UK deflator joins
# two sets of accounts with a jump of 8 per cent in 1995. So:
#   CPI           Office for National Statistics, D7BT, and its modelled
#                 estimates (JFDN) before 1988
#   GDP deflator  HM Treasury, by calendar year
#
# Run this script to refresh the bundled data:
#   Rscript data-raw/cpi_data.R
#
# Needs the packages WDI, httr2, jsonlite and readxl. When the Treasury
# publishes a new file, change hmt_file below:
#   https://www.gov.uk/government/collections/gdp-deflators-at-market-prices-and-money-gdp

hmt_file <- "https://assets.publishing.service.gov.uk/media/6ae32ab0a5c2f99e3a7b82e3/GDP_Deflators_Budget_October_2026_update.xlsx"
ons_cpi <- "https://www.ons.gov.uk/generator?format=csv&uri=/economy/inflationandpriceindices/timeseries/d7bt/mm23"
ons_modelled <- "https://www.ons.gov.uk/file?uri=/economy/inflationandpriceindices/datasets/consumerpriceinflationhistoricaldatauk1950to1988/1950to1988/publicationtablesdataset.xlsx"

library(WDI)

# Fetch through the current year. The WDI API returns NA for years a country
# has not yet reported, and process_country() drops those, so asking for more
# than exists is harmless and means this script does not need editing each
# time the World Bank publishes.
end_year <- as.integer(format(Sys.Date(), "%Y"))

# Country codes
# Note: for the euro area aggregate (XC) WDI has annual growth rates
# (FP.CPI.TOTL.ZG, NY.GDP.DEFL.KD.ZG) but no index for either measure.
# Germany (DE) is used as the EUR proxy — it is the largest Eurozone economy
# and was the monetary anchor (Deutsche Mark) prior to the Euro.
country_map <- data.frame(
  iso2c    = c("GB", "AU", "US", "DE", "CA", "JP", "CN", "CH",
               "NZ", "IN", "KR", "BR", "NO"),
  currency = c("GBP", "AUD", "USD", "EUR", "CAD", "JPY", "CNY", "CHF",
               "NZD", "INR", "KRW", "BRL", "NOK"),
  prefix   = c("uk", "aud", "usd", "eur", "cad", "jpy", "cny", "chf",
               "nzd", "inr", "krw", "brl", "nok"),
  stringsAsFactors = FALSE
)

# ---- CPI data ---------------------------------------------------------------
message("Fetching CPI data from World Bank WDI...")

raw_cpi <- WDI(
  country   = country_map$iso2c,
  indicator = "FP.CPI.TOTL",
  start     = 1960,
  end       = end_year
)

names(raw_cpi)[names(raw_cpi) == "FP.CPI.TOTL"] <- "index_2010"

process_country <- function(raw, iso, currency, col = "index_2010") {
  df <- raw[raw$iso2c == iso, c("year", col)]
  names(df)[2] <- "index_raw"
  df <- df[!is.na(df$index_raw), ]
  df <- df[order(df$year), ]

  base_2020 <- df$index_raw[df$year == 2020]
  if (length(base_2020) == 0 || is.na(base_2020)) {
    stop(paste("No 2020 data available for", currency))
  }
  # Significant digits, not decimal places. Rebasing to 2020 = 100 puts the
  # hyperinflation years of Brazil far below 1 (1990 is 0.000517), where a
  # fixed number of decimals leaves one digit or none. Output rounding is
  # separate: the `round` argument on the adjustment functions.
  df$index <- signif((df$index_raw / base_2020) * 100, 8)
  df$index_raw <- NULL
  stopifnot(all(df$index > 0))

  message(sprintf("  %s (%s): %d years (%d - %d)",
                  currency, iso, nrow(df), min(df$year), max(df$year)))
  df
}

# The World Bank has no 2025 US CPI: BLS collected no October 2025 prices
# during the lapse in appropriations, and the WDI series has not been
# extended. BLS did publish the 2025 annual average of CPI-U (from the
# eleven months collected), and the WDI US series is the CPI-U annual
# average, so missing complete years are chained on from BLS. Each
# appended year carries the BLS year-on-year change, so the WDI history is
# untouched.
extend_usd_from_bls <- function(df) {
  last_complete <- as.integer(format(Sys.Date(), "%Y")) - 1L
  if (max(df$year) >= last_complete) return(df)
  body <- jsonlite::toJSON(list(
    # An array, even for one series: BLS answers a scalar with HTTP 503.
    seriesid = list("CUUR0000SA0"),
    startyear = as.character(max(df$year)),
    endyear = as.character(last_complete),
    annualaverage = TRUE
  ), auto_unbox = TRUE)
  resp <- httr2::request("https://api.bls.gov/publicAPI/v1/timeseries/data/") |>
    httr2::req_user_agent("inflateR data-raw (https://github.com/charlescoverdale/inflateR)") |>
    httr2::req_body_raw(body, type = "application/json") |>
    httr2::req_perform()
  obs <- httr2::resp_body_json(resp)$Results$series[[1]]$data
  ann <- Filter(function(o) o$period == "M13", obs)
  avg <- stats::setNames(vapply(ann, function(o) as.numeric(o$value), numeric(1)),
                         vapply(ann, function(o) o$year, character(1)))
  for (yr in seq.int(max(df$year) + 1L, last_complete)) {
    prev <- as.character(yr - 1L)
    cur <- as.character(yr)
    if (!all(c(prev, cur) %in% names(avg))) break
    df <- rbind(df, data.frame(
      year = yr,
      index = signif(df$index[df$year == yr - 1L] * avg[[cur]] / avg[[prev]], 8)
    ))
    message(sprintf("  USD: %d chained from BLS CPI-U annual average (%.3f / %.3f)",
                    yr, avg[[cur]], avg[[prev]]))
  }
  rownames(df) <- NULL
  df
}

# ---- UK, from its own statistics office and Treasury -------------------------
download <- function(url, ext) {
  file <- tempfile(fileext = ext)
  httr2::request(url) |>
    httr2::req_user_agent("inflateR data-raw (https://github.com/charlescoverdale/inflateR)") |>
    httr2::req_perform(path = file)
  file
}

uk_cpi_from_ons <- function() {
  lines <- readLines(download(ons_cpi, ".csv"))
  stopifnot(any(grepl("CPI INDEX 00: ALL ITEMS 2015=100", lines, fixed = TRUE)))
  annual <- utils::read.csv(text = grep('^"[0-9]{4}"', lines, value = TRUE), header = FALSE)
  names(annual) <- c("year", "cpi")

  # Monthly estimates, January 1949 to December 1988
  old <- readxl::read_excel(download(ons_modelled, ".xlsx"), "Table 6", col_names = FALSE,
                            .name_repair = "minimal")
  stopifnot(old[[2]][5] == "JFDN")
  old <- data.frame(year = as.integer(sub(".*([0-9]{4})$", "\\1", old[[1]][-(1:5)])),
                    cpi = as.numeric(old[[2]][-(1:5)]))
  stopifnot(!anyNA(old), all(table(old$year) == 12))
  old <- stats::aggregate(cpi ~ year, old, mean)

  # Joined at 1988, the year both have
  link <- annual$cpi[annual$year == 1988] / old$cpi[old$year == 1988]
  old$cpi <- old$cpi * link
  df <- rbind(old[old$year >= 1960 & old$year < 1988, ], annual)
  df <- df[df$year < end_year, ]
  data.frame(year = as.integer(df$year), index = signif(100 * df$cpi / df$cpi[df$year == 2020], 8))
}

uk_deflator_from_hmt <- function() {
  x <- readxl::read_excel(download(hmt_file, ".xlsx"), col_names = FALSE, .name_repair = "minimal")
  # The calendar-year table is on the right. Its rows include forecasts.
  col <- which(as.character(unlist(x[7, ])) == "Calendar year")
  stopifnot(length(col) == 1, grepl("GDP deflator", x[[col + 1]][6]))
  df <- data.frame(year = suppressWarnings(as.integer(x[[col]])),
                   defl = suppressWarnings(as.numeric(x[[col + 1]])))
  df <- df[!is.na(df$year) & !is.na(df$defl) & df$year >= 1960 & df$year < end_year, ]
  data.frame(year = df$year, index = signif(100 * df$defl / df$defl[df$year == 2020], 8))
}

for (i in seq_len(nrow(country_map))) {
  obj_name <- paste0(country_map$prefix[i], "_cpi")
  df <- if (country_map$currency[i] == "GBP") uk_cpi_from_ons() else
    process_country(raw_cpi, country_map$iso2c[i], country_map$currency[i])
  if (country_map$currency[i] == "USD") df <- extend_usd_from_bls(df)
  assign(obj_name, df)
  save(list = obj_name, file = paste0("data/", obj_name, ".rda"))
}

# ---- GDP deflator data -------------------------------------------------------
message("\nFetching GDP deflator data from World Bank WDI...")

raw_def <- WDI(
  country   = country_map$iso2c,
  indicator = "NY.GDP.DEFL.ZS",
  start     = 1960,
  end       = end_year
)

names(raw_def)[names(raw_def) == "NY.GDP.DEFL.ZS"] <- "index_2015"

# Three of the World Bank's deflators join sets of accounts that do not fit
# together. The OECD's (Economic Outlook, series PGDP) show no such step, and
# agree with the World Bank's from the years below on, to within half a point a
# year for Japan. In Switzerland the two differ by up to 10 points a year before
# 1995. Leave the earlier years out rather than pass a step off as inflation.
first_year <- c(JPY = 1970, CHF = 1995, NZD = 1970)

for (i in seq_len(nrow(country_map))) {
  obj_name <- paste0(country_map$prefix[i], "_gdp_def")
  currency <- country_map$currency[i]
  df <- if (currency == "GBP") uk_deflator_from_hmt() else
    process_country(raw_def, country_map$iso2c[i], currency, col = "index_2015")
  if (currency %in% names(first_year)) df <- df[df$year >= first_year[[currency]], ]
  rownames(df) <- NULL
  assign(obj_name, df)
  save(list = obj_name, file = paste0("data/", obj_name, ".rda"))
}

message("\nDone. CPI and GDP deflator data saved to data/")
