# Japanese GDP Deflator Data (1970-2025)

Annual GDP deflator for Japan, sourced from the World Bank Development
Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.

## Usage

``` r
jpy_gdp_def
```

## Format

A data frame with 56 rows and 2 columns:

- year:

  Calendar year (integer)

- index:

  GDP deflator index value (numeric, base 2020 = 100)

## Source

World Bank Open Data
<https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS>

## Details

The World Bank's series starts in 1960, but joins two sets of accounts
at 1970 and rises by 17 percent that year. The OECD has 7 percent. So
the years before 1970 are left out.
