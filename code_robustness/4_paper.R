
decrit("custom_redistr_self_lose")
decrit("custom_redistr_self_gain")
decrit(all$revenue_split_few_global > 0)
decrit(all$revenue_split_few_global)
summary(lm(program_preferred ~ millionaire_tax_in_program + cut_aid_in_program + foreign3_in_program, data = call, weights = weight))
decrit("vote_intl_coalition")
decrit("global_movement_support")
decrit("global_movement_support", which = all$millionaire == 5)
decrit("global_movement_support", which = all$millionaire == 5, weight = F)
decrit("global_tax_support")
decrit("intl_tax_support")
decrit("ics_high_support")
decrit("ics_low_support")
round(sapply(c("all", countries), function(c) wtd.median(d(c)$gcs_belief_own, weight = d(c)$weight, na.rm = T) - wtd.mean(d(c)$gcs_support, d(c)$weight)))
round(wtd.median(all$gcs_belief_us, weight = all$weight * (all$country != "US"), na.rm = T) - wtd.mean(US$gcs_support, US$weight))
summary(lm((likely_solidarity > 0) ~ info_solidarity, data = e, weights = weight))
summary(lm(share_solidarity_supported ~ info_solidarity, data = e, weights = weight))
summary(ivreg(share_solidarity_supported ~ (likely_solidarity > 0) | info_solidarity, data = e, weights = weight))
iv_model <- ivreg(share_solidarity_supported ~ (likely_solidarity > 0) | info_solidarity, data = e, weights = weight)
decrit("group_defended")
for (l in names(lmgs)) print(paste0("R² ", l, ": ", round(lmgs[[l]]@R2, 4)))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$universalist, d(c)$weight), 2))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$universalist, d(c)$weight * (d(c)$country_name %in% countries_Eu)), 5))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$universalist, d(c)$weight * (d(c)$vote_agg == "Left")), 2))


decrit(all$country, weight = F)
decrit(all$date[all$country != "RU"])
decrit(all$date[all$country == "RU"])
binconf(469/2, 469) - .5
binconf(1000/2, 1000) - .5
binconf(3000/2, 3000) - .5

for (l in c("lmg_gcs_support_few", "lmg_share_solidarity_supported_few", "lmg_gcs_support_few_wo_vote_country", "lmg_share_solidarity_supported_few_wo_vote_country")) print(paste0("R² ", l, ": ", round(lmgs[[l]]@R2, 2)))

sapply(c("all", countries), function(c) round(median(d(c)$duration, na.rm = T), 3))
decrit("survey_biased")
mean(a$valid)
mean(a$dropout[a$valid])
mean(a$dropout_late[a$valid])
mean(!a$legit[a$stayed])
mean(!a$attentive[a$stayed])
mean(a$duration[a$stayed] < 6)
mean((a$duration < 6 & !a$attentive)[a$stayed])



decrit(all$field_keyword_global_inequality, all, which = all$variant_field == "injustice")
decrit(all$field_gpt_global_inequality, all, which = all$variant_field == "injustice")
decrit(all$field_manual_global_inequality, all, which = all$variant_field == "injustice")
all$field_en[all$variant_field == "injustice"][sample(setdiff(which(all$field_gpt_global_inequality[all$variant_field == "injustice"]), which(all$field_manual_global_inequality[all$variant_field == "injustice"])), 10)]
all$field_en[all$variant_field == "injustice"][sample(setdiff(which(all$field_manual_global_inequality[all$variant_field == "injustice"]), which(all$field_keyword_global_inequality[all$variant_field == "injustice"])), 10)]
decrit(all$field_gpt_global_inequality[all$field_en %in% c("poverty", "Poverty")])
all$field_keyword_global_inequality[all$field_en %in% "inequality among humans"]
decrit(all$field_manual_money, all, which = all$variant_field %in% c("concerns", "wish"))
summary(lm(field_manual_money ~ factor(income_decile), data = all, subset = all$variant_field %in% c("concerns", "wish"), weights = weight))
decrit("field_manual_money", which = all$variant_field %in% c("concerns", "wish") & all$income_decile == 10, data = all)
decrit("field_manual_money", which = all$variant_field %in% c("concerns", "wish") & all$income_decile == 1, data = all)
summary(lm(e$field_manual_money ~ gini_2019[e$country]))
summary(lm(e$field_manual_money ~ gdp_pc_nominal_2024[e$country]))
summary(lm(e$field_manual_money ~ gini_2019[e$country] + gdp_pc_nominal_2024[e$country]))

decrit(all$field_manual_own_country | all$field_manual_global_inequality, which = all$variant_field %in% c("injustice") & all$field_manual_inequality, data = all)
decrit(all$field_manual_own_country, which = all$variant_field %in% c("injustice") & all$field_manual_inequality, data = all)
decrit(all$field_manual_global_inequality, which = all$variant_field %in% c("injustice") & all$field_manual_inequality, data = all)
sort(round(sapply(c("all", countries), function(c) wtd.mean(d(c)$field_manual_global_inequality, d(c)$weight * (d(c)$variant_field %in% "injustice") )), 3))
decrit(grepl("clean water", all$field_en), which = all$variant_field %in% c("injustice") & all$field_manual_inequality, data = all)
decrit(grepl("starv", all$field_en), which = all$variant_field %in% c("injustice") & all$field_manual_inequality, data = all)


summary(lm(vote == "Far right" ~ field_manual_immigration, data = all, weights = weight))
(22.1+8.78)/8.78
summary(lm(age > 65 ~ field_manual_old_age, data = all, weights = weight))
with(e, cor(field_manual_immigration, vote == "Far right", use = "complete.obs"))
with(e, cor(field_manual_far_right_criticism, vote == "Left", use = "complete.obs"))
with(e, cor(field_manual_old_age, age, use = "complete.obs"))
with(e, cor(field_manual_old_age, age > 50, use = "complete.obs"))
with(e, cor(field_manual_health, age, use = "complete.obs"))
with(e, cor(field_manual_health, age_exact > 55, use = "complete.obs"))
with(e, cor(field_manual_job, employment_status == "Unemployed (searching for a job)", use = "complete.obs"))
with(e, cor(field_manual_animals, group_defended == "Sentient beings", use = "complete.obs"))
with(e, cor(field_manual_education, employment_status == "Student", use = "complete.obs"))
with(e, cor(field_manual_environment, vote == "Left", use = "complete.obs"))
with(e, cor(field_manual_money, income_quartile, use = "complete.obs"))
with(e, cor(field_manual_far_right_criticism, vote == "Non-voter, PNR or Other", use = "complete.obs"))
with(e, cor(field_manual_nothing, vote == "Non-voter, PNR or Other", use = "complete.obs"))
with(US, cor(field_manual_discrimination, race_black, use = "complete.obs"))
with(e, cor(field_manual_inequality, vote == "Left", use = "complete.obs"))
with(e, cor(field_manual_far_right_criticism, vote == "Far right", use = "complete.obs"))
with(e, cor(field_manual_corruption, vote == "Far right" , use = "complete.obs"))
with(e, cor(field_manual_security, vote == "Far right", use = "complete.obs"))
with(e, cor(field_manual_family, group_defended == "Family and self", use = "complete.obs"))
with(e, cor(field_manual_taxes_welfare, vote == "Left", use = "complete.obs"))
with(e, cor(field_manual_education, education, use = "complete.obs"))
with(e, cor(field_manual_own_country, vote == "Far right", use = "complete.obs"))
with(e, cor(field_manual_relationships, couple, use = "complete.obs"))
with(e, cor(field_manual_happiness, well_being, use = "complete.obs"))
with(e, cor(field_manual_global_issue, group_defended == "Humans", use = "complete.obs"))
with(e, cor(field_manual_global_issue, vote == "Left", use = "complete.obs"))
with(e, cor(field_manual_discrimination, foreign_origin, use = "complete.obs"))



wtd.mean(all$revenue_split_few_global, all$weight)
sort(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$revenue_split_few_global, d(c)$weight), 3)))
wtd.t.test(x = all$revenue_split_few_global, y = 33.4*2/5, alternative = "greater", weight = all$weight)
wtd.t.test(x = JP$revenue_split_few_global, y = 33.4*2/5, alternative = "greater", weight = JP$weight)
wtd.t.test(x = CH$revenue_split_few_global, y = 33.4*2/5, alternative = "greater", weight = CH$weight)
wtd.mean(all$revenue_split_few_global, all$weight)/(33.4*2/5)
wtd.mean(all$revenue_split_few_global == 0, all$weight)
wtd.mean(all$revenue_split_few_global, all$weight * all$country %in% c("US", "FR", "DE", "GB", "ES"))
wtd.mean(all$revenue_split_few_global, all$weight * all$country %in% c("US", "FR", "DE", "GB", "ES"))/(33.4*2/5)
wtd.mean(all$revenue_split_few_global, all$weight)/wtd.mean(all$revenue_split_few_domestic_education_healthcare, all$weight)

sort(sapply(variables_split_many, function(c) wtd.mean(all[[c]], all$weight, na.rm = T)), decreasing = T)
with(all, summary(lm((split_many_global/split_nb_global) ~ as.factor(split_nb_global), weights = weight))) 
wtd.mean(all$split_nb_global, all$weight)
wtd.mean(all$split_many_global, all$weight)
wtd.mean(all$split_many_global, all$weight)/wtd.mean(all$split_nb_global, all$weight)
decrit("revenue_split", RU)
wtd.mean(RU$revenue_split == 0, RU$weight)


round(wtd.median(all$gcs_belief_own, weight = all$weight, na.rm = T) - sapply(c("all", countries), function(c) wtd.mean(d(c)$gcs_support, d(c)$weight)))
round(wtd.median(all$gcs_belief_us, weight = all$weight * (all$country != "US"), na.rm = T) - wtd.mean(US$gcs_support, US$weight))
gcs_support <- sapply(c("all", countries), function(c) wtd.mean(d(c)$gcs_support, d(c)$weight))

decrit(all$gcs_belief_own >= 50)
decrit("gcs_support", which = all$gcs_belief_own >= 50)
decrit("gcs_support", which = all$gcs_belief_own < 50)
decrit("gcs_belief_own", which = all$gcs_support > 0)
decrit("gcs_belief_own", which = all$gcs_support == 0)
decrit(all$gcs_belief_own >= 50, which = all$gcs_support > 0)
decrit(all$gcs_belief_own >= 50, which = all$gcs_support == 0)


summary(lm(ics_support ~ variant_ics, data = all, weights = weight))
summary(lm(ics_support ~ (variant_ics == "high") + (variant_ics == "high_color") + (variant_ics == "low"), data = all, weights = weight, subset = all$country %in% names(countries_Eu)))
summary(lm(ics_support ~ (variant_ics == "high") + (variant_ics == "high_color") + (variant_ics == "low"), data = all, weights = weight, subset = all$country %in% c("JP", "US")))
summary(lm(ics_support ~ (variant_ics == "high") + (variant_ics == "high_color") + (variant_ics == "mid"), data = all, weights = weight, subset = all$country == "JP"))
summary(lm(ics_support ~ (variant_ics == "high") + (variant_ics == "high_color") + (variant_ics == "low"), data = all, weights = weight, subset = all$country == "US"))
summary(lm(ics_support ~ variant_ics + I(country %in% c("FR", "RU", "IT", "GB", "DE", "PL", "JP")) + I(country %in% c("US", "SA")) + variant_ics:I(country %in% c("FR", "RU", "IT", "GB", "DE", "PL", "JP")) + variant_ics:I(country %in% c("US", "SA")), data = all, weights = weight, subset = grepl("high", all$variant_ics))) 
summary(lm(ics_support ~ variant_ics, data = all, weights = weight, subset = all$country %in% c("ES", "CH")))

decrit("gcs_understood")
summary(lm(ics_support ~ gcs_understood * variant_ics, data = all, weights = weight))
summary(lm(reg_formula("gcs_support", c(variables_socio_demos, "!gcs_understood")), data = all, weights = weight))
summary(lm(reg_formula("ics_support", c(variables_socio_demos, "!gcs_understood")), data = all, weights = weight))
wtd.mean(sapply(countries, function(c) wtd.mean(d(c)$ncs_support > 0, d(c)$weight)) - c(0.440548811, .377372885, 0.715080473, 0.541907808, 0.578242322, 0.579737655, NA, 0.592091901, NA, NA, 0.529638041), adult_pop, na.rm = T)


round(heatmap_table(vars = variables_wealth_tax_support, data = all, along = "country_name", levels = levels_default, conditions = ">= 1", export_xls = F, folder = "../figures/"), 3)
with(e, summary(lm(wealth_tax_support ~ (variant_wealth_tax == "global") + (variant_wealth_tax == "intl"))))


decrit("conjoint")
summary(reg_conjoint <- lm(program_preferred ~ millionaire_tax_in_program + cut_aid_in_program + foreign3_in_program, data = call, weights = weight))
coeftest(reg_conjoint, vcov = vcovCL(reg_conjoint, cluster = ~n))

(summary(clog <- clogit(program_preferred ~ millionaire_tax_in_program + cut_aid_in_program + foreign3_in_program + strata(n), data = call, weights = weight)))
prob <- wtd.mean(call$program_preferred, call$weight)
coef(clog)["millionaire_tax_in_programTRUE"] * prob * (1 - prob)
coef(clog)["cut_aid_in_programTRUE"] * prob * (1 - prob)

conjoint_effects <- sapply(names(amce)[grepl("EN", names(amce)) & (nchar(names(amce)) < 6)], function(i) sapply(names(amce[[i]]$estimates), function(k) amce[[i]]$estimates[[k]][1,]))
for (i in 1:5) for (j in 1:9) conjoint_effects[[i,j]] <- conjoint_effects[[i,j]] * adult_pop[-c(9:10)][j]/mean(adult_pop[-c(9:10)])
conjoint_effects <- conjoint_effects_mod <- unlist(conjoint_effects)
conjoint_effects_mod[names(conjoint_effects) %in% "foreignpolicyforeignpolicy2"] <- -conjoint_effects_mod[names(conjoint_effects) %in% "foreignpolicyforeignpolicy2"]
conjoint_effects_mod[!names(conjoint_effects) %in% c("foreignpolicyforeignpolicy1", "foreignpolicyforeignpolicy2")] <- abs(conjoint_effects_mod[!names(conjoint_effects) %in% c("foreignpolicyforeignpolicy1", "foreignpolicyforeignpolicy2")])
mean(conjoint_effects_mod[names(conjoint_effects) %in% c("foreignpolicyforeignpolicy1")])/mean(abs(conjoint_effects_mod))
X <- abs(conjoint_effects_mod)
permutation_means <- replicate(1e5, {mean(sample(X, 9, replace = FALSE))})
mean(mean(conjoint_effects_mod[names(conjoint_effects) %in% "foreignpolicyforeignpolicy1"]) > permutation_means)
mean(mean(conjoint_effects_mod[names(conjoint_effects) %in% "foreignpolicyforeignpolicy2"]) > permutation_means)

decrit(!call$consistent_conjoints_party, data = call)
reg_conjoint_cons_party <- lm(program_preferred ~ millionaire_tax_in_program + cut_aid_in_program + foreign3_in_program, data = call, weights = weight, subset = call$consistent_conjoints_party) 
coeftest(reg_conjoint_cons_party, vcov = vcovCL(reg_conjoint_cons_party, cluster = ~n))
decrit("consistent_conjoints_party_strict", data = call)
reg_conjoint_cons_party_strict <- lm(program_preferred ~ millionaire_tax_in_program + cut_aid_in_program + foreign3_in_program, data = call, weights = weight, subset = call$consistent_conjoints_party_strict) 
coeftest(reg_conjoint_cons_party_strict, vcov = vcovCL(reg_conjoint_cons_party_strict, cluster = ~n))

effects_conjoint <- policies_leaning[-18,]
for (c in countries[-c(9:10)]) for (v in row.names(effects_conjoint)) if (!is.na(policies_leaning[v,c])) effects_conjoint[v,c] <- amce[[languages_country[[c]][1]]]$estimates[[gsub("[_0-9]", "", v)]][1, paste0(gsub("[_0-9]", "", v), sub("_", "", v))]
colSums((effects_conjoint - colMeans(effects_conjoint, na.rm = T)) * (policies_leaning_party[-18,] == 0), na.rm = T)
colSums((effects_conjoint - colMeans(effects_conjoint, na.rm = T)) * (policies_leaning_party[-18,] == 1), na.rm = T)
colSums((effects_conjoint - colMeans(effects_conjoint, na.rm = T)) * (policies_leaning_party[-18,] == 2), na.rm = T)
wtd.mean(colSums((effects_conjoint - colMeans(effects_conjoint, na.rm = T)) * (policies_leaning_party[-18,] == 0), na.rm = T), adult_pop[-c(9,10)])
wtd.mean(colSums((effects_conjoint - colMeans(effects_conjoint, na.rm = T)) * (policies_leaning_party[-18,] == 1), na.rm = T), adult_pop[-c(9,10)])
wtd.mean(colSums((effects_conjoint - colMeans(effects_conjoint, na.rm = T)) * (policies_leaning_party[-18,] == 2), na.rm = T), adult_pop[-c(9,10)])


summary(lm(reg_formula("gcs_support", c(control_variables[-11], "variant_warm_glow")), data = all, weights = weight, subset = variant_warm_glow != "NCS" & !country %in% c("SA", "RU")))

summary(first_stage_wo_control <- lm((likely_solidarity > 0) ~ info_solidarity, data = e, weights = weight))
summary(first_stage <- lm(reg_formula("(likely_solidarity > 0)", c("info_solidarity", control_variables[-11])), data = e, weights = weight))
summary(iv_model <- ivreg(reg_formula("share_solidarity_supported", c("(likely_solidarity > 0)", control_variables[-11])), instruments = reg_formula("", c("info_solidarity", control_variables[-11])), data = e, weights = weight)) 
(effF_wo_control <- eff_F(data = e, Y = "share_solidarity_supported", D = "I(likely_solidarity > 0)", Z = "info_solidarity", controls = NULL, weights = "weight"))
(effF <- eff_F(data = e, Y = "share_solidarity_supported", D = "I(likely_solidarity > 0)", Z = "info_solidarity", controls = control_variables[-11], weights = "weight"))
summary(ols_model <- lm(reg_formula("share_solidarity_supported", c("(likely_solidarity > 0)", control_variables[-11])), data = e, weights = weight))
summary(direct_effect <- lm(reg_formula("share_solidarity_supported", c("info_solidarity", control_variables[-11])), data = e, weights = weight)) 
for (unmentioned in c(T, F)) {
  vars_info <- variables_solidarity_support[grepl("debt_relief|aviation_levy", variables_solidarity_support) == unmentioned]
  e$share_supported_info <- rowMeans(sapply(vars_info, function(v) as.numeric(e[[v]]) > 0), na.rm = T)
  effect_info <- lm(reg_formula("share_supported_info", c("info_solidarity", control_variables[-11])), data = e, weights = weight)
  print(c("policies" = length(vars_info), "effect" = unname(coef(effect_info)[2]), "se" = unname(sqrt(diag(vcovHC(effect_info, type = "HC1")))[2])))
}
stargazer(first_stage_wo_control, first_stage, iv_model, ols_model, direct_effect, 
          se = lapply(c("first_stage_wo_control", "first_stage", "iv_model", "ols_model", "direct_effect"), function(m) sqrt(diag(vcovHC(eval(str2expression(m)), type = "HC1")))),
          column.labels = c("IV 1st Stage", "IV 1st Stage", "IV 2nd Stage", "OLS", "Direct Effect"), model.names = FALSE, no.space = TRUE,
          keep.stat = c("n", "rsq"), label = "tab:iv", dep.var.caption = "", 
          dep.var.labels = c("\\makecell{Believes global\\\\redistribution likely}", "Share of plausible global policies supported"),
          covariate.labels = c("Information treatment", "Believes global redistribution likely", "(Intercept)"), keep = c("solidarity", "Constant"),
          type = "latex", style = "default", out = "../tables/IV_warm_glow_no_star.tex", float = FALSE, star.cutoffs = NA,
          title = "Effect on support for global redistribution of believing that it is likely.", omit.table.layout = "n", 
          add.lines = list(c("Controls: sociodemos and vote", "", "\\checkmark", "\\checkmark", "\\checkmark", "\\checkmark"), 
                           c("Effective F-statistic", sprintf("%.2f", effF_wo_control), sprintf("%.2f", effF), "", "", "")))  


summary(lm(share_solidarity_diff ~ saudi, data = all, subset = all$country == "SA", weights = weight))
sort(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$share_solidarity_supported - d(c)$share_solidarity_opposed, d(c)$weight * (d(c)$vote == "Left")), 2)))
sort(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$share_solidarity_supported - d(c)$share_solidarity_opposed, d(c)$weight * (d(c)$vote == "Far right" | (d(c)$country == "US" & d(c)$vote == 1))), 2)) - sapply(c("all", countries), function(c) round(wtd.mean(d(c)$share_solidarity_supported - d(c)$share_solidarity_opposed, d(c)$weight * (d(c)$vote == "Left")), 2)))


sapply(c("all", countries), function(c) round(wtd.mean(d(c)$ncqg_fusion >= 600, d(c)$weight * (d(c)$variant_ncqg == "Short"), na.rm = T), 2))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$ncqg_fusion >= 600, d(c)$weight * (d(c)$variant_ncqg == "Full"), na.rm = T), 2))



(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$top1_tax_support > 0, d(c)$weight), 2)))
(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$top1_tax_support < 0, d(c)$weight), 2)))
(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$top3_tax_support > 0, d(c)$weight), 3)))
(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$top3_tax_support < 0, d(c)$weight), 2)))

(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$convergence_support > 0, d(c)$weight), 2)))
(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$convergence_support < 0, d(c)$weight), 2)))
sort(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$convergence_support > 0, d(c)$weight * (d(c)$convergence_support != 0)), 2)))

(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$global_movement_spread | d(c)$global_movement_demonstrate | d(c)$global_movement_donate | d(c)$global_movement_strike, d(c)$weight), 3)))
(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$global_movement_demonstrate | d(c)$global_movement_donate | d(c)$global_movement_strike, d(c)$weight), 3)))
wtd.mean((all$vote == -1) * (all$vote_agg == 0), all$weight)
(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$vote_intl_coalition > 0, d(c)$weight * (d(c)$vote == -1) * (d(c)$vote_agg == 0)), 3)))
(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$vote_intl_coalition < 0, d(c)$weight * (d(c)$vote == -1) * (d(c)$vote_agg == 0)), 3)))
decrit(all$country, data = all, which = all$millionaire == 5)
decrit(all$country %in% names(countries_Eu), data = all, which = all$millionaire == 5)


decrit(all$reparations_support > 0)
decrit(all$reparations_support < 0)
decrit(IT$reparations_support > 0, data = IT)

sapply(c("all", countries), function(c) round(wtd.mean(d(c)$my_tax_global_nation > 0, d(c)$weight), 3))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$my_tax_global_nation < 0, d(c)$weight), 3))

sort(sapply(c("all", countries), function(c) round(wtd.mean(d(c)$universalist, d(c)$weight), 4)))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$universalist, d(c)$weight * (d(c)$country_name %in% countries_Eu)), 5))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$universalist, d(c)$weight * (d(c)$vote_agg == "Left")), 2))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$universalist, d(c)$weight * (d(c)$vote_agg > 0)), 2))

cor(e$field_universalism, e$latent_support_global_redistr, use = "complete.obs")
cor(e$field_manual_inequality, e$latent_support_global_redistr, use = "complete.obs")
cor(e$field_keyword_inequality, e$latent_support_global_redistr, use = "complete.obs")
cor(e$field_gpt_inequality, e$latent_support_global_redistr, use = "complete.obs")
cor(e$universalist, e$latent_support_global_redistr, use = "complete.obs")
cor(e$field_universalism, e$universalist, use = "complete.obs")
cor(e$field_universalism2, e$latent_support_global_redistr, use = "complete.obs")
summary(lm(latent_support_global_redistr ~ field_universalism, data = all, weights = weight))
summary(lm(latent_support_global_redistr ~ field_universalism2, data = all, weights = weight))




(summary(reg_anchoring_winners <- lm(custom_redistr_winners ~ variant_sliders, weights = weight, data = all, subset = custom_redistr_satisfied_touched > 0)))
reg_anchoring_winners$coefficients[2]/20
(summary(reg_anchoring_losers <- lm(custom_redistr_losers ~ variant_sliders, weights = weight, data = all, subset = custom_redistr_satisfied_touched > 0)))
reg_anchoring_losers$coefficients[2]/10
(summary(reg_anchoring_degree <- lm(custom_redistr_degree ~ variant_sliders, weights = weight, data = all, subset = custom_redistr_satisfied_touched > 0)))
reg_anchoring_degree$coefficients[2]/5

sapply(c("all", countries), function(c) round(wtd.mean(d(c)$custom_redistr_satisfied, d(c)$weight)))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$custom_redistr_skip, d(c)$weight)))
sapply(c("all", setdiff(countries, "RU")), function(c) round(wtd.mean(d(c)$custom_redistr_untouched, d(c)$weight, na.rm = T)))
wtd.mean(all$custom_redistr_satisfied, all$weight * (all$custom_redistr_untouched %in% 100))
decrit("custom_redistr_satisfied", all, which = all$vote_factor == "Left")
decrit("custom_redistr_satisfied", all, which = all$vote_factor == "Far right")
decrit("custom_redistr_satisfied", all, which = all$vote_factor == "Center-right or Right")
decrit("custom_redistr_satisfied", all, which = all$vote_factor == "Non-voter, PNR or Other")
decrit("custom_redistr_satisfied", all, which = all$education == 1)
decrit("custom_redistr_satisfied", all, which = all$education == 2)
decrit("custom_redistr_satisfied", all, which = all$education == 3)

decrit("custom_redistr_winners", which = all$custom_redistr_satisfied > 0)
decrit("custom_redistr_losers", which = all$custom_redistr_satisfied > 0)
decrit("custom_redistr_degree", which = all$custom_redistr_satisfied > 0)
algo_dis_av(49*10, 1000 - 18*10, 5, verbose = T)

sapply(c("all", countries), function(c) round(wtd.mean(d(c)$custom_redistr_self_lose, d(c)$weight * d(c)$custom_redistr_satisfied), 3))
sapply(c("all", countries), function(c) round(wtd.mean(d(c)$custom_redistr_self_gain, d(c)$weight * d(c)$custom_redistr_satisfied), 3))
decrit(all$custom_redistr_winners * all$custom_redistr_degree * all$custom_redistr_losers == 0, weights = all$weight, which = all$custom_redistr_satisfied > 0)

(max_winners <- min(which(mean_custom_redistr[["all_satisfied"]] < current_inc)))/10
100*sum(mean_custom_redistr[["all_satisfied"]][1:max_winners] - current[1:max_winners])/sum(current[1:1000])
(1000 - max(which(mean_custom_redistr[["all_satisfied"]] > current_inc)))/10
round(mean_custom_redistr$all_satisfied[1]/12)
Gini(current)
Gini(mean_custom_redistr$all_satisfied)
Gini(median_redistr <- algo_dis_av(49*10, 1000 - 18*10, 5))
sum(current[901:1001])/sum(current)
sum(mean_custom_redistr$all_satisfied[901:1001])/sum(mean_custom_redistr$all_satisfied)
sum(median_redistr[901:1001])/sum(median_redistr)
sum(current[1:501])/sum(current)
sum(mean_custom_redistr$all_satisfied[1:501])/sum(mean_custom_redistr$all_satisfied)
sum(median_redistr[1:501])/sum(median_redistr)
current[901]/current[101]
mean_custom_redistr$all_satisfied[901]/mean_custom_redistr$all_satisfied[101]
median_redistr[901]/median_redistr[101]





table_feature <- figures[c(50, 40, 37, 47, 48, 18:19, 22, 24, 26, 35:36, 29), c(3:13)]
colnames(table_feature) <- countries
table_feature <- gsub("early|onthly|et|ross", "", gsub("^\\$", "\\\\$", gsub("€", "\\euro{}", gsub("&nbsp;", "~", table_feature, fixed = T), fixed = T)))
row.names(table_feature) <- c("\\ref{q:ncs_support} NCS \\verb|amount_expenses| (LCU/m.)", "\\ref{q:gcs_support} GCS net cost (\\$/month)", "\\ref{q:gcs_support} GCS \\verb|amount_lost| (LCU/month)", 
                              "\\ref{q:gcs_support} GCS \\verb|amount_bi| (LCU/month)", "\\ref{q:gcs_support} GCS \\verb|price_increase| (\\%)", "\\ref{q:income} Income type: \\textbf{n}et/\\textbf{g}ross", 
                              "\\ref{q:top3_tax_support} Income period: \\textbf{m}onth/\\textbf{y}ear", "\\ref{q:top3_tax_support} 80k \\$PPP \\verb|lcu_80k|", "\\ref{q:top1_tax_support} 120k \\$PPP \\verb|lcu_120k|", "\\ref{q:top3_tax_support} 1M \\$PPP \\verb|lcu_1M|", 
                              "\\ref{q:revenue_split_few} Wealth tax revenue (\\$ bn)", "\\ref{q:revenue_split_few} Wealth tax revenue (\\% GNI)", "\\quad LCU per dollar (on Apr. 2, 2025)")
table_feature[3:4,] <- gsub("[^0-9]*", "", table_feature[3:4,])
table_feature %>% kable("latex", booktabs = TRUE, escape = FALSE, table.envir = NULL) %>% save_kable("../tables/features.tex")
temp <- readLines("../tables/features.tex")
cat(sub(" & FR", "Question; Feature & FR", temp), file = "../tables/features.tex")


gsub("-", "$-$", gsub("\\verb|convergence", "\\bottomrule \\end{tabular} \\switchcolumn \\begin{tabular}[h]{lr} \\verb|convergence", 
  kable(round(setNames(loadings, paste0("\\verb|", sub("expanding_security_council", "un_reform", gsub("solidarity_support", "pl_support", gsub("^transfer_|^why_hic_", "", names(loadings)))), 
  "|"))[order(-abs(loadings))], 3), format = "latex", booktabs = TRUE, col.names = c("Variable name", "Loading"), linesep = "", escape = FALSE), fixed = T)) %>% save_kable("../tables/efa.tex")
correlations <- cor(as.data.frame(lapply(e[, c(variables_interest, "latent_support_global_redistr")], as.numeric)), use = "pairwise.complete.obs")
sort(rowMeans(abs(correlations), na.rm = T))

cor(all$irt_global_redistr, all$latent_support_global_redistr)


export_keywods <- function(keys = keywords, strings = keywords_labels, file = "../tables/keywords.tex") {
  cat(paste("\\begin{itemize} \n \\item \\textbf{", paste(sapply(names(keys), function(k) paste0(strings[k], "}: \\texttt{", 
                                                                                                 gsub("|", "\\allowbreak|", gsub("^", "\\^{}", gsub("$", "\\$", keys[k], fixed = T), fixed = T), fixed = T))), 
                                                          collapse = "};\n \\item \\textbf{"), "}. \n \\end{itemize}"), file = file)
}
export_keywods()
export_keywods(keywords_comment, keywords_comment_labels, "../tables/keywords_comment.tex")


representativeness_table(c("All", "Eu", "EU"))
representativeness_table(countries[1:3])
representativeness_table(countries[4:7])
representativeness_table(countries[c(8,10,11)], omit = c("Not 25-64"))
representativeness_table(countries[8:11], omit = c("Not 25-64"))

  

desc_table(c("share_solidarity_supported", "gcs_support/100", "universalist", "vote_intl_coalition > 0", "convergence_support > 0", "wealth_tax_support", "sustainable_future"),
           dep.var.labels = c("\\makecell{Share of\\\\plausible\\\\policies\\\\supported}", "\\makecell{Supports\\\\the Global\\\\Climate\\\\Scheme}", "\\makecell{Universalist\\\\(Group\\\\defended:\\\\\\textit{Humans} or\\\\\\textit{Sentient beings})}", 
                              "\\makecell{More likely\\\\to vote\\\\for party\\\\in global\\\\coalition}", "\\makecell{Endorses\\\\convergence\\\\of all countries'\\\\GDP p.c.\\\\by 2100}", "\\makecell{Supports an\\\\international\\\\wealth tax\\\\funding LICs}", "\\makecell{Prefers a\\\\sustainable\\\\future}"),
          indep_vars = c(control_variables), filename = "determinants_paper", nolabel = F, model.numbers = T, omit = c("Country", "Employment", "partner", "Constant", "Race: Other", "region", "Region", "factorNA", "Urbanity: NA", "Urbanicity: NA", "Income quartile: NA")) 

desc_table(c("custom_redistr_transfer", "custom_redistr_transfer", "custom_redistr_transfer", "custom_redistr_self_lose", "custom_redistr_self_lose", "custom_redistr_satisfied", "custom_redistr_untouched", "custom_redistr_satisfied_touched"),
           dep.var.labels = c("\\makecell{Custom transfer\\\\(in \\% of world GDP)}", "\\makecell{Loses\\\\from custom\\\\redistribution}", "\\makecell{Satisfied with\\\\own custom\\\\redistr.}", "\\makecell{Has not\\\\touched the\\\\sliders}", "\\makecell{Touched the\\\\sliders and\\\\satisfied}"),
           indep_vars = control_variables, data = list(all, all[all$custom_redistr_satisfied > 0,], all[all$custom_redistr_satisfied_touched > 0,], all, all[all$custom_redistr_satisfied_touched > 0,], all, all, all),
           add_lines = list(c(44, paste("\\hline  \\\\[-1.8ex] Subsample: \\textit{Satisfied} & & \\checkmark & & & & & &")),
                            c(45, paste("Subsample: \\textit{Touched \\& Satisfied} & & & \\checkmark & & \\checkmark & & & \\\\"))),
           filename = "determinants_custom_redistr", nolabel = F, model.numbers = F, omit = c("Country", "Employment", "partner", "Constant", "Race: Other", "region", "Region", "factorNA", "Urbanity: NA", "Urbanicity: NA", "Income quartile: NA"))


pdf("../figures/all/tax_radical_redistr.pdf", width = 520/100, height = 465/100)
par(mar = c(4.1, 4.1, .2, .5))
plot(log10(seq(0, 1.1e6, 1e3)), 100*tax_rates_custom_redistr(mean_custom_redistr[["all"]], at = seq(0, 1.1e6, 1e3)), xaxt = 'n', type = 'l', lwd = 2, xlim = c(4, 6), ylim = c(0, 36), ylab = "Tax rate (in %)", xlab = "Individualized yearly income (in PPP 2024 $)")
lines(log10(seq(0, 1.1e6, 1e3)), 100*tax_rates_custom_redistr(world_income_after_tax("top1"), at = seq(0, 1.1e6, 1e3)), type = 'l', lwd = 2, lty = 2, col = "blue")
lines(log10(seq(0, 1.1e6, 1e3)), 100*tax_rates_custom_redistr(world_income_after_tax("top3"), at = seq(0, 1.1e6, 1e3)), type = 'l', lwd = 2, lty = 3, col = "purple")
lines(log10(seq(0, 1.1e6, 1e3)), 100*tax_rates_custom_redistr(world_income_after_tax("approx_mean"), at = seq(0, 1.1e6, 1e3)), type = 'l', lwd = 2, lty = 4, col = "black")
axis(1, at = setdiff(log10(c(seq(0, 1e4, 1e3), seq(0, 1e5, 1e4), seq(0, 1e6, 1e5))), log10(c(1e3, 3e3, 1e4, 3e4, 1e5, 3e5, 1e6))), tcl= -0.3, labels=NA)
axis(1, at = log10(c(1e3, 3e3, 1e4, 3e4, 1e5, 3e5, 1e6)), tcl= -.5, labels = c("1k", "3k", "10k", "30k", "100k", "300k", "1M"))
abline(h = seq(0, 35, 5), v = log10(c(1e3, 3e3, 1e4, 3e4, 1e5, 3e5, 1e6)), col = "lightgray", lty = "dotted")
legend("topleft", legend = c("Top 1% tax (15% tax above $120k/year)", "Top 3% tax (15% >80k, 30% >120k, 45% >1M)", "Average custom redistribution", "Approximation of above (7% > 25k, 16% > 40k)"), col = c("blue", "purple", "black", "black"), lwd = 2, lty = c(2,3,1,4))
dev.off()


global_nation_all <- heatmap_table(vars = heatmaps_defs[["radical_redistr"]]$vars, labels = heatmaps_defs[["radical_redistr"]]$labels, along = "country_name", data = all, levels = levels_default, conditions = ">= 1")
global_nation_all[-c(3,5),] <- (global_nation_all/(global_nation_all+heatmap_table(vars = heatmaps_defs[["radical_redistr"]]$vars, labels = heatmaps_defs[["radical_redistr"]]$labels, along = "country_name", data = all, levels = levels_default, weights = F, conditions = "<= -1")))[-c(3,5),]
global_nation_all <- rbind(global_nation_all, c(wtd.mean(all$my_tax_global_nation_2023, all$weight, na.rm = T), wtd.mean(all$my_tax_global_nation_2023, all$weight * all$country_name %in% countries_Eu, na.rm = T), my_taxes_global_nation_2023))
row.names(global_nation_all)[9] <- "\"My taxes ... global problems\" (Global Nation, 2023)"
save_plot(as.data.frame(global_nation_all), filename = "../xlsx/country_comparison/radical_redistr_all")
pdf("../figures/country_comparison/radical_redistr_all_share.pdf", width = 1550/72, height = 500/72)
heatmap_plot(global_nation_all, proportion = T, percent = T)
invisible(dev.off())

pdf("../figures/all/my_tax_global_nation_comparison.pdf", width = 330/105, height = 330/105)
par(mar = c(3.1, 3.1, .1, .1), mgp = c(2, .7, 0))
plot(0:1, 0:1, type = 'l', lty = 2, xlab = "This survey", ylab = "Global Nation (2023)", xlim = c(.43, .8), ylim = c(.43, .8)) 
grid()
points(sapply(countries, function(c) wtd.mean(d(c)$my_tax_global_nation > 0, d(c)$weight * (d(c)$my_tax_global_nation != 0))), my_taxes_global_nation_2023, pch = 18)
text(sapply(countries, function(c) wtd.mean(d(c)$my_tax_global_nation > 0, d(c)$weight * (d(c)$my_tax_global_nation != 0))), my_taxes_global_nation_2023, labels = countries, pos = 4)
dev.off()
cor(sapply(countries, function(c) wtd.mean(d(c)$my_tax_global_nation > 0, d(c)$weight * (d(c)$my_tax_global_nation != 0))), my_taxes_global_nation_2023, use = "complete.obs")

pdf("../figures/all/billionaire_stostad.pdf", width = 330/105, height = 330/105)
par(mar = c(3.1, 3.1, .1, .1), mgp = c(2, .7, 0))
plot(0:1, 0:1, type = 'l', lty = 2, xlab = "This survey", ylab = "Cappelen, Støstad & Tungodden", xlim = c(.54, .815), ylim = c(.54, .815))
grid()
points(sapply(countries, function(c) wtd.mean(d(c)$solidarity_support_billionaire_tax_control > 0, d(c)$weight)), stostad_billionaire_tax_absolute, pch = 18)
text(sapply(countries, function(c) wtd.mean(d(c)$solidarity_support_billionaire_tax_control > 0, d(c)$weight)), stostad_billionaire_tax_absolute, labels = countries, pos = 4)
dev.off()
cor(sapply(countries, function(c) wtd.mean(d(c)$solidarity_support_billionaire_tax_control > 0, d(c)$weight)), stostad_billionaire_tax_absolute, use = "complete.obs")

stostad2 <- read.dta13("../data_ext/stostad2.dta")
stostad2$iso[stostad2$iso == "UK"] <- "GB"
stostad0_billionaire_tax_absolute <- sapply(stostad2$iso, function(c) if (c %in% stostad2$iso) (stostad2$agree1 + stostad2$vagree1)[stostad2$iso == c & stostad2$Survey2 == 0] else NA)
stostad0_billionaire_tax_oppose <- sapply(stostad2$iso, function(c) if (c %in% stostad2$iso) (stostad2$disagree1 + stostad2$vdisagree1)[stostad2$iso == c & stostad2$Survey2 == 0] else NA) 
stostad0_billionaire_tax_relative <- stostad0_billionaire_tax_absolute / (stostad0_billionaire_tax_absolute + stostad0_billionaire_tax_oppose)
stostad1_billionaire_tax_absolute <- sapply(stostad2$iso, function(c) if (c %in% stostad2$iso) (stostad2$agree1 + stostad2$vagree1)[stostad2$iso == c & stostad2$Survey2 == 1] else NA)
stostad1_billionaire_tax_oppose <- sapply(stostad2$iso, function(c) if (c %in% stostad2$iso) (stostad2$disagree1 + stostad2$vdisagree1)[stostad2$iso == c & stostad2$Survey2 == 1] else NA) 
stostad1_billionaire_tax_relative <- stostad1_billionaire_tax_absolute / (stostad1_billionaire_tax_absolute + stostad1_billionaire_tax_oppose)
cor(stostad0_billionaire_tax_absolute, stostad1_billionaire_tax_absolute, use = "complete.obs")
cor(stostad0_billionaire_tax_absolute[countries], stostad1_billionaire_tax_absolute[countries], use = "complete.obs")
cor(sapply(countries[-c(7,9,10)], function(c) wtd.mean(d(c)$solidarity_support_billionaire_tax_control > 0, d(c)$weight)), stostad1_billionaire_tax_absolute[countries[-c(7,9,10)]])
cor(stostad0_billionaire_tax_absolute[countries[-c(7,9,10)]], sapply(countries[-c(7,9,10)], function(c) wtd.mean(d(c)$solidarity_support_billionaire_tax_control > 0, d(c)$weight)))


desc_table(dep_vars = c("dropout", "dropout_late", "attentive == F", "duration", "duration < 6"), weights = NULL,
           dep.var.labels = c("\\makecell{Dropped out}", "\\makecell{Dropped out\\\\after\\\\socio-eco}", "\\makecell{Failed\\\\attention test}", "\\makecell{Duration\\\\(in min)}", "\\makecell{Duration\\\\below\\\\6 min}"),
           filename = "attrition", save_folder = "../tables/", data = c(list(a[a$valid == T,]), list(a[a$valid == T,]), list(a[a$stayed == T,]), list(a[a$attentive == T & a$stayed == T,]), list(a[a$attentive == T & a$stayed == T,])), 
           indep_vars = control_variables, omit = c("illionaire", "Employment", "partner", "Constant", "Race: Other", "region", "Region", "factorNA", "Urbanity: NA", "Urbanicity: NA", "Income quartile: NA")) 

desc_table(dep_vars = c("variant_wealth_tax == 'global'", "variant_wealth_tax == 'intl'", "variant_ics == 'low'", "variant_ics == 'high'", "variant_ics == 'high_color'", "variant_warm_glow == 'NCS'", "variant_warm_glow == 'None'", "info_solidarity"), dep.var.caption = "Random branch:",
           dep.var.labels = c("\\makecell{Wealth tax\\\\coverage:\\\\Global}", "\\makecell{Wealth tax\\\\coverage:\\\\Int'l}", "\\makecell{Int'l CS\\\\coverage:\\\\Low}", "\\makecell{Int'l CS\\\\coverage:\\\\High}", "\\makecell{Int'l CS\\\\coverage:\\\\High color}", "\\makecell{National\\\\CS\\\\asked}", "\\makecell{Warm glow\\\\substitute:\\\\Control}", "\\makecell{Warm glow\\\\realism: Info\\\\treatment}"),
           filename = "attrition_treatment", weights = NULL, save_folder = "../tables/", data = a[a$valid == T,], indep_vars = "dropout") 

desc_table(dep_vars = c("variant_field == 'concerns'", "variant_field == 'injustice'", "variant_field == 'issue'", "variant_field == 'wish'", "variant_split == 'Few'", "variant_belief == 'Own'", "variant_ncqg == 'Full'", "variant_sustainable_future == 'a'", "variant_top_tax == 'top1'", "variant_sliders == 'diffuse'"), dep.var.caption = "Random branch:",
           dep.var.labels = c("\\makecell{Field:\\\\Concerns}", "\\makecell{Field:\\\\Injustice}", "\\makecell{Field:\\\\Issue}", "\\makecell{Field:\\\\Wish}", "\\makecell{Budget\\\\split:\\\\Few}", "\\makecell{GCS\\\\belief:\\\\Own}", "\\makecell{NCQG:\\\\Full}", "\\makecell{Sustainable\\\\Future:\\\\A}", "\\makecell{Income\\\\tax:\\\\top 1\\%}", "\\makecell{Custom\\\\sliders:\\\\Diffuse}"),
           filename = "attrition_treatment2", weights = NULL, save_folder = "../tables/", data = list(a[a$valid == T,], a[a$valid == T,], a[a$valid == T,], a[a$valid == T,], a[a$valid == T & a$country != "RU",], a[a$valid == T & a$country != "RU",], a[a$valid == T,], a[a$valid == T & a$variant_sustainable_future != "s",], a[a$valid == T,], a[a$valid == T & a$country != "RU",]), indep_vars = "dropout") 


desc_table(dep_vars = c("variant_wealth_tax == 'global'", "variant_wealth_tax == 'intl'", "variant_ics == 'low'", "variant_ics == 'high'", "variant_ics == 'high_color'", "variant_warm_glow == 'NCS'", "variant_warm_glow == 'None'", "info_solidarity"), dep.var.caption = "Random branch:",
           dep.var.labels = c("\\makecell{Wealth tax\\\\coverage:\\\\Global}", "\\makecell{Wealth tax\\\\coverage:\\\\Int'l}", "\\makecell{Int'l CS\\\\coverage:\\\\Low}", "\\makecell{Int'l CS\\\\coverage:\\\\High}", "\\makecell{Int'l CS\\\\coverage:\\\\High color}", "\\makecell{National\\\\CS\\\\asked}", "\\makecell{Warm glow\\\\substitute:\\\\Control}", "\\makecell{Warm glow\\\\realism: Info\\\\treatment}"),
           filename = "balance", weights = NULL, save_folder = "../tables/", data = all, indep_vars = control_variables, omit = c("Country", "Employment", "partner", "Constant", "Race: Other", "region", "Region", "factorNA", "Urbanity: NA", "Urbanicity: NA", "Income quartile: NA")) 


gcs_field <- lm(gcs_support > 0 ~ variant_field, data = all, weights = weight)
gcs_split <- lm(gcs_support > 0 ~ variant_split, data = all, weights = weight, subset = all$country != "RU")
ics_belief <- lm(ics_support > 0 ~ variant_belief, data = all, weights = weight, subset = all$country != "RU")
solidarity_warm_glow <- lm(share_solidarity_supported ~ variant_warm_glow, data = all, weights = weight)
solidarity_ics <- lm(share_solidarity_supported ~ variant_ics, data = all, weights = weight)
wealth_ics <- lm(wealth_tax_support > 0 ~ variant_ics, data = all, weights = weight)
stargazer(gcs_field, gcs_split, ics_belief, solidarity_warm_glow, solidarity_ics, wealth_ics, type = "latex", style = "default", out = "../tables/placebo.tex", 
          keep.stat = c("n", "rsq"), label = "tab:placebo", dep.var.caption = "", model.names = FALSE, no.space = TRUE, float = FALSE,
          dep.var.labels = c("\\makecell{Supports\\\\the Global\\\\Climate Scheme}", "\\makecell{Supports\\\\the Int'l\\\\Clim. Sch.}",
                             "\\makecell{Share of\\\\policies\\\\supported}", "\\makecell{Supports\\\\the int'l\\\\wealth tax}"),
          covariate.labels = c("Open-ended field variant: Injustice", "Open-ended field variant: Issue", "Open-ended field variant: Wish", "Revenue split variant: Many", "GCS belief variant: U.S.",
                               "Warm glow variant: National CS", "Warm glow variant: Donation", "Int'l CS variant: High color", "Int'l CS variant: Low", "Int'l CS variant: Mid", "(Intercept)"),
          title = "Placebo tests of treatments on unrelated outcomes (simple OLS regressions).") 


plot_along(along = "country_name", weight = "weight", name = "variables_ncs_gcs_ics_by_country_pol", vars = variables_ncs_gcs_ics, levels_along = c("All", levels_pol[-1]), labels = legend_ncs_gcs_ics, save = T, return_mean_ci = F, df = all, width = 1000, height = 480, origin = 50, plot_origin_line = T, weight_non_na = F)

plot_along(along = "country_name", weight = "weight", name = "variables_wealth_tax_support_by_country_pol",  vars = variables_wealth_tax_support, labels = legend_wealth_tax, levels_along = c("All", levels_pol[-1]), save = T, return_mean_ci = F, df = all, width = 820, height = 380, origin = 50, plot_origin_line = T, weight_non_na = F)

plot_along(along = "millionaire_tax_in_program", vars = "program_preferred", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, df = call[!call$country %in% c("SA", "RU"),], width = 400, height = 370,
           weight = "weight", name = "program_preferred_by_millionaire_tax_in_program_pol", covariates = "millionaire_tax_in_program", levels_subsamples = levels.pol[-c(10,11)], colors = "black", origin = 0, plot_origin_line = T, no_legend = T)
plot_along(along = "cut_aid_in_program", vars = "program_preferred", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, df = call[!call$country %in% c("SA", "RU"),], width = 400, height = 370,
           weight = "weight", name = "program_preferred_by_cut_aid_in_program_pol", covariates = "cut_aid_in_program", levels_subsamples = levels.pol[-c(10,11)], colors = "black", origin = 0, plot_origin_line = T, no_legend = T)

plot_along(along = "variant_warm_glow", vars = "gcs_support", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, df = all[all$variant_warm_glow != "NCS" & !all$country %in% c("RU"),], width = 400, height = 370,
           weight = "weight", name = "gcs_support_by_variant_warm_glow_pol", covariates = "variant_warm_glow", levels_subsamples = levels.pol[-c(10,11)], colors = "black", origin = 0, plot_origin_line = T, no_legend = T, condition = " > 0")
plot_along(along = "info_solidarity", vars = "share_solidarity_supported", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, df = all, width = 400, height = 370,
           weight = "weight", name = "share_solidarity_supported_by_info_solidarity_pol", covariates = "info_solidarity", levels_subsamples = levels.pol, colors = "black", origin = 0, plot_origin_line = T, no_legend = T)

heatmap_multiple(heatmaps_defs["solidarity_support"], name = "solidarity_support_pol", levels = levels_pol)
heatmap_multiple(heatmaps_defs["radical_redistr"], name = "radical_redistr_pol", levels = levels_pol)
heatmap_multiple(heatmaps_defs["main_radical_redistr"], name = "main_radical_redistr_pol", levels = levels_pol)


plot_along("country_name", weight = "weight_vote", name = "variables_ncs_gcs_ics_by_country_weight_vote", vars = variables_ncs_gcs_ics, levels_along = levels_default_list, labels = legend_ncs_gcs_ics, save = T, return_mean_ci = F, df = all, width = 1000, height = 480, origin = 50, plot_origin_line = T) 

plot_along("country_name", weight = "weight_vote", name = "variables_wealth_tax_support_by_country_weight_vote",  vars = variables_wealth_tax_support, labels = legend_wealth_tax, levels_along = levels_default_list, save = T, return_mean_ci = F, df = all, width = 820, height = 400, origin = 50, plot_origin_line = T) 

plot_along(along = "millionaire_tax_in_program", vars = "program_preferred", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, df = call[!call$country %in% c("SA", "RU"),], width = 400, height = 370, 
           weight = "weight_vote", name = "program_preferred_by_millionaire_tax_in_program_weight_vote", covariates = "millionaire_tax_in_program", levels_subsamples = levels_default_list[-c(11,12)], colors = "black", origin = 0, plot_origin_line = T, no_legend = T) 
plot_along(along = "cut_aid_in_program", vars = "program_preferred", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, df = call[!call$country %in% c("SA", "RU"),], width = 400, height = 370, 
           weight = "weight_vote", name = "program_preferred_by_cut_aid_in_program_weight_vote", covariates = "cut_aid_in_program", levels_subsamples = levels_default_list[-c(11,12)], colors = "black", origin = 0, plot_origin_line = T, no_legend = T) 

plot_along(along = "variant_warm_glow", vars = "gcs_support", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, df = all[all$variant_warm_glow != "NCS" & !all$country %in% c("SA", "RU"),], width = 400, height = 370, 
           weight = "weight_vote", name = "gcs_support_by_variant_warm_glow_weight_vote", covariates = "variant_warm_glow", levels_subsamples = levels_default_list[-c(11,12)], colors = "black", origin = 0, plot_origin_line = T, no_legend = T, condition = " > 0") 
plot_along(along = "info_solidarity", vars = "share_solidarity_supported", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, df = all, width = 400, height = 370, 
           weight = "weight_vote", name = "share_solidarity_supported_by_info_solidarity_weight_vote", covariates = "info_solidarity", levels_subsamples = levels_default_list, colors = "black", origin = 0, plot_origin_line = T, no_legend = T) 

heatmap_multiple(heatmaps_defs["solidarity_support"], name = "solidarity_support_weight_vote", variant_weight = "vote")
heatmap_multiple(heatmaps_defs["radical_redistr"], name = "radical_redistr_weight_vote", variant_weight = "vote")


plot_along("country_name", df = a[a$stayed,], name = "variables_ncs_gcs_ics_by_country_extended", vars = variables_ncs_gcs_ics, levels_along = levels_default_list, labels = legend_ncs_gcs_ics, save = T, return_mean_ci = F, width = 1000, height = 480, origin = 50, plot_origin_line = T) 

plot_along("country_name", df = a[a$stayed,], name = "variables_wealth_tax_support_by_country_extended",  vars = variables_wealth_tax_support, labels = legend_wealth_tax, levels_along = levels_default_list, save = T, return_mean_ci = F, width = 820, height = 400, origin = 50, plot_origin_line = T) 

plot_along(along = "millionaire_tax_in_program", df = calla[!calla$country %in% c("SA", "RU") & calla$stayed,], vars = "program_preferred", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, width = 400, height = 370,
           name = "program_preferred_by_millionaire_tax_in_program_extended", covariates = "millionaire_tax_in_program", levels_subsamples = levels_default_list[-c(11,12)], colors = "black", origin = 0, plot_origin_line = T, no_legend = T)
plot_along(along = "cut_aid_in_program", df = calla[!calla$country %in% c("SA", "RU") & calla$stayed,], vars = "program_preferred", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, width = 400, height = 370,
           name = "program_preferred_by_cut_aid_in_program_extended", covariates = "cut_aid_in_program", levels_subsamples = levels_default_list[-c(11,12)], colors = "black", origin = 0, plot_origin_line = T, no_legend = T)

plot_along(along = "variant_warm_glow", df = a[a$variant_warm_glow != "NCS" & !a$country %in% c("SA", "RU") & a$stayed,], vars = "gcs_support", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, width = 400, height = 370, 
           name = "gcs_support_by_variant_warm_glow_extended", covariates = "variant_warm_glow", levels_subsamples = levels_default_list[-c(11,12)], colors = "black", origin = 0, plot_origin_line = T, no_legend = T, condition = " > 0") 
plot_along(along = "info_solidarity", df = a[a$stayed,], vars = "share_solidarity_supported", subsamples = "country_name", save = T, plotly = T, return_mean_ci = F, width = 400, height = 370, 
           name = "share_solidarity_supported_by_info_solidarity_extended", covariates = "info_solidarity", levels_subsamples = levels_default_list, colors = "black", origin = 0, plot_origin_line = T, no_legend = T) 

heatmap_multiple(heatmaps_defs["solidarity_support"], name = "solidarity_support_extended", data = a[a$stayed,])
heatmap_multiple(heatmaps_defs["radical_redistr"], name = "radical_redistr_extended", data = a[a$stayed,])


sustainable_future_variant <- lm(sustainable_future ~ (variant_sustainable_future == "a"), data = all, weights = weight)
transfer_how_cash_unconditional_order <- lm(transfer_how_cash_unconditional > 0 ~ transfer_how_order, data = all, weights = weight)
why_hic_help_lic_duty_order <- lm(why_hic_help_lic_duty ~ (why_hic_help_lic_order_duty == 3), data = all, weights = weight)
gcs_comprehension_order <- lm(gcs_comprehension > 0 ~ gcs_comprehension_order, data = all, weights = weight)
ncqg_fusion_variant <- lm(ncqg_fusion >= 100 ~ variant_ncqg, data = all, weights = weight)
ncqg_order <- lm(ncqg > 2 ~ ncqg_order, data = all, weights = weight)
solidarity_support_order <- lm(unlist(all[,variables_solidarity_support]) > 0 ~ unlist(all[,variables_solidarity_support_order]) == 1, weights = rep(all$weight, length(variables_solidarity_support_order)))
split_order <- lm(unlist(all[,c(variables_split_few, variables_split_many)]) > 15 ~ factor(unlist(all[,c(variables_split_few_order, variables_split_many_order)])), weights = rep(all$weight, 18))

stargazer(sustainable_future_variant, transfer_how_cash_unconditional_order, why_hic_help_lic_duty_order, gcs_comprehension_order, ncqg_fusion_variant, ncqg_order, solidarity_support_order, split_order, type = "latex", style = "default", out = "../tables/order.tex",
          keep.stat = c("n", "rsq"), label = "tab:order", dep.var.caption = "", model.names = FALSE, no.space = TRUE, float = FALSE,
          dep.var.labels = c("\\makecell{Prefers\\\\Sustain.\\\\future}", "\\makecell{Finds\\\\Uncond.\\\\cash\\\\transfers\\\\Right}", "\\makecell{Agrees it\\\\is HIC's\\\\duty to\\\\help LICs}", "\\makecell{Understood\\\\Global\\\\Clim. Sch.}",
                             "\\makecell{Preferred\\\\NCQG\\\\$\\geq\\$ 100$ bn}", "\\makecell{Pref. NCQG\\\\$\\geq\\$ 100$ bn\\\\(variant\\\\ \\textit{Short})}", "\\makecell{Supports\\\\a\\\\plausible\\\\policy}", "\\makecell{Allocates\\\\$\\geq 15\\%$ to\\\\spending\\\\item}"),
          covariate.labels = c("Scenario A = Sustainable", "Cash transfers first item", "Duty last item", "Correct answer first item", "Variant: \\textit{Short}", "Items in increasing order", "That item is the first one", "Order of the item: 2", "Order of the item: 3", "Order of the item: 4", "Order of the item: 5"),
          title = "Effect on answers of the random order of response items.") 


same_reg_subsamples(dep.var = "ics_support", dep.var.caption = "Supports the International Climate Scheme", covariates = c("variant_ics"), display_mean = F, along.levels = c("Europe", countries), constant_instead_mean = F, model.numbers = F,
                    data_list = lapply(levels_plain, function(c) all[all$country_name %in% c(c, special_levels[[c]]$value),]), covariate.labels = c("Variant: High Color", "Variant: Low", "Variant: Mid"), p_instead_SE = F, filename = "ics", omit.note = T, mean_above = F)

same_reg_subsamples(dep.var = "wealth_tax_support", dep.var.caption = "Supports the International Wealth Tax", covariates = c("variant_wealth_tax"), display_mean = F, along.levels = c("Europe", countries), constant_instead_mean = F, model.numbers = F,
                    data_list = lapply(levels_plain, function(c) all[all$country_name %in% c(c, special_levels[[c]]$value),]), covariate.labels = c("Variant: Global", "Variant: Int'l"), p_instead_SE = F, filename = "wealth_tax", omit.note = T, mean_above = F)

same_reg_subsamples(dep.var = "program_preferred", dep.var.caption = "Program is preferred", covariates = c("cut_aid_in_program", "millionaire_tax_in_program", "foreign3_in_program"), display_mean = F, along.levels = c("Europe", countries[-c(9,10)]), constant_instead_mean = F, model.numbers = F,
                    data_list = lapply(levels_plain[-c(11,12)], function(c) call[call$country_name %in% c(c, special_levels[[c]]$value),]), cluster = "n", covariate.labels = c("Cut aid", "Int'l tax", "Foreign3"), p_instead_SE = F, filename = "conjoint", omit.note = T, mean_above = F)

same_reg_subsamples(dep.var = "gcs_support/100", dep.var.caption = "Supports the Global Climate Scheme", covariates = c("variant_warm_glow", control_variables[-11]), display_mean = T, along.levels = c("Europe", countries[-c(9,10)]), constant_instead_mean = T, model.numbers = F, keep = "warm",
                    data_list = lapply(levels_plain[-c(11,12)], function(c) all[all$country_name %in% c(c, special_levels[[c]]$value) & all$variant_warm_glow != "NCS" & !all$country %in% c("SA", "RU"),]), covariate.labels = c("Variant: Donation"), p_instead_SE = F, filename = "warm_glow_substitute", omit.note = T, mean_above = F)

same_reg_subsamples(dep.var = "share_solidarity_supported", dep.var.caption = "Share of plausible policies supported", covariates = c("info_solidarity", control_variables[-11]), display_mean = T, along.levels = c("Europe", countries), constant_instead_mean = T, model.numbers = F,
                    data_list = lapply(levels_plain, function(c) all[all$country_name %in% c(c, special_levels[[c]]$value),]), covariate.labels = c("Info Treatment"), p_instead_SE = F, filename = "warm_glow_realism", omit.note = T, mean_above = F, keep = c("info"))

summary(first_stage_wo_control <- lm((likely_solidarity > 0) ~ info_solidarity, data = e, weights = weight))
summary(iv_model_wo_control <- ivreg(reg_formula("share_solidarity_supported", c("(likely_solidarity > 0)")), instruments = reg_formula("", c("info_solidarity")), data = e, weights = weight)) 
(effF_wo_control <- eff_F(data = e, Y = "share_solidarity_supported", D = "I(likely_solidarity > 0)", Z = "info_solidarity", controls = NULL, weights = "weight"))
summary(ols_model_wo_control <- lm(reg_formula("share_solidarity_supported", c("(likely_solidarity > 0)")), data = e, weights = weight))
summary(direct_effect_wo_control <- lm(reg_formula("share_solidarity_supported", c("info_solidarity")), data = e, weights = weight)) 
stargazer(first_stage_wo_control, iv_model_wo_control, ols_model_wo_control, direct_effect_wo_control, 
          se = lapply(c("first_stage_wo_control", "iv_model_wo_control", "ols_model_wo_control", "direct_effect_wo_control"), function(m) sqrt(diag(vcovHC(eval(str2expression(m)), type = "HC1")))),
          column.labels = c("IV 1st Stage", "IV 2nd Stage", "OLS", "Direct Effect"), model.names = FALSE, no.space = TRUE,
          keep.stat = c("n", "rsq"), label = "tab:iv_wo_control", dep.var.caption = "", star.cutoffs = NA,
          dep.var.labels = c("\\makecell{Believes global\\\\redistr. likely}", "Share of plausible global policies supported"),
          covariate.labels = c("Information treatment", "Believes global redistr. likely", "(Intercept)"), keep = c("solidarity", "Constant"),
          type = "latex", style = "default", out = "../tables/IV_warm_glow_wo_control_no_star.tex", float = FALSE,
          title = "Effect on support for global redistribution of believing that it is likely.", omit.table.layout = "n", 
          add.lines = list(
                           c("Effective F-statistic", sprintf("%.2f", effF_wo_control), "", "", "")))  
