*============================================================
* 08_models.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Estimate pooled OLS, historical IV and country fixed effects
* Input: regression_sample.dta
* Output: Tables 2–4; IV diagnostics in log
*============================================================

* Tables 2–4: pooled OLS, historical IV and country fixed effects.
use "$clean/regression_sample.dta", clear

* Define common regressors and the nine historical excluded instruments.
local controls ln_population pop_growth resource_rents trade_gdp_checked urban_pct
local main ge_est sec_enroll_gross
local instruments colbelgium colbritain colfrance colgermany colitaly colnetherlands colportugal colspain soviet_exposure

* Estimate baseline pooled OLS with year effects and country-clustered errors.
reg ln_gdppc_real `main' i.year, vce(cluster country_id)
estimates store basic

* Add demographic and macroeconomic controls.
reg ln_gdppc_real `main' `controls' i.year, vce(cluster country_id)
estimates store controlled

* Check the controlled institutional coefficient against the reported rounded result.
assert abs(_b[ge_est]-.6332)<.00005

* Instrument both main regressors; report first-stage diagnostics in the log.
ivreg2 ln_gdppc_real `controls' i.year (`main' = `instruments'), cluster(country_id) first
estimates store iv

* Use country fixed effects to absorb time-invariant country characteristics.
xtreg ln_gdppc_real `main' `controls' i.year, fe vce(cluster country_id)
estimates store fe

* Export selected coefficients and standard errors; year effects remain in the models.
esttab basic controlled using "$tables/Table2_OLS.rtf", replace keep(`main' `controls') b(4) se(4) star(* .10 ** .05 *** .01) stats(N N_clust r2)
esttab controlled iv using "$tables/Table3_IV.rtf", replace keep(`main' `controls') b(4) se(4) star(* .10 ** .05 *** .01) stats(N N_clust)
esttab controlled fe using "$tables/Table4_FE.rtf", replace keep(`main' `controls') b(5) se(4) star(* .10 ** .05 *** .01) stats(N N_clust)
