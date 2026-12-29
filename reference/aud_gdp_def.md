# Australian GDP Deflator Data (1960-2025)

Annual GDP deflator for Australia, sourced from the World Bank
Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that
2020 = 100.

## Usage

``` r
aud_gdp_def
```

## Format

A data frame with 66 rows and 2 columns:

- year:

  Financial year (integer). 2009 is July 2008 to June 2009. The CPI is
  by calendar year.

- index:

  GDP deflator index value (numeric, base 2020 = 100)

## Source

World Bank Open Data
<https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS>

## Details

Australia used pounds until February 1966. Multiply amounts in pounds by
2 first.
