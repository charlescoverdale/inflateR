# Read from the ONS (D7BT and JFDN) and HM Treasury (Budget, 28 October 2026) on
# 29 December 2026.
test_that("UK consumer prices are the CPI, not the RPI or the CPIH", {
  # The ONS's published 12-month rate for the year 2022 is 9.1 for the CPI and
  # 7.9 for the CPIH
  expect_equal(round(100 * inflation_rate(2021, 2022, "GBP"), 1), 9.1)
  # Index, 2015 = 100, as published: 111.6 in 2021, 121.7 in 2022
  cpi <- function(y) uk_cpi$index[uk_cpi$year == y]
  expect_equal(cpi(2022) / cpi(2021), 121.7 / 111.6, tolerance = 1e-7)
  # The RPI rose by 24.2 per cent in 1975
  expect_lt(inflation_rate(1974, 1975, "GBP"), 0.24)
  expect_equal(uk_cpi$year, 1960:2025)
})

test_that("UK inflation for a single year is within 0.1 of the ONS headline", {
  # The help and README say so. ONS series D7G7 for 1989 to 2025, release of 16
  # December 2026. The ONS works its rates out before it rounds the index.
  ons <- c(5.2, 7.0, 7.5, 4.2, 2.5, 2.0, 2.6, 2.4, 1.8, 1.6, 1.3, 0.8, 1.2,
           1.3, 1.4, 1.3, 2.1, 2.3, 2.3, 3.6, 2.2, 3.3, 4.5, 2.8, 2.6, 1.5,
           0.0, 0.7, 2.7, 2.5, 1.8, 0.9, 2.6, 9.1, 7.3, 2.5, 3.4)
  here <- round(100 * vapply(1989:2025, function(y) inflation_rate(y - 1, y, "GBP"), 0), 1)
  expect_lte(max(abs(here - ons)), 0.1 + 1e-9)
  expect_equal(c(here[36], ons[36]), c(2.6, 2.5))
})

test_that("the UK deflator is the Treasury's and has no jump in 1995", {
  expect_equal(adjust_real(48.0191, 1994, "GBP", 1995), 49.27, tolerance = 1e-3)
  growth <- diff(uk_gdp_def$index) / utils::head(uk_gdp_def$index, -1)
  expect_lt(growth[uk_gdp_def$year[-1] == 1995], 0.03)
  expect_equal(uk_gdp_def$year, 1960:2025)
})

test_that("deflators that do not join up start after the break", {
  expect_equal(min(jpy_gdp_def$year), 1970)
  expect_equal(min(nzd_gdp_def$year), 1970)
  expect_equal(min(chf_gdp_def$year), 1995)
  expect_error(adjust_real(100, 1975, "CHF"), "between 1995 and")
  # No deflator moves by over 8 points more than consumer prices in one year, in
  # the countries with neither very high inflation nor oil.
  for (code in c("GBP", "AUD", "USD", "EUR", "CAD", "JPY", "CHF", "NZD")) {
    growth <- function(d) stats::setNames(diff(log(d$index)), d$year[-1])
    cpi <- growth(get_index_data(code, "cpi"))
    def <- growth(get_index_data(code, "deflator"))
    both <- intersect(names(cpi), names(def))
    expect_lt(max(abs(def[both] - cpi[both])), 0.08)
  }
})

test_that("old money is mentioned once per session", {
  rm(list = ls(.told), envir = .told)
  expect_message(adjust_inflation(100, 1970, "Germany"), "1.95583 marks")
  expect_no_message(adjust_inflation(100, 1970, "Germany"))
  expect_message(historical_value(100, 1965, "AUD"), "1 pound is 2 dollars")
  expect_no_message(adjust_inflation(100, 1970, "AUD"))
  expect_no_message(adjust_inflation(100, 1960, "GBP"))
})

test_that("UK consumer prices match the ONS's latest file", {
  # Needs the internet, so it runs only when asked for: LIVE_CHECKS=true
  skip_if_not(identical(Sys.getenv("LIVE_CHECKS"), "true"), "LIVE_CHECKS is not set")
  url <- paste0("https://www.ons.gov.uk/generator?format=csv&uri=/economy/",
                "inflationandpriceindices/timeseries/d7bt/mm23")
  lines <- tryCatch(readLines(url, warn = FALSE), error = function(e) "", warning = function(w) "")
  hits <- grep('^"[0-9]{4}"', lines, value = TRUE)
  skip_if(length(hits) == 0, "ONS not reachable")
  ons <- utils::read.csv(text = hits, header = FALSE)
  both <- intersect(ons$V1, uk_cpi$year)
  expect_gte(length(both), 38)
  want <- 100 * ons$V2 / ons$V2[ons$V1 == 2020]
  expect_equal(uk_cpi$index[match(both, uk_cpi$year)], want[match(both, ons$V1)], tolerance = 1e-6)
})
