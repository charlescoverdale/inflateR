# UK GDP Deflator Data (1960-2025)

Annual GDP deflator for the United Kingdom by calendar year, from HM
Treasury (published with the Budget of 28 October 2026). Rescaled so
that 2020 = 100. The Treasury's file also has the deflators by financial
year.

## Usage

``` r
uk_gdp_def
```

## Format

A data frame with 66 rows and 2 columns:

- year:

  Calendar year (integer)

- index:

  GDP deflator index value (numeric, base 2020 = 100)

## Source

HM Treasury,
<https://www.gov.uk/government/collections/gdp-deflators-at-market-prices-and-money-gdp>

## Details

It is not from the World Bank, whose UK series joins two sets of
accounts and rises by 10 percent in 1995. The Treasury has 2.6 percent
for that year.

Use for adjusting macroeconomic aggregates (GDP, government spending,
investment). For consumer values, use `uk_cpi` instead.
