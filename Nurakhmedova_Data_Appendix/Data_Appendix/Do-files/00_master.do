*============================================================
* 00_master.do
* Author: Khadichakhon Nurakhmedova
* Purpose: Run the complete replication in dependency order
* Input: Raw Data; Do-files 01–10
* Output: All datasets, tables, figures and replication log
*============================================================

* Run from the extracted Data_Appendix directory (cd there first).

* Initialize Stata and close any existing log.
version 19.0
clear all
set more off
capture log close

* Use the current directory as the portable project root.
global root "`c(pwd)'"
global raw "$root/Raw Data"
global clean "$root/Stata Output/Datasets"
global inter "$root/Stata Output/Intermediate"
global tables "$root/Stata Output/Tables"
global figures "$root/Stata Output/Figures"
global code "$root/Do-files"
* Create all required output directories
capture mkdir "$root/Stata Output"
capture mkdir "$clean"
capture mkdir "$inter"
capture mkdir "$tables"
capture mkdir "$figures"
capture mkdir "$root/Stata Output/Logs"

* Record the complete run, including diagnostics and validation checks.
log using "$root/Stata Output/Logs/replication.log", text replace

* Install required community-contributed packages only if missing.
foreach pkg in ranktest ivreg2 estout {
    capture which `pkg'
    if _rc ssc install `pkg'
}

* Execute scripts sequentially so each input is generated before use.
foreach script in 01_clean_wdi 02_clean_wgi 03_clean_coldat 04_merge_data 05_variable_labels 06_regression_sample 07_summary_statistics 08_models 09_interactions 10_uzbekistan {
    do "$code/`script'.do"
}

* Close the log after all scripts finish.
log close
