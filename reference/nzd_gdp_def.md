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

  Financial year (integer). 2009 is April 2009 to March 2010. The CPI is
  by calendar year.

- index:

  GDP deflator index value (numeric, base 2020 = 100)

## Source

World Bank Open Data
<https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS>

## Details

The World Bank's series starts in 1960, but rises by 13 percent in 1970,
where the OECD has 8 percent. So the years before 1970 are left out. The
two also differ in 1986 (17 and 25 percent).

The World Bank describes these accounts as being by calendar year. They
are not: its GDP for each year since 1990 is that of the four quarters
from April in New Zealand's quarterly accounts.
