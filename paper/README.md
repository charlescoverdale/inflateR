# Paper and slides (withdrawn)

**This paper and its slides were withdrawn from the author's website on
5 December 2026.** Nothing in this folder is current. It is kept for the record:
please do not cite it or rely on it. The package's README and help pages describe
what the package does now.

Every page of the paper, the slides and the letter to the editor is stamped
"withdrawn" in the PDF files, and the web page `rj_submit/inflateR.html` says so at
the top. The stamp was put on afterwards, so a PDF built again from its source
has only the line in the abstract or under the title.

Known faults in `rj_submit/inflateR.Rmd` and `slides/slides.qmd`:

- They say the World Bank turns national price indices into one consistent panel.
  It republishes each country's own index, so methods differ between countries.
- They say that households face a fixed basket. Households switch to cheaper
  goods when prices change, which is why a fixed basket overstates inflation.
- They say that R had no purpose-built tool. `priceR::adjust_for_inflation()`
  already converted prices with World Bank data.
- They name the data sets `cpi_data` and `deflator_data`, which do not exist. The
  data are `uk_cpi`, `uk_gdp_def` and so on.
- They call 1970 to 2025 the full sample. The data start in 1960.
- They call the UK series the CPI. It was the World Bank's, which is the RPI up to
  1987 and the CPIH after that. The finding that median pay in 2025 was back where
  it was in 2008 rests on this. With the CPI it was still 2 per cent lower.
- Other figures for the pound rest on it too. GBP 1 of 1970 is GBP 13.75 in 2025,
  not GBP 16.40. The highest rate over ten years is 12.8 per cent a year, not 14.1.
  GBP 100 of 1990 is GBP 239.53 in 2024, not GBP 241.27.
- They compare the CPI with a GDP deflator that jumps by 10 per cent in 1995. With
  the Treasury's series an amount from 1970 comes out 28 per cent higher with the
  deflator than with the CPI, not 8 to 15 per cent, and after 1995 the two are up to
  7 per cent apart, not 4.
- They say that every series comes from the World Bank. The UK ones now
  come from the Office for National Statistics and the Treasury.
- The letter to the editor describes a case study of wages from 1980 to 2024. The
  paper has one from 1997 to 2025.
- The QR code on the last slide opens this withdrawn paper.

What is here:

- `rj_submit/` has the last version of the paper, and `slides/` the last slides.
  Their figures were drawn by `make_figures.R` with the price data of
  April 2026. Run with the package as it is now, the script draws other lines for the
  pound.
- `data/ashe_median_weekly.csv` holds the ONS pay figures. The address they came
  from is in `make_figures.R`.
- `rj/` is an earlier draft, from April 2026. It has a blank figure, wage figures
  that do not match the ONS, and a reference that cannot be traced (Blundell and
  others, 2023).
