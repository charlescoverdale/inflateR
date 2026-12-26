# Brazilian CPI Data (1980-2025)

Annual Consumer Price Index for Brazil, sourced from the World Bank
Development Indicators (indicator: FP.CPI.TOTL). Rescaled so that 2020 =
100. The World Bank series begins in 1980.

## Usage

``` r
brl_cpi
```

## Format

A data frame with 46 rows and 2 columns:

- year:

  Calendar year (integer)

- index:

  CPI index value (numeric, base 2020 = 100)

## Source

World Bank Open Data <https://data.worldbank.org/indicator/FP.CPI.TOTL>

## Details

The index is in terms of the real (July 1994) throughout. Amounts from
before then were in earlier currencies, so convert them to reais first:
for example, 1 real is 2,750,000 of the cruzeiros used from 1990 to
1993. Early values in reais are tiny, so use `round = NULL` when
converting back to them.
