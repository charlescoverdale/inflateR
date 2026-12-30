#' Calculate the inflation rate between two years
#'
#' Returns the cumulative or annualised inflation rate between two years,
#' using bundled CPI data: from the Office for National Statistics for the UK,
#' and from the World Bank's World Development Indicators for the other 12
#' currencies.
#'
#' UK inflation for a single year can differ by 0.1 percentage points from the
#' ONS's headline (series D7G7). The ONS works it out before it rounds the index to
#' one decimal place. For 2024 it is 2.6 per cent here and 2.5 from the ONS.
#'
#' @param from_year Integer. The starting year.
#' @param to_year Integer. The ending year. Defaults to the latest available
#'   year in the data.
#' @param currency Character. A currency code or country name (case-insensitive).
#'   See \code{\link{adjust_inflation}} for accepted values.
#'   `"EUR"`, `"euro area"` and `"Germany"` all use German prices, which stand
#'   in for the euro area.
#' @param annualise Logical. If `TRUE`, returns the annualised (compound annual)
#'   rate. If `FALSE` (default), returns the cumulative rate.
#'
#' @return A numeric value representing the inflation rate as a proportion
#'   (e.g. 0.35 means 35\%). Negative values indicate deflation. If `to_year` is
#'   before `from_year`, the cumulative rate is the change going back in time, so
#'   it is negative where prices rose. The annualised rate is still the rise per
#'   year.
#'
#' @examples
#' # Cumulative US inflation from 2000 to 2020
#' inflation_rate(2000, 2020, "USD")
#'
#' # Annualised UK inflation from 1990 to 2020
#' inflation_rate(1990, 2020, "GBP", annualise = TRUE)
#'
#' @export
inflation_rate <- function(from_year, to_year = NULL, currency,
                           annualise = FALSE) {
  if (missing(currency)) {
    stop("`currency` is missing. Name it if you leave out `to_year`: ",
         "inflation_rate(1990, currency = \"GBP\").", call. = FALSE)
  }
  currency <- resolve_currency(currency)
  index_data <- get_index_data(currency, "cpi")
  to_year <- resolve_default_year(to_year, index_data)

  check_year(from_year, "from_year", index_data, currency)
  check_year(to_year, "to_year", index_data, currency)

  index_from <- index_data$index[index_data$year == from_year]
  index_to   <- index_data$index[index_data$year == to_year]
  ratio <- index_to / index_from

  if (annualise) {
    n <- as.numeric(to_year) - as.numeric(from_year)
    if (n == 0) return(0)
    ratio^(1 / n) - 1
  } else {
    ratio - 1
  }
}
