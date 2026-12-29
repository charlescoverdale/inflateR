# UK CPI Data (1960-2025)

Annual Consumer Prices Index (CPI) for the United Kingdom, from the
Office for National Statistics (ONS, series D7BT). Rescaled so that 2020
= 100.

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

The official CPI starts in 1996. The ONS estimated the years before it:
1988 to 1995 are in its main series, and 1960 to 1987 are averages of
its modelled monthly estimates (series JFDN), joined at 1988.

This is the one CPI in the package that is not from the World Bank. What
the World Bank calls the UK's consumer price index is the Retail Prices
Index (RPI) up to 1987 and the CPI with owner occupiers' housing costs
(CPIH) after that.
