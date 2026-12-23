gethin <- read.csv("../data_ext/fisher-gethin-redistribution-2024-06-27.csv")

inflation <- read.xlsx("../data_ext/inflation_imf.xlsx")
gethin <- merge(gethin, inflation, all.x = T)
for (y in 2018:2024) gethin[[paste0("inflation_", y)]][is.na(gethin[[paste0("inflation_", y)]]) | gethin[[paste0("inflation_", y)]] == "no data"] <- 1
for (y in 2018:2024) gethin[[paste0("inflation_", y)]] <- as.numeric(gethin[[paste0("inflation_", y)]])
gethin$inflation_2023_2024 <- (1+gethin$inflation_2023/100)*(1+gethin$inflation_2024/100)

growth <- read.xlsx("../data_ext/growth_imf.xlsx")
gethin <- merge(gethin, growth, all.x = T)
gethin$growth_2020_2024 <- (1+gethin$growth_2020/100)*(1+gethin$growth_2021/100)*(1+gethin$growth_2022/100)*(1+gethin$growth_2023/100)*(1+gethin$growth_2024/100)
gethin$growth_2020_2024[is.na(gethin$growth_2020_2024)] <- 1

countries <- c("FR", "DE", "IT", "PL", "ES", "GB", "CH", "JP", "RU", "SA", "US")
countries_names <- c("France", "Germany", "Italy", "Poland", "Spain", "UK", "Switzerland", "Japan", "Russia", "Saudia Arabia"," U.S.")
countries_iso3 <- c("FRA", "DEU", "ITA", "POL", "ESP", "GBR", "CHE", "JPN", "RUS", "SAU", "USA")
lcu_per_dollar <- setNames(c(0.926, 0.926, 0.926, 3.87, 0.926, 0.773, 0.896, 149, 84.3, 3.75, 1), countries)
pop <- sapply(countries, function(c) mean(gethin$npop[gethin$iso == c], na.rm = T))
world_population <- 8231613070
(inflation_2023_2024 <- sapply(countries, function(c) mean(gethin$inflation_2023_2024[gethin$iso == c], na.rm = T)))
(xppp_us <- sapply(countries, function(c) mean(gethin$xppp_us[gethin$iso == c], na.rm = T)))
usd_lcu <- xppp_us * inflation_2023_2024 / inflation_2023_2024["US"]

gethin$lcu19_growth_ppp24 <- gethin$growth_2020_2024 * mean(gethin$inflation_2023_2024[gethin$iso == "US"], na.rm = T) / (gethin$xppp_us * gethin$defl) 
gethin$disposable_inc <- gethin$a_pdi * gethin$lcu19_growth_ppp24

ppp <- read.xlsx("../data_ext/ppp.xlsx")
gethin <- merge(gethin, ppp, all.x = T)
gethin$disposable_inc_mer <- gethin$disposable_inc * no.na(gethin$ppp2022, wtd.mean(gethin$ppp2022, gethin$npop))

compute_world_distrib_from_gethin <- function(var, year = 2019) {
  data <- gethin %>% arrange(year, !!as.symbol(var)) %>% group_by(year) %>% mutate(x = cumsum(weight), tot = sum(weight), x = x / tot)
  breakpoints <- c(seq(0, 0.99, by = 0.01), 0.999, 0.9999, 1)
  data <- data %>% mutate(p = cut(x, breaks = breakpoints, labels = breakpoints[-length(breakpoints)], include.lowest = TRUE),
                          p = as.numeric(as.character(p)), p = ifelse(is.na(p), 0.9999, p)) %>%
    group_by(year, p) %>% dplyr::summarize(!!as.symbol(paste0(var, "_thre")) := min(!!as.symbol(var)),
                                           !!as.symbol(paste0(var, "_mean")) := weighted.mean(!!as.symbol(var), weight)) %>% ungroup()
  if (!is.null(year)) data <- data[data$year == year, names(data) != "year"]
  return(data)
}

world_disposable_inc <- compute_world_distrib_from_gethin("disposable_inc")
thousandile_world_disposable_inc <- c(quadratic_interpolations(pmax(0, world_disposable_inc$disposable_inc_mean), pmax(0, world_disposable_inc$disposable_inc_thre), 
                                                               c((0:99)/100, .999, 1), seq(0.000, .998, 0.001)), world_disposable_inc$disposable_inc_mean[101:102] %*% c(.9, .1))


write.csv2(data.frame(quantiles = c(1:1000)/1000, revenus = round(thousandile_world_disposable_inc)), file = "../data_ext/world_disposable_inc.csv", row.names = F)

tax_revenue <- function(distr = thousandile_world_disposable_inc, weight = NULL, rate = .1, threshold = 48e3) {
  if (is.null(weight)) return(sum(pmax(0, rate*(distr - threshold)), na.rm = T)/sum(distr, na.rm = T)) 
  else return(sum(pmax(0, rate*(distr - threshold)) * weight, na.rm = T)/sum(distr * weight, na.rm = T)) } 
tax_cost <- function(threshold = 2555, distr = thousandile_world_disposable_inc, weight = NULL) {
  if (is.null(weight)) return(sum(pmax(0, threshold - distr), na.rm = T)/sum(distr, na.rm = T)) 
  else return(sum(pmax(0, threshold - distr) * weight, na.rm = T)/sum(distr * weight, na.rm = T)) } 


tax_revenue(rate = .15, threshold = 120e3)/tax_cost(8*365)

mean(thousandile_world_disposable_inc < 250*12)*world_population/1e9

1-mean(thousandile_world_disposable_inc < 120e3)
(share_affected_tax_top1 <- round(sapply(countries, function(c) 100 - 1e-3*min(gethin$p[gethin$iso == c & gethin$disposable_inc >= 120e3], na.rm = T))))
wtd.mean(share_affected_tax_top1, pop)

gdp_contribution_tax_top1 <- sapply(countries, function(c) tax_revenue(gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c], .15, 120e3))
(gdp_received_tax_top1 <- sapply(countries, function(c) round(100*tax_cost(3000, gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c]), 2)))
round(100*gdp_contribution_tax_top1 - gdp_received_tax_top1, 1)
wtd.mean(100*gdp_contribution_tax_top1 - gdp_received_tax_top1, pop)


(tax_revenue(rate = .15, threshold = 80e3) + tax_revenue(rate = .15, threshold = 120e3) + 
    .15*(world_disposable_inc$disposable_inc_mean[102]-1e6)*1e-4/mean(thousandile_world_disposable_inc))/tax_cost(13*365)

mean(thousandile_world_disposable_inc < 400*12)*world_population/1e9

1-mean(thousandile_world_disposable_inc < 80e3)
(share_affected_new_tax_top3 <- round(sapply(countries, function(c) 100 - 1e-3*min(gethin$p[gethin$iso == c & gethin$disposable_inc >= 80e3], na.rm = T))))
wtd.mean(share_affected_new_tax_top3, pop)

gdp_contribution_tax_top3 <- sapply(countries, function(c) (tax_revenue(gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c], .15, 80e3)
                                                            + tax_revenue(gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c], .15, 120e3)
                                                            + tax_revenue(gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c], .15, 1e6)))
(gdp_received_tax_top3 <- sapply(countries, function(c) round(100*tax_cost(4800, gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c]), 2)))
round(100*gdp_contribution_tax_top3 - gdp_received_tax_top3, 1)
wtd.mean(100*gdp_contribution_tax_top3 - gdp_received_tax_top3, pop)

gdp_cost_tax_top1 <- sapply(unique(gethin$iso), function(c) (tax_cost(3000, gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c])))
sum(sapply(unique(gethin$iso), function(c) pmax(0, (100*gdp_cost_tax_top1[c])*sum(gethin$disposable_inc_mer[gethin$iso == c] * gethin$weight[gethin$iso == c], na.rm = T))), na.rm=T)/
  sum(sapply(unique(gethin$iso), function(c) sum(gethin$disposable_inc_mer[gethin$iso == c] * gethin$weight[gethin$iso == c], na.rm = T)), na.rm=T)

gdp_contribution_tax_top1 <- sapply(unique(gethin$iso), function(c) (tax_revenue(gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c], .15, 120e3)))
sum(sapply(unique(gethin$iso), function(c) pmax(0, (100*gdp_contribution_tax_top1[c])*sum(gethin$disposable_inc_mer[gethin$iso == c] * gethin$weight[gethin$iso == c], na.rm = T))), na.rm=T)/
  sum(sapply(unique(gethin$iso), function(c) sum(gethin$disposable_inc_mer[gethin$iso == c] * gethin$weight[gethin$iso == c], na.rm = T)), na.rm=T)

gdp_cost_tax_top3 <- sapply(unique(gethin$iso), function(c) (tax_cost(4800, gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c])))
sum(sapply(unique(gethin$iso), function(c) pmax(0, (100*gdp_cost_tax_top3[c])*sum(gethin$disposable_inc_mer[gethin$iso == c] * gethin$weight[gethin$iso == c], na.rm = T))), na.rm=T)/
  sum(sapply(unique(gethin$iso), function(c) sum(gethin$disposable_inc_mer[gethin$iso == c] * gethin$weight[gethin$iso == c], na.rm = T)), na.rm=T)

gdp_contribution_tax_top3 <- sapply(unique(gethin$iso), function(c) (tax_revenue(gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c], .15, 80e3)
                                                                     + tax_revenue(gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c], .15, 120e3)
                                                                     + tax_revenue(gethin$disposable_inc[gethin$iso == c], gethin$weight[gethin$iso == c], .15, 1e6)))
sum(sapply(unique(gethin$iso), function(c) pmax(0, (100*gdp_contribution_tax_top3[c])*sum(gethin$disposable_inc_mer[gethin$iso == c] * gethin$weight[gethin$iso == c], na.rm = T))), na.rm=T)/
  sum(sapply(unique(gethin$iso), function(c) sum(gethin$disposable_inc_mer[gethin$iso == c] * gethin$weight[gethin$iso == c], na.rm = T)), na.rm=T)

80e3*usd_lcu
120e3*usd_lcu
1e6*usd_lcu
round(80e3*usd_lcu/1e3)*1e3
round(120e3*usd_lcu/1e3)*1e3
round(1e6*usd_lcu/1e3)*1e3
round(80e3*usd_lcu/1e2/12)*1e2
round(120e3*usd_lcu/1e2/12)*1e2
round(1e6*usd_lcu/1e4/12)*1e4


wealth <- read.csv("../data_ext/wealth_tax_wid.csv")
names(wealth) <- c("n", "code", "year", "threshold", "gdp", "national_wealth", "wealth_above_threshold", "headcount_above_threshold", "threshold_constant_2023", "headcount_at_bracket", "wealth_at_bracket")
wealth_tax_revenue <- sapply(countries, function(c) .02 * (1-.3) * (wealth$wealth_above_threshold[wealth$threshold == 5e6 & wealth$year == 2022 & wealth$code == c] - 
  5e6 * wealth$headcount_above_threshold[wealth$threshold == 5e6 & wealth$year == 2022 & wealth$code == c]))
round(wealth_tax_revenue*lcu_per_dollar/1e9)
(lic_revenue <- round(0.0016*664*lcu_per_dollar))
gni <- WDI(indicator = "NY.GNP.ATLS.CD", latest = 1) 
wealth_tax_revenue_over_gdp <- wealth_tax_revenue/sapply(countries, function(c) gni$NY.GNP.ATLS.CD[gni$iso2c == c & gni$year == 2023])
round(100*wealth_tax_revenue_over_gdp, 1)


dhyper(0, 4, 9, 5)
dhyper(1, 4, 9, 5)
dhyper(3, 4, 9, 5) + dhyper(4, 4, 9, 5)

dhyper(0, 4, 9, 6)
dhyper(1, 4, 9, 6)
dhyper(4, 4, 9, 6)

dhyper(0, 4, 9, 4)
dhyper(1, 4, 9, 4)
dhyper(3, 4, 9, 4) + dhyper(4, 4, 9, 4)
dhyper(4, 4, 9, 4)




ru_hh <- read.dta13("../data_ext/RU_hh.dta")
ru_hh$hh_size <- as.numeric(substr(ru_hh$R_2_0, 1, 2))
ru_hh$uc <- 1 + 0.5 * pmax(0, ru_hh$hh_size - 1) - 0.2 * ru_hh$CH_0_15
ru_hh$disp_inc <- ru_hh$R_H_DOXOD_RASP/ru_hh$uc 
ru_hh$tot_inc_pc <- ru_hh$R_H_DOXOD_DEN/ru_hh$hh_size 
round(wtd.quantile(ru_hh$disp_inc, weights = ru_hh$KVZV, c(.1, .2, .25, .3, .4, .5, .6, .7, .75, .8, .9)))
wtd.mean(ru_hh$tot_inc_pc, weights = ru_hh$KVZV)
round(wtd.quantile(ru_hh$tot_inc_pc/1200, weights = ru_hh$KVZV, c(.1, .2, .25, .3, .4, .5, .6, .7, .75, .8, .9)))
ru_ind <- read.dta13("../data_ext/RU_ind.dta") 
ru_ind$weight <- ru_ind$KVZV
ru <- merge(ru_ind, ru_hh, by = "H00_06")
round(wtd.quantile(ru$R_H_DOXOD_RASP, weights = ru$weight * !ru$CH_0_17, c(.1, .2, .25, .3, .4, .5, .6, .7, .75, .8, .9)))


binconf(234.5, 469, alpha = .05)
binconf(500, 1000, alpha = .05)
binconf(1500, 3000, alpha = .05)


policies_names <- as.matrix(read.xlsx("../questionnaire/sources.xlsx", sheet = "Policies"))
languages <- colnames(policies_names)[!grepl("_|[a-z]", colnames(policies_names))]
json <- "{"
j <- 1
for (j in 1:length(languages)) {
  c <- languages[j]
  json <- paste0(json, '\n\t"', c, '": {')
  policies_c <- policies_names[, c]
  policies_c <- policies_c[!is.na(policies_c)]
  new_domain <- T
  i <- 1
  while (i <= length(policies_c)) {
    if (new_domain) json <- paste0(json, '\n\t\t"', policies_c[i], '": [')
    else json <- paste0(json, '\n\t\t\t"', policies_c[i], '"')
    if (policies_c[i] == "-") {
      json <- if (i == length(policies_c)) paste(json, '\n\t\t]') else paste(json, '\n\t\t],') 
    } else if (!new_domain) json <- paste0(json, ',')
    new_domain <- policies_c[i] == "-"
    i <- i+1
  }
  json <- paste(json, if (j == length(languages)) '\n\t}' else '\n\t},')
} 
json <- paste0(json, '\n}')

write(json, "../conjoint_analysis/policies.json")
write(json, "../questionnaire/policies.json")
policies_conjoint <- fromJSON("../conjoint_analysis/policies.json")

for (l in languages) {
  ldat <- "Attributes\n"
  for (d in names(policies_conjoint[[l]])) ldat <- paste0(ldat, policies_domains[d], ":", paste0(policies_code[policies_conjoint[[l]][[d]]], collapse = ','), "\n")
  ldat <- paste0(ldat, "Weights\n")
  for (d in names(policies_conjoint[[l]])) ldat <- paste0(ldat, policies_domains[d], ":", paste0(rep(1/length(policies_conjoint[[l]][[d]]), length(policies_conjoint[[l]][[d]])), collapse = ','), "\n")
  ldat <- paste0(ldat, "Restrictions\n")
  write(ldat, paste0("../conjoint_analysis/", l, ".dat"))
}


features <- as.matrix(read.xlsx("../questionnaire/sources.xlsx", sheet = "features", colNames = F))
write.table(features, "../questionnaire/features.csv", sep="|",  col.names=FALSE, row.names = F, quote = F, na = "")

features_inc <- as.matrix(read.xlsx("../questionnaire/sources.xlsx", sheet = "Income", colNames = F))
write.table(features_inc, "../questionnaire/income.csv", sep="|",  col.names=FALSE, row.names = F, quote = F, na = "")


questions_df <- parse_questionnaire()
View(questions_df)
writeClipboard(questionnaire_to_latex(questions_df[1:80,]))
cat(questionnaire_to_latex(questions_df[1:80,]))
