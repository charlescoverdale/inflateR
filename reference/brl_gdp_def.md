# Brazilian GDP Deflator Data (1960-2025)

Annual GDP deflator for Brazil, sourced from the World Bank Development
Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.

## Usage

``` r
brl_gdp_def
```

## Format

A data frame with 66 rows and 2 columns:

- year:

  Calendar year (integer)

- index:

  GDP deflator index value (numeric, base 2020 = 100)

## Source

World Bank Open Data
<https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS>

## Details

The index is in terms of the real (July 1994) throughout. Amounts from
before then were in earlier currencies, so convert them to reais first:
for example, 1 real is 2,750,000 of the cruzeiros used from 1990 to
1993. Early values in reais are tiny, so use `round = NULL` when
converting back to them.
