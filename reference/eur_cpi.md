# Euro Area CPI Data (1960-2025)

Annual Consumer Price Index for Germany, used as a proxy for the Euro
(EUR). Sourced from the World Bank Development Indicators (indicator:
FP.CPI.TOTL). Rescaled so that 2020 = 100.

## Usage

``` r
eur_cpi
```

## Format

A data frame with 66 rows and 2 columns:

- year:

  Calendar year (integer)

- index:

  CPI index value (numeric, base 2020 = 100)

## Source

World Bank Open Data <https://data.worldbank.org/indicator/FP.CPI.TOTL>

## Details

Note: For the Euro area WDI has annual growth rates but no index.
Germany is used as a proxy as it is the largest Eurozone economy and was
the monetary anchor (Deutsche Mark) prior to the Euro's introduction in
1999.

The years before 1999 are in euros too, at 1 euro = 1.95583 marks.
Divide amounts in marks by that first.
