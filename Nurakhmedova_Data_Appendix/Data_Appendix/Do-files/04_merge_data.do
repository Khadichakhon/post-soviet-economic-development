*============================================================
* 04_merge_data.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Merge economic, governance and historical data
* Input: wdi_clean.dta; wgi_clean.dta; coldat_clean.dta
* Output: master_panel.dta
*============================================================

*--------------------------------------------------
* 04. Merge cleaned datasets
*--------------------------------------------------

clear

* Load WDI
use "$clean/wdi_clean.dta", clear

isid iso3 year

* Merge WGI

* Join time-varying indicators using the unique country-year key.
merge 1:1 iso3 year using "$clean/wgi_clean.dta"

tab _merge

*--------------------------------------------------
* Inspect WGI observations not matched to WDI
*--------------------------------------------------

tab iso3 if _merge == 2

summarize year if _merge == 2

list country iso3 year if _merge == 2, clean noobs

*--------------------------------------------------
* Merge COLDAT
*--------------------------------------------------

drop _merge

merge m:1 iso3 using "$clean/coldat_clean.dta"

tab _merge

*--------------------------------------------------
* Inspect countries not covered by COLDAT
*--------------------------------------------------

preserve

keep if _merge == 1
keep iso3 country
duplicates drop

count
list iso3 country, clean noobs

restore

*--------------------------------------------------
* Create common numeric country ID
*--------------------------------------------------

drop country_id

encode iso3, gen(country_id)

order country_id country iso3 year

isid iso3 year
isid country_id year

xtset country_id year

*--------------------------------------------------
* Validate merged dataset
*--------------------------------------------------

count

summarize year

tab european_colony, missing
tab former_ussr, missing

count if former_ussr == 1

describe gdppc_ppp ///
         cc_est ge_est pv_est rl_est rq_est va_est ///
         european_colony former_ussr
		 
*--------------------------------------------------
* Save merged master dataset
*--------------------------------------------------

drop _merge

isid iso3 year
isid country_id year

save "$clean/master_panel.dta", replace

*--------------------------------------------------
* 06. Post-cleaning
*--------------------------------------------------

clear
use "$clean/master_panel.dta", clear

*--------------------------------------------------
* Check missingness
*--------------------------------------------------

misstable summarize

*--------------------------------------------------
* Add variable labels
*--------------------------------------------------

label variable country       "Country"
label variable iso3          "ISO3 country code"
label variable country_id    "Numeric country identifier"
label variable year          "Year"

* Economic development
label variable gdppc_ppp     "GDP per capita, PPP (constant international $)"
label variable gdppc_real    "GDP per capita (constant US$)"
label variable gdppc_growth  "GDP per capita growth (annual %)"
label variable gdp_growth    "GDP growth (annual %)"

* Human capital / education
label variable prim_enroll_gross "Primary school enrollment, gross (%)"
label variable sec_enroll_gross  "Secondary school enrollment, gross (%)"
label variable tert_enroll_gross "Tertiary school enrollment, gross (%)"
label variable prim_enroll_net   "Primary school enrollment, net (%)"
label variable sec_enroll_net    "Secondary school enrollment, net (%)"
label variable educ_spend_gdp    "Government education expenditure (% of GDP)"
label variable adult_literacy    "Adult literacy rate (%)"

* Institutions
label variable cc_est "Control of Corruption"
label variable ge_est "Government Effectiveness"
label variable pv_est "Political Stability"
label variable rl_est "Rule of Law"
label variable rq_est "Regulatory Quality"
label variable va_est "Voice and Accountability"

* Historical variables
label variable european_colony "Colonized by any COLDAT European colonial power"
label variable former_ussr     "Former constituent republic of the USSR"

describe country iso3 country_id year ///
    gdppc_ppp ///
    prim_enroll_gross sec_enroll_gross tert_enroll_gross ///
    cc_est ge_est pv_est rl_est rq_est va_est ///
    european_colony former_ussr
	
*--------------------------------------------------
* Final integrity checks
*--------------------------------------------------

isid iso3 year
isid country_id year

assert !missing(iso3)
assert !missing(country_id)
assert !missing(year)

assert inlist(european_colony, 0, 1) if !missing(european_colony)
assert inlist(former_ussr, 0, 1) if !missing(former_ussr)

count

*--------------------------------------------------
* Save final cleaned master dataset
*--------------------------------------------------

save "$clean/master_panel.dta", replace
