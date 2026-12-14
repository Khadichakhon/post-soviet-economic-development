*============================================================
* 06_regression_sample.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Construct the common estimation sample
* Input: master_panel.dta; UNCTAD classification CSV
* Output: master_panel_unctad.dta; regression_sample.dta
*============================================================

* Reconstruct historical exposure and common estimation sample.
use "$clean/master_panel.dta", clear

* Check the merged panel size against the original study.
assert _N == 14502

* Log positive GDP per capita and population for the models.
gen ln_gdppc_real = ln(gdppc_real) if gdppc_real > 0
gen ln_population = ln(population) if population > 0

* Construct historical exposure; Russia is excluded from the analytical sample.
gen soviet_exposure = former_ussr
replace soviet_exposure = 0 if iso3 == "RUS"

* Exclude the eight colonial powers and Russia.
gen colonizer_country = inlist(iso3,"BEL","GBR","FRA","DEU","ITA","NLD","PRT","ESP","RUS")
gen byte sample_no_colonizers = colonizer_country == 0

* Require core variables and historical instruments in the candidate period.
gen byte research_sample = sample_no_colonizers == 1 & inrange(year,1996,2024) & !missing(ln_gdppc_real,sec_enroll_gross,ge_est,ln_population,pop_growth,resource_rents,colbelgium,colbritain,colfrance,colgermany,colitaly,colnetherlands,colportugal,colspain)

* Temporarily import the country classification and retain the master panel.
preserve
import delimited "$raw/unctad_country_classification_iso3.csv", clear varnames(1)
isid iso3
tempfile unctad
save `unctad'
restore

* Attach country-level classifications without dropping unmatched master rows.
merge m:1 iso3 using `unctad', keep(master match) nogen

* Retain developing economies or former Soviet republics.
gen byte final_sample = research_sample == 1 & (soviet_exposure == 1 | unctad_developing == 1)

* Keep original trade values and create a separate checked measure.
gen double trade_gdp_checked = trade_gdp

* Treat the specified zero-trade observations for Venezuela as missing.
replace trade_gdp_checked = . if iso3 == "VEN" & inrange(year,1991,2011) & trade_gdp == 0

* Use complete cases for all controls and exposure to keep models comparable.
gen byte regression_sample = final_sample == 1 & !missing(ln_gdppc_real,ge_est,sec_enroll_gross,ln_population,pop_growth,resource_rents,trade_gdp_checked,urban_pct,soviet_exposure)

* Save the full panel with sample flags before restricting observations.
save "$clean/master_panel_unctad.dta", replace

* Keep the common estimation sample and validate its size and composition.
keep if regression_sample == 1
assert _N == 1780
egen byte tag = tag(country_id)
count if tag
assert r(N) == 129
count if tag & soviet_exposure == 1
assert r(N) == 14
drop tag
assert inrange(year,1996,2021)

* Declare the unbalanced country-year panel.
xtset country_id year
save "$clean/regression_sample.dta", replace
