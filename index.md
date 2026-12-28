# inflateR

[![CRAN
status](https://www.r-pkg.org/badges/version/inflateR)](https://CRAN.R-project.org/package=inflateR)
[![CRAN
downloads](https://cranlogs.r-pkg.org/badges/inflateR)](https://CRAN.R-project.org/package=inflateR)
[![Total
Downloads](https://cranlogs.r-pkg.org/badges/grand-total/inflateR)](https://CRAN.R-project.org/package=inflateR)
[![License:
MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

**inflateR** turns old prices into today’s money, for 13 currencies,
back to 1960 for most of them. It works offline.

## Why adjust for inflation?

A salary of GBP 20,000 went much further in 1990 than it does now.
Prices have risen, so a pound buys less, and comparing an old salary
with a new one as they stand is misleading. To compare them fairly, you
ask what GBP 20,000 in 1990 would be at today’s prices.

The sum itself is simple: multiply by the ratio of two price indices.
Finding the indices is the slow part. Each country has its own
statistics office, with its own base year and file format, and long
series are often spliced from several shorter ones.

The [World
Bank](https://datatopics.worldbank.org/world-development-indicators/)
publishes these figures for most countries in one format. `inflateR` has
them built in, so a conversion takes one line, needs no internet
connection or key, and gives the same answer each time you run it.

## How is this different from what already exists?

[priceR](https://CRAN.R-project.org/package=priceR) also adjusts prices
with World Bank data. It downloads the data when you call it, so it
covers more countries, and its answers can change as the World Bank
revises its figures. [WDI](https://CRAN.R-project.org/package=WDI)
downloads any World Bank series, and leaves the sums to you.

`inflateR` covers fewer currencies and does one job. The data come with
the package, it depends on no other package, and it offers two measures
of prices: one for household spending and one for the whole economy.

## Installation

``` r

install.packages("inflateR")

# Or install the development version from GitHub
# install.packages("devtools")
devtools::install_github("charlescoverdale/inflateR")
```

## Examples

### 1. What is an old salary worth today?

``` r

library(inflateR)
adjust_inflation(20000, from_year = 1990, currency = "GBP")
#> [1] 50128.65
```

A salary of GBP 20,000 in 1990 would buy what GBP 50,100 bought in 2025.
If you leave out `to_year`, you get the latest year in the package,
which is 2025.

### 2. What would today’s price have been back then?

``` r

historical_value(100, to_year = 1963, currency = "GBP")
#> [1] 4.5
```

What costs GBP 100 now would have cost about GBP 4.50 in 1963, if its
price had moved with all the others.

### 3. How do I compare government spending or GDP over time?

Consumer prices are the wrong measure for these, because governments and
firms don’t buy the weekly shop. Use the GDP deflator, which covers
everything the economy produces:

``` r

# USD 1 trillion of public spending in 2000, in 2020 money
adjust_real(1e12, from_year = 2000, currency = "USD", to_year = 2020)
#> [1] 1.44904e+12
```

### 4. How fast did prices rise?

``` r

# In total, then per year
inflation_rate(1970, 1980, "GBP")
#> [1] 2.607308
inflation_rate(1970, 1980, "GBP", annualise = TRUE)
#> [1] 0.1368897
```

UK prices rose by 261 per cent in the 1970s, or 13.7 per cent a year.

### 5. How do countries compare?

``` r

year <- 1970:2025
worth <- function(currency) {
  sapply(year, function(y) adjust_inflation(100, 1970, currency, to_year = y))
}
prices <- data.frame(UK = worth("GBP"), US = worth("USD"),
                     Germany = worth("EUR"), Switzerland = worth("CHF"))
colour <- c("#1f4e79", "#c0504d", "#7f7f7f", "#e0a030")

par(mar = c(3, 4.5, 2.5, 6.5), las = 1, bty = "l")
matplot(year, prices, type = "l", lty = 1, lwd = 2, col = colour,
        ylim = c(0, 1800), xaxs = "i", yaxs = "i", xlab = "", ylab = "1970 = 100")
text(2026, unlist(prices[nrow(prices), ]), names(prices), col = colour, adj = 0, xpd = TRUE)
title("Consumer prices since 1970", adj = 0, font.main = 1)
```

![Line chart of what 100 units of each currency in 1970 would be by 2025
at consumer prices. By 2025 the United Kingdom reaches about 1,640, the
United States about 830, Germany about 430 and Switzerland about
320.](reference/figures/README-countries-1.png)

What cost GBP 100 in 1970 cost about GBP 1,640 in 2025. In Switzerland,
prices rose about threefold.

## Functions

### Change the year of a price

| Function | From | To | Prices of |
|----|----|----|----|
| [`adjust_inflation()`](https://charlescoverdale.github.io/inflateR/reference/adjust_inflation.md) | An earlier year | Today, or a year you choose | What households buy (CPI) |
| [`historical_value()`](https://charlescoverdale.github.io/inflateR/reference/historical_value.md) | Today, or a year you choose | An earlier year | What households buy (CPI) |
| [`adjust_real()`](https://charlescoverdale.github.io/inflateR/reference/adjust_real.md) | An earlier year | Today, or a year you choose | The whole economy (GDP deflator) |
| [`historical_real()`](https://charlescoverdale.github.io/inflateR/reference/historical_real.md) | Today, or a year you choose | An earlier year | The whole economy (GDP deflator) |

### Rates and coverage

| Function | What it gives |
|----|----|
| [`inflation_rate()`](https://charlescoverdale.github.io/inflateR/reference/inflation_rate.md) | How much consumer prices rose between two years, in total or per year |
| [`list_currencies()`](https://charlescoverdale.github.io/inflateR/reference/list_currencies.md) | The 13 currencies, and the years each covers |

The currencies are GBP, USD, EUR, AUD, CAD, JPY, CNY, CHF, NZD, INR,
KRW, BRL and NOK. Country names work too, such as `"Australia"` or
`"Norway"`. The indices themselves are included as data, such as
`uk_cpi` and `uk_gdp_def`.

### Good to know

- **Which measure?** Use the CPI for wages, rents and shopping. Use the
  GDP deflator for GDP, public spending and investment.
- **The euro uses German prices.** The World Bank has no price index for
  the euro area, only growth rates. German prices have risen less than
  the area’s: EUR 100 from 1999 is EUR 163 in 2025 here, and EUR 173 on
  [Eurostat’s
  index](https://ec.europa.eu/eurostat/databrowser/view/prc_hicp_aind/default/table)
  for the euro area.
- **US prices for 2025** are built from the Bureau of Labor Statistics’
  average for that year. The World Bank has none, because no prices were
  collected in October 2025.
- **Brazil** is in reais throughout. Amounts from before July 1994 were
  in earlier currencies, so convert them to reais first.
- **Later start:** consumer prices for China begin in 1986, and for
  Brazil in 1980.
- **Other calculators may differ slightly.** These are averages for a
  whole year. Some calculators compare single months.

## Academic references

- World Bank. [World Development
  Indicators](https://datatopics.worldbank.org/world-development-indicators/).
  The source of the data: [consumer price
  index](https://data.worldbank.org/indicator/FP.CPI.TOTL) and [GDP
  deflator](https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS).
- Graf, B. (2020). *Consumer Price Index Manual, 2020: Concepts and
  Methods*. International Monetary Fund.
  [doi:10.5089/9781484354841.069](https://doi.org/10.5089/9781484354841.069).
  How statistical offices measure consumer prices.
- HM Treasury. [GDP deflators at market prices, and money
  GDP](https://www.gov.uk/government/collections/gdp-deflators-at-market-prices-and-money-gdp).
  The official UK deflators, by financial and by calendar year. Use
  these for UK government work.

## Related packages

| Package | What it does |
|----|----|
| [inflationkit](https://github.com/charlescoverdale/inflationkit) | Analyses inflation: what drives it, and its underlying trend |
| [ons](https://github.com/charlescoverdale/ons) | UK statistics, including monthly prices |
| [fred](https://github.com/charlescoverdale/fred) | US and international series from the Federal Reserve Bank of St. Louis |
| [readecb](https://github.com/charlescoverdale/readecb) | European Central Bank data, including euro area prices |
| [greenbook](https://github.com/charlescoverdale/greenbook) | Appraisal of UK public projects, in real terms |

## Licence

The package is under the MIT licence. World Bank data are under the
[Creative Commons Attribution 4.0
licence](https://creativecommons.org/licenses/by/4.0/).

Please report problems at [GitHub
Issues](https://github.com/charlescoverdale/inflateR/issues).

## Keywords

inflation, consumer price index, CPI, GDP deflator, real prices,
purchasing power, cost of living, historical prices, World Bank
