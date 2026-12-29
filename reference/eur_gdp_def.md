# Euro Area GDP Deflator Data (1960-2025)

Annual GDP deflator for Germany, used as a proxy for the Euro (EUR).
Sourced from the World Bank Development Indicators (indicator:
NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.

## Usage

``` r
eur_gdp_def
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

The years before 1999 are in euros too, at 1 euro = 1.95583 marks.
Divide amounts in marks by that first.
