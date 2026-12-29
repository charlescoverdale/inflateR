# Adjust a historical monetary value for inflation

Converts an amount from a historical year into its equivalent value in a
target year, using bundled CPI data: from the Office for National
Statistics for the UK, and from the World Bank's World Development
Indicators for the other 12 currencies.

## Usage

``` r
adjust_inflation(amount, from_year, currency, to_year = NULL, round = 2)
```

## Arguments

- amount:

  Numeric (scalar or vector). The original monetary amount(s).

- from_year:

  Integer. The year the amount is from.

- currency:

  Character. A currency code or country name. Accepted codes: `"GBP"`,
  `"AUD"`, `"USD"`, `"EUR"`, `"CAD"`, `"JPY"`, `"CNY"`, `"CHF"`,
  `"NZD"`, `"INR"`, `"KRW"`, `"BRL"`, `"NOK"`. Country names are also
  accepted, e.g. `"Australia"`, `"United States"`, `"Japan"`,
  `"New Zealand"`, `"India"`, `"Norway"` (case-insensitive). `"EUR"`,
  `"euro area"` and `"Germany"` all use German prices, which stand in
  for the euro area.

- to_year:

  Integer. The target year to adjust to. Defaults to the latest
  available year in the data.

- round:

  Integer or `NULL`. Number of decimal places to round to (default 2).
  Use `NULL` for full precision.

## Value

A numeric value (or vector) representing the inflation-adjusted amount.

## Details

Amounts are in the currency named, for every year. Germany, Australia,
New Zealand, South Korea and Brazil had other money for some of the
years covered. The function says so, once per session, with the rate to
convert at.

## See also

[uk_cpi](https://charlescoverdale.github.io/inflateR/reference/uk_cpi.md)
and the other data sets for where each series comes from.

Other CPI adjustment:
[`historical_value()`](https://charlescoverdale.github.io/inflateR/reference/historical_value.md)

## Examples

``` r
# What is GBP 12 from 1963 worth today?
adjust_inflation(12, 1963, "GBP")
#> [1] 219.68

# What is AUD 50 from 1980 worth in 2000?
adjust_inflation(50, 1980, "AUD", to_year = 2000)
#> [1] 135.63

# Full precision
adjust_inflation(100, 2000, "USD", to_year = 2020, round = NULL)
#> [1] 150.2968
```
