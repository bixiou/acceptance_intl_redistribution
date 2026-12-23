# Replication package: Public Acceptance of International Redistribution in High-Income Countries

Adrien Fabre (CNRS, CIRED)

Data and code for the version of the paper submitted to the *Journal of Public Economics*.

## Contents

| Folder | Content |
|---|---|
| `papers/` | LaTeX source and PDF of the paper (`support_global_redistr_JPubE`) and of its online appendix (`support_global_redistr_JPubE_appendix`), with their bibliography |
| `code_robustness/` | R code (see below); `zipcodes/` classifies postal codes by degree of urbanization and region |
| `data_raw/` | Survey answers by country, variable labels (`labels/`), manual and GPT classification of the open-ended fields (`fields/`) |
| `data_ext/` | External data |
| `questionnaire/` | Questionnaire (Qualtrics export and translations), country-specific features, quotas and their sources (`sources.xlsx`), pre-registration plan, codebook |
| `conjoint_analysis/` | Policies and design files of the conjoint analysis |
| `figures/`, `tables/` | Figures and tables included in the paper and appendix |

## Running the code

The code was developed with R 4.4. With R 4.3.3, the data preparation and the tables have been reproduced from this package; figures that need orca have not been re-exported. The working directory must be `code_robustness/`, so that `.Rprofile` is loaded: it installs and loads the packages and defines the helper functions. The conjoint analysis requires the patched version of `cjoint` (`devtools::install_github("bixiou/cjoint")`). With R 4.2 or later, `stargazer` 5.2.3 must be [patched](https://gist.github.com/alexeyknorre/b0780836f4cec04d41a863a683f91b53). Figures made with plotly are exported using [orca](https://github.com/plotly/orca).

1. `.Rprofile`: packages and helper functions
2. `1_rename.R`: names of the variables
3. `2_prepare.R`: loads and prepares the data, computes the weights, and saves the workspace in `.RData`
4. `3_render.R`: figures
5. `4_paper.R`: tables, remaining figures, and numbers cited in the text, in the order of the paper
6. `5_questionnaire.R` (independent): country-specific features of the questionnaire (income distributions, tax revenues, policies of the conjoint analysis)

Everything takes two to three hours. `1_rename.R` to `4_paper.R` are to be run in this order in the same session. Some figures are then cropped by hand.

The paper compiles from `papers/` with pdfLaTeX and BibTeX. Compile the paper and the appendix once each, run BibTeX on both, then compile both twice more, as they refer to each other.

## Survey data

`data_raw/[country].csv` (Qualtrics) and `data_raw/RU.sav` (Russia) contain all answers, including those of respondents who were screened out or dropped out. To protect respondents, the following fields, which the analysis does not use, have been emptied: approximate geolocation, browser and device characteristics, respondent identifiers of the Russian panel, and postal codes. The first three digits of postal codes are kept in the U.S. and Russia, where they define States and regions. Email addresses written in open-ended fields have been removed. Pilot data are not included.

## External data

| File in `data_ext/` | Source |
|---|---|
| `fisher-gethin-redistribution-2024-06-27.csv` | Fisher-Post and Gethin (2023) |
| `world_disposable_inc.csv` | Created by `5_questionnaire.R` |
| `growth_imf.xlsx`, `inflation_imf.xlsx` | IMF, World Economic Outlook, October 2024 |
| `ppp.xlsx`, `gdp.xlsx` | World Bank, World Development Indicators |
| `wealth_tax_wid.csv` | World Inequality Database, wealth by bracket in current dollars, provided by Félix Bajard |
| `stostad.dta`, `stostad2.dta` | Country averages from Cappelen, Støstad and Tungodden (2025) |
| `moral_dic2.csv` | Moral Foundations Dictionary 2.0, https://osf.io/ezn37 |
| `eMFD.csv` | Hopp et al. (2021), https://osf.io/vw85e |
| `RU_hh.dta`, `RU_ind.dta` | Rosstat, Survey of Income and Participation in Social Programs 2023, https://rosstat.gov.ru/free_doc/new_site/vndn-2023/index.html |
| `source_zipcode/`, `zipcode_urbanity_region/` | National statistical offices; see `sources.xlsx` and the `Metodo_*` files in `code_robustness/zipcodes/` |

## License

The code is distributed under the GNU General Public License v3 (see `LICENSE`).
