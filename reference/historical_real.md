# Convert a value to its historical equivalent using a GDP deflator

Takes a monetary amount from a recent year and returns what it would
have been worth in a specified historical year, using bundled GDP
deflators: from HM Treasury for the UK, and from the World Bank's World
Development Indicators for the other 12 currencies. This is the inverse
of
[`adjust_real`](https://charlescoverdale.github.io/inflateR/reference/adjust_real.md).

## Usage

``` r
historical_real(amount, to_year, currency, from_year = NULL, round = 2)
```

## Arguments

- amount:

  Numeric (scalar or vector). The monetary amount(s) in the reference
  year.

- to_year:

  Integer. The historical year to convert back to.

- currency:

  Character. Currency code (`"GBP"`, `"AUD"`, `"USD"`, `"EUR"`, `"CAD"`,
  `"JPY"`, `"CNY"`, `"CHF"`, `"NZD"`, `"INR"`, `"KRW"`, `"BRL"`,
  `"NOK"`) or country name (`"Australia"`, `"United States"`, etc.), in
  any case. `"EUR"`, `"euro area"` and `"Germany"` all use German
  prices, which stand in for the euro area.

- from_year:

  Integer. The year the amount is from. Defaults to the latest year
  available in the deflator series.

- round:

  Integer or `NULL`. Number of decimal places to round to (default 2).
  Use `NULL` for full precision.

## Value

A numeric value (or vector) representing the historical equivalent
amount.

## Details

For converting consumer or personal values, use
[`historical_value`](https://charlescoverdale.github.io/inflateR/reference/historical_value.md)
which uses CPI instead.

## Years

The deflators for Australia, India and New Zealand are by financial
year: 2009 is July 2008 to June 2009 for Australia, and April 2009 to
March 2010 for the other two. Those for Japan and New Zealand start in
1970 and Switzerland's in 1995, because the World Bank's earlier figures
do not fit the later ones. See
[jpy_gdp_def](https://charlescoverdale.github.io/inflateR/reference/jpy_gdp_def.md),
[nzd_gdp_def](https://charlescoverdale.github.io/inflateR/reference/nzd_gdp_def.md)
and
[chf_gdp_def](https://charlescoverdale.github.io/inflateR/reference/chf_gdp_def.md).

## See also

Other GDP deflator adjustment:
[`adjust_real()`](https://charlescoverdale.github.io/inflateR/reference/adjust_real.md)

## Examples

``` r
# What would GBP 2 trillion today have been in 1990 prices?
historical_real(2e12, 1990, "GBP")
#> [1] 8.30956e+11

# What would USD 1 trillion in 2020 have been worth in 2000?
historical_real(1e12, 2000, "USD", from_year = 2020)
#> [1] 690112300000
```
