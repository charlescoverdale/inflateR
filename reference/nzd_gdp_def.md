# New Zealand GDP Deflator Data (1970-2025)

Annual GDP deflator for New Zealand, sourced from the World Bank
Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that
2020 = 100.

## Usage

``` r
nzd_gdp_def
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

The World Bank's series starts in 1960, but rises by 13 percent in 1970,
where the OECD has 8 percent. So the years before 1970 are left out. The
two also differ in 1986 (17 and 25 percent).
