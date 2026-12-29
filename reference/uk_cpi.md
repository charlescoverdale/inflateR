# UK CPI Data (1960-2025)

Annual Consumer Prices Index (CPI) for the United Kingdom, from the
Office for National Statistics (ONS, series D7BT). There was no CPI
before 1988, so earlier years are averages of the monthly estimates that
the ONS has modelled (series JFDN), joined at 1988. Rescaled so that
2020 = 100.

## Usage

``` r
uk_cpi
```

## Format

A data frame with 66 rows and 2 columns:

- year:

  Calendar year (integer)

- index:

  CPI index value (numeric, base 2020 = 100)

## Source

Office for National Statistics,
<https://www.ons.gov.uk/economy/inflationandpriceindices/timeseries/d7bt/mm23>
and
<https://www.ons.gov.uk/economy/inflationandpriceindices/datasets/consumerpriceinflationhistoricaldatauk1950to1988>

## Details

This is the one CPI in the package that is not from the World Bank. What
the World Bank calls the UK's consumer price index is the Retail Prices
Index (RPI) up to 1987 and the CPI with owner occupiers' housing costs
(CPIH) after that.
