# Swiss GDP Deflator Data (1995-2025)

Annual GDP deflator for Switzerland, sourced from the World Bank
Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that
2020 = 100.

## Usage

``` r
chf_gdp_def
```

## Format

A data frame with 31 rows and 2 columns:

- year:

  Calendar year (integer)

- index:

  GDP deflator index value (numeric, base 2020 = 100)

## Source

World Bank Open Data
<https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS>

## Details

The World Bank's series starts in 1960, but differs from the OECD's by
up to 10 points a year before 1995. For 1975 one has a fall of 3 percent
and the other a rise of 7. So the earlier years are left out.
