# Each test pins a fault found in the December 2026 audit.

index_ratio <- function(data, from, to) {
  data$index[data$year == to] / data$index[data$year == from]
}

test_that("Brazilian indices match the World Bank in the hyperinflation years", {
  # FP.CPI.TOTL and NY.GDP.DEFL.ZS for Brazil, WDI of 16 December 2026
  cpi <- c("1980" = 3.57203995820629e-10, "1985" = 3.23423217446329e-08,
           "1990" = 0.000892703750329439, "1991" = 0.00475620651227255,
           "1992" = 0.0500334876739341, "2020" = 172.774291252888)
  deflator <- c("1960" = 2.69146380402692e-13, "1980" = 2.54091808505455e-10,
                "1990" = 0.000551867231143479, "1991" = 0.00285137709106891,
                "1995" = 29.0041275916166)
  for (y in c(1980, 1985, 1990, 1991, 1992)) {
    want <- 100 * cpi[["2020"]] / cpi[[as.character(y)]]
    expect_equal(adjust_inflation(100, y, "BRL", 2020) / want, 1,
                 tolerance = 1e-7)
  }
  for (y in c(1960, 1980, 1990, 1991)) {
    want <- deflator[["1995"]] / deflator[[as.character(y)]]
    expect_equal(adjust_real(1, y, "BRL", 1995, round = NULL) / want, 1,
                 tolerance = 1e-7)
  }
})

test_that("Brazilian CPI matches the central bank's IPCA", {
  # Annual averages of the monthly IPCA (BCB series 433), 2020 = 100
  ipca <- c("1980" = 2.06703e-10, "1985" = 1.87210e-08, "1989" = 1.69539e-05,
            "1990" = 5.16708e-04, "1991" = 2.75288e-03, "1994" = 12.7745)
  got <- 100 * vapply(as.integer(names(ipca)), function(y) {
    index_ratio(brl_cpi, 2020, y)
  }, numeric(1))
  expect_equal(got / unname(ipca), rep(1, length(ipca)), tolerance = 5e-4)
})

test_that("every index keeps more than four decimals and has no gaps", {
  series <- utils::data(package = "inflateR")$results[, "Item"]
  series <- grep("_(cpi|gdp_def)$", series, value = TRUE)
  expect_length(series, 26)
  for (s in series) {
    d <- get(s, envir = asNamespace("inflateR"))
    expect_equal(d$year, seq(min(d$year), max(d$year)))
    expect_true(all(d$index > 0))
    # Values are at 8 significant digits, not cut at a decimal place
    expect_equal(d$index, signif(d$index, 8))
    expect_false(isTRUE(all.equal(d$index, round(d$index, 4), tolerance = 0)))
  }
})

test_that("bundled data match the World Bank", {
  # Needs the internet, so it runs only when asked for: LIVE_CHECKS=true
  skip_if_not(identical(Sys.getenv("LIVE_CHECKS"), "true"), "LIVE_CHECKS is not set")
  url <- paste0("https://api.worldbank.org/v2/country/BR/indicator/",
                "FP.CPI.TOTL?format=json&per_page=100&date=1980:2020")
  json <- tryCatch(paste(readLines(url, warn = FALSE), collapse = ""),
                   error = function(e) "", warning = function(w) "")
  hits <- regmatches(json, gregexpr('"date":"[0-9]{4}","value":[-+0-9.Ee]+', json))[[1]]
  skip_if(length(hits) == 0, "World Bank API not reachable")
  year <- as.integer(substr(hits, 9, 12))
  value <- as.numeric(sub('.*"value":', "", hits))
  expect_length(value, 41)
  want <- 100 * value / value[year == 2020]
  got <- brl_cpi$index[match(year, brl_cpi$year)]
  expect_equal(got / want, rep(1, length(want)), tolerance = 1e-3)
})

test_that("results that round to zero give a warning", {
  expect_warning(x <- historical_value(100, 1990, "BRL"), "round = NULL")
  expect_equal(x, 0)
  expect_no_warning(historical_value(100, 1990, "BRL", round = NULL))
  expect_no_warning(adjust_inflation(c(0, NA, 10), 1990, "GBP"))
})

test_that("currencies and years must be single values", {
  expect_error(adjust_inflation(1, 2000, c("GBP", "USD")), "currency must be a single")
  expect_error(adjust_inflation(1, c(2000, 2001), "GBP"), "from_year must be a single")
  expect_error(adjust_real(1, 2000, "GBP", c(2001, 2002)), "to_year must be a single")
  expect_error(historical_value(1, NA, "GBP"), "to_year must be a single")
  expect_error(inflation_rate(2000.5, 2010, "GBP"), "from_year must be a single")
  expect_error(inflation_rate(1950, 2010, "GBP"), "between 1960 and")
})

test_that("help pages say that the euro area uses German prices", {
  db <- tryCatch(tools::Rd_db("inflateR"), error = function(e) list())
  skip_if(length(db) == 0, "help pages not installed")
  for (f in c("adjust_inflation", "adjust_real", "historical_value",
              "historical_real", "inflation_rate")) {
    expect_match(paste(unlist(db[[paste0(f, ".Rd")]]), collapse = ""), "German prices")
  }
  expect_equal(list_currencies()$country[4], "Euro area (Germany proxy)")
})

test_that("citation shows the installed version", {
  version <- as.character(utils::packageVersion("inflateR"))
  expect_match(utils::citation("inflateR")$note, version, fixed = TRUE)
})
