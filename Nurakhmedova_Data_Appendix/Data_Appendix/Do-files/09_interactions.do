*============================================================
* 09_interactions.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Estimate post-Soviet interactions across periods
* Input: regression_sample.dta
* Output: Table5_Interactions.rtf; marginal effects in log
*============================================================

* Table 5: full and split-period interaction specifications.
use "$clean/regression_sample.dta", clear
local controls ln_population pop_growth resource_rents trade_gdp_checked urban_pct

* Compare the full period with 1996–2001 and 2002–2021 to assess period sensitivity.
foreach period in full early late {
    local condition "1"
    if "`period'" == "early" local condition "inrange(year,1996,2001)"
    if "`period'" == "late" local condition "inrange(year,2002,2021)"

    * Interact each main regressor with Soviet exposure; include country and year effects.
    xtreg ln_gdppc_real c.ge_est##i.soviet_exposure c.sec_enroll_gross##i.soviet_exposure `controls' i.year if `condition', fe vce(cluster country_id)
    estimates store `period'

    * Add the baseline slope and interaction to obtain the post-Soviet slope.
    lincom ge_est + 1.soviet_exposure#c.ge_est
    lincom sec_enroll_gross + 1.soviet_exposure#c.sec_enroll_gross
}

* Export the interaction estimates and within R-squared.
esttab full early late using "$tables/Table5_Interactions.rtf", replace keep(ge_est 1.soviet_exposure#c.ge_est sec_enroll_gross 1.soviet_exposure#c.sec_enroll_gross) b(4) se(4) star(* .10 ** .05 *** .01) stats(N N_clust r2_w)
