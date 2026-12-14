*============================================================
* 02_clean_wgi.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Import and combine six governance dimensions
* Input: WGI 2025 workbook
* Output: wgi_clean.dta
*============================================================

*==================================================
* 02_clean_wgi.do
* Clean Worldwide Governance Indicators (WGI)
*==================================================

clear

* Project folders

*--------------------------------------------------
* Inspect Rule of Law sheet
*--------------------------------------------------


* Inspect source sheet structure before harmonizing governance indicators.
import excel "$raw/wgidataset_with_sourcedata-2025 (1).xlsx", ///
    sheet("rl") firstrow clear case(lower)

describe
ds
count

*--------------------------------------------------
* Verify exact WGI variable names and coverage
*--------------------------------------------------

describe, fullnames

summarize year
tab governancedimension

*--------------------------------------------------
* Keep variables needed from Rule of Law
*--------------------------------------------------

keep economyname economycode year governancedimension ///
     numberofsources governanceestimateapprox2 ///
     standarderrorestimate governancescore0100 ///
     standarderrorgovscore

* Verify country-year uniqueness
isid economycode year

* Check missingness in the main WGI measures
misstable summarize governanceestimateapprox2 ///
    standarderrorestimate governancescore0100 ///
    standarderrorgovscore
	
*--------------------------------------------------
* Check structure of all six WGI dimensions
*--------------------------------------------------

foreach dim in va pv ge rq rl cc {

    clear

    import excel "$raw/wgidataset_with_sourcedata-2025 (1).xlsx", ///
        sheet("`dim'") firstrow clear case(lower)

    display "------------------------------"
    display "WGI dimension: `dim'"
    display "------------------------------"

    count
    summarize year
    tab governancedimension

    * Verify one observation per economy-year
    isid economycode year
}

*--------------------------------------------------
* Clean and combine all six WGI dimensions
*--------------------------------------------------

* First dimension: Voice and Accountability
import excel "$raw/wgidataset_with_sourcedata-2025 (1).xlsx", ///
    sheet("va") firstrow clear case(lower)

keep economyname economycode year governancedimension ///
     numberofsources governanceestimateapprox2 ///
     standarderrorestimate governancescore0100 ///
     standarderrorgovscore

isid economycode year

tempfile wgi_all
save `wgi_all', replace

* Add remaining five dimensions
foreach dim in pv ge rq rl cc {

    import excel "$raw/wgidataset_with_sourcedata-2025 (1).xlsx", ///
        sheet("`dim'") firstrow clear case(lower)

    keep economyname economycode year governancedimension ///
         numberofsources governanceestimateapprox2 ///
         standarderrorestimate governancescore0100 ///
         standarderrorgovscore

    assert governancedimension == "`dim'"
    isid economycode year

    append using `wgi_all'
    save `wgi_all', replace
}

*--------------------------------------------------
* Verify combined WGI data
*--------------------------------------------------

count

tab governancedimension

isid economycode year governancedimension

summarize year

*--------------------------------------------------
* Prepare WGI measures for reshape
*--------------------------------------------------

rename governanceestimateapprox2 estimate
rename standarderrorestimate se_est
rename governancescore0100 score
rename standarderrorgovscore se_score

* Verify uniqueness again
isid economycode year governancedimension

* Reshape governance dimensions into columns
reshape wide estimate se_est score se_score numberofsources, ///
    i(economyname economycode year) ///
    j(governancedimension) string
	
*--------------------------------------------------
* Check reshaped WGI dataset
*--------------------------------------------------

count

isid economycode year

summarize year

misstable summarize estimatecc estimatege estimatepv ///
    estimaterl estimaterq estimateva
	
*--------------------------------------------------
* Rename WGI variables
*--------------------------------------------------

foreach dim in cc ge pv rl rq va {

    rename estimate`dim' `dim'_est
    rename se_est`dim' `dim'_se

    rename score`dim' `dim'_score
    rename se_score`dim' `dim'_score_se

    rename numberofsources`dim' `dim'_sources
}

rename economycode iso3
rename economyname country

* Harmonize Andorra ISO3 code with WDI
replace iso3 = "AND" if iso3 == "ADO"

* Final key check
isid iso3 year

describe

*--------------------------------------------------
* Final WGI checks and save
*--------------------------------------------------

* Confirm unique economy-year key
isid iso3 year

* Confirm year coverage
assert inrange(year, 1996, 2024)

* Check for missing merge keys
count if missing(iso3)
count if missing(year)

* Check missingness in main institutional estimates
misstable summarize cc_est ge_est pv_est rl_est rq_est va_est

* Save clean WGI dataset
save "$clean/wgi_clean.dta", replace
