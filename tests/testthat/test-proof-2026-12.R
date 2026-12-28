test_that("conversions equal the World Bank's own figures", {
  # Read from the World Bank's API on 28 December 2026 (WDI of 16 December 2026)
  uk <- c(9.33470270020344, 153.134825226558)      # FP.CPI.TOTL, 1970 and 2025
  de <- c(31.8027021959781, 137.797658505945)      # the same, Germany
  us <- c(56.2781904379181, 122.361624831936)      # NY.GDP.DEFL.ZS, 1990 and 2025
  same <- function(x, y) expect_equal(x / y, 1, tolerance = 1e-7)
  same(adjust_inflation(250, 1970, "GBP", 2025, round = NULL), 250 * uk[2] / uk[1])
  same(historical_value(250, 1970, "EUR", 2025, round = NULL), 250 * de[1] / de[2])
  same(adjust_real(250, 1990, "USD", 2025, round = NULL), 250 * us[2] / us[1])
  same(historical_real(250, 1990, "USD", 2025, round = NULL), 250 * us[1] / us[2])
})

test_that("US prices for 2025 follow the BLS annual averages", {
  # CUUR0000SA0: mean of the eleven months collected in 2025, and of 2024
  bls <- c(317.671, 319.082, 319.799, 320.795, 321.465, 322.561, 323.048,
           323.976, 324.800, 324.122, 324.054)
  expect_equal(1 + inflation_rate(2024, 2025, "USD"), mean(bls) / 313.689,
               tolerance = 1e-6)
})

test_that("annualised rates take years given as text", {
  expect_equal(inflation_rate("1970", "1980", "GBP", annualise = TRUE),
               inflation_rate(1970, 1980, "GBP", annualise = TRUE))
})

test_that("going back in time gives a fall, and the same yearly rate", {
  up <- inflation_rate(1970, 1980, "GBP")
  expect_equal(inflation_rate(1980, 1970, "GBP"), 1 / (1 + up) - 1)
  expect_equal(inflation_rate(1980, 1970, "GBP", annualise = TRUE),
               (1 + up)^(1 / 10) - 1)
})

test_that("an amount that is text or a factor stops", {
  expect_error(adjust_inflation("100", 1990, "GBP"), "amount must be a number")
  expect_error(adjust_real(factor(5), 1990, "GBP"), "amount must be a number")
  expect_error(historical_value("100", 1990, "GBP"), "amount must be a number")
})

test_that("a missing amount stays missing", {
  expect_identical(adjust_inflation(NA, 1990, "GBP"), NA_real_)
})
