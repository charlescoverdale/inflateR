# Internal helpers, not exported

# Country name to currency code mapping (case-insensitive)
.country_lookup <- c(
  "united kingdom" = "GBP", "uk"          = "GBP", "britain"      = "GBP",
  "great britain"  = "GBP", "england"     = "GBP",
  "australia"      = "AUD",
  "united states"  = "USD", "usa"         = "USD", "us"           = "USD",
  "america"        = "USD",
  "europe"         = "EUR", "euro area"   = "EUR", "eurozone"     = "EUR",
  "germany"        = "EUR",
  "canada"         = "CAD",
  "japan"          = "JPY",
  "china"          = "CNY",
  "switzerland"    = "CHF", "swiss"       = "CHF",
  "new zealand"    = "NZD", "nz"          = "NZD",
  "india"          = "INR",
  "south korea"    = "KRW", "korea"       = "KRW",
  "brazil"         = "BRL",
  "norway"         = "NOK", "norwegian"   = "NOK"
)

.valid_currencies <- c("GBP", "AUD", "USD", "EUR", "CAD", "JPY", "CNY", "CHF",
                        "NZD", "INR", "KRW", "BRL", "NOK")

#' Resolve a currency code or country name to an ISO currency code
#' @param currency Character. Currency code or country name.
#' @return Character. Uppercase currency code.
#' @noRd
resolve_currency <- function(currency) {
  if (length(currency) != 1) {
    stop("currency must be a single code or country name")
  }
  lookup <- .country_lookup[tolower(trimws(currency))]
  if (!is.na(lookup)) currency <- lookup
  currency <- toupper(currency)

  if (!currency %in% .valid_currencies) {
    stop(paste0("currency must be one of: ", paste(.valid_currencies, collapse = ", "),
                "\nOr use a country name e.g. \"Australia\", \"United States\"."))
  }
  currency
}

#' Get index data for a currency
#' @param currency Character. An uppercase ISO currency code (already resolved).
#' @param type Character. One of "cpi" or "deflator".
#' @return A data frame with columns `year` and `index`.
#' @noRd
get_index_data <- function(currency, type = c("cpi", "deflator")) {
  type <- match.arg(type)
  if (type == "cpi") {
    switch(currency,
      GBP = inflateR::uk_cpi,
      AUD = inflateR::aud_cpi,
      USD = inflateR::usd_cpi,
      EUR = inflateR::eur_cpi,
      CAD = inflateR::cad_cpi,
      JPY = inflateR::jpy_cpi,
      CNY = inflateR::cny_cpi,
      CHF = inflateR::chf_cpi,
      NZD = inflateR::nzd_cpi,
      INR = inflateR::inr_cpi,
      KRW = inflateR::krw_cpi,
      BRL = inflateR::brl_cpi,
      NOK = inflateR::nok_cpi
    )
  } else {
    switch(currency,
      GBP = inflateR::uk_gdp_def,
      AUD = inflateR::aud_gdp_def,
      USD = inflateR::usd_gdp_def,
      EUR = inflateR::eur_gdp_def,
      CAD = inflateR::cad_gdp_def,
      JPY = inflateR::jpy_gdp_def,
      CNY = inflateR::cny_gdp_def,
      CHF = inflateR::chf_gdp_def,
      NZD = inflateR::nzd_gdp_def,
      INR = inflateR::inr_gdp_def,
      KRW = inflateR::krw_gdp_def,
      BRL = inflateR::brl_gdp_def,
      NOK = inflateR::nok_gdp_def
    )
  }
}

# Currencies that replaced another one within the years covered
.old_money <- list(
  EUR = list(until = 1998, was = "Germany used marks before the euro. 1 euro is 1.95583 marks."),
  AUD = list(until = 1966, was = "Australia used pounds until February 1966. 1 pound is 2 dollars."),
  NZD = list(until = 1967, was = "New Zealand used pounds until July 1967. 1 pound is 2 dollars."),
  KRW = list(until = 1962, was = "South Korea used the hwan until June 1962. 1 won is 10 hwan."),
  BRL = list(until = 1994, was = "Brazil had other currencies until July 1994. See ?brl_cpi.")
)
.told <- new.env(parent = emptyenv())

#' Say once per session that old amounts must be in today's currency
#' @noRd
note_old_money <- function(currency, years) {
  old <- .old_money[[currency]]
  years <- suppressWarnings(as.numeric(years))
  if (is.null(old) || !any(years <= old$until, na.rm = TRUE) || isTRUE(.told[[currency]])) {
    return(invisible())
  }
  .told[[currency]] <- TRUE
  message("Amounts are in ", currency, " for every year. ", old$was,
          "\nThis message is shown once per session.")
}

#' Compute inflation/deflator adjustment
#' @param amount Numeric (scalar or vector). The monetary amount(s).
#' @param index_data Data frame with `year` and `index` columns.
#' @param from_year Integer. Source year.
#' @param to_year Integer. Target year.
#' @param currency Character. For error messages only.
#' @return Numeric. Adjusted amount(s), unrounded.
#' @noRd
compute_adjustment <- function(amount, index_data, from_year, to_year, currency) {
  if (is.character(amount) || is.factor(amount)) {
    stop("amount must be a number, not text")
  }
  check_year(from_year, "from_year", index_data, currency)
  check_year(to_year, "to_year", index_data, currency)
  note_old_money(currency, c(from_year, to_year))

  index_from <- index_data$index[index_data$year == from_year]
  index_to   <- index_data$index[index_data$year == to_year]

  amount * (index_to / index_from)
}

#' Check that a year is one whole year covered by the data
#' @param year The user-supplied year.
#' @param name Character. Argument name, for the message.
#' @param index_data Data frame with `year` column.
#' @param currency Character. For error messages only.
#' @noRd
check_year <- function(year, name, index_data, currency) {
  if (length(year) != 1 || is.na(year) ||
      (is.numeric(year) && year != round(year))) {
    stop(paste0(name, " must be a single whole year"))
  }
  if (!year %in% index_data$year) {
    stop(paste0(name, " must be between ", min(index_data$year), " and ",
                max(index_data$year), " for ", currency))
  }
}

#' Resolve the default year (current year or max available)
#' @param year Integer or NULL. The user-supplied year.
#' @param index_data Data frame with `year` column.
#' @return Integer. The resolved year.
#' @noRd
resolve_default_year <- function(year, index_data) {
  if (is.null(year)) {
    min(as.integer(format(Sys.Date(), "%Y")), max(index_data$year))
  } else {
    year
  }
}

#' Apply rounding
#' @param x Numeric.
#' @param round Integer or NULL. Number of decimal places, or NULL for no rounding.
#' @return Numeric.
#' @noRd
apply_round <- function(x, round) {
  if (is.null(round)) return(x)
  rounded <- round(x, round)
  # Early Brazilian values are far below 0.01; do not pass them off as zero
  if (any(rounded == 0 & x != 0, na.rm = TRUE)) {
    warning("Some results round to 0. Use round = NULL for full precision.",
            call. = FALSE)
  }
  rounded
}
