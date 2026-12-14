*============================================================
* 10_uzbekistan.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Compare observed and fitted GDP per capita for Uzbekistan
* Input: regression_sample.dta
* Output: Table 6; Figure 1; uzbekistan_fitted.dta
*============================================================

use "$clean/regression_sample.dta", clear

* Convert observed log GDP to constant-dollar levels.
gen double gdppc_level = exp(ln_gdppc_real)

* Fit controlled pooled OLS on the common sample.
reg ln_gdppc_real ge_est sec_enroll_gross ln_population pop_growth resource_rents trade_gdp_checked urban_pct i.year if regression_sample == 1, vce(cluster country_id)


* Obtain fitted log GDP and residuals for the OLS model.
predict double ols_logfit if e(sample), xb

predict double ols_resid if e(sample), residuals


* Average exponentiated residuals over the estimation sample (smearing factor).
gen double ols_exp_resid = exp(ols_resid)

summarize ols_exp_resid if e(sample), meanonly

scalar smear_ols = r(mean)

display smear_ols


* Apply the smearing factor to address retransformation from logs to levels.
gen double ols_gdp_adjusted = smear_ols * exp(ols_logfit)

gen double ols_gdp_unadjusted = exp(ols_logfit)

xtset country_id year


* Fit the country fixed-effects model on the same sample.
xtreg ln_gdppc_real ge_est sec_enroll_gross ln_population pop_growth resource_rents trade_gdp_checked urban_pct i.year if regression_sample == 1, fe vce(cluster country_id)


* Include the estimated country effect in the fitted log GDP (xbu).
predict double fe_logfit if e(sample), xbu

gen double fe_resid = ln_gdppc_real - fe_logfit if e(sample)


* Compute the FE smearing factor using the common estimation sample.
gen double fe_exp_resid = exp(fe_resid)

summarize fe_exp_resid if e(sample), meanonly

scalar smear_fe = r(mean)

display smear_fe


* Retransform FE predictions into GDP per capita levels.
gen double fe_gdp_adjusted = smear_fe * exp(fe_logfit)

gen double fe_gdp_unadjusted = exp(fe_logfit)


* Recover country codes and display the Uzbekistan endpoint comparisons.
decode country_id, gen(country_code_smear)

display "OLS smearing factor = " smear_ols

display "FE smearing factor = " smear_fe

list year gdppc_level ols_gdp_unadjusted ols_gdp_adjusted fe_gdp_unadjusted fe_gdp_adjusted if country_code_smear == "UZB" & inlist(year, 2000, 2021), noobs


* Plot observed and adjusted fitted GDP for Uzbekistan, 2000–2021.
twoway ///
    (line gdppc_level year, sort lcolor(black) lwidth(medthick)) ///
    (line ols_gdp_adjusted year, sort lcolor(blue) lpattern(dash) lwidth(medthick)) ///
    (line fe_gdp_adjusted year, sort lcolor(red) lpattern(longdash) lwidth(medthick)) ///
    if country_code_smear == "UZB" & regression_sample == 1 ///
    & inrange(year, 2000, 2021), ///
    legend(order(1 "Observed" 2 "Controlled OLS" 3 "Country FE") ///
    position(6) ring(1) rows(1) size(small) region(lstyle(none))) ///
    xtitle("Year", size(medsmall)) ///
    ytitle("Real GDP per capita (constant 2015 USD)", size(medsmall)) ///
    xlabel(2000(5)2020, labsize(small) nogrid) ///
    ylabel(1000(1000)5000, format(%9.0fc) labsize(small) angle(horizontal)) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    xsize(8) ysize(5)


* Save the publication image; retain the editable Stata graph as well.
graph export "$figures/Figure1_Uzbekistan.png", width(3000) replace

graph save "$figures/Figure1_Uzbekistan.gph", replace

* Save the Uzbekistan observations used in the figure and endpoint table.
keep if iso3 == "UZB" & inrange(year,2000,2021)
keep year gdppc_level ols_gdp_adjusted fe_gdp_adjusted ge_est sec_enroll_gross
sort year
save "$clean/uzbekistan_fitted.dta", replace

* Prepare Table 6 with observed and model-fitted endpoint values.
putexcel set "$tables/Table6_Uzbekistan.xlsx", replace
putexcel A1=("Measure") B1=("Observed") C1=("Controlled OLS") D1=("Country FE") A2=("GDP per capita, 2000") A3=("GDP per capita, 2021") A4=("Cumulative growth (%)") A5=("Actual minus fitted growth (pp)")
local col = 0

* Compute cumulative growth as 100 times the endpoint ratio minus one; gaps are percentage points.
foreach v in gdppc_level ols_gdp_adjusted fe_gdp_adjusted {
    local ++col
    local letter : word `col' of B C D
    quietly summarize `v' if year==2000, meanonly
    scalar start = r(mean)
    quietly summarize `v' if year==2021, meanonly
    scalar finish = r(mean)
    scalar growth = 100*(finish/start-1)
    putexcel `letter'2=(start) `letter'3=(finish) `letter'4=(growth)
    if `col'==1 scalar actual_growth = growth
    if `col'>1 putexcel `letter'5=(actual_growth-growth)
}
