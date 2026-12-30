# A user may call inflateR::adjust_inflation() without library(inflateR). The price
# tables are data sets, which R finds without a prefix only while the package is
# attached, as it is in the other tests. So this one needs a second R, and the
# installed package: it runs in R CMD check.
test_that("every function works without library(inflateR)", {
  skip_on_cran()
  skip_if_not(is_checking(), "The package is not installed")
  code <- c(
    "stopifnot(!'package:inflateR' %in% search())",
    "money <- inflateR::list_currencies()$currency",
    "stopifnot(length(money) == 13L)",
    "for (m in money) suppressMessages(stopifnot(",
    "  is.finite(inflateR::adjust_inflation(100, 2000, m, to_year = 2020)),",
    "  is.finite(inflateR::adjust_real(100, 2000, m, to_year = 2020)),",
    "  is.finite(inflateR::historical_value(100, 2000, m, from_year = 2020)),",
    "  is.finite(inflateR::historical_real(100, 2000, m, from_year = 2020)),",
    "  is.finite(inflateR::inflation_rate(2000, 2020, m))",
    "))",
    "cat('all fine')"
  )
  file <- tempfile(fileext = ".R")
  old <- Sys.getenv("R_LIBS", NA)
  on.exit({
    unlink(file)
    if (is.na(old)) Sys.unsetenv("R_LIBS") else Sys.setenv(R_LIBS = old)
  })
  writeLines(code, file)
  Sys.setenv(R_LIBS = paste(.libPaths(), collapse = .Platform$path.sep))
  out <- suppressWarnings(system2(file.path(R.home("bin"), "Rscript"), shQuote(file), stdout = TRUE, stderr = TRUE))
  expect_identical(utils::tail(out, 1), "all fine")
})
