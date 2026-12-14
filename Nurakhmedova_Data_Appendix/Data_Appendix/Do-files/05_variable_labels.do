*============================================================
* 05_variable_labels.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Document variable definitions and units
* Input: master_panel.dta
* Output: master_panel.dta with labels
*============================================================

clear


* Load the merged panel; labels document definitions without changing values.
use "$clean/master_panel.dta", clear

count
describe

*--------------------------------------------------
* WORLD DEVELOPMENT INDICATORS (WDI)
*--------------------------------------------------

* Economic development
label variable gdppc_ppp      "GDP per capita, PPP (constant 2021 international $)"
label variable gdppc_real     "GDP per capita (constant 2015 US$)"
label variable gdppc_current  "GDP per capita (current US$)"
label variable gdppc_growth   "GDP per capita growth (annual %)"
label variable gdp_growth     "GDP growth (annual %)"
label variable gdp_per_worker "GDP per person employed (constant 2021 PPP $)"

* Population and demographics
label variable population "Population, total"
label variable pop_growth "Population growth (annual %)"
label variable urban_pct  "Urban population (% of total population)"
label variable age014_pct "Population ages 0-14 (% of total)"
label variable age65_pct  "Population ages 65 and above (% of total)"
label variable dependency "Age dependency ratio (% of working-age population)"

* Education and human capital
label variable prim_enroll_gross "School enrollment, primary (% gross)"
label variable sec_enroll_gross  "School enrollment, secondary (% gross)"
label variable tert_enroll_gross "School enrollment, tertiary (% gross)"
label variable prim_enroll_net   "School enrollment, primary (% net)"
label variable sec_enroll_net    "School enrollment, secondary (% net)"
label variable educ_spend_gdp    "Government expenditure on education, total (% of GDP)"
label variable adult_literacy    "Literacy rate, adult total (% ages 15+)"

* Labor market
label variable lfp_total    "Labor force participation rate, total, ages 15+ (%)"
label variable lfp_female   "Labor force participation rate, female, ages 15+ (%)"
label variable employment   "Employment to population ratio, ages 15+, total (%)"
label variable unemployment "Unemployment, total (% of total labor force)"

* Investment and savings
label variable fixed_capital "Gross fixed capital formation (% of GDP)"
label variable capital_form  "Gross capital formation (% of GDP)"
label variable gross_savings "Gross savings (% of GDP)"
label variable dom_savings   "Gross domestic savings (% of GDP)"

* Trade and foreign investment
label variable trade_gdp   "Trade (% of GDP)"
label variable exports_gdp "Exports of goods and services (% of GDP)"
label variable imports_gdp "Imports of goods and services (% of GDP)"
label variable fdi_gdp     "Foreign direct investment, net inflows (% of GDP)"

* Prices, government, and finance
label variable inflation      "Inflation, consumer prices (annual %)"
label variable govcons_gdp    "General government final consumption expenditure (% of GDP)"
label variable govdebt_gdp    "Central government debt, total (% of GDP)"
label variable credit_private "Domestic credit to private sector (% of GDP)"
label variable broadmoney_gdp "Broad money (% of GDP)"

* Economic structure
label variable agriculture_gdp "Agriculture, forestry, and fishing, value added (% of GDP)"
label variable industry_gdp    "Industry (including construction), value added (% of GDP)"
label variable manufact_gdp    "Manufacturing, value added (% of GDP)"
label variable services_gdp    "Services, value added (% of GDP)"

* Technology and infrastructure
label variable internet_pct    "Individuals using the Internet (% of population)"
label variable mobile_per100   "Mobile cellular subscriptions (per 100 people)"
label variable electricity_pct "Access to electricity (% of population)"

* Health and inequality
label variable life_expectancy  "Life expectancy at birth, total (years)"
label variable under5_mortality "Mortality rate, under-5 (per 1,000 live births)"
label variable health_spend_gdp "Current health expenditure (% of GDP)"
label variable gini             "Gini index"

* Natural resources
label variable resource_rents "Total natural resources rents (% of GDP)"
label variable oil_rents      "Oil rents (% of GDP)"
label variable gas_rents      "Natural gas rents (% of GDP)"

*--------------------------------------------------
* WORLDWIDE GOVERNANCE INDICATORS (WGI)
*--------------------------------------------------

* Control of Corruption
label variable cc_est      "Control of Corruption: estimate"
label variable cc_se       "Control of Corruption: standard error of estimate"
label variable cc_score    "Control of Corruption: score (0-100)"
label variable cc_score_se "Control of Corruption: standard error of score"
label variable cc_sources  "Control of Corruption: number of sources"

* Government Effectiveness
label variable ge_est      "Government Effectiveness: estimate"
label variable ge_se       "Government Effectiveness: standard error of estimate"
label variable ge_score    "Government Effectiveness: score (0-100)"
label variable ge_score_se "Government Effectiveness: standard error of score"
label variable ge_sources  "Government Effectiveness: number of sources"

* Political Stability
label variable pv_est      "Political Stability: estimate"
label variable pv_se       "Political Stability: standard error of estimate"
label variable pv_score    "Political Stability: score (0-100)"
label variable pv_score_se "Political Stability: standard error of score"
label variable pv_sources  "Political Stability: number of sources"

* Rule of Law
label variable rl_est      "Rule of Law: estimate"
label variable rl_se       "Rule of Law: standard error of estimate"
label variable rl_score    "Rule of Law: score (0-100)"
label variable rl_score_se "Rule of Law: standard error of score"
label variable rl_sources  "Rule of Law: number of sources"

* Regulatory Quality
label variable rq_est      "Regulatory Quality: estimate"
label variable rq_se       "Regulatory Quality: standard error of estimate"
label variable rq_score    "Regulatory Quality: score (0-100)"
label variable rq_score_se "Regulatory Quality: standard error of score"
label variable rq_sources  "Regulatory Quality: number of sources"

* Voice and Accountability
label variable va_est      "Voice and Accountability: estimate"
label variable va_se       "Voice and Accountability: standard error of estimate"
label variable va_score    "Voice and Accountability: score (0-100)"
label variable va_score_se "Voice and Accountability: standard error of score"
label variable va_sources  "Voice and Accountability: number of sources"

*--------------------------------------------------
* COLDAT
*--------------------------------------------------

* Colonial exposure indicators
label variable colbelgium     "Colonized by Belgium (COLDAT)"
label variable colbritain     "Colonized by Britain (COLDAT)"
label variable colfrance      "Colonized by France (COLDAT)"
label variable colgermany     "Colonized by Germany (COLDAT)"
label variable colitaly       "Colonized by Italy (COLDAT)"
label variable colnetherlands "Colonized by Netherlands (COLDAT)"
label variable colportugal    "Colonized by Portugal (COLDAT)"
label variable colspain       "Colonized by Spain (COLDAT)"

* Last-date aggregate: colonial start years
label variable colstartbelgium_max     "Belgian colonial start year (last-date aggregate)"
label variable colstartbritain_max     "British colonial start year (last-date aggregate)"
label variable colstartfrance_max      "French colonial start year (last-date aggregate)"
label variable colstartgermany_max     "German colonial start year (last-date aggregate)"
label variable colstartitaly_max       "Italian colonial start year (last-date aggregate)"
label variable colstartnetherlands_max "Dutch colonial start year (last-date aggregate)"
label variable colstartportugal_max    "Portuguese colonial start year (last-date aggregate)"
label variable colstartspain_max       "Spanish colonial start year (last-date aggregate)"

* Last-date aggregate: colonial end years
label variable colendbelgium_max     "Belgian colonial end year (last-date aggregate)"
label variable colendbritain_max     "British colonial end year (last-date aggregate)"
label variable colendfrance_max      "French colonial end year (last-date aggregate)"
label variable colendgermany_max     "German colonial end year (last-date aggregate)"
label variable colenditaly_max       "Italian colonial end year (last-date aggregate)"
label variable colendnetherlands_max "Dutch colonial end year (last-date aggregate)"
label variable colendportugal_max    "Portuguese colonial end year (last-date aggregate)"
label variable colendspain_max       "Spanish colonial end year (last-date aggregate)"

* Mean aggregate: colonial start years
label variable colstartbelgium_mean     "Belgian colonial start year (mean aggregate)"
label variable colstartbritain_mean     "British colonial start year (mean aggregate)"
label variable colstartfrance_mean      "French colonial start year (mean aggregate)"
label variable colstartgermany_mean     "German colonial start year (mean aggregate)"
label variable colstartitaly_mean       "Italian colonial start year (mean aggregate)"
label variable colstartnetherlands_mean "Dutch colonial start year (mean aggregate)"
label variable colstartportugal_mean    "Portuguese colonial start year (mean aggregate)"
label variable colstartspain_mean       "Spanish colonial start year (mean aggregate)"

* Mean aggregate: colonial end years
label variable colendbelgium_mean     "Belgian colonial end year (mean aggregate)"
label variable colendbritain_mean     "British colonial end year (mean aggregate)"
label variable colendfrance_mean      "French colonial end year (mean aggregate)"
label variable colendgermany_mean     "German colonial end year (mean aggregate)"
label variable colenditaly_mean       "Italian colonial end year (mean aggregate)"
label variable colendnetherlands_mean "Dutch colonial end year (mean aggregate)"
label variable colendportugal_mean    "Portuguese colonial end year (mean aggregate)"
label variable colendspain_mean       "Spanish colonial end year (mean aggregate)"

* Constructed historical indicators
label variable european_colony "Colonized by any COLDAT European colonial power"
label variable former_ussr     "Former constituent republic of the USSR"

*--------------------------------------------------
* VERIFY AND SAVE
*--------------------------------------------------

describe

isid iso3 year
isid country_id year

save "$clean/master_panel.dta", replace
