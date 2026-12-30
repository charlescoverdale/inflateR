# Changelog

## inflateR (development version)

### The functions work without `library(inflateR)`

[`inflateR::adjust_inflation()`](https://charlescoverdale.github.io/inflateR/reference/adjust_inflation.md)
and the other five functions stopped with “object ‘uk_cpi’ not found”
unless the package was attached. So did any package that imports them.
They could not find the price tables.

### UK prices: results change for every GBP amount

- **`uk_cpi` was not the CPI.** The World Bank’s “consumer price index”
  for the UK is the Retail Prices Index (RPI) up to 1987 and the CPIH,
  which includes owner occupiers’ housing costs, after that. The package
  passed it on as the CPI. It now has the CPI of the Office for National
  Statistics, with its modelled estimates for the years before 1988.
  **Results change:**

  |                                     | Before | Now    |
  |-------------------------------------|--------|--------|
  | `inflation_rate(2021, 2022, "GBP")` | 7.9%   | 9.1%   |
  | `inflation_rate(1970, 1980, "GBP")` | 261%   | 220%   |
  | GBP 100 of 1970, in 2025            | 1,640  | 1,375  |
  | GBP 20,000 of 1990, in 2025         | 50,129 | 49,517 |

  Every earlier version has the fault.

  The official CPI starts in 1996, and the ONS estimated the years
  before it. The help says so now, and why inflation for a single year
  can differ by 0.1 percentage points from the ONS headline.

- **The UK GDP deflator jumped by 10% in 1995**, where the World Bank
  joins two sets of accounts. It is now HM Treasury’s series by calendar
  year, which has 2.6% for that year. **Results change:** GBP 100 of
  1994 is GBP 208 in 2025, not GBP 227.

- **The deflators for Japan, New Zealand and Switzerland start later.**
  Japan’s rose by 17% in 1970 and New Zealand’s by 13%, where the OECD
  has 7% and 8%. Switzerland’s differs from the OECD’s by up to 10
  points a year before 1995. The years before 1970, 1970 and 1995 are
  gone, and asking for them gives an error that says which years there
  are.

- The help said that the deflators for Australia, India and New Zealand
  are by calendar year. They are by financial year: 2009 is July 2008 to
  June 2009 for Australia and April 2009 to March 2010 for India and New
  Zealand.

- `inflation_rate(1990, "GBP")` says that the currency has to be named,
  because the second argument is a year. It stopped with an error about
  a missing argument.

- The functions say, once per session, when an amount is from a time
  when the country had other money (Germany, Australia, New Zealand,
  South Korea and Brazil), with the rate to convert at. Only the README
  mentioned this, and only for Brazil.

### Bug fixes

These came from an audit of every function and series against the World
Bank’s own figures.

- Indices are stored to 8 significant digits instead of 4 decimal
  places. Brazil’s index for 1990 had one digit left (0.0005 for
  0.000517). **Results change** for Brazilian amounts from 1990 to 1992:
  100 from 1990 to 2020 gave 20,000,000 with CPI and 33,333,333 with the
  deflator, and now gives 19,354,046 and 34,337,421. No other CPI value
  moves by more than 0.003%.

- The World Bank’s earlier Brazilian years are back, now that the index
  can hold them: CPI from 1980 and the deflator from 1960. They match
  the central bank’s IPCA and IBGE’s deflator. The help says how to
  treat amounts in the currencies used before the real.

- The help for
  [`adjust_inflation()`](https://charlescoverdale.github.io/inflateR/reference/adjust_inflation.md),
  [`adjust_real()`](https://charlescoverdale.github.io/inflateR/reference/adjust_real.md),
  [`historical_value()`](https://charlescoverdale.github.io/inflateR/reference/historical_value.md),
  [`historical_real()`](https://charlescoverdale.github.io/inflateR/reference/historical_real.md)
  and
  [`inflation_rate()`](https://charlescoverdale.github.io/inflateR/reference/inflation_rate.md)
  says that `"EUR"` and `"euro area"` use German prices. The README gave
  a wrong reason: the World Bank does publish euro area inflation, as
  growth rates, but no index.

- A result that rounds to 0 at the chosen number of decimals now gives a
  warning.

- More than one currency or year, a missing year or part of a year gives
  a clear error.

- `inflation_rate(annualise = TRUE)` accepts years given as text, as the
  other functions do. It stopped with “non-numeric argument to binary
  operator”.

- An `amount` that is text or a factor stops with a clear error. A
  factor gave `NA`.

- The help for
  [`inflation_rate()`](https://charlescoverdale.github.io/inflateR/reference/inflation_rate.md)
  says what it returns when `to_year` is before `from_year`.

- `citation("inflateR")` shows the installed version and the package’s
  title. It said 0.1.3, with an old title.

### Data refresh

Re-fetched from the World Bank (WDI updated 16 December 2026). **Results
change** where it has revised GDP deflators. The largest changes are
Australia 0.73% (1998), India 0.68% (2025), Germany 0.35% (2022), South
Korea 0.20% (2023) and Canada 0.05% (2025). CPI is not revised.

### Documentation

- The help of
  [`adjust_real()`](https://charlescoverdale.github.io/inflateR/reference/adjust_real.md)
  says that the deflator of an oil and gas exporter such as Norway
  mostly follows those prices.

- README: removed the link to the technical working paper, which was
  withdrawn from charlescoverdale.github.io on 5 December 2026 and now
  returns HTTP 404.

## inflateR 0.2.1

CRAN release: 2026-11-01

### US CPI now reaches 2025

`adjust_inflation(..., "USD", to_year = 2025)` failed, and USD calls
without a `to_year` stopped at 2024 while every other currency reached
2025. The World Bank has not published a 2025 US CPI because the Bureau
of Labor Statistics collected no October 2025 prices during the lapse in
appropriations. BLS did publish the 2025 CPI-U annual average (from the
eleven months collected), and the World Bank’s US series is that same
measure, so 2025 is chained on from it: 2025 = 2024 x 321.943 / 313.689.
Years up to 2024 are unchanged.

**Results change** for USD CPI calls without a `to_year`, which now
default to 2025.

### Data refresh

Re-fetched from the World Bank (WDI updated 8 October 2026). The only
revision is to Norwegian CPI, by at most 0.05%.

## inflateR 0.2.0

CRAN release: 2026-09-09

### Bundled data now runs to 2025

Refreshed from the World Bank Development Indicators. Every series gains
2025 except US CPI, which the World Bank has not yet published beyond
2024. The US GDP deflator does reach 2025.

**Results will change.** Two separate reasons:

- Any call that does not name a `to_year` defaults to the latest year
  available, which has moved from 2024 to 2025. For example
  `adjust_inflation(12, 1963, "Australia")` returned 212.02 and now
  returns 218.09. Pass an explicit `to_year` if you need the old answer.
- The World Bank revised history for several GDP deflator series. The
  largest is CHF, where 42 years move by more than 0.5%, with a median
  of 2.4% and a maximum of 13.8%. USD moves by about 1.4% across 60
  years, and JPY, NOK, NZD and INR move by smaller amounts. CPI series
  are essentially unrevised.

### Brazil now starts at 1990, not 1980

Rebasing to 2020 = 100 pushes Brazil’s hyperinflation years so far below
the base that four decimal places cannot represent them, and they were
being stored as exactly zero. A zero index divides, so
`adjust_inflation(100, 1985, 2020, currency = "BRL")` returned `Inf`
rather than refusing the request. Those years are now dropped, so the
ordinary coverage check rejects them with a message naming the real
range. 40 stored values were affected across `brl_cpi` and
`brl_gdp_def`.

### Fixes to data-raw/cpi_data.R

- The script rounded the rebased index to 2 decimal places, but the
  shipped data carries 4: 1078 of 1644 values had more precision than
  re-running the script would have produced. Anyone refreshing the data
  would have silently degraded it, and flattened Brazil’s early years to
  zero. Now rounds to 4.
- The end year was hardcoded to 2024 in two places. It now derives from
  the system date, so the script does not need editing at each World
  Bank release.

### Test fixes surfaced by the refresh

- Three “known value” tests hardcoded index constants (5.71, 66.53,
  69.9844) and so failed the moment the World Bank revised history. They
  now read the index from the bundled data, which tests the arithmetic
  without turning every refresh into a failure that says nothing about
  the code.

- Three vectorisation tests asserted `result[2] == result[1] * 2` on
  rounded output. With per-element rounding `round(2x, 2)` need not
  equal `2 * round(x, 2)`, so the assertion was unsound and happened to
  hold only for the old data. They now pass `round = NULL`; the `round`
  argument keeps its own separate tests.

### New functionality

- Added
  [`inflation_rate()`](https://charlescoverdale.github.io/inflateR/reference/inflation_rate.md)
  for calculating cumulative or annualised inflation rates between any
  two years
- Added
  [`list_currencies()`](https://charlescoverdale.github.io/inflateR/reference/list_currencies.md)
  to show all supported currencies and their data coverage
- Added `round` parameter to all four adjustment functions (`round = 2`
  default preserves backward compatibility; use `round = NULL` for full
  precision)
- All adjustment functions now accept vector `amount` inputs
- Refactored internal code: extracted shared helpers to eliminate 4x
  code duplication across functions
- Added comprehensive test suite (80+ tests covering all functions, all
  13 currencies, error handling, inverse properties, and vectorisation)
- Updated `data-raw/cpi_data.R` to cover all 13 currencies and both CPI
  and GDP deflator series in a single script

## inflateR 0.1.3

CRAN release: 2026-03-04

- Added 5 new currencies: NZD (New Zealand), INR (India), KRW (South
  Korea), BRL (Brazil), NOK (Norway)
- Bundled CPI and GDP deflator data for all new currencies (World Bank
  series)
- BRL CPI coverage begins 1980; all other new series cover 1960–2024

## inflateR 0.1.2

- Added
  [`adjust_real()`](https://charlescoverdale.github.io/inflateR/reference/adjust_real.md)
  for GDP deflator-based adjustment (World Bank NY.GDP.DEFL.ZS)
- Bundled GDP deflator data (1960–2024) for all 8 supported currencies
- [`adjust_real()`](https://charlescoverdale.github.io/inflateR/reference/adjust_real.md)
  accepts the same currency codes and country names as
  [`adjust_inflation()`](https://charlescoverdale.github.io/inflateR/reference/adjust_inflation.md)

## inflateR 0.1.0

- Initial release
- Supports inflation adjustment for GBP, AUD, USD, EUR, CAD, JPY, CNY,
  and CHF
- Bundled CPI data from 1960–2024 for all currencies (CNY from 1986)
- Currency codes and country names both accepted as input
  (case-insensitive)
- Data sourced from the World Bank Development Indicators (FP.CPI.TOTL),
  rescaled to 2020 = 100
