*============================================================
* 07_summary_statistics.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Calculate descriptive statistics in original units
* Input: regression_sample.dta
* Output: Table1_Summary.xlsx
*============================================================

use "$clean/regression_sample.dta", clear

* Return logged GDP and population to interpretable levels; population is in millions.
gen double gdppc_level = exp(ln_gdppc_real)
gen double population_millions = exp(ln_population)/1000000
local vars gdppc_level ge_est sec_enroll_gross population_millions pop_growth resource_rents trade_gdp_checked urban_pct soviet_exposure

* Report count, mean, standard deviation and range in the log.
tabstat `vars', statistics(n mean sd min max) columns(statistics)

* Create the Table 1 workbook and write one row per variable.
putexcel set "$tables/Table1_Summary.xlsx", replace
putexcel A1=("Variable") B1=("Mean") C1=("SD") D1=("Min") E1=("Max")
local row = 2
foreach v of local vars {
    quietly summarize `v'
    putexcel A`row'=("`v'") B`row'=(r(mean)) C`row'=(r(sd)) D`row'=(r(min)) E`row'=(r(max))
    local ++row
}
