*============================================================
* 01_clean_wdi.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Select WDI countries and indicators; reshape to country-year panel
* Input: WDIEXCEL.xlsx
* Output: wdi_clean.dta and three intermediate datasets
*============================================================

clear


* Read the original WDI workbook without modifying it.
import excel "$raw/WDIEXCEL.xlsx", ///
    sheet("Data") firstrow clear case(lower)

describe
ds
* Rename Excel year columns to yr1960-yr2025
local year = 1960

foreach var of varlist e-br {
    rename `var' yr`year'
    local year = `year' + 1
}

describe yr1960-yr2025
*--------------------------------------------------
* Check research indicator codes
*--------------------------------------------------

count if indicatorcode == "NY.GDP.PCAP.PP.KD"
count if indicatorcode == "NY.GDP.PCAP.KD"

count if indicatorcode == "SE.PRM.ENRR"
count if indicatorcode == "SE.SEC.ENRR"
count if indicatorcode == "SE.TER.ENRR"

count if indicatorcode == "SP.POP.TOTL"
count if indicatorcode == "SP.POP.GROW"

count if indicatorcode == "NE.GDI.FTOT.ZS"
count if indicatorcode == "NE.TRD.GNFS.ZS"

count if indicatorcode == "FP.CPI.TOTL.ZG"

count if indicatorcode == "NY.GDP.TOTL.RT.ZS"

*--------------------------------------------------
* Check additional candidate indicators
*--------------------------------------------------

* GDP / development
count if indicatorcode == "NY.GDP.PCAP.CD"
count if indicatorcode == "NY.GDP.PCAP.KD.ZG"
count if indicatorcode == "NY.GDP.MKTP.KD.ZG"
count if indicatorcode == "SL.GDP.PCAP.EM.KD"

* Education / human capital
count if indicatorcode == "SE.SEC.NENR"
count if indicatorcode == "SE.PRM.NENR"
count if indicatorcode == "SE.XPD.TOTL.GD.ZS"
count if indicatorcode == "SE.ADT.LITR.ZS"
count if indicatorcode == "HD.HCI.OVRL"

* Demographics
count if indicatorcode == "SP.URB.TOTL.IN.ZS"
count if indicatorcode == "SP.POP.0014.TO.ZS"
count if indicatorcode == "SP.POP.65UP.TO.ZS"
count if indicatorcode == "SP.POP.DPND"

* Labor market
count if indicatorcode == "SL.TLF.CACT.ZS"
count if indicatorcode == "SL.EMP.TOTL.SP.ZS"
count if indicatorcode == "SL.UEM.TOTL.ZS"
count if indicatorcode == "SL.TLF.CACT.FE.ZS"

* Investment / savings
count if indicatorcode == "NE.GDI.TOTL.ZS"
count if indicatorcode == "NY.GNS.ICTR.ZS"
count if indicatorcode == "NY.GDS.TOTL.ZS"

* Trade / FDI
count if indicatorcode == "NE.EXP.GNFS.ZS"
count if indicatorcode == "NE.IMP.GNFS.ZS"
count if indicatorcode == "BX.KLT.DINV.WD.GD.ZS"

* Government / finance
count if indicatorcode == "NE.CON.GOVT.ZS"
count if indicatorcode == "GC.DOD.TOTL.GD.ZS"
count if indicatorcode == "FS.AST.PRVT.GD.ZS"
count if indicatorcode == "FM.LBL.BMNY.GD.ZS"

* Economic structure
count if indicatorcode == "NV.AGR.TOTL.ZS"
count if indicatorcode == "NV.IND.TOTL.ZS"
count if indicatorcode == "NV.IND.MANF.ZS"
count if indicatorcode == "NV.SRV.TOTL.ZS"

* Technology / infrastructure
count if indicatorcode == "IT.NET.USER.ZS"
count if indicatorcode == "IT.CEL.SETS.P2"
count if indicatorcode == "EG.ELC.ACCS.ZS"

* Health
count if indicatorcode == "SP.DYN.LE00.IN"
count if indicatorcode == "SH.DYN.MORT"
count if indicatorcode == "SH.XPD.CHEX.GD.ZS"

* Inequality
count if indicatorcode == "SI.POV.GINI"

* Natural resources
count if indicatorcode == "NY.GDP.PETR.RT.ZS"
count if indicatorcode == "NY.GDP.NGAS.RT.ZS"

*--------------------------------------------------
* Keep candidate WDI indicators
*--------------------------------------------------

gen keep_indicator = 0

* GDP / development
replace keep_indicator = 1 if indicatorcode == "NY.GDP.PCAP.PP.KD"
replace keep_indicator = 1 if indicatorcode == "NY.GDP.PCAP.KD"
replace keep_indicator = 1 if indicatorcode == "NY.GDP.PCAP.CD"
replace keep_indicator = 1 if indicatorcode == "NY.GDP.PCAP.KD.ZG"
replace keep_indicator = 1 if indicatorcode == "NY.GDP.MKTP.KD.ZG"
replace keep_indicator = 1 if indicatorcode == "SL.GDP.PCAP.EM.KD"

* Population / demographics
replace keep_indicator = 1 if indicatorcode == "SP.POP.TOTL"
replace keep_indicator = 1 if indicatorcode == "SP.POP.GROW"
replace keep_indicator = 1 if indicatorcode == "SP.URB.TOTL.IN.ZS"
replace keep_indicator = 1 if indicatorcode == "SP.POP.0014.TO.ZS"
replace keep_indicator = 1 if indicatorcode == "SP.POP.65UP.TO.ZS"
replace keep_indicator = 1 if indicatorcode == "SP.POP.DPND"

* Education / human capital
replace keep_indicator = 1 if indicatorcode == "SE.PRM.ENRR"
replace keep_indicator = 1 if indicatorcode == "SE.SEC.ENRR"
replace keep_indicator = 1 if indicatorcode == "SE.TER.ENRR"
replace keep_indicator = 1 if indicatorcode == "SE.PRM.NENR"
replace keep_indicator = 1 if indicatorcode == "SE.SEC.NENR"
replace keep_indicator = 1 if indicatorcode == "SE.XPD.TOTL.GD.ZS"
replace keep_indicator = 1 if indicatorcode == "SE.ADT.LITR.ZS"

* Labor
replace keep_indicator = 1 if indicatorcode == "SL.TLF.CACT.ZS"
replace keep_indicator = 1 if indicatorcode == "SL.EMP.TOTL.SP.ZS"
replace keep_indicator = 1 if indicatorcode == "SL.UEM.TOTL.ZS"
replace keep_indicator = 1 if indicatorcode == "SL.TLF.CACT.FE.ZS"

* Investment / savings
replace keep_indicator = 1 if indicatorcode == "NE.GDI.FTOT.ZS"
replace keep_indicator = 1 if indicatorcode == "NE.GDI.TOTL.ZS"
replace keep_indicator = 1 if indicatorcode == "NY.GNS.ICTR.ZS"
replace keep_indicator = 1 if indicatorcode == "NY.GDS.TOTL.ZS"

* Trade / FDI
replace keep_indicator = 1 if indicatorcode == "NE.TRD.GNFS.ZS"
replace keep_indicator = 1 if indicatorcode == "NE.EXP.GNFS.ZS"
replace keep_indicator = 1 if indicatorcode == "NE.IMP.GNFS.ZS"
replace keep_indicator = 1 if indicatorcode == "BX.KLT.DINV.WD.GD.ZS"

* Macroeconomy / government / finance
replace keep_indicator = 1 if indicatorcode == "FP.CPI.TOTL.ZG"
replace keep_indicator = 1 if indicatorcode == "NE.CON.GOVT.ZS"
replace keep_indicator = 1 if indicatorcode == "GC.DOD.TOTL.GD.ZS"
replace keep_indicator = 1 if indicatorcode == "FS.AST.PRVT.GD.ZS"
replace keep_indicator = 1 if indicatorcode == "FM.LBL.BMNY.GD.ZS"

* Economic structure
replace keep_indicator = 1 if indicatorcode == "NV.AGR.TOTL.ZS"
replace keep_indicator = 1 if indicatorcode == "NV.IND.TOTL.ZS"
replace keep_indicator = 1 if indicatorcode == "NV.IND.MANF.ZS"
replace keep_indicator = 1 if indicatorcode == "NV.SRV.TOTL.ZS"

* Technology / infrastructure
replace keep_indicator = 1 if indicatorcode == "IT.NET.USER.ZS"
replace keep_indicator = 1 if indicatorcode == "IT.CEL.SETS.P2"
replace keep_indicator = 1 if indicatorcode == "EG.ELC.ACCS.ZS"

* Health
replace keep_indicator = 1 if indicatorcode == "SP.DYN.LE00.IN"
replace keep_indicator = 1 if indicatorcode == "SH.DYN.MORT"
replace keep_indicator = 1 if indicatorcode == "SH.XPD.CHEX.GD.ZS"

* Inequality
replace keep_indicator = 1 if indicatorcode == "SI.POV.GINI"

* Natural resources
replace keep_indicator = 1 if indicatorcode == "NY.GDP.TOTL.RT.ZS"
replace keep_indicator = 1 if indicatorcode == "NY.GDP.PETR.RT.ZS"
replace keep_indicator = 1 if indicatorcode == "NY.GDP.NGAS.RT.ZS"

* Check selection
tab keep_indicator
count if keep_indicator == 1

* Keep only selected research indicators
keep if keep_indicator == 1
drop keep_indicator

* Verify
count
*--------------------------------------------------
* Create list of actual countries from WDI metadata
*--------------------------------------------------

preserve

import excel "$raw/WDIEXCEL.xlsx", ///
    sheet("Country") firstrow clear case(lower)

describe
ds
restore

*--------------------------------------------------
* Create helper file identifying actual countries
*--------------------------------------------------

preserve

import excel "$raw/WDIEXCEL.xlsx", ///
    sheet("Country") firstrow clear case(lower)

* Keep only metadata needed to identify countries
keep countrycode region

* Remove World Bank aggregates
drop if missing(region)

* Verify one row per country code
isid countrycode

* Save helper dataset
save "$inter/wdi_country_codes.dta", replace

restore

*--------------------------------------------------
* Keep actual countries only
*--------------------------------------------------

merge m:1 countrycode using "$inter/wdi_country_codes.dta"

tab _merge

*--------------------------------------------------
* Extract selected countries into a new dataset
*--------------------------------------------------

keep if _merge == 3

* We no longer need the merge marker or region helper variable
drop _merge region

* Verify the resulting dataset
count
isid countrycode indicatorcode

* Save as a NEW intermediate dataset
save "$inter/wdi_selected_countries.dta", replace

*--------------------------------------------------
* Reshape years from wide to long
*--------------------------------------------------

reshape long yr, ///
    i(countryname countrycode indicatorname indicatorcode) ///
    j(year)

* Rename the value variable
rename yr value

* Check the result
describe
count

* Verify uniqueness
isid countrycode indicatorcode year

*--------------------------------------------------
* Check official WDI indicator names
*--------------------------------------------------

preserve

import excel "$raw/WDIEXCEL.xlsx", ///
    sheet("Series") firstrow clear case(lower)

describe
ds

restore

*--------------------------------------------------
* Create list of our 50 selected indicator codes
*--------------------------------------------------

preserve

keep indicatorcode
duplicates drop
rename indicatorcode seriescode

count
isid seriescode

save "$inter/selected_indicator_codes.dta", replace

restore

*--------------------------------------------------
* Match our 50 codes to official WDI metadata
*--------------------------------------------------

preserve

import excel "$raw/WDIEXCEL.xlsx", ///
    sheet("Series") firstrow clear case(lower)

* Keep the metadata we actually need
keep seriescode indicatorname unitofmeasure longdefinition

* Keep only our selected indicators
merge 1:1 seriescode using "$inter/selected_indicator_codes.dta"

tab _merge

* Keep only matched indicators
keep if _merge == 3
drop _merge

* Verify that all 50 matched
count
isid seriescode

* Display exact official names and units
sort seriescode
list seriescode indicatorname unitofmeasure, noobs clean

restore

*--------------------------------------------------
* Assign short names to WDI indicators
*--------------------------------------------------

gen varname = ""

* GDP and economic performance
replace varname = "gdppc_ppp"       if indicatorcode == "NY.GDP.PCAP.PP.KD"
replace varname = "gdppc_real"      if indicatorcode == "NY.GDP.PCAP.KD"
replace varname = "gdppc_current"   if indicatorcode == "NY.GDP.PCAP.CD"
replace varname = "gdppc_growth"    if indicatorcode == "NY.GDP.PCAP.KD.ZG"
replace varname = "gdp_growth"      if indicatorcode == "NY.GDP.MKTP.KD.ZG"
replace varname = "gdp_per_worker"  if indicatorcode == "SL.GDP.PCAP.EM.KD"

* Population and demographics
replace varname = "population"      if indicatorcode == "SP.POP.TOTL"
replace varname = "pop_growth"      if indicatorcode == "SP.POP.GROW"
replace varname = "urban_pct"       if indicatorcode == "SP.URB.TOTL.IN.ZS"
replace varname = "age014_pct"      if indicatorcode == "SP.POP.0014.TO.ZS"
replace varname = "age65_pct"       if indicatorcode == "SP.POP.65UP.TO.ZS"
replace varname = "dependency"      if indicatorcode == "SP.POP.DPND"

* Education / human capital
replace varname = "prim_enroll_gross" if indicatorcode == "SE.PRM.ENRR"
replace varname = "sec_enroll_gross"  if indicatorcode == "SE.SEC.ENRR"
replace varname = "tert_enroll_gross" if indicatorcode == "SE.TER.ENRR"
replace varname = "prim_enroll_net"   if indicatorcode == "SE.PRM.NENR"
replace varname = "sec_enroll_net"    if indicatorcode == "SE.SEC.NENR"
replace varname = "educ_spend_gdp"    if indicatorcode == "SE.XPD.TOTL.GD.ZS"
replace varname = "adult_literacy"    if indicatorcode == "SE.ADT.LITR.ZS"

* Labor market
replace varname = "lfp_total"       if indicatorcode == "SL.TLF.CACT.ZS"
replace varname = "employment"      if indicatorcode == "SL.EMP.TOTL.SP.ZS"
replace varname = "unemployment"    if indicatorcode == "SL.UEM.TOTL.ZS"
replace varname = "lfp_female"      if indicatorcode == "SL.TLF.CACT.FE.ZS"

* Investment and savings
replace varname = "fixed_capital"   if indicatorcode == "NE.GDI.FTOT.ZS"
replace varname = "capital_form"    if indicatorcode == "NE.GDI.TOTL.ZS"
replace varname = "gross_savings"   if indicatorcode == "NY.GNS.ICTR.ZS"
replace varname = "dom_savings"     if indicatorcode == "NY.GDS.TOTL.ZS"

* Trade and FDI
replace varname = "trade_gdp"       if indicatorcode == "NE.TRD.GNFS.ZS"
replace varname = "exports_gdp"     if indicatorcode == "NE.EXP.GNFS.ZS"
replace varname = "imports_gdp"     if indicatorcode == "NE.IMP.GNFS.ZS"
replace varname = "fdi_gdp"         if indicatorcode == "BX.KLT.DINV.WD.GD.ZS"

* Inflation, government, and finance
replace varname = "inflation"       if indicatorcode == "FP.CPI.TOTL.ZG"
replace varname = "govcons_gdp"     if indicatorcode == "NE.CON.GOVT.ZS"
replace varname = "govdebt_gdp"     if indicatorcode == "GC.DOD.TOTL.GD.ZS"
replace varname = "credit_private"  if indicatorcode == "FS.AST.PRVT.GD.ZS"
replace varname = "broadmoney_gdp"  if indicatorcode == "FM.LBL.BMNY.GD.ZS"

* Economic structure
replace varname = "agriculture_gdp" if indicatorcode == "NV.AGR.TOTL.ZS"
replace varname = "industry_gdp"    if indicatorcode == "NV.IND.TOTL.ZS"
replace varname = "manufact_gdp"    if indicatorcode == "NV.IND.MANF.ZS"
replace varname = "services_gdp"    if indicatorcode == "NV.SRV.TOTL.ZS"

* Technology and infrastructure
replace varname = "internet_pct"    if indicatorcode == "IT.NET.USER.ZS"
replace varname = "mobile_per100"   if indicatorcode == "IT.CEL.SETS.P2"
replace varname = "electricity_pct" if indicatorcode == "EG.ELC.ACCS.ZS"

* Health and inequality
replace varname = "life_expectancy" if indicatorcode == "SP.DYN.LE00.IN"
replace varname = "under5_mortality" if indicatorcode == "SH.DYN.MORT"
replace varname = "health_spend_gdp" if indicatorcode == "SH.XPD.CHEX.GD.ZS"
replace varname = "gini"            if indicatorcode == "SI.POV.GINI"

* Natural resources
replace varname = "resource_rents"  if indicatorcode == "NY.GDP.TOTL.RT.ZS"
replace varname = "oil_rents"       if indicatorcode == "NY.GDP.PETR.RT.ZS"
replace varname = "gas_rents"       if indicatorcode == "NY.GDP.NGAS.RT.ZS"

* Every observation should now have a variable name
count if varname == ""

* There should be exactly 50 unique mappings
preserve
keep indicatorcode varname
duplicates drop
count
list indicatorcode varname, noobs clean
restore

*--------------------------------------------------
* Reshape indicators into variables
*--------------------------------------------------

* Keep only variables needed for the country-year panel
keep countryname countrycode year varname value

* Verify one observation per country-year-indicator
isid countrycode year varname

* Reshape so each indicator becomes its own column
reshape wide value, ///
    i(countryname countrycode year) ///
    j(varname) string
	
*--------------------------------------------------
* Clean variable and identifier names
*--------------------------------------------------

* Remove "value" prefix from all 50 indicator variables
foreach v of varlist value* {
    local new = subinstr("`v'", "value", "", 1)
    rename `v' `new'
}

* Give country identifiers clear names
rename countrycode iso3
rename countryname country

*--------------------------------------------------
* Final structure checks
*--------------------------------------------------

describe

count

isid iso3 year

summarize year

*--------------------------------------------------
* Save cleaned WDI country-year panel
*--------------------------------------------------

save "$clean/wdi_clean.dta", replace

*--------------------------------------------------
* Inspect missingness - diagnostic only
*--------------------------------------------------

misstable summarize
