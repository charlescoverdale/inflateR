#' UK CPI Data (1960-2025)
#'
#' Annual Consumer Prices Index (CPI) for the United Kingdom, from the Office
#' for National Statistics (ONS, series D7BT). Rescaled so that 2020 = 100.
#'
#' The official CPI starts in 1996. The ONS estimated the years before it: 1988 to
#' 1995 are in its main series, and 1960 to 1987 are averages of its modelled
#' monthly estimates (series JFDN), joined at 1988.
#'
#' This is the one CPI in the package that is not from the World Bank. What the
#' World Bank calls the UK's consumer price index is the Retail Prices Index
#' (RPI) up to 1987 and the CPI with owner occupiers' housing costs (CPIH) after
#' that.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source Office for National Statistics,
#'   \url{https://www.ons.gov.uk/economy/inflationandpriceindices/timeseries/d7bt/mm23} and
#'   \url{https://www.ons.gov.uk/economy/inflationandpriceindices/datasets/consumerpriceinflationhistoricaldatauk1950to1988}
"uk_cpi"

#' Australian CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for Australia, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' Australia used pounds until February 1966. Multiply amounts in pounds by 2
#' first.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"aud_cpi"

#' US CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for the United States, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' The World Bank has not published 2025: the Bureau of Labor Statistics
#' collected no October 2025 prices during the lapse in appropriations.
#' 2025 is therefore chained from the BLS CPI-U (all items, US city
#' average) 2025 annual average, which BLS computed from the eleven months
#' collected. The World Bank's US series is the CPI-U annual average, so
#' the two are the same measure.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL};
#'   2025 from U.S. Bureau of Labor Statistics, series CUUR0000SA0
#'   \url{https://www.bls.gov/cpi/}
"usd_cpi"

#' Euro Area CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for Germany, used as a proxy for the Euro (EUR).
#' Sourced from the World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' Note: For the Euro area WDI has annual growth rates but no index. Germany is
#' used as a proxy as it is the largest Eurozone economy and was the monetary
#' anchor (Deutsche Mark) prior to the Euro's introduction in 1999.
#'
#' The years before 1999 are in euros too, at 1 euro = 1.95583 marks. Divide
#' amounts in marks by that first.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"eur_cpi"

#' Canadian CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for Canada, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"cad_cpi"

#' Japanese CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for Japan, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"jpy_cpi"

#' Chinese CPI Data (1986-2025)
#'
#' Annual Consumer Price Index for China, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100. Data availability begins in 1986.
#'
#' @format A data frame with 40 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"cny_cpi"

#' Swiss CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for Switzerland, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"chf_cpi"

# GDP Deflator datasets -------------------------------------------------------

#' UK GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for the United Kingdom by calendar year, from HM Treasury
#' (published with the Budget of 28 October 2026). Rescaled so that 2020 = 100.
#' The Treasury's file also has the deflators by financial year.
#'
#' It is not from the World Bank, whose UK series joins two sets of accounts and
#' rises by 10 percent in 1995. The Treasury has 2.6 percent for that year.
#'
#' Use for adjusting macroeconomic aggregates (GDP, government spending, investment).
#' For consumer values, use \code{uk_cpi} instead.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source HM Treasury, \url{https://www.gov.uk/government/collections/gdp-deflators-at-market-prices-and-money-gdp}
"uk_gdp_def"

#' Australian GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for Australia, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' Australia used pounds until February 1966. Multiply amounts in pounds by 2
#' first.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Financial year (integer). 2009 is July 2008 to June 2009. The
#'     CPI is by calendar year.}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"aud_gdp_def"

#' US GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for the United States, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"usd_gdp_def"

#' Euro Area GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for Germany, used as a proxy for the Euro (EUR).
#' Sourced from the World Bank Development Indicators (indicator: NY.GDP.DEFL.ZS).
#' Rescaled so that 2020 = 100.
#'
#' The years before 1999 are in euros too, at 1 euro = 1.95583 marks. Divide
#' amounts in marks by that first.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"eur_gdp_def"

#' Canadian GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for Canada, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"cad_gdp_def"

#' Japanese GDP Deflator Data (1970-2025)
#'
#' Annual GDP deflator for Japan, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' The World Bank's series starts in 1960, but joins two sets of accounts at 1970
#' and rises by 17 percent that year. The OECD has 7 percent. So the years
#' before 1970 are left out.
#'
#' @format A data frame with 56 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"jpy_gdp_def"

#' Chinese GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for China, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"cny_gdp_def"

#' Swiss GDP Deflator Data (1995-2025)
#'
#' Annual GDP deflator for Switzerland, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' The World Bank's series starts in 1960, but differs from the OECD's by up to
#' 10 points a year before 1995. For 1975 one has a fall of 3 percent and the
#' other a rise of 7. So the earlier years are left out.
#'
#' @format A data frame with 31 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"chf_gdp_def"

# New Zealand -----------------------------------------------------------------

#' New Zealand CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for New Zealand, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' New Zealand used pounds until July 1967. Multiply amounts in pounds by 2
#' first.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"nzd_cpi"

#' New Zealand GDP Deflator Data (1970-2025)
#'
#' Annual GDP deflator for New Zealand, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' The World Bank's series starts in 1960, but rises by 13 percent in 1970, where
#' the OECD has 8 percent. So the years before 1970 are left out. The two also
#' differ in 1986 (17 and 25 percent).
#'
#' The World Bank describes these accounts as being by calendar year. They are not:
#' its GDP for each year since 1990 is that of the four quarters from April in New
#' Zealand's quarterly accounts.
#'
#' @format A data frame with 56 rows and 2 columns:
#' \describe{
#'   \item{year}{Financial year (integer). 2009 is April 2009 to March 2010. The
#'     CPI is by calendar year.}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"nzd_gdp_def"

# India -----------------------------------------------------------------------

#' Indian CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for India, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' India changed its main index. This follows the index for industrial workers up
#' to 2011, and another index after that.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"inr_cpi"

#' Indian GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for India, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Financial year (integer). 2009 is April 2009 to March 2010. The
#'     CPI is by calendar year.}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"inr_gdp_def"

# South Korea -----------------------------------------------------------------

#' South Korean CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for South Korea, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' South Korea used the hwan until June 1962. Divide amounts in hwan by 10 first.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"krw_cpi"

#' South Korean GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for South Korea, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' South Korea used the hwan until June 1962. Divide amounts in hwan by 10 first.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"krw_gdp_def"

# Brazil ----------------------------------------------------------------------

#' Brazilian CPI Data (1980-2025)
#'
#' Annual Consumer Price Index for Brazil, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100. The World Bank series begins in 1980.
#'
#' The index is in terms of the real (July 1994) throughout. Amounts from
#' before then were in earlier currencies, so convert them to reais first: for
#' example, 1 real is 2,750,000 of the cruzeiros used from 1990 to 1993. Early
#' values in reais are tiny, so use `round = NULL` when converting back to them.
#'
#' @format A data frame with 46 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"brl_cpi"

#' Brazilian GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for Brazil, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' The index is in terms of the real (July 1994) throughout. Amounts from
#' before then were in earlier currencies, so convert them to reais first: for
#' example, 1 real is 2,750,000 of the cruzeiros used from 1990 to 1993. Early
#' values in reais are tiny, so use `round = NULL` when converting back to them.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"brl_gdp_def"

# Norway ----------------------------------------------------------------------

#' Norwegian CPI Data (1960-2025)
#'
#' Annual Consumer Price Index for Norway, sourced from the
#' World Bank Development Indicators (indicator: FP.CPI.TOTL).
#' Rescaled so that 2020 = 100.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{CPI index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/FP.CPI.TOTL}
"nok_cpi"

#' Norwegian GDP Deflator Data (1960-2025)
#'
#' Annual GDP deflator for Norway, sourced from the World Bank
#' Development Indicators (indicator: NY.GDP.DEFL.ZS). Rescaled so that 2020 = 100.
#'
#' @format A data frame with 66 rows and 2 columns:
#' \describe{
#'   \item{year}{Calendar year (integer)}
#'   \item{index}{GDP deflator index value (numeric, base 2020 = 100)}
#' }
#' @source World Bank Open Data \url{https://data.worldbank.org/indicator/NY.GDP.DEFL.ZS}
"nok_gdp_def"
