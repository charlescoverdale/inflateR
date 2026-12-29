# Calculate the inflation rate between two years

Returns the cumulative or annualised inflation rate between two years,
using bundled CPI data: from the Office for National Statistics for the
UK, and from the World Bank's World Development Indicators for the other
12 currencies.

## Usage

``` r
inflation_rate(from_year, to_year = NULL, currency, annualise = FALSE)
```

## Arguments

- from_year:

  Integer. The starting year.

- to_year:

  Integer. The ending year. Defaults to the latest available year in the
  data.

- currency:

  Character. A currency code or country name (case-insensitive). See
  [`adjust_inflation`](https://charlescoverdale.github.io/inflateR/reference/adjust_inflation.md)
  for accepted values. `"EUR"`, `"euro area"` and `"Germany"` all use
  German prices, which stand in for the euro area.

- annualise:

  Logical. If `TRUE`, returns the annualised (compound annual) rate. If
  `FALSE` (default), returns the cumulative rate.

## Value

A numeric value representing the inflation rate as a proportion (e.g.
0.35 means 35\\ before `from_year`, the cumulative rate is the change
going back in time, so it is negative where prices rose. The annualised
rate is still the rise per year.

## Details

UK inflation for a single year can differ by 0.1 percentage points from
the ONS's headline (series D7G7). The ONS works it out before it rounds
the index to one decimal place. For 2024 it is 2.6 per cent here and 2.5
from the ONS.

## Examples

``` r
# Cumulative US inflation from 2000 to 2020
inflation_rate(2000, 2020, "USD")
#> [1] 0.5029685

# Annualised UK inflation from 1990 to 2020
inflation_rate(1990, 2020, "GBP", annualise = TRUE)
#> [1] 0.02241511
```
