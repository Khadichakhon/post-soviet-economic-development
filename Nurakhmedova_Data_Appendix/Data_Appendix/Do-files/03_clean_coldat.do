*============================================================
* 03_clean_coldat.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Harmonize colonial history and ISO3 identifiers
* Input: COLDAT_colonies.csv; WDI country crosswalk
* Output: coldat_clean.dta
*============================================================

*--------------------------------------------------
* Reset COLDAT
*--------------------------------------------------

clear


* Read the supplied historical data; all harmonization occurs in memory.
import delimited "$raw/COLDAT_colonies.csv", clear

count
isid country

* Convert colonial dates to numeric
foreach power in belgium britain france germany italy netherlands portugal spain {

    foreach type in start end {

        destring col`type'`power'_max, replace ignore("NA")
        destring col`type'`power'_mean, replace ignore("NA")
    }
}

* Confirm original COLDAT size
assert _N == 195

*--------------------------------------------------
* Create WDI country-ISO3 crosswalk
*--------------------------------------------------

preserve

    use "$clean/wdi_clean.dta", clear

    keep country iso3
    duplicates drop

    isid country

    tempfile wdi_codes
    save `wdi_codes'

restore

*--------------------------------------------------
* Test country-name matching
*--------------------------------------------------

merge 1:1 country using `wdi_codes'

tab _merge

list country if _merge == 1, clean noobs
list country if _merge == 2, clean noobs

keep if _merge != 2
drop _merge iso3
assert _N == 195

*--------------------------------------------------
* Harmonize COLDAT country names with WDI
*--------------------------------------------------

replace country = "Antigua and Barbuda"              if country == "Antigua & Barbuda"
replace country = "Bahamas, The"                     if country == "Bahamas"
replace country = "Bosnia and Herzegovina"           if country == "Bosnia & Herzegovina"
replace country = "Brunei Darussalam"                 if country == "Brunei"
replace country = "Cabo Verde"                        if country == "Cape Verde"
replace country = "Congo, Rep."                       if country == "Congo - Brazzaville"
replace country = "Congo, Dem. Rep."                  if country == "Congo - Kinshasa"
replace country = "Cote d'Ivoire"                     if country == "Côte d’Ivoire"
replace country = "Egypt, Arab Rep."                  if country == "Egypt"
replace country = "Gambia, The"                       if country == "Gambia"
replace country = "Iran, Islamic Rep."                if country == "Iran"
replace country = "Kyrgyz Republic"                   if country == "Kyrgyzstan"
replace country = "Lao PDR"                           if country == "Laos"
replace country = "Micronesia, Fed. Sts."             if country == "Micronesia (Federated States of)"
replace country = "Myanmar"                           if country == "Myanmar (Burma)"
replace country = "Korea, Dem. People's Rep."         if country == "North Korea"
replace country = "Russian Federation"                if country == "Russia"
replace country = "Slovak Republic"                   if country == "Slovakia"
replace country = "Somalia, Fed. Rep."                if country == "Somalia"
replace country = "Korea, Rep."                       if country == "South Korea"
replace country = "St. Kitts and Nevis"               if country == "St. Kitts & Nevis"
replace country = "St. Vincent and the Grenadines"    if country == "St. Vincent & Grenadines"
replace country = "Syrian Arab Republic"              if country == "Syria"
replace country = "Sao Tome and Principe"             if country == "São Tomé & Príncipe"
replace country = "Trinidad and Tobago"               if country == "Trinidad & Tobago"
replace country = "Turkiye"                           if country == "Turkey"
replace country = "Venezuela, RB"                     if country == "Venezuela"
replace country = "Viet Nam"                          if country == "Vietnam"
replace country = "Yemen, Rep."                       if country == "Yemen"

*--------------------------------------------------
* Recreate WDI country-ISO3 crosswalk
*--------------------------------------------------

preserve

    use "$clean/wdi_clean.dta", clear

    keep country iso3
    duplicates drop

    tempfile wdi_codes
    save `wdi_codes'

restore

*--------------------------------------------------
* Merge ISO3 codes into COLDAT
*--------------------------------------------------

merge 1:1 country using `wdi_codes'

tab _merge

list country if _merge == 1, clean noobs
list country iso3 if _merge == 3, clean noobs

*--------------------------------------------------
* Keep COLDAT countries and complete ISO3 codes
*--------------------------------------------------

keep if _merge != 2
drop _merge

assert _N == 195

* Assign ISO3 codes to unmatched countries
replace iso3 = "NRU" if country == "Nauru"
replace iso3 = "TWN" if country == "Taiwan"

* Resolve country names affected by character encoding
replace iso3 = "CIV" if missing(iso3) & strpos(country, "Ivoire") > 0
replace iso3 = "STP" if missing(iso3) & strpos(country, "Tom") > 0

* Validate country codes
assert !missing(iso3)
isid iso3

* Validate country codes
count if missing(iso3)
isid iso3

list country iso3 if inlist(country, "Nauru", "Taiwan"), clean noobs

*--------------------------------------------------
* Create numeric country identifier
*--------------------------------------------------

encode iso3, gen(country_id)

order country_id country iso3

isid country_id

list country_id country iso3 in 1/20, clean noobs

describe country_id

list country_id country iso3 in 1/20, clean noobs nolabel

*--------------------------------------------------
* Create European colonial-history indicator
*--------------------------------------------------

egen european_colony = rowmax( ///
    colbelgium colbritain colfrance colgermany ///
    colitaly colnetherlands colportugal colspain)

label variable european_colony ///
    "Colonized by any COLDAT European colonial power"

tab european_colony

* Validate
assert inlist(european_colony, 0, 1)

*--------------------------------------------------
* Create former-USSR indicator
*--------------------------------------------------

gen former_ussr = 0

foreach c in ARM AZE BLR EST GEO KAZ KGZ LVA LTU MDA RUS TJK TKM UKR UZB {
    replace former_ussr = 1 if iso3 == "`c'"
}

label variable former_ussr "Former constituent republic of the USSR"

* Validate
tab former_ussr
assert inlist(former_ussr, 0, 1)

list country iso3 if former_ussr == 1, clean noobs

*--------------------------------------------------
* Final COLDAT validation
*--------------------------------------------------

isid iso3

count if missing(country)
count if missing(iso3)

assert inlist(european_colony, 0, 1)
assert inlist(former_ussr, 0, 1)

assert european_colony == 1 if ///
    colbelgium == 1 | colbritain == 1 | colfrance == 1 | ///
    colgermany == 1 | colitaly == 1 | colnetherlands == 1 | ///
    colportugal == 1 | colspain == 1

count
describe country iso3 country_id european_colony former_ussr

save "$clean/coldat_clean.dta", replace
