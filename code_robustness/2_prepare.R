countries <- c("FR", "DE", "IT", "PL", "ES", "GB", "CH", "JP", "RU", "SA", "US")
countries_names <- c("FR" = "France", "DE" = "Germany", "IT" = "Italy", "PL" = "Poland", "ES" = "Spain", "GB" = "United Kingdom", "CH" = "Switzerland", "JP" = "Japan", "RU" = "Russia", "SA" = "Saudi Arabia", "US" = "USA")
names_countries <- setNames(countries, countries_names)
countries_names_fr <- c("FR" = "France", "DE" = "Allemagne", "IT" = "Italie", "PL" = "Pologne", "ES" = "Espagne", "GB" = "Royaume-Uni", "CH" = "Suisse", "JP" = "Japon", "RU" = "Russie", "SA" = "Arabie Saoudite", "US" = "États-Unis")
countries_EU <- countries_names[1:5]
countries_Eu <- countries_names[1:7]
pilot_countries <- c("PL", "GB", "US")
pilot_countries_all <- c(pilot_countries, "")
special_levels <- list("All" = list("var" = "country_name", "value" = countries_names), "$ bold('All')" = list("var" = "country_name", "value" = countries_names), "<b>All</b>" = list("var" = "country_name", "value" = countries_names),
                       "Europe" = list("var" = "country_name", "value" = countries_Eu), "$ bold('Europe')" = list("var" = "country_name", "value" = countries_Eu), "<b>Europe</b>" = list("var" = "country_name", "value" = countries_Eu), "Eu" = list("var" = "country_name", "value" = countries_Eu), 
                       "European Union" = list("var" = "country_name", "value" = countries_EU), "$ bold('European Union')" = list("var" = "country_name", "value" = countries_EU), "EU" = list("var" = "country_name", "value" = countries_EU), 
                       "Saudi citizens" = list("var" = "saudi", "value" = T), "Millionaire" = list("var" = "millionaire_agg", "value" = "Already"),
                       "U.S. Harris" = list("var" = "vote_voters", "value" = "Harris"), "U.S. Trump" = list("var" = "vote_voters", "value" = "Trump"), "U.S. Non-voters" = list("var" = "vote_voters", "value" = "Non-voter or PNR"),
                       "U.S. Democratic State" = list("var" = "democratic_state", "value" = TRUE), "U.S. Swing State" = list("var" = "swing_state", "value" = TRUE),
                       "Europe Left" = list("var" = "vote_Eu", "value" = "Left"), "Europe Center/Right" = list("var" = "vote_Eu", "value" = "Center-right or Right"), "Europe Far right" = list("var" = "vote_Eu", "value" = "Far right"), "Europe Non-voters" = list("var" = "vote_Eu", "value" = "Non-voter, PNR or Other"),
                       "Japan Left" = list("var" = "vote_JP", "value" = 0), "Japan Center/Right" = list("var" = "vote_JP", "value" = 1), "Japan Non-voters" = list("var" = "vote_JP", "value" = -1), "Saudi Arabia" = list("var" = "country_name", "value" = "Saudi Arabia"),
                       "Bottom 50% income" = list("var" = "income_quartile", "value" = 1:2), "Top 50% income" = list("var" = "income_quartile", "value" = 3:4), "Age < 35" = list("var" = "age", "value" = c(21.5, 30)), "Age > 50" = list("var" = "age", "value" = c(57.5, 71)), "Age 35-49" = list("var" = "age", "value" = c(42.5)), 
                       "Tertiary diploma" = list("var" = "education_factor", "value" = "Above upper secondary"), "Non-tertiary diploma" = list("var" = "education_factor", "value" = c("Upper secondary", "Below upper secondary")), "Top 20% income" = list("var" = "income_decile", "value" = 9:10), "Top 10% income" = list("var" = "income_decile", "value" = 10), "Bottom 10% income" = list("var" = "income_decile", "value" = 1), 
                       "Rural urbanicity" = list("var" = "urbanity", "value" = "Rural"), "Cities urbanicity" = list("var" = "urbanity", "value" = "Cities"), "Self/parent born abroad" = list("var" = "foreign_origin", "value" = TRUE), "Man" = list("var" = "gender", "value" = "Man"))
levels_default <- c("$ bold('All')", "$ bold('Europe')", countries_names)
levels_plain <- c("All", "Europe", countries_names)
levels_html <- c("<b>All</b>", "<b>Europe</b>", countries_names)
levels_default_list <- setNames(lapply(levels_html, function(i) if (i %in% names(special_levels)) special_levels[[i]]$value else i), levels_html)
levels_EU <- c("$ bold('All')", "$ bold('European Union')", countries_names)
levels_saudi <- c("$ bold('All')", "$ bold('Europe')", countries_names[1:10], "Saudi citizens", countries_names[11])
levels_merge_EU <- c("$ bold('All')", "$ bold('European Union')", countries_names[!countries_names %in% countries_EU])
levels_pol <- c("$ bold('All')", "Europe Non-voters", "Europe Left", "Europe Center/Right", "Europe Far right", "Japan Non-voters", "Japan Left", "Japan Center/Right", "Saudi Arabia", "Saudi citizens", "U.S. Non-voters", "U.S. Harris", "U.S. Trump")
levels.pol <- c("All", "Europe Non-voters", "Europe Left", "Europe Center/Right", "Europe Far right", "Japan Non-voters", "Japan Left", "Japan Center/Right", "Saudi Arabia", "Saudi citizens", "U.S. Non-voters", "U.S. Harris", "U.S. Trump")
levels_pol_US <- c("All", "Europe Non-voters", "Europe Left", "Europe Center/Right", "Europe Far right", "Japan Non-voters", "Japan Left", "Japan Center/Right", "U.S. Democratic State", "U.S. Swing State", "U.S. Non-voters", "U.S. Harris", "U.S. Trump")
levels_pol_old <- c("$ bold('All')", "Millionaire", "Europe Non-voters", "Europe Left", "Europe Center/Right", "Europe Far right", "Japan Non-voters", "Japan Left", "Japan Center/Right", "Saudi Arabia", "Saudi citizens", "U.S. Non-voters", "U.S. Harris", "U.S. Trump")
levels.pol_old <- c("All", "Millionaire", "Europe Non-voters", "Europe Left", "Europe Center/Right", "Europe Far right", "Japan Non-voters", "Japan Left", "Japan Center/Right", "Saudi Arabia", "Saudi citizens", "U.S. Non-voters", "U.S. Harris", "U.S. Trump")
levels_pol_US_old <- c("All", "Millionaire", "Europe Non-voters", "Europe Left", "Europe Center/Right", "Europe Far right", "Japan Non-voters", "Japan Left", "Japan Center/Right", "U.S. Democratic State", "U.S. Swing State", "U.S. Non-voters", "U.S. Harris", "U.S. Trump")
levels_dem <- c("$ bold('All')", "Bottom 50% income", "Top 50% income", "Top 20% income", "Millionaire", "Self/parent born abroad", "Non-tertiary diploma", "Tertiary diploma", "Cities urbanicity", "Age < 35", "Age 35-49", "Age > 50", "Man") 
levels.dem <- c("All", "Bottom 50% income", "Top 50% income", "Top 20% income", "Millionaire", "Self/parent born abroad", "Non-tertiary diploma", "Tertiary diploma", "Cities urbanicity", "Age < 35", "Age 35-49", "Age > 50", "Man")

languages_country <- list(FR = "FR", DE = "DE", IT = "IT", PL = "PL", ES = "ES-ES", GB = "EN-GB", CH = c("EN-CH", "DE-CH", "FR-CH", "IT-CH"), JP = "JA", RU = "RU", SA = c("AR", "EN-SA"), US = c("EN", "ES-US")) 
main_languages <- sapply(countries, function(c) languages_country[[c]][1])
languages <- unname(unlist(languages_country))
features <- as.matrix(read.xlsx("../questionnaire/sources.xlsx", sheet = "features", rowNames = T))
figures <- as.matrix(read.xlsx("../questionnaire/sources.xlsx", sheet = "Figures"))
policies_conjoint <- fromJSON("../conjoint_analysis/policies.json")
conjoint_attributes <- c("econ_issues", "society_issues", "climate_pol", "tax_system", "foreign_policy")
conjoint.attributes <- c("Economic issues", "Societal issues", "Climate policy", "Tax system", "Foreign policy")
policies_domains <- c()
for (l in languages[!languages %in% c("RU", "EN-SA", "AR")]) policies_domains <- c(policies_domains, setNames(conjoint_attributes, names(policies_conjoint[[l]])))
policies_code <- c()
for (l in languages[!languages %in% c("RU", "EN-SA", "AR")]) {
  policies_l <- unlist(setNames(policies_conjoint[[l]], conjoint_attributes))
  policies_code <- c(policies_code, setNames(names(policies_l), policies_l))
}
policies_code <- c(policies_code[!names(policies_code) %in% "-"], "-" = "-")
policies_leaning <- policies_leaning_strict <- read.xlsx("../questionnaire/sources.xlsx", sheet = "policies_leaning", rowNames = T, cols = c(1, 2*1:9))
policies_leaning_party <- policies_leaning_party_strict <- read.xlsx("../questionnaire/sources.xlsx", sheet = "policies_leaning_party", rowNames = T, cols = c(1, 2*1:9))
policies_leaning_strict[c("foreign_policy1", "foreign_policy2"),] <- c(0, 2)
policies_leaning_party[c("foreign_policy1", "foreign_policy2"),] <- c(1, 1)
thousandile_world_disposable_inc <- as.numeric(read.csv2("../data_ext/world_disposable_inc.csv", header = FALSE)[2:1001, 2])
current_inc <- c(0, round(thousandile_world_disposable_inc))
current <- c(0, thousandile_world_disposable_inc)
temp <- read.xlsx("../data_ext/gdp.xlsx", sheet = "Data", rowNames = T)
gdp_pc_ppp_2024 <- setNames(temp$gdp_pc_ppp_2024, rownames(temp))
gdp_pc_nominal_2024 <- setNames(temp$gdp_pc_nominal_2024, rownames(temp))
gini_2019 <- setNames(temp$gini_2019, rownames(temp))
mean_custom_redistr <- list()
my_taxes_global_nation <- setNames(c(33, 37, 61, 40, 55, 44, NA, 53, NA, 58, 41), countries)/100
my_taxes_global_nation_2023 <- setNames(c(43, 65, 76, 58, 60, 52, NA, 76, NA, NA, 44), countries)/100
my_taxes_global_nation_2023_absolute <- setNames(c(28, 46, 54, 41, 39, 32, NA, 43, NA, NA, 30), countries)/100
stostad <- read.dta13("../data_ext/stostad.dta")
stostad$iso[stostad$iso == "UK"] <- "GB"
stostad_billionaire_tax_absolute <- sapply(countries, function(c) if (c %in% stostad$iso) (stostad$agree1 + stostad$vagree1)[stostad$iso == c] else NA)
stostad_billionaire_tax_oppose <- sapply(countries, function(c) if (c %in% stostad$iso) (stostad$disagree1 + stostad$vdisagree1)[stostad$iso == c] else NA) 
stostad_billionaire_tax_relative <- stostad_billionaire_tax_absolute / (stostad_billionaire_tax_absolute + stostad_billionaire_tax_oppose)
income_deciles <- read.xlsx("../questionnaire/sources.xlsx", sheet = "Income", rowNames = T, rows = 1:13)
mfd <- read.csv("../data_ext/moral_dic2.csv")
emfd <- read.csv("../data_ext/eMFD.csv")
growth <- read.xlsx("../data_ext/growth_imf.xlsx")
growth$growth_2018_2024 <- (1+growth$growth_2019/100)*(1+growth$growth_2020/100)*(1+growth$growth_2021/100)*(1+growth$growth_2022/100)*(1+growth$growth_2023/100)*(1+growth$growth_2023/100)*(1+growth$growth_2024/100)
growth_2018_2024 <- setNames(setNames(growth$growth_2018_2024[growth$isoname %in% countries_names], growth$isoname[growth$isoname %in% countries_names])[countries_names[countries]], countries)

{
  levels_quotas <- list(
    "gender" = c("Woman", "Other", "Man"),
    "income_quartile" = c("Q1", "Q2", "Q3", "Q4"),
    "age" = c("18-24", "25-34", "35-49", "50-64", "65+"),
    "urbanity" = c("Cities", "Towns and suburbs", "Rural"),
    "education_quota" = c("Below upper secondary", "Upper secondary", "Post secondary", "Not 25-64"),
    "employment_18_64" = c("Inactive", "Unemployed", "Employed", "65+"),
    "vote" = c("Left", "Center-right or Right", 'Far right', "Non-voter, PNR or Other"),
    "region" = 1:5,
    "All_country" = countries,
    "Eu_country" = c("FR", "DE", "ES", "IT", "PL", "GB", "CH"),
    "EU_country" = c("FR", "DE", "ES", "IT", "PL"),
    "gender_nationality" = c("Woman, Saudi", "Woman, non-Saudi", "Man, Saudi", "Man, non-Saudi"),
    "race" = c("White only", "Hispanic", "Black", "Other"),
    "vote_US" = c("Harris", "Trump", "Other/Non-voter", "PNR/no right"),
    "urban" = c(TRUE, FALSE),
    "gcs_support" = c("Yes", "No"),
    "gcs_understood" = c(TRUE, FALSE)
  )
  
  quotas <- list("default" = c("gender", "income_quartile", "age", "education_quota", "urbanity", "region"),
                 "US_all" = c("gender", "income_quartile", "age", "education_quota", "race", "region", "urban", "employment_18_64", "vote"),
                 "All" = c("gender", "income_quartile", "age", "education_quota", "urbanity", "country"),
                 "EU" = c("gender", "income_quartile", "age", "education_quota", "urbanity", "country"),
                 "Eu" = c("gender", "income_quartile", "age", "education_quota", "urbanity", "country"),
                 "RU" = c("gender", "income_quartile", "age", "education_quota"),
                 "SA" = c("gender_nationality", "income_quartile", "age", "education_quota", "region"),
                 "US" = c("gender", "income_quartile", "age", "education_quota", "urbanity", "region", "race")
  )
  for (q in names(quotas)) quotas[[paste0(q, "_vote")]] <- c(quotas[[q]], "vote")
  for (q in names(quotas)) quotas[[paste0(q, "_gcs")]] <- c(quotas[[q]], "gcs_support")
  for (q in names(quotas)) quotas[[paste0(q, "_vote_gcs")]] <- c(quotas[[q]], "vote", "gcs_support")
  for (q in names(quotas)) quotas[[paste0(q, "_all_gcs")]] <- c(quotas[[q]], "vote", "gcs_support", "gcs_understood")
  
  qs <- round(read.xlsx("../questionnaire/sources.xlsx", sheet = "Quotas", rowNames = T, rows = c(1, 2:15), cols = 1:57))
  adult_pop <- setNames(qs[countries, "Adult.pop"], countries)
  
  pop_freq <- list(
    "Eu" = list("Eu_country" = unlist(qs["Eu", c("FR", "DE", "ES", "IT", "PL", "GB", "CH")]/1000) ),
    "EU" = list("EU_country" = unlist(qs["Eu", c("FR", "DE", "ES", "IT", "PL")]/sum(qs["Eu", c("FR", "DE", "ES", "IT", "PL")])) ),
    "All" = list("All_country" = adult_pop/sum(adult_pop)),
    "US" = list(
      "urban" = c(qs["US", "Cities"], qs["US","Rural"])/1000,
      "race" = unlist(qs["US", c("White.non.Hispanic", "Hispanic", "Black", "Other")]/1000)
    ),
    "SA" = list("gender_nationality" = unlist(setNames(qs["SA", c("White.non.Hispanic", "Hispanic", "Black", "Other")],  c("WoSaudi", "WoNonSaudi", "ManSaudi", "ManNonSaudi"))/1000)
    ))
  for (c in c("All", "EU", "Eu", countries)) {
    pop_freq[[c]]$gender <- c("Woman" = qs[c,"women"], 0.001, "Man" = qs[c,"men"])/1000
    pop_freq[[c]]$income_quartile <- rep(.25, 4)
    pop_freq[[c]]$age <- unlist(qs[c, c("18-24", "25-34", "35-49", "50-64", ">65")]/1000)
    pop_freq[[c]]$education_quota <- unlist(c(qs[c, c("Below.upper.secondary.25-64.0-2", "Upper.secondary.25-64.3", "Above.Upper.secondary.25-64.4-8")]/1000, "Not 25-64" = sum(unlist(qs[c, c("18-24", ">65")]/1000))))
    pop_freq[[c]]$urbanity <- unlist(qs[c, c("Cities", "Towns.and.suburbs", "Rural")]/1000)
    pop_freq[[c]]$region <- unlist(qs[c, paste0("Region.", 1:5)]/1000)
    pop_freq[[c]]$employment_18_64 <- unlist(c(c("Inactive" = qs[c, "Inactivity"], "Unemployed" = qs[c, "Unemployment"]*(1000-qs[c, "Inactivity"])/1000, "Employed" =  1000-qs[c, "Inactivity"]-qs[c, "Unemployment"]*(1000-qs[c, "Inactivity"])/1000)*(1000-qs[c, c(">65")])/1000, "65+" = qs[c, c(">65")])/1000)
    pop_freq[[c]]$vote <- unlist(c("Left" = qs[c, "Left"], "Center-right or Right" = qs[c, "Center-right.or.Right"], "Far right" = qs[c, "Far.right"], "Non-voter, PNR or Other" = sum(qs[c, "Abstention"], qs[c, "Vote_other"]))/1000)
  }
  pop_freq$RU$education_quota["Not 25-64"] <- 0
}

votes_xlsx <- read.xlsx("../questionnaire/sources.xlsx", sheet = "Elections", cols = 1:6)
votes <- list()
for (c in unique(votes_xlsx$country)) votes[[c]] <- votes_xlsx[votes_xlsx$country == c, ]  
for (c in unique(votes_xlsx$country)) row.names(votes[[c]]) <- votes[[c]]$party


remove_id <- function(file, folder = "../data_raw/") {
  filename <- paste(folder, file, ".csv", sep = "")
  
  filename_copy <- paste("./deprecated/", file, sample.int(10^5, 1), ".csv", sep = "")
  file.copy(filename, filename_copy)
  data <- read_csv(filename_copy)
  data <- data[,which(!(names(data) %in% c("PSID", "ResponseId", "PID", "tic", "interview")))]
  write_csv(data, filename, na = "")
  file.remove(filename_copy)
} 



stats_exclude <- function(data_name, all = F, old_names = F) {
  cat("\n")
  cat(paste("\nSURVEY:", data_name))
  cat("\n\n")
  e <- read_csv(paste0("../data_raw/", data_name, ".csv"))
  if (!old_names) {
    e$Finished <- e$finished
    e$Progress <- e$progress
  }
  if ("Finished...7" %in% names(e)) e$Finished <- e$Finished...7
  cat(paste0(nrow(e), " total obs.\n"))
  cat(paste0(round(100*sum(e$Q_TerminateFlag %in% "QuotaMet")/nrow(e), 1), "% quota met (incl. socio-demo screened)\n"))
  cat(paste0(round(100*sum(e$Q_TerminateFlag %in% "QuotaMet" & (e$income=="Prefer not to say" | e$urbanity %in% 0 | e$region %in% 0 | e$age_exact %in% "Below 18"))/nrow(e), 1), "% socio-demo screened\n"))
  if (all) cat(paste0(sum((!e$Q_TerminateFlag %in% "QuotaMet") & (e$income=="Prefer not to say" | e$urbanity %in% 0 | e$region %in% 0 | e$age_exact %in% "Below 18")), " socio-demo screened not flagged as Quota Met\n"))
  cat(paste0(round(100*sum(e$income %in% "Prefer not to say")/nrow(e), 1), "% socio-demo screened due to PNR income\n"))
  cat(paste0(round(100*sum(e$urbanity %in% 0 | e$region %in% 0)/nrow(e), 1), "% socio-demo screened due to unrecognized zipcode\n"))
  if (all) cat(paste0(round(100*sum(e$age_exact %in% "Below 18")/nrow(e), 1), "% socio-demo screened due to age < 18\n"))
  cat(paste0(sum(!e$Q_TerminateFlag %in% "QuotaMet"), " valid: not quota met or socio-demo screened \n"))
  cat(paste0(sum(e$Q_TerminateFlag %in% "Screened"), " screened after socio-demo\n"))
  if (all) cat(paste0(sum(e$Finished %in% c(TRUE, "TRUE", 1)), " finished\n"))
  if (all) cat(paste0(sum((!is.na(e$Q_TerminateFlag)) & !e$Q_TerminateFlag %in% c("Screened", "QuotaMet")), " unknown Q_TerminateFlag\n"))
  if (all) cat(paste0(round(100*sum(e$Q_TerminateFlag %in% "Screened")/nrow(e), 1), "% screened in total \n"))
  cat(paste0(round(100*sum(e$Q_TerminateFlag %in% "Screened")/sum(!e$Q_TerminateFlag %in% "QuotaMet"), 1), "% screened among valid \n"))
  cat(paste0(round(100*sum(e$Q_TerminateFlag %in% "Screened" & !(e$attention_test %in% "A little"))/sum(!e$Q_TerminateFlag %in% "QuotaMet"), 1), "% screened among valid due to failed attention_test\n"))
  cat(paste0(round(100*sum(e$Q_TerminateFlag %in% "Screened" & e$Q_TotalDuration < 360)/sum(!e$Q_TerminateFlag %in% "QuotaMet"), 1), "% screened among valid due to duration < 360\n"))
  cat(paste0(round(100*sum(e$Q_TerminateFlag %in% "Screened" & !(e$attention_test %in% "A little") & e$Q_TotalDuration < 360)/sum(!e$Q_TerminateFlag %in% "QuotaMet"), 1), "% screened among valid due to both reasons\n"))
  if (all) cat(paste0(sum((e$Q_TerminateFlag %in% "Screened" & (e$attention_test %in% "A little") & e$Q_TotalDuration >= 360) |
                            (is.na(e$Q_TerminateFlag) & ((!e$attention_test %in% "A little") | e$Q_TotalDuration < 360))), " unexplained screened or unexplained non-screened\n"))
  if (all) cat(paste0(sum(is.na(e$Q_TerminateFlag)), " legit: not quota met nor screened out\n"))
  cat(paste0(round(100*sum(!e$Finished %in% c(TRUE, "TRUE", 1))/sum(is.na(e$Q_TerminateFlag)), 1), "% dropout among legit\n"))
  if (all) cat(paste0(round(100*sum(e$Finished %in% c(TRUE, "TRUE", 1) & is.na(e$Q_TerminateFlag))/sum(is.na(e$Q_TerminateFlag)), 1), "% finished among legit\n"))
  cat(paste0(sum(e$Finished %in% c(TRUE, "TRUE", 1) & is.na(e$Q_TerminateFlag)), " final: finished, not quota met nor screened out\n"))
  if (all) cat("Progress among legit\n")
  if (all) cat(decrit(e$Progress[(is.na(e$Q_TerminateFlag))], weight = F))
  if (all) cat(paste0(sum((is.na(e$Q_TerminateFlag)) & e$Finished %in% c(TRUE, "TRUE", 1)), " in final sample: finished and legit\n"))
  cat("Duration in final sample")
  print(decrit(e$Q_TotalDuration[(is.na(e$Q_TerminateFlag)) & e$Finished %in% c(TRUE, "TRUE", 1)]/60, weight = F))
  if (all) {
    cat("Duration in final sample for cut == 1\n")
    print(decrit(e$Q_TotalDuration[e$cut == 1 & (is.na(e$Q_TerminateFlag)) & e$Finished %in% c(TRUE, "TRUE", 1)]/60, weight = F))
    cat("Duration in final sample for cut == 0\n")
    print(decrit(e$Q_TotalDuration[e$cut == 0 & (is.na(e$Q_TerminateFlag)) & e$Finished %in% c(TRUE, "TRUE", 1)]/60, weight = F))
    cat("Duration in final sample for long\n")
    print(decrit(e$Q_TotalDuration[e$long > .42 & (is.na(e$Q_TerminateFlag)) & e$Finished %in% c(TRUE, "TRUE", 1)]/60, weight = F))
    cat("Duration in final sample for short\n")
    print(decrit(e$Q_TotalDuration[e$long < .42 & (is.na(e$Q_TerminateFlag)) & e$Finished %in% c(TRUE, "TRUE", 1)]/60, weight = F))
  }
  print(summary(lm(Q_TotalDuration/60 ~ (long > .42) , data = e, subset = ((is.na(e$Q_TerminateFlag)) & e$Finished %in% c(TRUE, "TRUE", 1)))))
  if (all) print(summary(lm(Q_TotalDuration/60 ~ (long > .42) * cut, data = e, subset = ((is.na(e$Q_TerminateFlag)) & e$Finished %in% c(TRUE, "TRUE", 1)))))
  cat("___________________________________________")
}

weighting <- function(e, country = e$country[1], printWeights = T, variant = NULL, min_weight_for_missing_level = F, trim = T) {
  if (nrow(e) == 0) return(1)
  else {
    if (!missing(variant) & printWeights) print(variant)
    country_variant <- paste0(c(country, variant), collapse = "_") 
    if (!country_variant %in% names(quotas)) {
      warning("No country-variant quotas found, using default variables.")
      country_variant <- ifelse(is.null(variant), "default", paste0("default_", variant)) }
    vars <- quotas[[country_variant]]
    freqs <- list()
    for (v in vars) {
      if (!(v %in% names(e))) warning(paste(v, "not in data"))
      e[[v]] <- as.character(e[[v]], include.missings = T)
      e[[v]][is.na(e[[v]])] <- "NA"
      var <- ifelse(v %in% names(levels_quotas), v, paste(country, v, sep="_"))
      if (!(var %in% names(levels_quotas))) warning(paste(var, "not in levels_quotas"))
      levels_v <- as.character(levels_quotas[[var]])
      levels_v <- levels_v[levels_v != 0]
      missing_levels <- setdiff(levels(as.factor(e[[v]])), levels_v) 
      present_levels <- which(levels_v %in% levels(as.factor(e[[v]]))) 
      if (length(present_levels) != length(levels_v)) warning(paste0("Following levels are missing from data: ", var, ": ", 
                                                                     paste(levels_v[!1:length(levels_v) %in% present_levels], collapse = ', '), " (for ", country, "). Weights are still computed, neglecting this category."))
      prop_v <- pop_freq[[country]][[var]][present_levels]
      if (min_weight_for_missing_level) freq_missing <- rep(0.000001, length(missing_levels))
      else freq_missing <- vapply(missing_levels, function(x) sum(e[[v]]==x), FUN.VALUE = c(0))
      freq_v <- c(prop_v*(nrow(e)-sum(freq_missing)), freq_missing)
      df <- data.frame(c(levels_v[present_levels], missing_levels), freq_v)
      names(df) <- c(v, "Freq")
      freqs <- c(freqs, list(df))
    }
    unweigthed <- svydesign(ids=~1, data=e)
    raked <- rake(design= unweigthed, sample.margins = lapply(vars, function(x) return(as.formula(paste("~", x)))), population.margins = freqs)
    
    if (printWeights) {    print(summary(weights(raked))  )
      print(paste("(mean w)^2 / (n * mean w^2): ", representativity_index(weights(raked)), " (pb if < 0.5)"))
      print(paste("proportion not in [0.25; 4]: ", round(length(which(weights(raked)<0.25 | weights(raked)>4))/ length(weights(raked)), 3), "Nb obs. in sample: ", nrow(e)))
    }
    if (trim) return(weights(trimWeights(raked, lower=0.25, upper=4, strict=TRUE)))
    else return(weights(raked, lower=0.25, upper=4, strict=TRUE))
    
  }
}

prepare <- function(country = "US", scope = "final", fetch = T, convert = T, rename = T, duration_min = if (country != "RU") 360 else 200, pilot = FALSE, weighting = TRUE, remove_id = NULL) {
  print(country)
  sample_name <- paste0(country, if (pilot) "p" else NULL)
  if (is.null(remove_id)) remove_id <- sample_name != "USp"
  if (country != "RU") {
    if (fetch) {
      print(country)
      survey_list <- all_surveys()
      e <- fetch_survey(survey_list$id[survey_list$name == paste0(country, if (pilot) "_pilot" else "_survey")], include_display_order = T, verbose = T, convert = F, col_types = cols("m" = col_character()))
      if (!remove_id) e$ExternalReference <- e$m
      if (!remove_id) e$DistributionChannel <- e$IPAddress
      if (remove_id) e$interview <- grepl("@", e$interview)
      e <- e[,which(!(names(e) %in% c("PSID", "ResponseId", "PID", "tic", "IPAddress", "m")))]
      if (rename) e <- rename_survey(e, pilot = pilot)
      for (v in names(e)) label(e[[v]]) <- c(v = paste0(v, ": ", gsub("\n", "§", label(e[[v]]))))
      write_csv(e, paste0("../data_raw/", sample_name, ".csv"), na = "")
      saveRDS(label(e), paste0("../data_raw/labels/", sample_name, ".rds"))
      e <- read_csv(paste0("../data_raw/", sample_name, ".csv"), guess_max = Inf)
    }
    e <- read_csv(paste0("../data_raw/", sample_name, ".csv"), guess_max = Inf)
    labels <- readRDS(paste0("../data_raw/labels/", sample_name, ".rds"))
    for (v in names(e)) label(e[[v]]) <- labels[[v]]
  } else {
    e <- read_sav("../data_raw/RU.sav")
    e <- e[-c(1:2),]
    for (v in names(rename_ru)) names(e)[names(e) == v] <- rename_ru[v]
    for (v in names(e)) e[[v]] <- as.character(as_factor(e[[v]]))
    e$excluded <- ifelse(e$attention_test %in% c("A little", "Немного") & (n(e$duration) > duration_min), NA, e$attention_test)
    e$progress <- 100    
    e$finished <- e$finished %in% c("Завершен", "Finished")
    for (v in c(variables_well_being, "hh_size", "Nb_children__14", "duration", "revenue_split", "gcs_belief_own")) e[[v]] <- as.numeric(gsub("[^0-9\\.]*", "", e[[v]]))
  }
  
  if (convert) {
    all_na <- c()
    for (v in 1:ncol(e)) if (all(is.na(e[[v]])) & is.na(names(e)[[v]])) all_na <- c(all_na, v)
    e <- e[, setdiff(1:ncol(e), all_na)]
    
    e$fast <- n(e$duration) < duration_min
    label(e$fast) <- paste0("fast: T/F duration < ", duration_min/60, " min")
    e$valid <- !e$excluded %in% "QuotaMet" 
    label(e$valid) <- "valid: T/F Allowed to continue after socio-demos: Not quota met (excluded != QuotaMet)"
    e$legit <- is.na(e$excluded) 
    label(e$legit) <- "legit: T/F Not excluded (not quota met nor screened) (is.na(excluded))"
    e$dropout <- is.na(e$excluded) & !e$finished %in% c(TRUE, "TRUE", 1, "1") 
    label(e$dropout) <- "dropout: T/F Chose to leave the survey (is.na(excluded) & !finished)"
    e$stayed <- e$finished %in% c(TRUE, "TRUE", 1, "1") & !e$excluded %in% "QuotaMet"
    label(e$stayed) <- "stayed: T/F Did not drop out (excluded != QuotaMet & finished)"
    e$final <- is.na(e$excluded) & e$finished %in% c(TRUE, "TRUE", 1, "1") 
    label(e$final) <- "final: T/F In Final sample (!excluded & finished)"
    e$dropout_late <- e$dropout & e$progress >= 30
    label(e$dropout_late) <- "dropout: Respondent who did not complete the survey though was not excluded, and who dropped out after the socio-demographic questions." 
    if (scope %in% names(e)) e <- e[e[[scope]] == T,]
    
    e <- convert(e, country = country, pilot = pilot, weighting = weighting)
    e <- e[,!duplicated(names(e))]
  }
  
  if (weighting) {
    e$weight_country <- e$weight <- weighting(e, country)
    label(e$weight_country) <- "weight_country: [0.25; 4] Weight to adjust to country demographics. Sums to nrow([country]). Quota variables used: quotas$[country], with frequencies pop_freq$[country]."
    label(e$weight) <- "weight: Weight for the international sample: weight_country is rescaled so that each country is weighted according to its adult population. Sums to nrow(all). (Created outside 'prepare')"
    if ("vote" %in% names(e)) e$weight_vote <- weighting(e, country, variant = "vote")
    else e$weight_vote <- e$weight
    label(e$weight_vote) <- "weight_vote: [0.25; 4] Weight to adjust to country demographics. Sums to nrow([country]). Quota variables used: vote, quotas$[country], with frequencies pop_freq$[country]."
    if (any(e$custom_redistr_asked) & !pilot) e <- compute_custom_redistr(e, name = paste0(country, if (pilot) "p"))
  } else {
  }
  
  if (sample_name == "USp") {
    invalid_IDs <- read.csv("../data_ext/invalid_IDs_USp.csv", colClasses = "character")[[1]]
    e <- e[!e$id %in% invalid_IDs, ]
    if (remove_id) e$id <- NA
  }
  
  return(e)
}

define_var_lists <- function() {
  text_support <<- c("Strongly oppose","Somewhat oppose","Indifferent","Somewhat support","Strongly support")
  text_pnr <<- c("Prefer not to say")
  base_solidarity_support <<- c("billionaire_tax", "corporate_tax", "expanding_security_council", "foreign_aid", "debt_relief", "bridgetown", "loss_damage", "ncqg_300bn", "shipping_levy", "aviation_levy")
  variables_solidarity_support <<- paste0("solidarity_support_", base_solidarity_support)
  variables_solidarity_support_order <<- paste0("solidarity_support_order_", base_solidarity_support)
  variables_solidarity_no_commitment <<- c("solidarity_support_billionaire_tax", "solidarity_support_corporate_tax", "solidarity_support_expanding_security_council",  
                                     "solidarity_support_debt_relief", "solidarity_support_bridgetown", "solidarity_support_aviation_levy")
  variables_solidarity_no_info <<- c("solidarity_support_debt_relief", "solidarity_support_aviation_levy")
  variables_solidarity_support_control <<- paste0(variables_solidarity_support, "_control")
  variables_solidarity_support_short <<- paste0(c("solidarity_support_billionaire_tax", "solidarity_support_corporate_tax", "solidarity_support_expanding_security_council", "solidarity_support_foreign_aid", 
                                     "solidarity_support_bridgetown"), "_short")
  variables_wealth_tax_support <<- c("global_tax_support", "hic_tax_support", "intl_tax_support")
  variables_top_tax_support <<- c("top1_tax_support", "top3_tax_support")
  variables_top_tax_support_affected <<- paste0(c("top1_tax_support", "top3_tax_support", "top_tax_support"), "_affected")
  variables_likert <<- c(variables_solidarity_support, variables_top_tax_support, "top_tax_support", variables_top_tax_support_affected, paste0(variables_top_tax_support, "_cut"), "reparations_support", variables_solidarity_support_short)
  variables_yes_no <<- c("ncs_support", "gcs_support", "ics_support", variables_wealth_tax_support, "couple")
  variables_race <<- c("race", "race_white", "race_black", "race_hispanic", "race_asian", "race_native", "race_hawaii", "race_other", "race_pnr")
  variables_home <<- c("home_tenant", "home_owner", "home_landlord", "home_hosted")
  variables_global_movement <<- c("global_movement_no", "global_movement_spread", "global_movement_demonstrate", "global_movement_strike", "global_movement_donate")
  variables_global_movement_all <<- c(variables_global_movement, "global_movement_support", "global_movement_part")
  variables_why_hic_help_lic <<- c("why_hic_help_lic_responsibility", "why_hic_help_lic_interest", "why_hic_help_lic_duty", "why_hic_help_lic_none")
  variables_custom_redistr <<- c("custom_redistr_satisfied", "custom_redistr_skip")
  variables_custom_redistr_param <<- c("custom_redistr_winners", "custom_redistr_losers", "custom_redistr_degree")
  variables_custom_redistr_most <<- c(variables_custom_redistr_param, "custom_redistr_income_min", "custom_redistr_transfer", "custom_redistr_self_lose", variables_custom_redistr)
  variables_variant <<- c("variant_split", "variant_warm_glow", "variant_realism", "variant_ncqg_maritime", "variant_radical_redistr", "variant_ics", "variant_sliders", "variant_radical_transfer", 
                          "variant_synthetic", "variant_comprehension", "variant_belief", "variant_field", "variant_sliders", "variant_wealth_tax")
  variables_binary <<- c(variables_race[-1], variables_home, variables_global_movement, variables_why_hic_help_lic, variables_custom_redistr)
  variables_duration <<- c("duration", "duration_consent", "duration_socios_demos", "duration_field", "duration_conjoint", "duration_global_tax", "duration_warm_glow_substitute", "duration_gcs", 
                           "duration_ics", "duration_warm_glow_realism", "duration_ncqg_maritime", "duration_wealth_tax", "duration_preferred_transfer_mean", "duration_radical_redistr", 
                           "duration_custom_redistr", "duration_well_being", "duration_scenarios_tax", "duration_end", "duration_extra", "duration_main_questions", "duration_feedback")
  base_split_many_global <<- c("education_healthcare", "renewables_adaptation", "loss_damage", "forestation")
  base_split_many_domestic <<- c("education", "healthcare", "defense", "deficit_reduction", "justice_police", "pensions", "welfare", "infrastructure", "tax_reduction")
  base_split_many <<- c(paste0("domestic_", base_split_many_domestic), paste0("global_", base_split_many_global))
  base_split_few <<- rev(c("domestic_education_healthcare", "domestic_welfare", "domestic_tax_reduction", "domestic_deficit_reduction", "global"))
  variables_split_few <<- paste0("revenue_split_few_", base_split_few)
  variables_split_many_domestic <<- paste0("revenue_split_many_domestic_", base_split_many_domestic)
  variables_split_many_global <<- paste0("revenue_split_many_global_", base_split_many_global)
  variables_split_many <<- c(variables_split_many_global, variables_split_many_domestic)
  variables_split_many_order <<- paste0("revenue_split_many_order_", base_split_many)
  variables_split_few_order <<- paste0("revenue_split_few_order_", base_split_few)
  variables_random_order <<- c(variables_solidarity_support_order, variables_split_few_order, variables_split_many_order)
  list_random_order <<- list("solidarity_support_" = base_solidarity_support, "revenue_split_few_" = base_split_few, "revenue_split_many_" = base_split_many)
  variables_split_few_by_order <<- paste0("revenue_split_few_order_", 1:5)
  variables_split_many_by_order <<- paste0("revenue_split_many_order_", 1:5)
  variables_solidarity_support_by_order <<- paste0("solidarity_support_order_", 1:length(base_solidarity_support))
  variables_split_few_agg <<- paste0(variables_split_few, "_agg")
  variables_split_many_domestic_agg <<- paste0(variables_split_many_domestic, "_agg")
  variables_split_many_global_agg <<- paste0(variables_split_many_global, "_agg")
  variables_split_many_agg <<- paste0(variables_split_many, "_agg")
  variables_maritime_split <<- rev(c("maritime_split_ldc", "maritime_split_companies", "maritime_split_decarbonization"))
  variables_split <<- c(variables_split_few, variables_split_many, variables_maritime_split)
  variables_split_agg <<- c(variables_split_few_agg, variables_split_many_agg)
  variables_numeric <<- c(variables_duration, "hh_size", "Nb_children__14", "donation", "gcs_belief_us", "gcs_belief_own", variables_split)
  variables_gcs_belief <<- c("gcs_belief_own", "gcs_belief_us")
  variables_ics <<- rev(c("ics_high_color_support", "ics_high_support", "ics_mid_support", "ics_low_support"))
  variables_gcs_all <<- c("gcs_support", variables_gcs_belief)
  variables_gcs_ics <<- c("gcs_support", variables_ics) 
  variables_gcs_ics_all <<- c("gcs_support", variables_gcs_belief, variables_ics)
  variables_ncs_gcs_ics <<- c("ncs_support", "gcs_support", variables_ics)
  variables_ncs_gcs_ics_control <<- c("ncs_support", "gcs_support_control", variables_ics)
  variables_ncs_gcs_ics_all <<- c("ncs_support", "gcs_support", variables_gcs_belief, variables_ics)
  variables_ncs_gcs_ics_all_control <<- c("ncs_support", "gcs_support_control", variables_gcs_belief, variables_ics)
  variables_well_being <<- c("well_being_gallup_0", "well_being_wvs_0", "well_being_gallup_1", "well_being_wvs_1")
  variables_transfer_how <<- c("transfer_how_agencies", "transfer_how_govt_conditional", "transfer_how_govt_unconditional", "transfer_how_local_authorities", 
                              "transfer_how_ngo", "transfer_how_social_protection", "transfer_how_cash_unconditional")
  variables_sustainable_future <<- c("sustainable_future_a", "sustainable_future_s", "sustainable_future_b")
  variables_radical_redistr <<- c(variables_top_tax_support, "sustainable_future", "convergence_support", "global_movement_support", "vote_intl_coalition", "reparations_support", "my_tax_global_nation")
  variables_group_defended_5 <<- c("universalist", "antispecist", "humanist", "nationalist", "individualist")
  variables_group_defended_4 <<- c("antispecist", "humanist", "nationalist", "individualist")
  variables_group_defended_3 <<- c("universalist", "nationalist", "individualist")
  variables_field <<- paste0(c("wish", "issue", "concerns", "injustice"), "_field")
  variables_field_all <<- c(variables_field, "comment_field")
  variables_conjoint_domains <<- c("F-1-1", "F-1-2", "F-1-3", "F-1-4", "F-1-5")
  variables_conjoint_policies_1 <<- c("F-1-1-1", "F-1-1-2", "F-1-1-3", "F-1-1-4", "F-1-1-5")
  variables_conjoint_policies_2 <<- c("F-1-2-1", "F-1-2-2", "F-1-2-3", "F-1-2-4", "F-1-2-5")
  variables_conjoint_policies <<- c("F-1-1-1", "F-1-1-2", "F-1-1-3", "F-1-1-4", "F-1-1-5", "F-1-2-1", "F-1-2-2", "F-1-2-3", "F-1-2-4", "F-1-2-5")
  variables_conjoint_policies_original <<- paste0(variables_conjoint_policies, "_original")
  correct_policies <<- c("36" = "econ_issues2",
                        "Mindestquote" = "-",
                        "Milliarden" = "econ_issues3",
                        "Geburt" = "society_issues2",
                        "Überstunden" = "tax_system1",
                        "aislamiento" = "-",
                        "Millionärssteuer" = "foreign_policy1",
                        "28" = "tax_system2",
                        "cartels" = "society_issues3",
                        "Zones" = "climate_pol2",
                        "jeunes" = "tax_system2",
                        "Défiscaliser" = "tax_system1",
                        "moteur" = "climate_pol1")
  variables_conjoint_all <<- c(variables_conjoint_domains, variables_conjoint_policies)
  variables_conjoint_consistency <<- c("consistent_conjoints", paste0(c("consistent_conjoint_", "leaning_conjoint_"), c(1,1,2,2)))
  variables_conjoint_consistency_strict <<- paste0(variables_conjoint_consistency, "_strict")
  variables_conjoint_consistency_party <<- paste0(variables_conjoint_consistency, "_party")
  variables_conjoint_consistency_party_strict <<- paste0(variables_conjoint_consistency, "_party_strict")
  variables_conjoint_consistency_all <<- c(variables_conjoint_consistency, variables_conjoint_consistency_strict, variables_conjoint_consistency_party, variables_conjoint_consistency_party_strict)

  {
  
}
   keywords <<- c("money" = "money|inflation|price|wage|wealth|income|salar|finance|cost|financial|afford|illionaire|expensive",
                 "relationships" = "relationship|husband|wife|love|partner|emotion",
                 "job" = "business|work|employ|job",
                 "inequality" = "poverty|inequalit|poor|social justice",
                 "global_inequality" = "global poverty|global inequal|hunger|drinking water|starv",
                 "health" = "health|sick|disease|NHS|medica", 
                 "immigration" = "migration|migrant|asylum|refugee|alien",
                 "corruption" = "corruption",
                 "environment" = "environment|climat|pollution|warming|drought",
                 "security" = "safe|murder|crime|criminal|fraud|rape|terrorism",
                 "discrimination" = "gender|raci|scrimination|women|xenophob|LGB|machism|antisemit",
                 "rights" = "freedom|rights|democra|dictator",
                 "happiness" = "happiness|happy|serenity|peace of mind|tranquility|inner peace|relax",
                 "war_peace" = "peace|war|WW",
                 "taxes_welfare" = "tax|social benefit|social security",
                 "far_right_criticism" = "Trump|AfD|populist|far right|radical right|extreme right|tariff| PiS |fascism",
                 "mistrust" = "social division|social cohesion|media|fake news",
                 "animals" = "animal",
                 "religion" = "religion| god|self injustice|self-injustice|theism|disbelief",
                 "housing" = "hous|apartment|real estate|mortgage",
                 "education" = "education|school|exam|universit",
                 "old_age" = "old age|pension|retire| aging| ageing",
                 "family" = "family|child|daughter| son|parent|mother|father|loved ones|kids",
                 "global_issue" = "world|humanity|foreign|countries|Ukraine|Gaza|Palestin|Hamas|Israel|Yemen|Sudan|middle east|Iran|geopol",
                 "own_country" = "country|German|Saudi|France|French|Ital|Poland|Polish|Spain|Spanish| UK|U.K.|Great Britain|England|British|Japan|Russia|America|U.S.| USA|United States", 
                 "nothing" = "^nothing$|^no$|^.$|^-$|^do not have$|^nothing in particular$|^None$|^I don't know$|^I would not know$",
                 "economy" = "econom|growth",
                 "media" = "internet|media",
                 "trump" = "Trump",
                 "tariff" = "tariff|customs dut|custom dut",
                 "gaza" = "Palestine|Gaza",
                 "car" = " car",
                 "mental" = " mental |mental health",
                 "sport" = "sport|soccer",
                 "holiday" = "travel|vacation|holiday| rest",
                 "time" = " time|leisure",
                 "politics" = "politic",
                 "millionaire" = "illionaire",
                 "inflation" = "inflation|rising price|cost of living",
                 "abortion" = "abort", 
                 "stock" = "investment|asset|stock",
                 "birthrate" = "birth rate|birthrate",
                 "government" = "government|president|PSOE|Sanchez|Sánchez|Liberal Democratic Party|LDP|Komeito|Tusk|Nawrocki| PO |Macron|Trump|Meloni|Starmer|Labour",
                 "hunger" = "hunger",
                 "stability" = "stability|stabl",
                 "wage" = "wage|salar",
                 "youth" = "young|youth") 
  variables_field_keyword <<- paste0("field_keyword_", names(keywords))
  variables_field_keyword_main <<- paste0("field_keyword_", c("money", "health", "own_country", "family", "war_peace", "job", "nothing", "government", "economy", "inflation", "global_issue", "inequality",
                                                         "taxes_welfare", "immigration", "security", "far_right_criticism", "environment", "old_age", "rights", "discrimination", "housing", "trump", "happiness", "relationships"))
  keywords_labels <<- c("money" = "Money; own income; cost of living; inflation",
                        "relationships" = "Relationships; love; emotions", 
                        "job" = "Work; (un)employment; business",
                        "inequality" = "Poverty; inequality",
                        "global_inequality" = "Global poverty; hunger; global inequality",
                        "health" = "Health; healthcare system", 
                        "immigration" = "Criticism of immigration; national preference",
                        "corruption" = "Corruption; criticism of the government",
                        "environment" = "Environment; climate change",
                        "security" = "Security; violence; crime; judicial system",
                        "discrimination" = "Discrimination; gender inequality; racism; LGBT",
                        "rights" = "Rights; democracy; freedom; slavery",
                        "happiness" = "Happiness; peace of mind", 
                        "war_peace" = "War; peace",
                        "taxes_welfare" = "Tax system; welfare benefits; public services",
                        "far_right_criticism" = "Criticism of far right; Trump; tariffs",
                        "mistrust" = "Social division; fake news; (social) media",
                        "animals" = "Animal welfare",
                        "religion" = "Religion; sin; God",
                        "housing" = "Housing",
                        "education" = "Education",
                        "old_age" = "Old age; retirement; ageing society",
                        "family" = "Family; children; childcare", 
                        "global_issue" = "International issues",
                        "own_country" = "Own country referred", 
                        "other" = "Other topic; unclear; vague",
                        "nothing" = "Nothing; don't know; empty",
                        
                        "economy" = "Economy", 
                        "media" = "Media",
                        "trump" = "Trump",
                        "tariff" = "Tariffs",
                        "gaza" = "Palestine",
                        "car" = "Car",
                        "mental" = "Mental health",
                        "sport" = "Sport",
                        "holiday" = "Holiday; travel",
                        "time" = "Time; more free time", 
                        "politics" = "Politics",
                        "millionaire" = "Millionaire; billionaire",
                        "inflation" = "Inflation; cost of living",
                        "abortion" = "Abortion", 
                        "stock" = "Stock; investment",
                        "birthrate" = "Birthrate",
                        "government" = "Government; president",
                        "hunger" = "Hunger",
                        "stability" = "Stability", 
                        "wage" = "Wage",
                        "youth" = "Youth")
  field_names <<- c("Cost of Living / Inflation / Prices / Own level of income" = "money",
                    "Love / Relationships" = "relationships",
                    "Employment / Unemployment / Job Security" = "job",
                    "Income Inequality / Poverty / Wealth Distribution" = "inequality",
                    "Inequality at the inetrnational level / Hunger or poverty in poor countries" = "global_inequality",
                    "Health (Personal or Public) / Healthcare" = "health",
                    "Immigration / Illegal Immigration" = "immigration",
                    "Corruption / Distrust of government" = "corruption",
                    "Climate Change / Environment" = "environment",
                    "Violence / Crime / Security / Law and Order" = "security",
                    "Discrimination / Racism / Gender Inequality" = "discrimination",
                    "Freedom / Rights / Civil Liberties / Slavery" = "rights",
                    "Happiness / Personal Wellbeing" = "happiness",
                    "War / Peace" = "war_peace",
                    "Taxes / Tax System / Social Security / Welfare benefits / Public services" = "taxes_welfare",
                    "Criticism of far right policies / Criticism misinformation Donald Trump" = "far_right_criticism",
                    "Misinformation / Media / Social Trust" = "mistrust",
                    "Animals" = "animals",
                    "Religion" = "religion",
                    "Housing / Homelessness" = "housing",
                    "Education / Cost of Education / Access to Education" = "education",
                    "Retirement / Older age" = "old_age",
                    "Family / Children" = "family",
                    "Global issue / International issue" = "global_issue",
                    "Own country" = "own_country",
                    "Other / Not Sure / Miscellaneous" = "other",
                    "Empty / Nothing in particular" = "nothing")
  variables_field_gpt <<- paste0("field_gpt_", field_names)
  variables_field_manual <<- paste0("field_manual_", field_names)
  
  keywords_comment <<- c("good" = "good|great|amazing|best survey| fun|love|enjoy",
                         "interesting" = "interest|thought provoking|food for though|informative|learn",
                         "thanks" = "thank",
                         "difficult" = "difficult|confus",
                         "nothing" = "no comment|nothing in particular|^nothing$|^none$",
                         "empty" = "^$",
                         "corruption" = "corrupt")
  variables_comment_keyword <<- paste0("comment_keyword_", names(keywords_comment))
  keywords_comment_labels <<- c("good" = "Compliment",
                                "interesting" = "Interesting",
                                "thanks" = "Thank",
                                "difficult" = "Difficult",
                                "nothing" = "Nothing",
                                "empty" = "Empty",
                                "corruption" = "Corruption")
  comment_names <<- c("Nothing / No comment" = "nothing",
                      "Thank you" = "thanks",
                      "Praise survey" = "praise",
                      "Criticize survey" = "criticize",
                      "Confusing/difficult" = "difficult",
                      "Pro global redistribution" = "pro_global_redistr",
                      "Doubt global redistribution" = "anti_global_redistr",
                      "Pro climate action" = "pro_climate",
                      "Doubt climate action" = "anti_climate",
                      "Other / Vague / Unclassifiable" = "other")
  variables_comment_gpt <<- paste0("comment_gpt_", comment_names)
  variables_comment_manual <<- paste0("comment_manual_", comment_names)
  rename_ru <<- c("timeStart" = "date", "timeFinish" = "date_end", "surveyDuration" = "duration", "surveyId" = "id", "surveyFinishStatus" = "finished", "age" = "age_exact", 
                 "home_1" = "home_tenant", "home_2" = "home_owner", "home_3" = "home_landlord", "home_4" = "home_hosted",
                 "support_council_treated_r1" = "solidarity_support_expanding_security_council_control", "support_billionaire_tax_treated_r2" = "solidarity_support_billionaire_tax_treated", "support_corporate_tax_treated_r3" = "solidarity_support_corporate_tax_treated", "support_foreign_aid_treated_r4" = "solidarity_support_foreign_aid_treated", 
                 "support_debt_relief_treated_r5" = "solidarity_support_debt_relief_treated", "support_bridgetown_treated_r6" = "solidarity_support_bridgetown_treated", "support_aviation_levy_treated_r7" = "solidarity_support_aviation_levy_treated", "support_loss_damage_treated_r8" = "solidarity_support_loss_damage_treated", "support_ncqg_300bn_treated_r9" = "solidarity_support_ncqg_300bn_treated", "support_shipping_levy_treated_r10" = "solidarity_support_shipping_levy_treated", 
                 "support_billionaire_tax_control_r1" = "solidarity_support_billionaire_tax_control", "support_corporate_tax_control_r2" = "solidarity_support_corporate_tax_control", "support_foreign_aid_control_r3" = "solidarity_support_foreign_aid_control", 
                 "support_debt_relief_control_r4" = "solidarity_support_debt_relief_control", "support_bridgetown_control_r5" = "solidarity_support_bridgetown_control", "support_aviation_levy_control_r9" = "solidarity_support_aviation_levy_control", "support_loss_damage_control_r6" = "solidarity_support_loss_damage_control", "support_ncqg_300bn_control_r7" = "solidarity_support_ncqg_300bn_control", "support_shipping_levy_control_r8" = "solidarity_support_shipping_levy_control", 
                 "transfer_how_agencies_r1" = "transfer_how_agencies", "transfer_how_govt_conditional_r2" = "transfer_how_govt_conditional", "transfer_how_govt_unconditional_r3" = "transfer_how_govt_unconditional", "transfer_how_local_authorities_r4" = "transfer_how_local_authorities", "transfer_how_ngo_r5" = "transfer_how_ngo", "transfer_how_social_protection_r6" = "transfer_how_social_protection", "transfer_how_cash_unconditional_r7" = "transfer_how_cash_unconditional", 
                 "why_hic_help_lic_1" = "why_hic_help_lic_responsibility", "why_hic_help_lic_2" = "why_hic_help_lic_interest", "why_hic_help_lic_3" = "why_hic_help_lic_duty", "why_hic_help_lic_4" = "why_hic_help_lic_none")
  relevel_ru <<- list("gender" = c("Женщина" = "Woman", "Мужчина" = "Man"),
                     "foreign" = c("Нет," = "No, I was born in this country and my parents too", "один" = "Not me but one of my parents was born in a foreign country", "оба" = "Not me but both my parents were born in a foreign country", "Да," = "Yes, I was born in a foreign country"),
                     "income" = c("менее 35 000 руб." = "less than $100", "от 35 001 руб. до 50 000 руб." = "between $100 and $200", "от 50 001 руб. до 55 000 руб." = "between $201 and $250", "от 55 001 руб. до 60 000 руб." = "between $251 and $300", "от 60 001 руб. до 75 000 руб." = "between $301 and $400", 
                                  "от 75 001 руб. до 85 000 руб." = "between $401 and $500", "от 85 001 руб. до 100 000 руб." = "between $501 and $600", "от 100 001 руб. до 120 000 руб." = "between $601 and $700", "от 120 001 руб. до 130 000 руб." = "between $701 and $750", "от 130 001 руб. до 145 000 руб." = "between $751 and $800", 
                                  "от 145 001 рублей до 190 000 руб." = "between $801 and $900", "более 190 000 руб." = "more than $900", "Предпочитаю не говорить" = "PNR"),
                     "education" = c("1–4" = "0-1 Primary or less", "5–9" = "2 Medium school", "неполное; 10–11" = "2 Some high school", "ЕГЭ" = "3 High school diploma", "профессиональное" = "3-4 Vocational training", "Специалитет" = "5 Short-cycle tertiary", "Бакалавр" = "6 Bachelor's", "Магистр" = "7-8 Master's or higher"),
                     "employment_status" = c("Полная занятость" = "Full-time employed", "Частичная занятость" = "Part-time employed", "Самозанятость" = "Self-employed", "Студент" = "Student", "Пенсионер" = "Retired", "Безработный" = "Unemployed (searching for a job)", "Неактивный" = "Inactive (not searching for a job)"),
                     "sustainable_future_a" = c("A" = "Scenario A", "B" = "Scenario B"), "sustainable_future_b" = c("A" = "Scenario A", "B" = "Scenario B"),
                     "attention_test" = c("Совсем немного" = "Not at all", "Немного" = "A little", "Много" = "A lot", "Очень много" = "A great deal"),
                     "gcs_comprehension" = c("увеличатся" = "increase", "не изменятся" = "not be affected", "снизятся" = "decrease"),
                     "my_tax_global_nation" = c("Абсолютно согласен" = "Strongly agree", "Согласен" = "Agree", "Ни согласен, ни не согласен" = "Neither agree nor disagree", "Не согласен" = "Disagree", "Абсолютно не согласен" = "Strongly disagree"),
                     "group_defended" = c("Люди и животные" = "Sentient beings", "Люди$" = "Humans", "Мои соотечественники" = "Fellow citizens", "моей среды" = "Community (region, gender...)", "я сам" = "Family and self"))
  for (v in c("couple", "ncs_support", "gcs_support", "ics_mid_support", "ics_low_support", "ics_high_color_support", "ics_high_support", "global_tax_support", "hic_tax_support", "intl_tax_support", 
              "convergence_support", "global_movement")) relevel_ru[[v]] <<- c("Да" = "Yes", "Нет" = "No")
  for (v in c("likely_solidarity_treated", "likely_solidarity_control", "millionaire")) relevel_ru[[v]] <<- c("Очень маловероятно" = "Very unlikely", "Маловероятно" = "Unlikely", "Вероятно" = "Likely", "Очень вероятно" = "Very likely", "Я уже миллионер" = "I am already a millionaire")
  for (v in c(variables_solidarity_support_control, paste0(variables_solidarity_support, "_treated"), "top1_tax_support", "top3_tax_support")) relevel_ru[[v]] <<- c("Категорически против" = "Strongly oppose", "В некоторой степени против" = "Somewhat oppose", "Равнодушен" = "Indifferent", "В некоторой степени поддерживаю" = "Somewhat support", "Решительно поддерживаю" = "Strongly support")
  for (v in c(variables_transfer_how)) relevel_ru[[v]] <<- c("Неверный способ" = "A wrong way", "Приемлемый способ" = "An acceptable way", "Правильный способ" = "A right way", "Лучший способ" = "The best way")
  
  variables_interest <<- c(variables_solidarity_support, "wealth_tax_support", "top_tax_support", "reparations_support", "ncs_support", "gcs_support", "ics_support", "convergence_support",
                          variables_global_movement, variables_why_hic_help_lic, "revenue_split_few_global", variables_transfer_how, "sustainable_future", "humanist", "universalist", 
                          "individualist", "nationalist", "ncqg", "vote_intl_coalition", "my_tax_global_nation", "ncqg_fusion",  "share_solidarity_supported", "share_solidarity_opposed", "share_solidarity_diff", "share_solidarity_ratio")
  variables_sociodemos_all <<- c("gender", "age_exact", "foreign", "foreign_born_family", "foreign_born", "foreign_origin", "couple", "hh_size", "Nb_children__14", "race", "income", "income_quartile", "income_exact", "education_original", "education", "education_quota", 
                                 "employment_status", "employment_agg", "working", "retired_or_not_working", "employment_18_64", "urbanity", "region", "owner", "millionaire", "nationality_SA", "voted", "vote")
  variables_quotas_base <<- c("man", "age_factor", "income_quartile", "education", "urbanity", "region") 
  variables_socio_demos <<- c(variables_quotas_base, "millionaire_agg", "couple", "employment_agg", "vote_factor")
  variables_sociodemos <<- c("man", "age_factor", "income_factor", "education_factor", "urbanity_factor", "region_factor", "millionaire_factor", "couple", "employment_agg", "vote_factor")
  control_variables <<- c("vote_factor", "man", "age_factor", "income_factor", "education_factor", "urbanity_factor", "millionaire_factor", "couple", "employment_agg", "foreign_born", "country_name", "country_region")
  control_variables_lmg <<- c("vote_factor", "voted", "well_being", "gender", "age_exact", "income_decile", "education_original", "urbanity_factor", "millionaire", "couple", "employment_status", "foreign", "hh_size", "Nb_children__14", "owner", "country_name", "country_region")
  control_variables_lmg_few <<- c("vote_factor", "gender", "age", "income_factor", "education_factor", "urbanity_factor", "millionaire_agg", "country_name", "country_region")
  variables_politics <<- c("voted", "vote", "vote_agg", "group_defended")
  variables_vote <<- c("voted", "voted_original", "vote_original", "vote", "vote_agg", "vote_agg_factor", "vote_factor", "vote_voters", "vote_group", "vote_major", "vote_major_voters", "vote_major_candidate", "vote_leaning")
  covariates <<- c("country_name", "man", "age_factor", "income_quartile", "millionaire_agg", "education", "urban", "couple", "employment_agg", "voted", "vote_agg")
}
define_var_lists()

create_item <- function(var, new_var = var, labels, df, grep = FALSE, keep_original = FALSE, missing.values = NA, values = names(labels), annotation = NULL) {
  if (length(var) > 1) { 
    for (v in 1:length(var)) df <- create_item(var[v], new_var = new_var[v], df = df, labels = labels, grep = grep, missing.values = missing.values, values = values, annotation = NULL)
  } else { if (var %in% names(df)) {
    if (keep_original) df[[paste0(var, "_original")]] <- df[[var]]
    temp <- NA
    for (i in seq(labels)) temp[if (grep) grepl(values[[i]], df[[var]]) else df[[var]] %in% values[[i]]] <- labels[i] 
    temp[is.na(df[[var]])] <- NA
    df[[new_var]] <- as.item(temp, labels = labels, grep = grep, missing.values = missing.values, annotation = if (is.null(annotation)) paste0(var, ": [",
                             paste(sapply(names(labels), function(i) paste0(labels[i], ": ", i)), collapse = "; "), sub("[^:]*: ", "] ", Label(df[[var]]))) else annotation) 
    if (is.character(labels)) df[[new_var]] <- as.factor(df[[new_var]])
    if (is.character(labels) & !is.null(annotation)) label(df[[new_var]]) <- annotation
  }  }
  return(df)
}

interpole_world_income <- function(rev, current, new) {
  e <- 1
  while (e <= 1001 && current[e] < rev) {
    e <- e + 1
  }
  if (e == 1002) {
    return(new[1001])
  } else if (e == 1) {
    return(new[1])
  } else {
    return((new[e] - new[e-1]) * (rev - current[e-1]) / (current[e] - current[e-1]) + new[e-1])
  }
}

tax_rates_custom_redistr <- function(future, current = current_inc, at = seq(0, 1e5, 100), marginal = FALSE, fct_income = T) {
  quantiles <- if (fct_income) 1:1001 else at
  effective_rates_quantiles <- 1 - (future/current)[quantiles]
  effective_rates <- sapply(at, function(y) interpole_world_income(y, current, effective_rates_quantiles))
  if (fct_income) { marginal_rates <- 1 - (sapply(at + 1, function(y) interpole_world_income(y, current, future)) - sapply(at, function(y) interpole_world_income(y, current, future)))
  } else marginal_rates <- 1 - (future[at+1] - future[at])/(current[at+1] - current[at])
  if (max(at) > max(current) || (!fct_income & max(at) > 1001)) warning("Some of 'at' values out of bounds.")
  if (marginal) { return(marginal_rates)
  } else { if (fct_income) return(effective_rates) else return(effective_rates_quantiles) }
}

world_income_after_tax <- function(tax = NULL, thresholds = NULL, additional_rates = NULL, current = current_inc) {
  if (tax == "top1") thresholds <- 120e3
  if (tax == "top3") thresholds <- c(80e3, 120e3, 1e6)
  if (tax == "approx_mean") thresholds <- c(25e3, 40e3)
  if (tax == "top1") additional_rates <- .15
  if (tax == "top3") additional_rates <- c(.15, .15, .15)
  if (tax == "approx_mean") additional_rates <- c(.07, .09)
  future <- current
  for (k in 1:length(thresholds)) future <- future - additional_rates[k]*pmax(0, current - thresholds[k])
  return(future)
}

algo_dis_av <- function(winners, non_losers, degree, current = c(0, round(thousandile_world_disposable_inc)), verbose = FALSE) {
  income_threshold_winners <- current[winners + 1]
  income_threshold_losers <- current[non_losers + 1]
  
  new <- current
  for (i in 1:winners) new[i] <- pmax(current[i], income_threshold_winners)
  for (i in (winners + 1):non_losers) new[i] <- current[i]
  for (i in (non_losers + 1):1001) new[i] <- pmin(current[i], income_threshold_losers)
  future <- new
  L <- sum(pmax(0, income_threshold_winners - current))
  R <- sum(pmax(0, current[1:1000] - income_threshold_losers))
  min_1 <- ifelse(L <= R, 0, non_losers)
  max_1 <- ifelse(L <= R, winners-1, 1000)
  min_2 <- ifelse(L <= R, non_losers, 0)
  max_2 <- ifelse(L <= R, 1000, winners-1)
  for (i in min_1:max_1) future[i+1] <- current[i+1] + degree/10 * (future[i+1] - current[i+1])
  for (i in min_2:max_2) future[i+1] <- future[i+1] - (1 - min(L/max(1e-9, R), R/max(1e-9, L))) * (future[i+1] - current[i+1])
  for (i in min_2:max_2) future[i+1] <- current[i+1] + degree/10 * (future[i+1] - current[i+1])
  demogrant <- if (winners > 0) 2*(min(L, R) * (degree/10) + sum(current[1:winners]))/winners - income_threshold_winners else 0
  affine <- TRUE
  for (i in 0:(winners-1)) {
    if (winners > 0) new[i+1] <- demogrant + (i/winners) * (income_threshold_winners - demogrant)
    if (i > 0 && new[i+1] < current[i+1]) affine <- FALSE
    if (i > 0 && new[i] - current[i] < new[i+1] - current[i+1]) affine <- FALSE
  }
  if (affine) for (i in 0:winners) future[i+1] <- new[i+1]
  if (verbose) return(paste0("L: ", round(L), "   R: ", round(R), "   demogrant: ", round(future[1]/12), " $/month   transfer: ", round(100*sum(future[1:winners] - current[1:winners])/sum(current[1:1000]), 1) , 
                                       "%   income_threshold_winners: ", income_threshold_winners, "   sum(current[1:winners]):  ", sum(current[1:winners])))
  return(future)
}

compute_custom_redistr <- function(df = e, name = NULL, return = "df") { 
  current <- c(0, round(thousandile_world_disposable_inc))
  for (v in paste0("custom_redistr_", c("transfer", "future_income", "income_min", "self_lose", "self_gain", "satisfied_touched", "untouched"))) df[[v]] <- NA
  futures <- matrix(NA, ncol = 1001, nrow = nrow(df))
  
  for (k in 1:nrow(df)) {
    winners <- 10*df$custom_redistr_winners[k]
    non_losers <- 1000 - 10*df$custom_redistr_losers[k]
    degree <- df$custom_redistr_degree[k]
    df$custom_redistr_current_income[k] <- df$income_exact[k]/ifelse(df$couple[k] > 0, 2, 1) * as.numeric(features["period_custom", languages_country[[df$country[k]]][1]]) * as.numeric(features["unit", languages_country[[df$country[k]]][1]])
    label(df$custom_redistr_current_income) <- "custom_redistr_current_income: Numerical. Individualized income (in $/year), not accounting for children (i.e. income_exact / ifelse(couple, 2, 1) * conversion_$)."
    df$income_exact_thousandile_world[k] <- min(c(1000, which(df$custom_redistr_current_income[k] < current)))
    label(df$income_exact_thousandile_world) <- "income_exact_thousandile_world: 0-1000. Thousandile of world disposable income of custom_redistr_current_income (individualized income_exact)."
    if (!is.na(winners)) {
      future <- algo_dis_av(winners, non_losers, degree, verbose = (return == "verbose"))
      
      df$custom_redistr_income_min[k] <- future[1]/12
      label(df$custom_redistr_income_min) <- "custom_redistr_income_min: Numerical. Minimum world income from custom redistribution ($/month)."
      df$custom_redistr_future_income[k] <- interpole_world_income(df$custom_redistr_current_income[k], current, future) 
      label(df$custom_redistr_future_income) <- "custom_redistr_future_income: Numerical. Future income of respondent (current: custom_redistr_current_income) after custom redistribution ($/year)."
      df$custom_redistr_self_gain[k] <- df$custom_redistr_future_income[k] > df$custom_redistr_current_income[k]
      label(df$custom_redistr_self_gain) <- "custom_redistr_self_gain: T/F. Respondent's income increases with custom redistribution."
      df$custom_redistr_self_lose[k] <- df$custom_redistr_future_income[k] < df$custom_redistr_current_income[k]
      label(df$custom_redistr_self_lose) <- "custom_redistr_self_lose: 0/100. Respondent's income decreases with custom redistribution."
      df$custom_redistr_self_unaffected[k] <- df$custom_redistr_future_income[k] == df$custom_redistr_current_income[k]
      label(df$custom_redistr_self_unaffected) <- "custom_redistr_self_unaffected: T/F. Respondent's income unaffected with custom redistribution."
      df$custom_redistr_transfer[k] <- 100*sum(future[1:winners] - current[1:winners])/sum(current[1:1000]) 
      label(df$custom_redistr_transfer) <- "custom_redistr_transfer: Numerical. Transfer from rich to poor due to custom redistribution (% of world income)."
      futures[k, ] <- future 
    }
  }
  df$custom_redistr_transfer_ceiling <- ceiling(df$custom_redistr_transfer)
  df <- create_item(var = "custom_redistr_transfer_ceiling", df = df, values = list(0, 1, 2:3, 4:5, 6:10, 10:100), labels = c("0" = 0, "0% to 2%" = 1, "2% to 4%" = 3, "4% to 5%" = 4.5, "5% to 10%" = 7.5, "More than 10%" = 17), annotation = "custom_redistr_transfer_ceiling: 0/0-2/2-4/4-5/5-10/>5 Transfer (in % of world income) implied by the custom redistribution.")
  df$custom_redistr_income_min_ceiling <- ceiling(df$custom_redistr_income_min)
  df <- create_item(var = "custom_redistr_income_min_ceiling", df = df, values = list(0:50, 51:150, 151:250, 251:350, 351:451, 451:2000), labels = c("$0 to $50" = 25, "$50 to $150" = 100, "$150 to $250" = 200, "$250 to $350" = 300, "$350 to $450" = 400, "More than $450" = 600), annotation = "custom_redistr_income_min_ceiling: 0-50/50-150/150-250/250-350/350-450/>450 Transfer (in $/month) implied by the custom redistribution.")
  df <- create_item(var = "custom_redistr_winners", new_var = "custom_redistr_winners_agg", df = df, values = list(0:34, c(35:49, 40.1), c(50:64, 60.1), 65:100), labels = c("Less than 35%" = 10, "35% to 49%" = 40, "50% to 64%" = 60, "65% or more" = 80), annotation = "custom_redistr_income_winners_agg: Aggregate version of custom_redistr_winners.")
  df <- create_item(var = "custom_redistr_losers", new_var = "custom_redistr_losers_agg", df = df, values = list(0:8, c(9:15, 10.1), c(16:21, 20.1), 22:30, 31:100), labels = c("Less than 9%" = 5, "9% to 15%" = 10, "16% to 21%" = 20, "22% to 30%" = 26, "More than 30%" = 40), annotation = "custom_redistr_income_losers_agg: Aggregate version of custom_redistr_losers.")
  
  df$custom_redistr_satisfied <- df$custom_redistr_satisfied > 0
  df$custom_redistr_untouched[df$country != "RU"] <- (df$custom_redistr_degree %in% c(2.1, 7.1))[df$country != "RU"]
  label(df$custom_redistr_untouched) <- "custom_redistr_untouched: 0/100. Respondent hasn't touched the slider custom_redistr_degree."
  df$custom_redistr_satisfied_touched <- df$custom_redistr_satisfied & !df$custom_redistr_untouched
  label(df$custom_redistr_satisfied_touched) <- "custom_redistr_satisfied_touched: 0/100. Respondent touched the sliders and is satisfied with own custom redistr (!custom_redistr_untouched & custom_redistr_satisfied)."
  mean_redistr <- colSums(futures * df$weight * df$custom_redistr_asked, na.rm = T)/sum(df$weight * df$custom_redistr_asked)
  if (!is.null(name) && exists("mean_custom_redistr")) {
    mean_custom_redistr[[name]] <<- mean_redistr
    mean_custom_redistr[[paste0(name, "_satisfied")]] <<- colSums((futures * df$weight * df$custom_redistr_satisfied), na.rm = T)/sum(df$weight *df$custom_redistr_satisfied, na.rm = T)
    mean_custom_redistr[[paste0(name, "_touched")]] <<- colSums((futures * df$weight * !df$custom_redistr_untouched), na.rm = T)/sum(df$weight * !df$custom_redistr_untouched, na.rm = T)
    mean_custom_redistr[[paste0(name, "_satisfied_touched")]] <<- colSums((futures * df$weight * df$custom_redistr_satisfied_touched), na.rm = T)/sum(df$weight * df$custom_redistr_satisfied_touched, na.rm = T)
    mean_custom_redistr[[paste0(name, "_self_gain")]] <<- colSums((futures * df$weight * df$custom_redistr_self_gain), na.rm = T)/sum(df$weight * df$custom_redistr_self_gain, na.rm = T)
    mean_custom_redistr[[paste0(name, "_self_lose")]] <<- colSums((futures * df$weight * df$custom_redistr_self_lose), na.rm = T)/sum(df$weight * df$custom_redistr_self_lose, na.rm = T)
  }
  for (v in c(variables_custom_redistr, "custom_redistr_self_lose", "custom_redistr_self_gain", "custom_redistr_satisfied_touched", "custom_redistr_untouched")) df[[v]] <- 100*(df[[v]] > 0)
  if (return == "df") return(df)
  else if (return == "mean_redistr") return(mean_redistr)
  else return(futures)
}

convert <- function(e, country = e$country[1], pilot = FALSE, weighting = TRUE) {
  if ("long" %in% names(e)) e$variant_long <- e$long > .42

  define_var_lists()
  e$country_name <- countries_names[country]
  label(e$country_name) <- "country_name: Country."
  e$country <- country
  label(e$country) <- "country: ISO-2 country code."
  e$continent <- "Other"
  e$continent[e$country == "US"] <- "US"
  e$continent[e$country == "JP"] <- "Japan"
  e$continent[e$country_name %in% countries_Eu] <- "Europe"
  
  if (country == "RU") {
    e <- create_item("income", keep_original = T, labels = c("less than $100" = 1, "between $100 and $200" = 2, "between $201 and $250" = 2.5, "between $251 and $300" = 3, "between $301 and $400" = 4, "between $401 and $500" = 5, "between $501 and $600" = 6, "between $601 and $700" = 7, "between $701 and $750" = 7.5, "between $751 and $800" = 8, "between $801 and $900" = 9, "more than $900" = 10, "PNR" = 0), 
                     values = c("менее", "35 001", "50 001", "55 001", "60 001", "75 001", "85 001", "100 001", "120 001", "130 001", "145 001", "более", "PNR|не говорить"), grep = T, missing.values = c("PNR"), df = e)  
    for (v in names(relevel_ru)) for (l in names(relevel_ru[[v]])) if (any(grepl(l, e[[v]]))) e[[v]][grepl(l, e[[v]])] <- relevel_ru[[v]][[l]]
    e$age_exact <- sub("-", " to ", e$age_exact)
    for (v in c(variables_home, variables_why_hic_help_lic)) e[[v]] <- e[[v]] != "0"
    
    for (v in variables_ics) e$variant_ics[!is.na(e[[v]])] <- sub("ics_", "", sub("_support", "", v))
    for (v in variables_ics) e$ics_support[!is.na(e[[v]])] <- e[[v]][!is.na(e[[v]])] 
    for (v in variables_ics) e[[v]] <- ifelse(is.na(e[[v]]), NA, 100*(e[[v]] %in% "Yes"))
    e$variant_warm_glow <- ifelse(!is.na(e$ncs_support), 1, 0)
    e$variant_long <- T
    e$variant_split <- "Simple"
    e$variant_realism <- 1*!is.na(e$likely_solidarity_treated)
    e$likely_solidarity <- ifelse(e$variant_realism == 1, e$likely_solidarity_treated, e$likely_solidarity_control)
    e$solidarity_support_expanding_security_council_treated <- NA
    for (v in variables_solidarity_support) e[[v]] <- ifelse(e$variant_realism == 0 | grepl("council", v), e[[paste0(v, "_control")]], e[[paste0(v, "_treated")]])
    for (v in c("revenue_split", "gcs_belief_own")) e[[v]] <- 100*e[[v]]
    e$radical_redistr_asked <- e$global_movement_asked <- e$cut <- FALSE
    e$why_hic_help_lic_asked <- T
    e$gcs_comprehension_order <- 1
    e$transfer_how_order_agencies <- 1
    e$variant_radical_redistr <- 1*!is.na(e$top3_tax_support)
    e$variant_radical_transfer <- e$variant_sliders <- NA
  }
  
  for (i in intersect(variables_numeric, names(e))) {
    lab <- label(e[[i]])
    e[[i]] <- as.numeric(as.vector(gsub("[^0-9\\.]", "", e[[i]])))
    label(e[[i]]) <- lab
  }
  for (v in intersect(variables_duration, names(e))) e[[v]] <- e[[v]]/60
  label(e$duration) <- "duration: Duration (in min)"
  e$duration_feedback <- e$duration - rowSums(e[, intersect(variables_duration[-1], names(e))], na.rm = T)
  
  if (country != "RU") for (j in intersect(variables_binary, names(e))) { 
    temp <- label(e[[j]])
    e[[j]] <- !is.na(e[[j]])
    label(e[[j]]) <- temp
  }
  
  if ("attention_test" %in% names(e)) e$attentive <- e$attention_test %in% "A little"
  
  e$man <- e$gender %in% "Man"
  label(e$man) <- "man: T/F. gender %in% Man."
  
  if ("race_black" %in% names(e)) {
    e$race <- "Other"
    e$race[e$race_white==T & e$race_asian == FALSE & e$race_native == FALSE & e$race_black == F & e$race_hispanic == F & e$race_hawaii == F & e$race_other == F] <- "White only"
    e$race[e$race_black==T & e$race_hispanic==F & e$race_white==F & e$race_asian == FALSE & e$race_native == FALSE & e$race_hawaii == F & e$race_other == F] <- "Black"
    e$race[e$race_hispanic==T] <- "Hispanic"
    if (any(e$race == "White only")) e$race <- relevel(as.factor(e$race), "White only")
    label(e$race) <- "race: White only/Hispanic/Black only/Other. True proportions: .584/.195/.133/.088"
  }
  
  e <- create_item("age_exact", new_var = "age", labels = c("18-24" = 21.5, "25-34" = 30, "35-49" = 42.5, "50-64" = 57.5, "65+" = 71), 
                   values = list(c("18 to 20", "21 to 24"), c("25 to 29", "30 to 34"), c("35 to 39", "40 to 44", "45 to 49"), c("50 to 54", "55 to 59", "60 to 64"), 
                                 c("65 to 69", "70 to 74", "75 to 79", "80 to 84", "85 to 89", "90 to 99", "100 or above")), df = e)
  e$age_factor <- relevel(as.factor(e$age), "35-49")
  label(e$age_factor) <- "age_factor: Age [18-24; 25-34; 35-49 [default]; 50-64; 65+]."
  e <- create_item("education", labels = c("Below upper secondary" = 1, "Upper secondary" = 2, "Above upper secondary" = 3), grep = T, keep_original = T, values = c("1|2", "3|4", "5|6|7"), df = e, annotation = "education: What is your highest completed education level? [1: Below upper secondary; 2: Upper secondary; 3: Above upper secondary] (from education_original).")
  e$post_secondary <- e$education %in% 3
  label(e$post_secondary) <- "post_secondary: education == 'Above upper secondary'"
  e$education_quota <- if (country == "RU") e$education else ifelse(e$age > 25 & e$age < 65, e$education, 0)
  if (country == "JP") e$education_quota[e$education_quota %in% 1] <- 2
  e <- create_item("education_quota", labels = c("Not 25-64" = 0, "Below upper secondary" = 1, "Upper secondary" = 2, "Post secondary" = 3), values = 0:3, missing.values = c(NA, 0), df = e, annotation = "education_quota: ifelse(age > 25 & age < 65, education, 0). Except in RU: education.")
  
  if (pilot) {
    e$top1_tax_support <- ifelse(e$cut, e$top1_tax_support_cut, e$top1_tax_support)
    e$top3_tax_support <- ifelse(e$cut, e$top3_tax_support_cut, e$top3_tax_support)
  }
  e$top_tax_support <- ifelse(e$variant_radical_redistr == 0, e$top1_tax_support, e$top3_tax_support)
  if (country != "RU") e$top1_tax_support_affected <- e$top3_tax_support_affected <- e$top_tax_support_affected <- e$top_tax_support
  label(e$top_tax_support) <- "top_tax_support: -2-2. Supports an additional income tax on the top 1 or 3% (depending on variant_top_tax) to finance poverty reduction for the bottom 2 or 3 billion people (top1: 15% > 120k $/year; top3: 15% > 80k; 30% > 120k; 45% > 1M)."
  e$variant_top_tax <- ifelse(e$variant_radical_redistr == 0, "top1", "top3")
  e$variant_top_tax_full <- paste0(e$variant_top_tax, ifelse(e$variant_long, "_long", "_short"))
   
  e <- create_item("income", new_var = "income_quartile", labels = c("Q1" = 1, "Q2" = 2, "Q3" = 3, "Q4" = 4, "PNR" = 0), values = c("100|200|250", "300|400|500", "600|700|750", "800|900", "not"), grep = T, missing.values = c("PNR"), df = e)  
  e <- create_item("income", new_var = "income_decile", labels = c("d1" = 1, "d2" = 2, "d3" = 3, "d4" = 4, "d5" = 5, "d6" = 6, "d7" = 7, "d8" = 8, "d9" = 9, "d10" = 10, "PNR" = 0), values = c("less", "100 and", "201|300", "301", "401", "501", "601", "701|800", "801", "more", "not"), grep = T, missing.values = c("PNR"), df = e)  
  if (country == "JP") e$income_exact_misinterpreted <- e$income_exact > 8e3
  if (country == "JP") e$income_exact[e$income_exact_misinterpreted %in% T] <- e$income_exact[e$income_exact_misinterpreted %in% T]/1e4
  e$uc <- .5 + .5*pmax(0, e$hh_size - e$Nb_children__14) + .3*e$Nb_children__14
  label(e$uc) <- "uc: Consumption units (.5 + .5*pmax(0, hh_size - Nb_children__14) + .3*Nb_children__14)."
  if ("income_exact" %in% names(e)) {
    e$income_exact_individualized <- e$income_exact * income_deciles["periodicity", languages_country[[country]][1]] / e$uc
    label(e$income_exact_individualized) <- "income_exact_individualized: Individualized income (income_exact/uc, except for US, RU: household income_exact) (LCU/year)."
    e$income_exact_equal_split <- e$income_exact / (1 + (e$couple > 0))
    label(e$income_exact_equal_split) <- "income_exact_equal_split: Equal-split income (income_exact/(1+couple)) (LCU per country-specific periodicity)."
    e$income_exact_affected_top_tax <- e$income_exact_affected_top3_tax <- e$income_exact_affected_top1_tax <- e$income_exact_equal_split > as.numeric(gsub("[^0-9]*", "", features[ifelse(e$variant_top_tax == "top3", "lcu_80k", "lcu_120k"), languages_country[[country]][1]]))
    label(e$income_exact_affected_top_tax) <- "income_exact_affected_top_tax: T/F Respondent's household is affected by the global income top_tax (i.e. their income_exact_equal_split > $80k or $120k depending on variant_top_tax)."
    e$income_exact_affected_top1_tax[e$variant_top_tax == "top3"] <- NA
    label(e$income_exact_affected_top1_tax) <- "income_exact_affected_top1_tax: T/F Respondent's household is affected by the global income top1_tax (i.e. their income_exact_equal_split > $80k or $120k depending on variant_top_tax)."
    e$income_exact_affected_top3_tax[e$variant_top_tax == "top1"] <- NA
    label(e$income_exact_affected_top3_tax) <- "income_exact_affected_top3_tax: T/F Respondent's household is affected by the global income top3_tax (i.e. their income_exact_equal_split > $80k or $120k depending on variant_top_tax)."
    e$top1_tax_support_affected[!e$income_exact_affected_top1_tax %in% T] <- NA
    e$top3_tax_support_affected[!e$income_exact_affected_top3_tax %in% T] <- NA
    e$top_tax_support_affected[!e$income_exact_affected_top_tax %in% T] <- NA
    label(e$top1_tax_support_affected) <- "top1_tax_support_affected: -2-2. [Among responents affected by the tax; other: NA] Supports an additional income tax on the top 1% to finance poverty reduction for the bottom 2 or 3 billion people (top1: 15% > 120k $/year; top3: 15% > 80k; 30% > 120k; 45% > 1M)."
    label(e$top3_tax_support_affected) <- "top3_tax_support_affected: -2-2. [Among responents affected by the tax; other: NA] Supports an additional income tax on the top 3% to finance poverty reduction for the bottom 2 or 3 billion people (top1: 15% > 120k $/year; top3: 15% > 80k; 30% > 120k; 45% > 1M)."
    label(e$top_tax_support_affected) <- "top_tax_support_affected: -2-2. [Among responents affected by the tax; other: NA] Supports an additional income tax on the top 1 or 3% (depending on variant_top_tax) to finance poverty reduction for the bottom 2 or 3 billion people (top1: 15% > 120k $/year; top3: 15% > 80k; 30% > 120k; 45% > 1M)."
    e$income_exact_equal_split_dollar <- ifelse(e$variant_top_tax == "top3", 8e4, 12e4) * e$income_exact_equal_split / as.numeric(gsub("[^0-9]*", "", features[ifelse(e$variant_top_tax == "top3", "lcu_80k", "lcu_120k"), languages_country[[country]][1]]))
    label(e$income_exact_equal_split_dollar) <- "income_exact_equal_split_dollar: T/F Equal-split income (income_exact/(1+couple)) ($/year)."
    if (country %in% c("RU", "US")) e$income_exact_individualized <- e$income_exact * income_deciles["periodicity", languages_country[[country]][1]]
    e$income_exact_decile <- 1+rowSums(e$income_exact_individualized > matrix(rep(t(income_deciles[c(1,2,4:8,10,11), languages_country[[country]][1]]), nrow(e)), nrow = nrow(e), byrow = T))
    e$income_exact_quartile <- 1+rowSums(e$income_exact_individualized > matrix(rep(t(income_deciles[c(3,6,9), languages_country[[country]][1]]), nrow(e)), nrow = nrow(e), byrow = T))
    e$income_answers_spread <- e$income_decile - e$income_exact_decile
    label(e$income_answers_spread) <- "income_answers_spread: income_decile - income_exact_decile"
    e$income_answers_decile_coincide <- e$income_answers_spread == 0
    label(e$income_answers_decile_coincide) <- "income_answers_decile_coincide: income_answers_spread == 0"
    e$income_answers_quartile_coincide <- e$income_exact_quartile == e$income_quartile
    label(e$income_answers_quartile_coincide) <- "income_answers_quartile_coincide: income_exact_quartile == income_quartile"
  }
  if (country == "GB") e$urbanity[e$urbanity %in% c(1,3)] <- ifelse(e$urbanity[e$urbanity %in% c(1,3)] %in% 1, 3, 1)
  if ("urbanity" %in% names(e)) {
    e$urban <- e$urbanity == 1
    e <- create_item("urbanity", labels = c("Cities" = 1, "Towns and suburbs" = 2, "Rural" = 3), grep = T, values = c("1", "2", "3|4"), keep_original = T, missing.values = 0, df = e, annotation = "urbanity: 1-3. Urbanicity [1: Cities; 2: Towns and suburbs, 3: Rural].")
    if (country == "US") e$urbanity[e$urbanity %in% c(2, 4)] <- 3 
  }
  if ("foreign" %in% names(e)) {
    e <- create_item("foreign", new_var = "foreign_born_family", labels = c("No" = 0, "One parent" = 1, "Two parents" = 2, "Self" = 3), grep = T, values = c("too", "one of", "both", "Yes"), df = e, annotation = "foreign_born_family: Were you or your parents born in a foreign country? [0: No; 1: One parent; 2: Two parents; 3: Self].")
    e$foreign_born <- e$foreign_born_family %in% 3
    label(e$foreign_born) <- "foreign_born: T/F. Born abroad (foreign == 3)."
    e$foreign_origin <- e$foreign_born_family > 0 
    label(e$foreign_origin) <- "foreign_origin: T/F. At least one parent (or self) born abroad (foreign > 0)."
  }
  
  e <- create_item("employment_status", new_var = "employment_agg", labels = c("Not working", "Student", "Working", "Retired"), grep = T, values = c("Inactive|Unemployed", "Student", "employed$", "Retired"), df = e, 
                   annotation = "employment_agg: Not working (Inactive or Unemployed) / Student / Retired / Employed (full-time, part-time, or self-employed). Built from employment_status.")
  e$retired_or_not_working <- e$employment_agg %in% c("Retired", "Not working")
  e$working <- e$employment_agg == "Working"
  
  e$employment_18_64 <- "Employed"
  e$employment_18_64[grepl("Unemployed", e$employment_status)] <- "Unemployed"
  e$employment_18_64[grepl("Inactive|Student|Retired", e$employment_status)] <- "Inactive"
  e$employment_18_64[e$age > 64] <- "65+"
  label(e$employment_18_64) <- "employment_18_64: 65+ / Inactive (Inactive, Student or Retired) / Unemployed / Employed (full-time, part-time, or self-employed). Built from employment_status."
  
  e$owner <- e$home_owner == T | e$home_landlord == T
  label(e$owner) <- "owner: Owner or Landlord renting out property to: Are you a homeowner or a tenant?"
  
  if (country %in% names(votes)) {
    e <- create_item("voted", new_var = "voted_original", c("No right" = -1, "PNR" = -0.1, "No" = 0, "Yes" = 1), grep = T, values = c("right", "Prefer not", "No", "Yes"), df = e)
    e$voted <- e$voted %in% "Yes"
    e$vote_original <- e[[paste0("vote_", country)]]
    label(e$vote_original) <- "vote_original: Vote (if voted) or closest candidate (if !voted) in last election."
    e$vote_agg <- ifelse(e$vote_original %in% c("Prefer not to say", "Other", NA), -1, votes[[country]][e$vote_original, "leaning"])
    e$vote_leaning <- ifelse(e$vote_original == "Other", NA, e$vote_agg)
    label(e$vote_leaning) <- "vote_leaning: ifelse(vote_original == Other, NA, vote_agg)"
    e$vote_major_candidate <- votes[[country]][sub("Prefer not to say", "Other", e$vote_original), "major"] %in% 1
    label(e$vote_major_candidate) <- "vote_major_candidate: Vote (or hypothetical vote) for a major candidate (> 1% (?) of actual votes)."
    e$vote_major <- ifelse(e$vote_major_candidate, e$vote_original, "PNR or Other")
    label(e$vote_major) <- "vote_major: Vote (or hypothetical vote) if vote_major_candidate, else 'PNR or Other'."
    e$vote_voters <- ifelse(e$voted, e$vote_original, "Non-voter or PNR")
    label(e$vote_voters) <- "vote_voters: Vote if voted else 'Non-voter or PNR'."
    e$vote_major_voters <- ifelse(e$voted, ifelse(e$vote_major %in% "PNR or Other", "Non-voter, PNR or Other", e$vote_major), "Non-voter, PNR or Other")
    label(e$vote_major_voters) <- "vote_major_voters: Vote if voted for a major candidate, else 'Non-voter, PNR or Other'."
    if (country %in% countries_EU) e$vote_group <- votes[[country]][sub("Prefer not to say", "Other", e$vote_original), "group"]
    if (country %in% countries_EU) label(e$vote_group) <- "vote_group: Group at the EU Parliament of the vote (or hypothetical vote)."
    e$vote <- ifelse(e$voted, e$vote_agg, -1)
    
    e <- create_item("vote_agg", labels = c("PNR or Other"  = -1, "Left" = 0, "Center-right or Right" = 1, "Far right" = 2), values = -1:2, missing.values = -1, df = e, annotation = "vote_agg: -1-2. Vote (or hypothetical vote) [-1: PNR or Other; 0: Left; 1: Center-right or Right; 2: Far right].")
    e <- create_item("vote", labels = c("Non-voter, PNR or Other"  = -1, "Left" = 0, "Center-right or Right" = 1, "Far right" = 2), values = -1:2, missing.values = -1, df = e, annotation = "vote: -1-2. Vote [-1: Non-voter, PNR or Other; 0: Left; 1: Center-right or Right; 2: Far right].")
    e$vote_agg_factor <- relevel(as.factor(as.character(e$vote_agg, include.missings = T)), "PNR or Other")
    label(e$vote_agg_factor) <- "vote_agg_factor: -1-2. Vote (or hypothetical vote) [-1: PNR or Other; 0: Left; 1: Center-right or Right; 2: Far right]."
    e$vote_factor <- relevel(as.factor(as.character(e$vote, include.missings = T)), "Non-voter, PNR or Other")
  } else e$vote_factor <- "Non-voter, PNR or Other"
  label(e$vote_factor) <- "vote_factor: -1-2. Vote [-1: Non-voter, PNR or Other; 0: Left; 1: Center-right or Right; 2: Far right]."
  
  if (country == "US") {
    e$swing_state <- floor(n(e$zipcode)/100) %[]% c(30, 38) | floor(n(e$zipcode)/1000) %[]% c(48, 49) | floor(n(e$zipcode)/100) %[]% c(889, 900) | floor(n(e$zipcode)/100) %[]% c(150, 196) | floor(n(e$zipcode)/1000) %[]% c(53, 54) | floor(n(e$zipcode)/1000) %[]% c(85, 86) | floor(n(e$zipcode)/1000) %[]% c(30, 31) | floor(n(e$zipcode)/100) %[]% c(398, 399) | floor(n(e$zipcode)/1000) %[]% c(27, 28) 
    label(e$swing_state) <- "swing_state_5pp: T/F Lives in one of the 8 States around the tipping-point one: with less than 5 p.p. difference in margin with the national one at the 2024 Presidential election (NH, WI, MI, PA, GA, NV, NC, AZ)." 
    e$democratic_state <- floor(n(e$zipcode)/1000) %[]% c(80, 81) | floor(n(e$zipcode)/100) %[]% c(900, 994) | floor(n(e$zipcode)/1000) %[]% c(5, 6) | floor(n(e$zipcode)/1000) %[]% c(60, 62) | floor(n(e$zipcode)/100) %[]% c(10, 29) | floor(n(e$zipcode)/1000) %[]% c(10, 14) | floor(n(e$zipcode)/100) == 5 | floor(n(e$zipcode)/100) %[]% c(197, 205) 
    label(e$democratic_state) <- "democratic_state: T/F Lives in one of the 14 States with Democratic margin >10pp in 2024 Presidential election: California + Illinois + New York + Washington + Massachusetts + Oregon + Connecticut + Delaware + Hawaii + Rhose Island + DC + Vermont + Maryland + Colorado"
  }
  if (country %in% names(countries_Eu)) {
    e$vote_Eu <- e$vote 
    annotation(e$vote_Eu) <- "vote_Eu: vote (incl. hypothetical) if European else NA."
    e$vote_agg_Eu <- e$vote_agg
    annotation(e$vote_agg_Eu) <- "vote_agg_Eu: vote_agg (Non-voter as such) if European else NA."
  }
  if (country %in% "JP") {
    e$vote_JP <- e$vote
    annotation(e$vote_JP) <- "vote_JP: vote (incl. hypothetical) if JP else NA."
    e$vote_agg_JP <- e$vote_agg
    annotation(e$vote_agg_JP) <- "vote_agg_JP: vote_agg (Non-voter as such) if JP else NA."
  }
  
  if (country == "SA") e$saudi <- e$nationality_SA == "Saudi"
  if (country == "SA") e$gender_nationality <- paste0(ifelse(e$man, "Man", "Woman"), ", ", ifelse(e$saudi, "Saudi", "non-Saudi"))
  e <- create_item("millionaire", labels = c("Very unlikely" = -3, "Unlikely" = -1, "Likely" = 1, "Very likely" = 3, "I am already a millionaire" = 5), df = e, annotation = "millionaire: -3/-1/1/3/5. How likely are you to become a millionaire at some point in your life?")
  e <- create_item("millionaire", new_var = "millionaire_agg", c("Unlikely" = -1, "Likely" = 0, "Already" = 1), grep = T, values = c("nlikely", "Very l|Likely", "already"), df = e, annotation = "millionaire_agg: -1/0/1. How likely are you to become a millionaire at some point in your life?")
  e <- create_item(variables_yes_no, labels = c("No" = 0, "PNR" = -0.1, "Yes" = 100), values = c("No", list(text_pnr), "Yes"), missing.values = c("", NA, "PNR"), df = e) 
  e <- create_item(variables_likert, labels = c("Strongly oppose" = -2, "Somewhat oppose" = -1, "Indifferent" = 0, "Somewhat support" = 1, "Strongly support" = 2), df = e) 
  if (country == "RU") e <- create_item("solidarity_support_expanding_security_council_control", labels = c("Strongly oppose" = -2, "Somewhat oppose" = -1, "Indifferent" = 0, "Somewhat support" = 1, "Strongly support" = 2), df = e) 
  e <- create_item("likely_solidarity", labels = c("Very unlikely" = -3, "Unlikely" = -1, "Likely" = 1, "Very likely" = 3), df = e, annotation = "likely_solidarity: -3/-1/1/3. According to you, how likely is it that international policies involving significant transfers from high-income countries to low-income countries will be introduced in the next 15 years?")
  e <- create_item("ncqg", labels = c("Stop" = 0, "Reduce" = 1, "Maintain ($26 bn)" = 2, "Meet goal ($100 bn)" = 3, "Intermediate ($200 bn)" = 4, "Developing ($600 bn)" = 5, "NGOs ($1,000 bn)" = 6),
                   grep = T, keep_original = T, values = c("Stop", "Reduce", "\\$26", "meet|Meet", "level between", "\\$600", "\\$1,000"), df = e, annotation = paste0("ncqg: 0: 0/1/2: 26/3: 100/4: 300/5: 600/6: 1000. ~ variant_ncqg: Short \"Climate finance\" designates the financing of climate action from developed countries in developing countries. [developed_note: (Note that we consider Saudi Arabia to be a developed country in this question.)]\n\n", 
                                                                                                                                                                       "There are two kinds of climate finance: grants (that is, donations) and loans. The large majority is currently provided as loans. \n\nIn 2009, developed countries agreed to mobilize $100 billion per year in climate finance. In 2024, they committed to triple this goal by 2035.", 
                                                                                                                                                                       "None of the goals specify which share should be provided as grants. \nAt international climate negotiations, developing countries call for larger provision of climate finance, particularly in the form of grants.\n\n", 
                                                                                                                                                                       "If you could choose the level of climate finance provided by developed countries to developing countries in 2035, what would you choose?"))
  e <- create_item("ncqg_full", labels = c("$0" = 0, "$26 bn" = 26, "$100 bn" = 100, "$300 bn" = 300, "$600 bn" = 600, "$1,000 bn" = 1000, "$5,000 bn" = 5000),
                   grep = T, keep_original = T, values = c("\\$0", "\\$26", "\\$100", "\\$300", "\\$600", "\\$1,000", "\\$5,000"), df = e, annotation = paste0("ncqg_full: ~ variant_ncqg: Full. 0/26/100/300/600/1000/5000.", Label(e$ncqg_full)))
  if (all(c("ncqg", "ncqg_full") %in% names(e))) {
    e$variant_ncqg <- ifelse(e$variant_ncqg_maritime %in% 2, "Full", "Short")
    label(e$variant_ncqg) <- "variant_ncqg: Full/Short. Full: A lot of explanations, answers in numerical grant-equivalent; Short: Shorter, answers in terms of who defends them or what they mean."
    e$ncqg_fusion <- ifelse(e$variant_ncqg %in% "Full", as.character(e$ncqg_full_original), as.character(e$ncqg_original))
    e <- create_item("ncqg_fusion", labels = c("$0" = 0, "Less" = 10, "Stable" = 26, "More loans" = 30, "$100 bn" = 100, "$200 bn" = 200, "300 bn" = 300, "$600 bn" = 600, "$1,000 bn" = 1e3, "$5,000 bn" = 5e3),
                   grep = T, values = c("Stop|\\$0", "Reduce", "\\$26", "Increase loans", "\\$100", "\\$200", "\\$300", "\\$600", "\\$1,000", "\\$5,000"), df = e, annotation = "ncqg_fusion: 0/10/26/30/100/200/300/600/1k/5k: Fusion of ncqg and ncqg_full.")
  }
  e <- create_item(variables_transfer_how, labels = c("Wrong" = -1, "Acceptable" = 0, "Right" = 1, "Best" = 2), grep = T, values = c("wrong", "acceptable", "right", "best"), df = e)
  e$variant_sustainable_future <- ifelse(!is.na(e$sustainable_future_a), "a", ifelse(!is.na(e$sustainable_future_b), "b", "s"))
  label(e$variant_sustainable_future) <- "variant_sustainable_future: a/b/s a: A == sustainable / b: B == sustainable / s: B == sustainable and shorter (bullet points)."
  e$sustainable_future_A <- e$sustainable_future_a == "Scenario A"
  e$sustainable_future_B <- e$sustainable_future_b == "Scenario B"
  if (pilot) e$sustainable_future <- ifelse(grepl("B", e$sustainable_future_b) | grepl("B", e$sustainable_future_s) | grepl("A", e$sustainable_future_a), T, F)
  else e$sustainable_future <- ifelse(grepl("B", e$sustainable_future_b) | grepl("A", e$sustainable_future_a), T, F)
  e <- create_item("vote_intl_coalition", labels = c("Less likely" = -1, "Equally likely" = 0, "More likely" = 1), grep = T, values = c("less likely", "not depend", "more likely"), df = e)
  if ("vote_intl_coalition" %in% names(e)) e$vote_intl_coalition_less_likely <- e$vote_intl_coalition == -1
  if ("convergence_support" %in% names(e)) e$convergence_support[is.na(e$convergence_support)] <- "prefer not"
  if ("convergence_support" %in% names(e)) e <- create_item("convergence_support", labels = c("No" = -1, "PNR" = 0, "Yes" = 1), grep = T, values = c("No", "prefer not", "Yes"), missing.values = c(0, NA), df = e)
  e <- create_item("gcs_comprehension", labels = c("decrease" = -1, "not be affected" = 0, "increase" = 1), df = e)
  e$gcs_understood <- e$gcs_comprehension == 1
  e <- create_item("my_tax_global_nation", labels = c("Strongly disagree" = -2, "Disagree" = -1, "Neither agree nor disagree" = 0, "Agree" = 1, "Strongly agree" = 2), df = e)
  e <- create_item("group_defended", labels = c("Family and self" = -2, "Community (region, gender...)" = -1, "Fellow citizens" = 0, "Humans" = 1, "Sentient beings" = 2), 
                   grep = T, values = c("family|self", "religion|Community", "Americans|Fellow citizens", "Humans", "Sentient"), df = e)
  e <- create_item("survey_biased", labels = c("Yes, left" = -1, "Yes, right" = 0, "No" = 1), grep = T, values = c("left", "right", "No"), df = e) 

  if (country == "RU") {
    e$zipcode_clean <- n(e$zipcode)
    e$zipcode_clean[no.na(e$zipcode_clean, 0) > 999] <- n(substr(e$zipcode[no.na(e$zipcode_clean, 0) > 999], 0, 3))
    regions_ru <<- list("1" = c(101:105, 107:109, 111, 115, 117, 119, 121, 123:125, 127, 129:130, 135, 190:200),
                        "2" = c(241:243, 152:153, 248:249, 155:157, 140:144, 390:391, 214:216, 300:303, 600:602, 150, 236, 238, 160:175, 180:188),
                        "3" = c(299, 305:309, 344, 346:347, 350, 352:357, 358:359, 360:361, 362:363, 364, 366:369, 385:386, 392:397, 398:399, 400, 403:404, 410, 412:414, 416, 420:423, 424:427, 428:429, 430:433, 440, 442:443, 445:446, 450, 452:457, 460:462, 603, 606:607, 610, 612:614, 617:620, 622:624, 640:641),
                        "4" = c(652:656, 658:659, 646:650,  632:634, 636, 625:630, 664:671, 660,662:663, 673:677, 679:690, 692:694))
    e$region <- NA
    for (i in names(regions_ru)) e$region[e$zipcode_clean %in% regions_ru[[i]]] <- i
  }
  
  e$millionaire_factor <- factor(e$millionaire_agg)
  if ("urbanity" %in% names(e)) e$urbanity_factor <- e$urbanity_na_as_city <- no.na(factor(e$urbanity), rep = "NA")
  else e$urbanity_factor <- "NA"
  e$education_factor <- factor(e$education)
  e$income_factor <- relevel(factor(no.na(factor(e$income_quartile), rep = "NA")), "Q1")
  if ("region" %in% names(e)) e$region_factor <- no.na(factor(e$region), rep = "NA")
  if ("region" %in% names(e)) e$region_factor[e$region_factor == "0"] <- "NA"
  if ("region" %in% names(e)) e$country_region <- paste(e$country, e$region_factor)
  if ("urbanity" %in% names(e)) e$urbanity_na_as_city[is.na(e$urbanity)] <- "Cities"
  
  for (i in c(1, 3)) e[[paste0("top", i, "_tax_support_binary")]] <- ifelse(e[[paste0("top", i, "_tax_support")]] == 0, NA, 100*(e[[paste0("top", i, "_tax_support")]] > 0))
  for (i in c(1, 3)) label(e[[paste0("top", i, "_tax_support_binary")]]) <- paste0("top", i, "_tax_support_binary: 0/100/NA Indicator of support for top", i, "_tax, with indifference recoded as NA.")
  for (v in variables_well_being) e[[paste0(v, "_original")]] <- e[[v]]
  for (v in variables_well_being) {
    temp <- Label(e[[v]])
    e[[v]] <- as.numeric(gsub("[^0-9]", "", e[[v]]))
    label(e[[v]]) <- temp }
  
  if (country == "RU") e$language <- "RU"
  e$lang <- e$language
  e$lang[grepl("EN|SQI", e$lang)] <- "EN"
  e$lang[grepl("ES", e$lang)] <- "ES"
  e$lang[grepl("FR", e$lang)] <- "FR"
  e$lang[grepl("DE", e$lang)] <- "DE"
  e$lang[grepl("IT", e$lang)] <- "IT"
  
  e$variant_field <- e$field <- NA
  for (v in intersect(variables_field, names(e))) e$field[!is.na(e[[v]]) & e[[v]] != ""] <- e[[v]][!is.na(e[[v]]) & e[[v]] != ""]
  if (country == "RU") for (v in intersect(variables_field, names(e))) e$variant_field[e[[v]]!=""] <- sub("_field", "", v)
  else for (v in intersect(variables_field, names(e))) e$variant_field[!is.na(e[[paste0("Open-endedfield_order_", v)]])] <- sub("_field", "", v)
  
  
  {
  }  
  {
  }
  
  
  
  
  i <- if (country %in% c("US", "JP")) 2 else 1
  fs <- if (country %in% c("US", "JP")) c(1, 2) else ""
  l <- if (country %in% c("US", "GB")) "" else "en"
  if (file.exists(paste0("../data_raw/fields/", country, i, l, ".xlsm"))) for (f in fs) {
    recode_field <- read.xlsx(paste0("../data_raw/fields/", country, i, l, ".xlsm"), sheet = paste0("field", f), rowNames = T, colNames = F, sep.names = " ", na.strings = c("NA"), skipEmptyCols = F)
    indices_i <- if (i == 1) 1:ncol(recode_field) else f+2*(1:ncol(recode_field)-1)
    recode_field <- recode_field[-1,]
    if (!all(row.names(recode_field) %in% names(field_names))) warning(paste("Unrecognized field_names for field in ", country))
    row.names(recode_field) <- field_names[row.names(recode_field)]
    recode_field <- as.data.frame(t(recode_field), row.names = indices_i)
    for (k in names(recode_field)) if (!paste0("field_manual_", k) %in% names(e)) e[[paste0("field_manual_", k)]] <- NA
    for (k in names(recode_field)) e[[paste0("field_manual_", k)]][indices_i] <- recode_field[[k]] %in% 1
  } else print("No file found for recoding of field.")

  e$comment_keyword_empty <- is.na(e$comment_field)
  l <- if (country %in% c("US", "GB", "FR")) "" else "en"
  if (file.exists(paste0("../data_raw/fields/", country, 2, l, ".xlsm"))) {
    recode_field <- read.xlsx(paste0("../data_raw/fields/", country, 2, l, ".xlsm"), sheet = "comment1", rowNames = T, colNames = F, sep.names = " ", na.strings = c("NA"), skipEmptyCols = F)
    indices_i <- if (i == 1) 1:ncol(recode_field) else 1+2*(1:ncol(recode_field)-1)
    recode_field <- recode_field[-1,]
    if (!all(row.names(recode_field) %in% names(comment_names))) warning(paste("Unrecognized comment_names for field in ", country))
    row.names(recode_field) <- comment_names[row.names(recode_field)]
    recode_field <- as.data.frame(t(recode_field), row.names = indices_i)
    for (k in names(recode_field)) e[[paste0("comment_manual_", k)]] <- NA
    for (k in names(recode_field)) e[[paste0("comment_manual_", k)]][indices_i] <- recode_field[[k]] %in% 1
    e$comment_manual_empty <- NA
    e$comment_manual_empty[indices_i] <- e$comment_keyword_empty[indices_i]
  } else print("No file found for recoding of field.")
  
  for (v in intersect(names(e), c("field", "comment_field"))) {
    e[[paste0(v, "_en")]] <- e[[v]]
    if (!country %in% c("US", "GB")) {
      translated_field <- read.xlsx(paste0("../data_raw/fields/", country, "1en.xlsm"), sheet = sub("_field", "", v), rowNames = T, colNames = F, sep.names = " ", na.strings = c("NA"), skipEmptyCols = F)
      e[[paste0(v, "_en")]][1:ncol(translated_field)] <- as.character(translated_field[1,])
      e[[paste0(v, "_en")]][is.na(e[[v]])] <- NA }
  }
  
  for (k in names(keywords)) e[[paste0("field_keyword_", k)]] <- grepl(keywords[k], e$field_en, ignore.case = T)
  e$field_nb_keywords <- rowSums(e[, variables_field_keyword])
  e$field_nb_manual <- rowSums(e[, variables_field_manual])
  e$nchar_field <- nchar(e$field_en)
  for (k in names(keywords_comment[-6])) e[[paste0("comment_keyword_", k)]] <- grepl(keywords_comment[k], e$comment_field_en, ignore.case = T)
  e$comment_nb_keywords <- rowSums(e[, variables_comment_keyword])
  e$comment_nb_manual <- rowSums(e[, variables_comment_manual])
  e$nchar_comment <- nchar(e$comment_field_en)
  e$field_universalism <- rowSums(sapply(1:nrow(mfd), function(i) str_count(e$field_en, mfd$keyword[i]) * (mfd$dimension[i] %in% c("care", "fairness") - mfd$dimension[i] %in% c("loyalty", "authority"))))
  label(e$field_universalism) <- "field_universalism: Number of occurrences of care or fairness words minus number of loyalty or authority words in field (words from Moral Foundation Dictionary 2.0)."
  e$field_universalist <- grepl(paste(mfd$keyword[mfd$dimension %in% c("care", "fairness")], collapse = "|"), e$field_en)
  label(e$field_universalist) <- "field_universalist: T/F Whether field_en contains any care or fairness words (from Moral Foundation Dictionary 2.0)."
  e$field_particularist <- grepl(paste(mfd$keyword[mfd$dimension %in% c("loyalty", "authority")], collapse = "|"), e$field_en)
  label(e$field_particularist) <- "field_particularist: T/F Whether field_en contains any loyalty or authority words (from Moral Foundation Dictionary 2.0)."
  e$field_universalism2 <- rowSums(sapply(1:nrow(emfd), function(i) str_count(e$field_en, emfd$word[i]) * (emfd$care_p + emfd$fairness_p - emfd$loyalty_p - emfd$authority_p)[i]))
  label(e$field_universalism2) <- "field_universalism2: Proba of words being care or fairness minus proba of being loyalty or authority words in field (probas from the extended Moral Foundation Dictionary)."
  

  if ("gcs_belief_own" %in% names(e)) {
    if (country == "RU") e$variant_belief <- "Own"
    e$variant_belief_eu <- ifelse(e$variant_belief %in% 1, "US", "Own")
    if (country == "US") e$variant_belief_eu[e$variant_belief_eu %in% "US"] <- "EU"
    e$gcs_belief <- ifelse(e$variant_belief %in% 1, e$gcs_belief_us, e$gcs_belief_own)
    e$variant_belief <- ifelse(e$variant_belief %in% 1, "US", "Own")
  }
  
  e$info_solidarity <- e$variant_realism %in% 1
  if (pilot) e$variant_info_solidarity <- relevel(as.factor(ifelse(e$info_solidarity, ifelse(e$variant_long, "Long info", "Short info"), "No info")), "No info")
  
  e <- create_item("variant_warm_glow", labels = c("None" = 0, "NCS" = 1, "donation" = 2), values = 0:2, df = e)
  e$variant_warm_glow <- as.factor(e$variant_warm_glow)
  e$gcs_support_control <- ifelse(e$variant_warm_glow == "None", e$gcs_support, NA)
  
  if ("donation" %in% names(e)) e$donation_agg <- e$donation*(e$donation %in% c(0, 10, 20, 50, 100)) + 5*(e$donation %[]% c(1, 9)) + 15*(e$donation %[]% c(11, 19)) + 35*(e$donation %[]% c(21, 49)) + 75*(e$donation %[]% c(51, 99))
  e <- create_item("donation_agg", labels = c("0" = 0, "1-9" = 5, "10" = 10, "11-19" = 15, "20" = 20, "21-49" = 35, "50" = 50, "51-99" = 75, "100" = 100), values = c(0, 5, 10, 15, 20, 35, 50, 75, 100), missing.values = c("", NA), df = e)

  if (country != "RU") for (v in unique(e$variant_ics)) e[[paste0("ics_", v, "_support")]] <- ifelse(e$variant_ics == v, e$ics_support, NA)
  
  for (v in intersect(variables_solidarity_support_short, names(e))) e[[sub("_short", "", v, "_long")]] <- e[[sub("_short", "", v)]]
  for (v in intersect(variables_solidarity_support_short, names(e))) e[[sub("_short", "", v)]] <- ifelse(e$variant_long, e[[sub("_short", "", v)]], e[[v]])
  e$share_solidarity_short_supported <- rowMeans((e[, sub("_short", "", variables_solidarity_support_short)]) > 0, na.rm = T)  
  e$share_solidarity_short_opposed <- rowMeans((e[, sub("_short", "", variables_solidarity_support_short)]) < 0, na.rm = T)  
  e$share_solidarity_supported <- e$share_solidarity_supported_true <- rowMeans((e[, variables_solidarity_support]) > 0, na.rm = T)
  e$share_solidarity_opposed <- e$share_solidarity_opposed_true <- rowMeans((e[, variables_solidarity_support]) < 0, na.rm = T)  
  e$share_solidarity_supported_round <- round(rowMeans((e[, variables_solidarity_support]) > 0, na.rm = T), 1)
  e$share_solidarity_opposed_round <- round(rowMeans((e[, variables_solidarity_support]) < 0, na.rm = T), 1) 
  e$share_solidarity_diff <- e$share_solidarity_supported_true - e$share_solidarity_opposed_true
  e$share_solidarity_ratio <- e$share_solidarity_supported_true/(e$share_solidarity_supported_true + e$share_solidarity_opposed_true)
  if (country == "RU") e$share_solidarity_supported <- rowMeans((e[, variables_solidarity_support[-3]]) > 0, na.rm = T)
  if (country == "RU") e$share_solidarity_opposed <- rowMeans((e[, variables_solidarity_support[-3]]) < 0, na.rm = T)
  e$share_solidarity_supported_no_commitment <- rowMeans((e[, variables_solidarity_no_commitment]) > 0, na.rm = T)
  e$share_solidarity_opposed_no_commitment <- rowMeans((e[, variables_solidarity_no_commitment]) < 0, na.rm = T)  
  e$share_solidarity_supported_no_info <- rowMeans((e[, variables_solidarity_no_info]) > 0, na.rm = T)
  e$share_solidarity_opposed_no_info <- rowMeans((e[, variables_solidarity_no_info]) < 0, na.rm = T)  
  label(e$share_solidarity_short_supported) <- "share_solidarity_short_supported: 0-1. [Only in pilot] Share of plausible global solidarity policies supported, when variant is Short (i.e. only 5 policies are presented)."
  label(e$share_solidarity_short_opposed) <- "share_solidarity_short_opposed: 0-1. [Only in pilot] Share of plausible global solidarity policies opposed, when variant is Short (i.e. only 5 policies are presented)."
  label(e$share_solidarity_supported) <- "share_solidarity_supported: 0-1. Share of plausible global solidarity policies (somewhat or strongly) supported (among the 10)."
  label(e$share_solidarity_opposed) <- "share_solidarity_opposed: 0-1. Share of plausible global solidarity policies (somewhat or strongly) opposed (among the 10)."
  label(e$share_solidarity_diff) <- "share_solidarity_diff: -1-1. share_solidarity_supported - share_solidarity_opposed."
  label(e$share_solidarity_ratio) <- "share_solidarity_ratio: 0-1. share_solidarity_supported/(share_solidarity_supported + share_solidarity_opposed."
  label(e$share_solidarity_supported_no_commitment) <- "share_solidarity_supported_no_commitment: Share of plausible global solidarity policies that have not feature existing commitment (there are 6 variables_solidarity_no_commitment) (somewhat or strongly) supported"
  label(e$share_solidarity_opposed_no_commitment) <- "share_solidarity_opposed_no_commitment: Share of plausible global solidarity policies that have not feature existing commitment (there are 6 variables_solidarity_no_commitment) (somewhat or strongly) opposed."
  label(e$share_solidarity_supported_no_info) <- "share_solidarity_supported_no_info: Share of plausible global solidarity policies that aren't mentioned in the info treatment (there are 2: debt_relif, aviation_levy) (somewhat or strongly) supported."
  label(e$share_solidarity_opposed_no_info) <- "share_solidarity_opposed_no_info: Share of plausible global solidarity policies that aren't mentioned in the info treatment (there are 2: debt_relif, aviation_levy) (somewhat or strongly) opposed."
  for (v in variables_solidarity_support) if (!(country == "RU" & grepl("council", v))) e[[paste0(v, "_control")]] <- ifelse(e$info_solidarity, NA, e[[v]])
  
  e$well_being <- e$variant_well_being <- NA
  for (v in variables_well_being) { 
    e$variant_well_being[!is.na(e[[v]])] <- sub("well_being_", "", v)
    e$well_being[!is.na(e[[v]])] <- e[[v]][!is.na(e[[v]])] }
  label(e$well_being) <- "well_being: Subjective well-being, depending on variant_well_being (two wordings: Gallup/WVS; two scales: 0-10/1-10)."
  e$variant_well_being_scale <- ifelse(grepl("0", e$variant_well_being), "0", "1")
  e$variant_well_being_wording <- ifelse(grepl("gallup", e$variant_well_being), "Gallup", "WVS")
  
  e$variant_wealth_tax <- e$wealth_tax_support <- NA
  for (v in variables_wealth_tax_support) e$variant_wealth_tax[!is.na(e[[v]])] <- sub("_tax_support", "", v)
  e$variant_wealth_tax <- relevel(factor(e$variant_wealth_tax), "hic")
  for (v in variables_wealth_tax_support) e$wealth_tax_support[!is.na(e[[v]])] <- e[[v]][!is.na(e[[v]])] %in% "Yes"
  e <- create_item("wealth_tax_support", labels = c("No" = 0, "Yes" = 1), values = c(0, 1), missing.values = c("", NA), df = e)
  
  e$humanist <- grepl("Humans", e$group_defended)
  e$universalist <- grepl("Sentient|Humans", e$group_defended)
  e$antispecist <- grepl("Sentient", e$group_defended)
  e$nationalist <- grepl("Fellow", e$group_defended)
  e$individualist <- grepl("self", e$group_defended)
  
  if (country != "RU") {
    e$split_nb_global <- rowSums(!is.na(e[, variables_split_many_global]))
    e$split_many_global <- e$split_many_global_when_appear <- rowSums(e[, variables_split_many_global], na.rm = T)
    e$split_many_global[e$variant_split %in% c(1, "Few")] <- e$split_nb_global[e$variant_split %in% c(1, "Few")] <- NA
    e$split_many_global_when_appear[!e$split_nb_global %in% 1:4] <- NA 
    label(e$split_nb_global) <- "split_nb_global: NA/0-4. Number of split_many random spending categories that are global issues (NA when variant split_few)."
    label(e$split_many_global) <- "split_many_global: NA/0-100. Percentage allocated to global issues in split_many (NA when variant split_few)."
    label(e$split_many_global_when_appear) <- "split_many_global_when_appear: NA/0-100. Percentage allocated to global issues in split_many (NA when no global issue appear (split_nb_global == 0) or variant split_few)."
    
    e$split_both_global <- ifelse(e$variant_split == 1, e$revenue_split_few_global, e$split_many_global)
    e$split_both_global[e$split_nb_global %in% 0] <- NA
    e$split_both_nb_global <- ifelse(e$variant_split == 1, 1, e$split_nb_global)
    label(e$split_both_global) <- "split_both_global: 0-100. Percentage allocated to global issues in split_many or split_few (depending on the variant asked)."
    label(e$split_both_nb_global) <- "split_both_nb_global: 0-4. Number of spending categories that are global issues in split_many or split_few (depending on the variant asked)."
    
    for (v in variables_split_agg) {
      e[[v]] <- pmin(e[[sub("_agg", "", v)]], 35)
      e <- create_item(v, labels = c("0" = 0, "5" = 5, "10" = 10, "15" = 15, "20" = 20, "25" = 25, "30" = 30, "35-100" = 35), values = c(0, 5, 10, 15, 20, 25, 30, 35), missing.values = c("", NA), df = e)
    }
    
    e$mean_order_many_global <- rowMeans(e[, sub("many_", "many_order_", variables_split_many_global)], na.rm = T) 
    label(e$mean_order_many_global) <- "mean_order_many_global: 0-5. Mean order of appearance of global spending categories in split_many (lower order means they appear on top)."
    
    e$ncqg_order <- ifelse(!is.na(e$ncqg_order), ifelse(e$ncqg_order %in% 1, "increasing", "decreasing"), NA)
    e$vote_intl_coalition_order <- ifelse(e$vote_intl_coalition_order_more_likely == 1, "more_first", "less_first")
  }
  
  e$transfer_how_order <- ifelse(e$transfer_how_order_agencies == 1, "global_first", "local_first")
  e$gcs_comprehension_order <- ifelse(e$gcs_comprehension_order %in% 1, "increase_first", "decrease_first")
  
  
  e$race_asked <- e$country %in% "US"
  e$custom_redistr_asked <- e$cut %in% 0 & country != "RU"
  e$radical_redistr_asked <- e$why_hic_help_lic_asked <- e$global_movement_asked <- e$cut %in% 0 | e$variant_radical_transfer %in% 1
  if (country != "RU") for (v in c("winners", "losers")) e[[paste0("custom_redistr_", v)]] <- e[[paste0("custom_redistr_", v)]]/10
  for (l in c("race", "global_movement", "why_hic_help_lic", "custom_redistr")) {
    for (v in eval(str2expression(paste0("variables_", l)))) e[[v]][!e[[paste0(l, "_asked")]]] <- NA
  }
  
  e$my_tax_global_nation_external <- my_taxes_global_nation[country] 
  label(e$my_tax_global_nation_external) <- "my_tax_global_nation_external: 0-100. Relative support for my_tax_global_nation in Global Nation (2024) survey."
  e$my_tax_global_nation_2023 <- my_taxes_global_nation_2023[country]
  label(e$my_tax_global_nation_2023) <- "my_taxes_global_nation_2023: 0-100. Relative support for my_tax_global_nation in Global Nation (2023) survey."
  
  if (country != "RU") {
    e$custom_redistr_unsatisfied_unskip <- ifelse(e$custom_redistr_asked, !e$custom_redistr_satisfied & !e$custom_redistr_skip, NA)
    e$custom_redistr_both_satisfied_skip <- ifelse(e$custom_redistr_asked, e$custom_redistr_satisfied & e$custom_redistr_skip, NA)
    e$variant_sliders <- ifelse(e$variant_sliders %in% 1, "concentrated", "diffuse")
    label(e$variant_sliders) <- "variant_sliders: Concentrated/Diffuse. Values of the initial position of sliders in custom_redistr. Concentrated/Diffuse: Winners: 40/60; Losers: 10/20; Degree: 7/2."
    
    e$variant_split <- ifelse(e$variant_split == 2, "Many", "Few") 
    e$variant_ncqg_maritime <- ifelse(e$variant_ncqg_maritime %in% 0, "maritime", e$variant_ncqg)
  }

  e$n <- paste0(country, 1:nrow(e))
  if (!country %in% c("RU", "SA")) {
    e$conjoint_number <- ifelse(e$conjoint == "Candidate A", 1, ifelse(e$conjoint == "Candidate B", 2, NA))
    label(e$conjoint_number) <- "conjoint_number: A: 1; B: 2; Neither: NA Conjoint analysis choice (recoded from conjoint)."
    e$conjoint_misleading <- ifelse(is.na(e$conjoint_number), 1, e$conjoint_number)
    label(e$conjoint_misleading) <- "conjoint_misleading: A or Neither: 1; B: 2. Conjoint analysis choice (recoded from conjoint, used in conjoint.R). /!\\ Misleading since Neither is recoded as 1."
    for (v in intersect(variables_conjoint_domains, names(e))) {
      e[[paste0(v, "_original")]] <- e[[v]]
      e[[v]] <- policies_domains[e[[v]]]
      label(e[[v]]) <- paste0(v, ": Policy domain n°", substr(v, 5, 5), " of the conjoint analysis (cf. policies_domains).")
    }
    policies_l <- unlist(setNames(policies_conjoint[[languages_country[[country]][1]]], conjoint_attributes))
    for (v in intersect(variables_conjoint_policies, names(e))) {
      e[[paste0(v, "_original")]] <- e[[v]]
      e[[v]] <- policies_code[e[[v]]]
      for (j in names(correct_policies)) e[[v]][grepl(j, e[[paste0(v, "_original")]])] <- correct_policies[j]
      label(e[[v]]) <- paste0(v, ": Policy code of domain", substr(v, 7, 7), " for Candidate ", substr(v, 5, 5), " in the conjoint analysis (cf. policies_code).")
    }  
    for (leaning in c("", "_strict", "_party", "_party_strict")) { for (i in 1:2) {
        e[[paste0("leaning_conjoint_", i, leaning)]] <- 1
        max_i <- apply(sapply(e[, eval(str2expression(paste0("variables_conjoint_policies_", i)))], function(x) eval(str2expression(paste0("policies_leaning", leaning)))[x, country]), 1, max)
        min_i <- apply(sapply(e[, eval(str2expression(paste0("variables_conjoint_policies_", i)))], function(x) eval(str2expression(paste0("policies_leaning", leaning)))[x, country]), 1, min)
        e[[paste0("leaning_conjoint_", i, leaning)]][max_i == 2] <- 2
        e[[paste0("leaning_conjoint_", i, leaning)]][min_i == 0] <- 0 
        e[[paste0("leaning_conjoint_", i, leaning)]][max_i - min_i == 2] <- -1
        e <- create_item(paste0("leaning_conjoint_", i, leaning), labels = c("Inconsistent" = -1, "Left" = 0, "Unclear" = 1, "Right" = 2), values = -1:2, df = e, 
                         annotation = paste0("leaning_conjoint_", i, leaning, ": [-1: Inconsistent; 0: Left; 1: Unclear; 2: Right]. Political leaning of the program of Candidate ", i, " in the conjoint analysis", if (grepl("_strict", leaning)) "(strict version, i.e. considering less_aid as Right and millionaire_tax as Left)."))
        e[[paste0("consistent_conjoint_", i, leaning)]] <- e[[paste0("leaning_conjoint_", i, leaning)]] != -1
        label(e[[paste0("consistent_conjoint_", i, leaning)]]) <- paste0("consistent_conjoint_", i, leaning, ": T/F. Political leaning of the program of Candidate ", i, "is consistent (i.e. only Left and Unclear or Right and Unclear policies).", if (grepl("_strict", leaning)) "(strict version, i.e. considering less_aid as Right and millionaire_tax as Left).")
      } 
      e[[paste0("consistent_conjoints", leaning)]] <- e[[paste0("consistent_conjoint_1", leaning)]] & e[[paste0("consistent_conjoint_2", leaning)]]
    }
    label(e$consistent_conjoints) <- "consistent_conjoints: T/F. Political leaning of the programs of both Candidates are consistent (consistent_conjoint_1 & consistent_conjoint_2, cf. policies_leaning)."
    label(e$consistent_conjoints_strict) <- "consistent_conjoints_strict: T/F. Political leaning of the programs of both Candidates are consistent (consistent_conjoint_1_strict & consistent_conjoint_2_strict, cf. policies_leaning_strict) (strict version, i.e. considering less_aid as Right and millionaire_tax as Left)."
    label(e$consistent_conjoints_party) <- "consistent_conjoints_party: T/F. Political leaning of the programs of both Candidates are consistent (consistent_conjoint_1_party & consistent_conjoint_2_party, cf. policies_leaning_party) (party version, i.e. leaning is based on the party that endorses the policy)."
    label(e$consistent_conjoints_party_strict) <- "consistent_conjoints_party_strict: T/F. Political leaning of the programs of both Candidates are consistent (consistent_conjoint_1_party_strict & consistent_conjoint_2_party_strict, cf. policies_leaning_party_strict) (party version, i.e. leaning is based on the party that endorses the policy; & strict version, i.e. considering less_aid as Right and millionaire_tax as Left)."
  }
  e$global_movement_support <- e$global_movement_spread | e$global_movement_demonstrate | e$global_movement_donate | e$global_movement_strike
  e$global_movement_part <- e$global_movement_demonstrate | e$global_movement_donate | e$global_movement_strike
  
  return(e)
}


start_time <- Sys.time()
survey_data <- setNames(lapply(countries, function(c) { prepare(country = c, scope = "final", fetch = F, convert = T, remove_id = T, rename = T, pilot = FALSE, weighting = T) }), countries)
all <- Reduce(function(df1, df2) { merge(df1, df2, all = T) }, survey_data)
list2env(survey_data, envir = .GlobalEnv)
all$weight <- all$weight_country * (adult_pop[all$country]/sum(adult_pop[unique(all$country)])) / (sapply(all$country, function(c) { sum(all$country == c)})/(nrow(all)))

e <- all <- compute_custom_redistr(all, name = "all")
beep()
data_all <- setNames(lapply(countries, function(c) { prepare(country = c, scope = "all", fetch = F, convert = T, rename = T, pilot = FALSE, weighting = FALSE) }), countries)
a <- Reduce(function(df1, df2) { merge(df1, df2, all = T) }, data_all)
a$weight <- 1
rm(survey_data, data_all)
beep()
Sys.time() - start_time


mean_custom_redistr_stats <- list()
for (v in names(mean_custom_redistr)) { 
  write.csv2(data.frame(quantiles = seq(0.001, 1, .001), revenus = round(mean_custom_redistr[[v]])[2:1001]), paste0("../interactive_graph/mean_custom_redistr/", v, ".csv"), row.names = F)
  share_winners <- max(which(mean_custom_redistr[[v]] > current_inc))
  if (share_winners > -Inf) mean_custom_redistr_stats[[v]] <- c("share_winners" = (share_winners-1)/10, "min_income" = round(mean_custom_redistr[[v]][1]), "transfer" = round(100*sum(mean_custom_redistr[[v]][1:share_winners] - current[1:share_winners])/sum(current_inc[1:1000]), 2)) 
  else warning(paste("Problem in mean_custom_redistr for ", v))
}


zscores_data <- no.na(as.data.frame(lapply(variables_interest, function(v) (e[[v]] - wtd.mean(e[[v]], e$weight))/sqrt(wtd.var(as.numeric(e[[v]]), e$weight)))), 0)
loadings <- setNames(as.numeric(factanal(zscores_data, 1)$loadings), variables_interest)
e$latent_support_global_redistr <- 0
for (i in 1:length(variables_interest)) e$latent_support_global_redistr <- e$latent_support_global_redistr + loadings[i]*zscores_data[, i]
e$latent_support_global_redistr <- (e$latent_support_global_redistr - wtd.mean(e$latent_support_global_redistr, e$weight))/sqrt(wtd.var(e$latent_support_global_redistr, e$weight))
names(zscores_data) <- variables_interest
(kmo <- KMO(cor(zscores_data, use = "pairwise.complete.obs")))
rm(zscores_data)

e$gcs_lost <- setNames(c(17, 48, 18, 39, 13, 24, 14, 48, 30, 101, 88), countries)[e$country]
e$gcs_price_increase <- features["price_increase", main_languages[e$country]]
for (v in paste0(c("affected", "transfer"), "_top", c(1,1,3,3))) e[[v]] <- as.numeric(features[v, main_languages[e$country]])/100
negative_variables_interest <- c("share_solidarity_opposed", "global_movement_no", "why_hic_help_lic_none", "nationalist", "individualist")
for (v in negative_variables_interest) e[[paste0("minus_", v)]] <- -e[[v]]
variables_interest_positive <- variables_interest
for (v in negative_variables_interest) variables_interest_positive[v] <- paste0("minus_", v)
e$irt_global_redistr <- fscores(mirt(e[, variables_interest_positive], 1, itemtype = "graded", weights = e$weight)) 
all <- e




create_conjoint_sample <- function(df = all) {
  df$program_a <- sapply(1:nrow(df), function(n) {paste(df[n, paste0("F-1-1-", 1:5)], collapse = ' ')})
  df$program_b <- sapply(1:nrow(df), function(n) {paste(df[n, paste0("F-1-2-", 1:5)], collapse = ' ')})
  df$millionaire_tax_in_a <- grepl("foreign_policy1", df$program_a)
  df$millionaire_tax_in_b <- grepl("foreign_policy1", df$program_b)
  df$cut_aid_in_a <- grepl("foreign_policy2", df$program_a)
  df$cut_aid_in_b <- grepl("foreign_policy2", df$program_b)
  df$foreign3_in_a <- grepl("foreign_policy3", df$program_a)
  df$foreign3_in_b <- grepl("foreign_policy3", df$program_b)
  df$millionaire_tax_in_program <- df$millionaire_tax_in_a
  df$cut_aid_in_program <- df$cut_aid_in_a
  df$foreign3_in_program <- df$foreign3_in_a
  df$program <- df$program_a
  df$program_preferred <- df$conjoint == "Candidate A"
  df$leaning_conjoint <- df$leaning_conjoint_1
  df$profile <- "A"
  temp <- df
  temp$millionaire_tax_in_program <- temp$millionaire_tax_in_b
  temp$cut_aid_in_program <- temp$cut_aid_in_b
  temp$foreign3_in_program <- temp$foreign3_in_b
  temp$leaning_conjoint <- temp$leaning_conjoint_2
  temp$program <- temp$program_b
  temp$program_preferred <- temp$conjoint == "Candidate B"
  temp$profile <- "B"
  call <- rbind(df, temp)
  call <- call[, intersect(names(call), c(variables_conjoint_all, variables_conjoint_consistency_all, variables_sociodemos_all, "country", "country_name", "n", "stayed", "millionaire_agg", "vote_voters", "vote_Eu", "vote_JP", "saudi",
                                          "vote_factor", "program", "program_preferred", "cut_aid_in_program", "millionaire_tax_in_program", "foreign3_in_program", "weight", "weight_country", "leaning_conjoint", "profile"))]
  call$millionaire_vote <- ifelse(call$millionaire_tax_in_program | (call$vote_factor == "Non-voter, PNR or Other"), as.character(call$vote_factor), "millionaire_out")
  call$millionaire_vote <- relevel(factor(call$millionaire_vote), "millionaire_out")
  call$program_preferred_left <- ifelse(call$vote_factor == "Left", call$program_preferred, NA)
  call$program_preferred_center_right <- ifelse(call$vote_factor == "Center-right or Right", call$program_preferred, NA)
  call$program_preferred_right <- ifelse(call$vote_factor %in% c("Center-right or Right", "Far right"), call$program_preferred, NA)
  call$program_preferred_far_right <- ifelse(call$vote_factor == "Far right", call$program_preferred, NA)
  call$program_preferred_far_right[call$country == "US"] <- call$program_preferred_right[call$country == "US"]
  call$program_preferred_pnr <- ifelse(call$vote_factor == "Non-voter, PNR or Other", call$program_preferred, NA)
  return(call)
}
call <- create_conjoint_sample(all)
calla <- create_conjoint_sample(a)




classify_gpt <- function(prompt, max_tokens = 250) {
  res <- POST(
    url = "https://api.openai.com/v1/chat/completions",
    add_headers(Authorization = paste("Bearer", readLines("openai_key.txt")), `Content-Type` = "application/json"),
    body = toJSON(list(model = "gpt-4.1", messages = list(list(role = "user", content = prompt)), max_tokens = max_tokens, temperature = 0), auto_unbox = TRUE))
  stop_for_status(res)
  resp <- content(res, as = "text", encoding = "UTF-8")
  resp_list <- fromJSON(resp)
  resp_list$choices$message$content
}
gpt_prompt <- function(response_text) {
  lbls <- paste0("* ", field_names, ": ", names(field_names), collapse = "\n")
  paste0("Given the following survey responses, classify them into all applicable categories from the list below. Return a machine-readable comma-separated list of category keywords (use the keywords only, not the descriptions).",
    "Each response can be classified in multiple categories.\n\nSurvey response: \"", response_text, "\"\n\nCategories:\n", lbls, "\n\nCategory keywords:")
}

all_gpt <- readRDS("../data_raw/fields/all_gpt.rds")
e <- all <- merge(all, all_gpt, all = T)




save.image(".RData")
