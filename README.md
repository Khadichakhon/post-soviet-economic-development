# post-soviet-economic-development
Stata code and replication materials for my undergraduate honors thesis examining the roles of institutions and education in economic development, with a focus on post-Soviet countries.

DATA APPENDIX

Khadichakhon Nurakhmedova
University of Missouri

Research Paper: Do Institutions and Education Matter Differently for Economic Development in Post-Soviet Countries?


1. REPLICATION INSTRUCTIONS

This data appendix contains the raw data, Stata do-files, cleaned datasets, tables, and figure used in the research paper. All data cleaning and statistical analysis were performed using StataNow/SE 19.5.

To reproduce the results:

Step 1: Extract the ZIP file.

Step 2: Open Stata and set the working directory to the Data_Appendix folder. For example:

    cd "C:/Users/yourname/Downloads/Data_Appendix"

Step 3: Run the master do-file:

    do "Do-files/00_master.do"

The master do-file runs all other do-files in order and saves the results in the Stata Output folder. It also installs the required Stata packages (ranktest, ivreg2, and estout) if they are not already installed. An internet connection is required to install these packages.

Close any open Excel output files before running the code. Existing output files will be replaced.


2. RAW DATA

The Raw Data folder contains the four data files used in this study.

WDIEXCEL.xlsx

Source: World Bank, World Development Indicators (WDI).

https://databank.worldbank.org/source/world-development-indicators

Economic, education, demographic, and other country-level indicators were obtained from the World Bank's World Development Indicators database in Excel format.


wgidataset_with_sourcedata-2025 (1).xlsx

Source: World Bank, Worldwide Governance Indicators (WGI), 2025 revision.

https://www.worldbank.org/en/publication/worldwide-governance-indicators

This dataset contains six governance indicators, including government effectiveness, which serves as the main institutional measure in the study.


COLDAT_colonies.csv

Source: Becker (2019), Colonial Dates Dataset (COLDAT), Harvard Dataverse.

https://doi.org/10.7910/DVN/T9SDEW

Historical data on colonial powers and the beginning and ending dates of colonial rule were obtained from the Colonial Dates Dataset. These data were used to construct the historical colonial exposure variables for the regression analysis.


unctad_country_classification_iso3.csv

Source: United Nations Conference on Trade and Development (UNCTAD), UNCTADstat.

https://unctadstat.unctad.org/EN/Classifications.html

This dataset was used to identify developing economies for the research sample.

All four files are retained unchanged from the original research folder. Data cleaning and modifications are performed through the Stata do-files.


3. DO-FILES

The Do-files folder contains the following Stata scripts in their order of execution.

00_master.do: Runs all do-files and creates the folders needed to save the results.

01_clean_wdi.do: Cleans the WDI data, selects the countries and indicators, and reshapes the data into a country-year panel.

02_clean_wgi.do: Cleans and combines the six governance indicators.

03_clean_coldat.do: Cleans the colonial history data, assigns ISO3 country codes, and constructs historical exposure variables.

04_merge_data.do: Merges the cleaned WDI, WGI, and COLDAT datasets.

05_variable_labels.do: Adds descriptive labels to the variables in the master dataset.

06_regression_sample.do: Merges the UNCTAD country classification, generates the variables used in the regression analysis, and constructs the final research sample.

07_summary_statistics.do: Calculates the descriptive statistics reported in Table 1.

08_models.do: Estimates the pooled OLS, instrumental variable (2SLS), and country fixed-effects models reported in Tables 2–4.

09_interactions.do: Estimates the Post-Soviet interaction models for the full sample period and the two subperiods reported in Table 5.

10_uzbekistan.do: Compares observed and fitted GDP per capita for Uzbekistan and produces Table 6 and Figure 1.


4. STATA OUTPUT

4.1. Datasets

wdi_clean.dta: Cleaned World Development Indicators data.

wgi_clean.dta: Cleaned Worldwide Governance Indicators data.

coldat_clean.dta: Cleaned colonial and Soviet history data.

master_panel.dta: Merged dataset containing 14,502 country-year observations.

master_panel_unctad.dta: Master dataset with UNCTAD country classifications and sample selection variables.

regression_sample.dta: Final dataset used in the regression analysis, containing 1,780 observations.

uzbekistan_fitted.dta: Dataset containing observed and fitted GDP per capita and explanatory variables for Uzbekistan.


4.2. Intermediate

These datasets are created during the WDI data-cleaning process.

wdi_country_codes.dta: Country names and corresponding country codes.

wdi_selected_countries.dta: WDI data for the selected countries.

selected_indicator_codes.dta: Codes for the selected WDI indicators.


4.3. Tables

Table1_Summary.xlsx: Descriptive statistics for the variables used in the regression analysis.

Table2_OLS.rtf: Pooled OLS regression results with and without additional control variables.

Table3_IV.rtf: OLS and instrumental variable regression results.

Table4_FE.rtf: OLS and country fixed-effects regression results.

Table5_Interactions.rtf: Post-Soviet interaction models for the full sample period and the two subperiods.

Table6_Uzbekistan.xlsx: Observed and fitted GDP per capita, cumulative growth, and growth gaps for Uzbekistan.


4.4. Figures

Figure1_Uzbekistan.png: Comparison of observed and fitted real GDP per capita in Uzbekistan.

Figure1_Uzbekistan.gph: Editable Stata graph file for Figure 1.


4.5. Logs

replication.log: Stata log containing the data-cleaning process, regression results, first-stage IV diagnostics, and other calculations.


5. DATA CLEANING AND SAMPLE SELECTION

The datasets were merged using ISO3 country codes and years where applicable. Country names and codes were standardized where necessary, including country names affected by character encoding.

The research sample includes developing economies and former Soviet republics, excluding Russia and the eight European colonial powers: Belgium, Britain, France, Germany, Italy, the Netherlands, Portugal, and Spain.

During the data-cleaning process, zero values for trade as a percentage of GDP were identified in Venezuela between 1991 and 2011. These values were treated as missing in a separate variable, while the original trade variable was retained.

Observations with missing values for the variables required in the regression analysis were excluded to maintain a consistent sample across the main models. No missing values were imputed.

The final regression sample is an unbalanced panel of 1,780 observations across 129 countries, including 14 former Soviet republics, covering the period from 1996 to 2021.


6. REPRODUCING THE RESULTS

The complete replication was successfully run on December 13, 2026, using StataNow/SE 19.5.

Running the master do-file reproduces the datasets, tables, and figure included in this appendix. The formatting of the exported tables may differ from the tables presented in the research paper, but the statistical results are the same.
