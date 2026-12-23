





library(sf)
library(tidyverse)
library(readxl)
library(openxlsx)
library(data.table)






zipcode <- st_read("../PCODE_2024_PT/PCODE_2024_PT.shp")


glimpse(zipcode)
unique(zipcode$CNTR_ID)

tapply(zipcode$POSTCODE, zipcode$CNTR_ID, function(x) length(unique(x)))



nuts <- read.xlsx("../data_ext/source_zipcode/NUTS2021-NUTS2024.xlsx", sheet = 3, startRow = 1, colNames = TRUE)






zipcode_poland  <- zipcode %>%
  filter(CNTR_ID == "PL") %>%
  
  mutate(NUTS3_2024 = gsub("'", "", NUTS3_2024)) %>%
  
  select(POSTCODE, NUTS3_2024, LAU_NAT, DGURBA)


nuts_poland<- nuts %>%
  filter(Country.Code == "PL") 


names(nuts_poland)[5:7] <- c("NUTS1", "NUTS2", "NUTS3")

nuts_poland = nuts_poland %>%
  fill(NUTS1, .direction = "down")


nuts_poland = nuts_poland %>%
  mutate(NUTS2_aux = ifelse(!is.na(NUTS2), NUTS2, NA)) %>%
  fill(NUTS2_aux, .direction = "down") %>%
  mutate(
    NUTS2 = ifelse(is.na(NUTS2) & !is.na(NUTS3), NUTS2_aux, NUTS2)
  ) %>%
  select(-NUTS2_aux)

nuts_poland <- nuts_poland %>%
  select(`Code.2024`, NUTS1, NUTS2, NUTS3)

zipcode_poland <- zipcode_poland %>%
  left_join(
    nuts_poland,
    by = c("NUTS3_2024" = "Code.2024")
  )


region_east <- c(
  "Małopolskie", "Lubelskie", "Podkarpackie", "Podlaskie",
  "Warszawski stołeczny", "Łódzkie", "Świętokrzyskie", "Mazowiecki regionalny"
)

zipcode_poland_2 <- zipcode_poland %>%
  mutate(region2 = ifelse(NUTS2 %in% region_east, "East", "West"))



zipcode_poland_2 <- zipcode_poland_2 %>%
  mutate(
    zipcode = str_replace_all(POSTCODE, "['-]", ""),
    urbanity = DGURBA
  ) %>%
  select(zipcode, urbanity, region2) %>%
  st_drop_geometry()


zipcode_poland_2 <- zipcode_poland_2 %>%
  mutate(
    region2 = ifelse(region2 == "East", 1, 2)
  )

zipcode_poland_4 <-  zipcode_poland %>%
  mutate(
    region4 = case_when(
      NUTS2 %in% c(
        "Warszawski stołeczny",
        "Łódzkie",
        "Świętokrzyskie",
        "Mazowiecki regionalny"
      ) ~ "East-Centre",
      NUTS2 %in% c(
        "Małopolskie",
        "Lubelskie",
        "Podkarpackie",
        "Podlaskie"
      ) ~ "East",
      NUTS2 %in% c(
        "Wielkopolskie",
        "Zachodniopomorskie",
        "Kujawsko-pomorskie",
        "Pomorskie",
        "Warmińsko-mazurskie"
      ) ~ "North-West",
      NUTS2 %in% c(
        "Lubuskie",
        "Dolnośląskie",
        "Opolskie",
        "Śląskie"
      ) ~ "South-West",
      TRUE ~ NA_character_
    )
  )



zipcode_poland_4 <- zipcode_poland_4 %>%
  mutate(
    zipcode = str_replace_all(POSTCODE, "['-]", ""),
    urbanity = DGURBA
  ) %>%
  select(zipcode, urbanity, region4) %>%
  st_drop_geometry()



zipcode_poland_4 <- zipcode_poland_4 %>%
  mutate(
      region4 = case_when(
      region4 == "East" ~ 1,
      region4 == "East-Centre" ~ 2,
      region4 == "North-West" ~ 3,
      region4 == "South-West" ~ 4,
      TRUE ~ NA_real_
    )
  )




write.csv(zipcode_poland_2, "../data_ext/zipcode_urbanity_region/zipcode_PL_region2_teste2.csv", row.names = FALSE, quote = FALSE)

write.csv(zipcode_poland_4, "../data_ext/zipcode_urbanity_region/zipcode_PL_region4.csv", row.names = FALSE, quote = FALSE)




quota_reg <- read_excel("../data_ext/source_zipcode/tabela14.xls",  skip = 4, col_names = TRUE
)

quota_reg <- quota_reg |>
  rename(
    region = `Wyszczególnienie\nSpecification`,
    code_region = `Identyfikator terytorialny\nCode`,
    pop_2023 = `Ogółem \nTotal`
  ) |>
  select(region, code_region, pop_2023)

quota_reg <- quota_reg |> 
  slice(-1, -2)



quota_reg <- quota_reg |> 
  filter(str_detect(code_region, "^PL\\w{2}$"))

sum(quota_reg$pop_2023, na.rm = TRUE)


region_east <- c(
  "małopolskie", "lubelskie", "podkarpackie", "podlaskie",
  "warszawski stołeczny", "łódzkie", "świętokrzyskie", "mazowiecki regionalny"
)

quota_reg <- quota_reg |>
  mutate(region_clean = str_to_lower(str_remove(region, "^REGION\\s"))) |>
  
  mutate(region_2 = if_else(region_clean %in% region_east, "East", "West")) |>
  
  select(-region_clean)


proportion_pop <- quota_reg |> 
  group_by(region_2) |> 
  summarise(total_pop = sum(pop_2023, na.rm = TRUE)) |> 
  mutate(proportion = total_pop / sum(total_pop))

print(proportion_pop )


rm(list = setdiff(ls(), c("zipcode", "nuts")))












zipcode_spain  <- zipcode %>%
  filter(CNTR_ID == "ES") %>%
  
  mutate(NUTS3_2024 = gsub("'", "", NUTS3_2024)) %>%
  
  select(POSTCODE, NUTS3_2024, LAU_NAT, DGURBA, NSI_CODE_2)




nuts_spain<- nuts %>%
  filter(Country.Code == "ES") 

names(nuts_spain)[5:7] <- c("NUTS1", "NUTS2", "NUTS3")

nuts_spain = nuts_spain %>%
  fill(NUTS1, .direction = "down")


nuts_spain = nuts_spain %>%
  mutate(NUTS2_aux = ifelse(!is.na(NUTS2), NUTS2, NA)) %>%
  fill(NUTS2_aux, .direction = "down") %>%
  mutate(
    NUTS2 = ifelse(is.na(NUTS2) & !is.na(NUTS3), NUTS2_aux, NUTS2)
  ) %>%
  select(-NUTS2_aux)

nuts_spain <- nuts_spain %>%
  select(`Code.2024`, NUTS1, NUTS2, NUTS3)

nuts_spain <- nuts_spain %>%
  filter(grepl("^ES\\d{3}$", Code.2024))


zipcode_spain <- zipcode_spain %>%
  left_join(
    nuts_spain,
    by = c("NUTS3_2024" = "Code.2024")
  )
sum(is.na(zipcode_spain$NUTS2))

zipcode_spain$NUTS2 <- sub("\\s+$", "", zipcode_spain$NUTS2)


zipcode_spain_5 <- zipcode_spain %>%
  mutate(
    region = case_when(
      NUTS2 %in% c(
        "La Rioja", "Castilla y León", "Cantabria", "Galicia", "Principado de Asturias"
      ) ~ "North-West",
      
      NUTS2 %in% c(
        "Cataluña", "Aragón", "Illes Balears", "País Vasco", "Comunidad Foral de Navarra"
      ) ~ "North",
      
      NUTS2 %in% c("Comunidad de Madrid") ~ "Centre",
     
      NUTS2 %in% c(
        "Comunitat Valenciana", "Región de Murcia", "Castilla-La Mancha"
      ) ~ "Eastern",
      
      NUTS2 %in% c(
        "Canarias", "Extremadura", "Andalucía", "Ciudad de Ceuta", "Ciudad de Melilla"
      ) ~ "Southern",
      
      TRUE ~ NA_character_
    )
  )

sum(is.na(zipcode_spain_5$region))

zipcode_spain_5 <- zipcode_spain_5 %>%
  mutate(
    zipcode = str_replace_all(POSTCODE, "['-]", ""),
    urbanity = DGURBA
  ) %>%
  select(zipcode, urbanity, region) %>%
  st_drop_geometry()



zipcode_spain_5 <- zipcode_spain_5 %>%
  mutate(
      region = case_when(
        region == "North-West" ~ 1,
        region == "North" ~ 2,
        region == "Centre" ~ 3,
        region == "Eastern" ~ 4,
        region == "Southern" ~ 5,
        TRUE ~ NA_real_
      )
    )



write.csv(zipcode_spain_5, "../data_ext/zipcode_urbanity_region/zipcode_ES_region5.csv", row.names = FALSE, quote = FALSE)

pop <-  read.xlsx("../data_ext/source_zipcode/29005.xlsx",
                                       startRow = 8, sheet = 1)
names(pop)[1] <- "city_raw"

names(pop) <- gsub("^X?(\\d{4})$", "pop_\\1", names(pop))

pop <- pop %>%
  separate(city_raw, into = c("city_code", "city_name"), sep = " ", extra = "merge") %>%
  filter(!is.na(pop_2024), !is.na(pop_2017))



zipcode_spain %>%
  group_by(NSI_CODE_2) %>%
  summarise(n_dgurba = n_distinct(DGURBA)) %>%
  filter(n_dgurba > 1)


zipcode_spain_2 <- zipcode_spain %>%
  select(-geometry) %>%
  group_by(NSI_CODE_2) %>%
  summarise(
    POSTCODE = first(POSTCODE),
    NUTS3_2024 = first(NUTS3_2024),
    LAU_NAT = first(LAU_NAT),
    DGURBA = first(DGURBA),
    NUTS1 = first(NUTS1),
    NUTS2 = first(NUTS2),
    NUTS3 = first(NUTS3),
    .groups = "drop"
  )


merged_data <- full_join(zipcode_spain_2, pop, by = c("NSI_CODE_2" = "city_code"))

merged_data <- merged_data %>%
  mutate(
    pop_2024 = as.numeric(pop_2024),
    pop_2017 = as.numeric(pop_2017)
  )

merged_data %>% 
  filter(is.na(POSTCODE)) %>%
  summarise(total_missing_dgurba = sum(pop_2024, na.rm = TRUE))

merged_data %>%
  filter(!is.na(DGURBA)) %>%
  summarise(total_with_dgurba = sum(pop_2024, na.rm = TRUE))

merged_data_valid <- merged_data %>%
  filter(!is.na(DGURBA))

pop_total_dgurba <- sum(merged_data_valid$pop_2024, na.rm = TRUE)


pop_by_dgurba <- merged_data_valid %>%
  group_by(DGURBA) %>%
  summarise(
    pop_2024 = sum(pop_2024, na.rm = TRUE),
    pop_2017 = sum(pop_2017, na.rm = TRUE)
  ) %>%
  mutate(
    share_2024 = pop_2024 / sum(pop_2024),
    share_2017 = pop_2017 / sum(pop_2017)
  )

pop_by_dgurba <- pop_by_dgurba %>%
  select(-pop_2024, -pop_2017)  %>%
  st_drop_geometry()



print(pop_by_dgurba)






pop_2021 <-  read.xlsx("../data_ext/source_zipcode/2915.xlsx",
                  startRow = 8, cols = 1:2, sheet = 1)



pop_2021 <- pop_2021 |> 
  rename(region = `xml:space="preserve">`, pop_2021 = `2021`) |> 
  
  mutate(region = str_remove(region, '^xml:space="preserve">\\s*')) |> 
  mutate(region = str_remove(region, "^\\d{2}\\s+")) |> 
  mutate(region = str_trim(region)) |> 
  
  filter(region != "Total")


pop_2021<- pop_2021 |>
  filter(!is.na(pop_2021))



pop_2021 <- pop_2021 %>%
  mutate(
    region5 = case_when(
      region %in% c(
        "Rioja, La", "Castilla y León", "Cantabria", "Galicia", "Asturias, Principado de"
      ) ~ "North-West",
      
      region %in% c(
        "Cataluña", "Aragón", "Balears, Illes", "País Vasco", "Navarra, Comunidad Foral de"
      ) ~ "North",
      
      region %in% c("Madrid, Comunidad de") ~ "Centre",
      
      region %in% c(
        "Comunitat Valenciana", "Murcia, Región de", "Castilla - La Mancha"
      ) ~ "Eastern",
      
      region %in% c(
        "Canarias", "Extremadura", "Andalucía", "Ceuta", "Melilla"
      ) ~ "Southern",
      
      TRUE ~ NA_character_
    )
  )


pop_2021 <- pop_2021 %>%
  mutate(
    region_code = case_when(
      region5 == "North-West" ~ 1,
      region5 == "North" ~ 2,
      region5 == "Centre" ~ 3,
      region5 == "Eastern" ~ 4,
      region5 == "Southern" ~ 5,
      TRUE ~ NA_real_
    )
  )

pop_region5 <- pop_2021|>
  group_by(region_code) |>
  
  summarise(total_pop = sum(pop_2021, na.rm = TRUE)) |>
  
  mutate(proportion = total_pop / sum(total_pop))

print(pop_region5)




rm(list = setdiff(ls(), c("zipcode", "nuts")))











zipcode_CH <- zipcode %>%
  filter(CNTR_ID == "CH") %>%
  
  mutate(NUTS3_2024 = gsub("'", "", NUTS3_2024)) %>%
  
  select(POSTCODE, NUTS3_2024, LAU_NAT, DGURBA,NSI_CODE_2)


zipcode_CH  <- zipcode_CH  %>%
  mutate(lau_code = str_extract(NSI_CODE_2, "\\d+"))


cantons <- read.xlsx("../data_ext/source_zipcode/Niveaux_géographiques.xlsx",
                     startRow = 2,
                     cols = 1:7,
                     sheet = 1)





cantons <- cantons %>%
  mutate(Numéro.de.la.commune = str_pad(as.character(Numéro.de.la.commune), width = 4, pad = "0"))


cantons <- cantons %>%
  select(lau_code = Numéro.de.la.commune, lau_label =  Nom.de.la.commune , canton = Canton)

zipcode_CH  <- zipcode_CH  %>%
  left_join(cantons, by = "lau_code")

sum(is.na(zipcode_CH$canton))
sum(is.na(zipcode_CH$lau_label))
sum(is.na(zipcode_CH$lau_code))



other_lau <- read.xlsx("../data_ext/source_zipcode/CH_final.xlsx")

other_lau <- other_lau %>%
  select(lau_code = LAU_CODE, lau_label = LAU_LABEL, canton = KANTON)



zipcode_CH <- zipcode_CH %>%
  left_join(other_lau, by = "lau_code", suffix = c("", "_new")) %>%
  mutate(
    canton = if_else(is.na(canton), canton_new, canton)
  ) %>%
  select(-canton_new)


zipcode_CH%>%
  filter(is.na(canton)) %>%
  select(POSTCODE, LAU_NAT, lau_code)


zipcode_CH <- zipcode_CH %>%
  mutate(canton = case_when(
    POSTCODE == "6000" ~ "LU",
    POSTCODE == "8872" ~ "SG",
    POSTCODE == "6283" ~ "LU",
    POSTCODE == "8640" ~ "SG",
    POSTCODE == "3855" ~ "BE",
    POSTCODE == "3235" ~ "BE",
    TRUE ~ canton
  ))

zipcode_CH  <- zipcode_CH  %>%
  select(POSTCODE, DGURBA, canton)

zipcode_CH  <- zipcode_CH  %>%
  mutate(canton_nome = case_when(
    canton == "GE" ~ "Genève",
    canton == "ZH" ~ "Zürich",
    canton == "VD" ~ "Vaud",
    canton == "BE" ~ "Bern",
    canton == "LU" ~ "Luzern",
    canton == "UR" ~ "Uri",
    canton == "SZ" ~ "Schwyz",
    canton == "OW" ~ "Obwalden",
    canton == "NW" ~ "Nidwalden",
    canton == "GL" ~ "Glarus",
    canton == "ZG" ~ "Zug",
    canton == "FR" ~ "Fribourg",
    canton == "SO" ~ "Solothurn",
    canton == "BS" ~ "Basel-Stadt",
    canton == "BL" ~ "Basel-Landschaft",
    canton == "SH" ~ "Schaffhausen",
    canton == "AR" ~ "Appenzell Ausserrhoden",
    canton == "AI" ~ "Appenzell Innerrhoden",
    canton == "SG" ~ "St. Gallen",
    canton == "GR" ~ "Graubünden",
    canton == "AG" ~ "Aargau",
    canton == "TG" ~ "Thurgau",
    canton == "TI" ~ "Ticino",
    canton == "NE" ~ "Neuchâtel",
    canton == "JU" ~ "Jura",
    canton == "VS" ~ "Valais",
    TRUE ~ NA_character_
  ))


zipcode_CH  <- zipcode_CH  %>%
  mutate(macroregion = case_when(
    canton_nome %in% c(
      "Zürich", "Bern", "Luzern", "Uri", "Schwyz", "Obwalden", "Nidwalden",
      "Glarus", "Zug", "Solothurn", "Basel-Stadt", "Basel-Landschaft",
      "Schaffhausen", "Appenzell Ausserrhoden", "Appenzell Innerrhoden",
      "St. Gallen", "Graubünden", "Aargau", "Thurgau"
    ) ~ "Suisse alémanique",
    
    canton_nome %in% c(
      "Fribourg", "Vaud", "Valais", "Neuchâtel", "Genève", "Jura"
    ) ~ "Suisse française",
    
    canton_nome == "Ticino" ~ "Suisse italienne",
    
    TRUE ~ NA_character_
  ))

zipcode_CH  <- zipcode_CH  %>%
  mutate(macroregion_num = case_when(
    macroregion == "Suisse alémanique" ~ 1,
    macroregion == "Suisse française" ~ 2,
    macroregion == "Suisse italienne" ~ 3,
    TRUE ~ NA_real_
  ))


sum(is.na(zipcode_CH$macroregion_num))



zipcode_CH  <- zipcode_CH  %>%
  st_drop_geometry() %>%
  select(
    zipcode = POSTCODE,
    urbanity = DGURBA,
    region = macroregion_num
  )



write.csv(zipcode_CH , "../data_ext/zipcode_urbanity_region/zipcode_CH_region_gh.csv", row.names = FALSE, quote = FALSE)




rm(list = ls())












data2 <- read.xlsx("../data_ext/source_zipcode/Classificazioni statistiche-e-dimensione-dei-comuni_31_12_2024.xlsx", 
                   sheet = "Comuni 31-12-2024",
                   colNames = TRUE)

data2 <- rename(data2,Population = `Popolazione.residente.al.31/12/2023`)
data2 <- rename(data2, Codice.Comune = `Codice.Istat.del.Comune.(numerico)`)
data2$Codice.Comune <- as.integer(data2$Codice.Comune)
data2$Codice.Comune <- as.integer(data2$Codice.Comune)

data2$Population <- as.integer(data2$Population)


data2$Istat <- data2$Codice.Comune

data3 <- read.csv("IT_zipcode_pop.csv", sep=",")

merge_1 <- merge(x=data3, y=data2[,c("Istat", "Grado.di.urbanizzazione")], all.x=T)
sum(as.integer(merge_1$Abitanti[merge_1$Grado.di.urbanizzazione==3]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)
sum(as.integer(merge_1$Abitanti[merge_1$Grado.di.urbanizzazione==2]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)
sum(as.integer(merge_1$Abitanti[merge_1$Grado.di.urbanizzazione==1]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)
sum(as.integer(merge_1$Abitanti[is.na(merge_1$Grado.di.urbanizzazione)]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)


summary(merge_1$Abitanti[is.na(merge_1$Grado.di.urbanizzazione)])
summary(merge_1$Abitanti[merge_1$Grado.di.urbanizzazione==2])
sum(as.integer(merge_1$Abitanti[merge_1$Grado.di.urbanizzazione==3 | (is.na(merge_1$Grado.di.urbanizzazione) & merge_1$Abitanti<23000)]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)

sum(as.integer(merge_1$Abitanti[is.na(merge_1$Grado.di.urbanizzazione) & merge_1$Abitanti<23000]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)


merge_1$Regione[merge_1$CAP == "12071"] <- "PIE"
merge_1$Regione[merge_1$CAP == "18025"] <- "LIG"

merge_1$Region.quota <- ""
merge_1$Region.quota[merge_1$Regione %in% c("VDA", "LIG", "LOM", "PIE")] <- "North-West"
merge_1$Region.quota[merge_1$Regione %in% c("EMR", "FVG", "TAA", "VEN", "TOS", "LAZ", "MAR", "UMB")] <- "North-East"
merge_1$Region.quota[merge_1$Regione %in% c("ABR",  "CAM" , "MOL" )] <- "Center"
merge_1$Region.quota[merge_1$Regione %in% c("PUG", "BAS", "CAL", "SAR", "SIC")] <- "South"

merge_1$Region.quota2 <- ""
merge_1$Region.quota2[merge_1$Regione %in% c("VDA", "LIG", "LOM", "PIE","EMR", "FVG", "TAA", "VEN", "TOS", "LAZ",  "MAR", "UMB")] <- "North"
merge_1$Region.quota2[merge_1$Regione %in% c("PUG", "BAS", "CAL", "SAR", "SIC", "ABR",  "CAM" , "MOL" )] <- "South"



merge_1$Urban.rural.quota <- ""
merge_1$Urban.rural.quota[merge_1$Grado.di.urbanizzazione==1] <- "Cities"
merge_1$Urban.rural.quota[merge_1$Grado.di.urbanizzazione==2] <- "Small_Cities"
merge_1$Urban.rural.quota[merge_1$Grado.di.urbanizzazione==3] <- "Rural"

sum(as.integer(merge_1$Abitanti[merge_1$Region.quota=="North-West"]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)
sum(as.integer(merge_1$Abitanti[merge_1$Region.quota=="North-East"]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)
sum(as.integer(merge_1$Abitanti[merge_1$Region.quota=="Center"]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)
sum(as.integer(merge_1$Abitanti[merge_1$Region.quota=="South"]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)

sum(as.integer(merge_1$Abitanti[merge_1$Region.quota2=="North"]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)
sum(as.integer(merge_1$Abitanti[merge_1$Region.quota2=="South"]), na.rm=T)/ sum(as.integer(merge_1$Abitanti), na.rm=T)

check <- merge_1 %>%
  group_by(CAP) %>%
  summarise(pop.tot = sum(Abitanti, na.rm=T)) %>%
  ungroup()


merge_1_pop <- merge_1 %>%
  group_by(CAP) %>%
  summarise(CAP.pop = sum(Abitanti, na.rm=T)) %>%
  ungroup()
merge_1 <- merge(merge_1, merge_1_pop, by="CAP")

duplicate.urbanity <- merge_1 %>%
  group_by(CAP) %>%
  summarise(dup.urbanity = length(unique(Urban.rural.quota))) %>%
  ungroup()
merge_1 <- merge(merge_1, duplicate.urbanity, by="CAP")

merge_1$Urbanity.CAP <- ""
merge_1$Urbanity.CAP[merge_1$dup.urbanity == 1] <- merge_1$Urban.rural.quota[merge_1$dup.urbanity == 1]

merge_1_urbanity <- merge_1[merge_1$dup.urbanity > 1,] %>%
  group_by(CAP, Urban.rural.quota) %>%
  summarise(CAP, Urban.rural.quota, share = sum(Abitanti, na.rm = T)/CAP.pop) %>%
  ungroup()

merge_1_urbanity <- merge_1_urbanity[!duplicated(merge_1_urbanity),]
merge_1_urbanity[merge_1_urbanity==""] <- "NA"
merge_1_urbanity <- merge_1_urbanity %>%
  pivot_wider(names_from = Urban.rural.quota, values_from = share)

merge_1_urbanity$Urbanity.CAP <- ""

merge_1_urbanity$Small_Cities[is.na(merge_1_urbanity$Small_Cities)] <- 0
merge_1_urbanity$Rural[is.na(merge_1_urbanity$Rural)] <- 0
merge_1_urbanity$Cities[is.na(merge_1_urbanity$Cities)] <- 0
merge_1_urbanity["NA"][is.na(merge_1_urbanity["NA"])] <- 0

merge_1_urbanity$Urbanity.CAP[(merge_1_urbanity['NA'] > merge_1_urbanity$Rural & merge_1_urbanity['NA'] > merge_1_urbanity$Cities & merge_1_urbanity['NA'] > merge_1_urbanity$Small_Cities)] <- "Small_Cities"
merge_1_urbanity$Urbanity.CAP[(merge_1_urbanity$Cities > merge_1_urbanity$Rural & merge_1_urbanity$Cities > merge_1_urbanity$Small_Cities & merge_1_urbanity$Cities > merge_1_urbanity['NA'])] <- "Cities"
merge_1_urbanity$Urbanity.CAP[(merge_1_urbanity$Rural > merge_1_urbanity$Cities & merge_1_urbanity$Rural > merge_1_urbanity$Small_Cities & merge_1_urbanity$Rural > merge_1_urbanity['NA'])] <- "Rural"
merge_1_urbanity$Urbanity.CAP[(merge_1_urbanity$Small_Cities > merge_1_urbanity$Rural & merge_1_urbanity$Small_Cities > merge_1_urbanity$Cities & merge_1_urbanity$Small_Cities > merge_1_urbanity['NA'])] <- "Small_Cities"

merge_1_urbanity <- merge_1_urbanity %>%
  select(CAP, Urbanity.CAP)

merge_1 <- merge(x=merge_1, y=merge_1_urbanity, by="CAP", all.x = T)

merge_1$Urbanity.CAP.y[is.na(merge_1$Urbanity.CAP.y)] <- merge_1$Urbanity.CAP.x[is.na(merge_1$Urbanity.CAP.y)]
merge_1 <- merge_1 %>%
  rename(Urbanity.CAP = Urbanity.CAP.y)

sum(merge_1$Abitanti[merge_1$Urbanity.CAP == "Rural"], na.rm=T)/sum(merge_1$Abitanti, na.rm=T)
sum(merge_1$Abitanti[merge_1$Urbanity.CAP == "Small_Cities"], na.rm=T)/sum(merge_1$Abitanti, na.rm=T)
sum(merge_1$Abitanti[merge_1$Urbanity.CAP == "Cities"], na.rm=T)/sum(merge_1$Abitanti, na.rm=T)
sum(merge_1$Abitanti[merge_1$Urbanity.CAP == ""], na.rm=T)/sum(merge_1$Abitanti, na.rm=T)

merge_1$Urbanity.CAP[merge_1$Urbanity.CAP == "" & merge_1$Abitanti < 23036] <- "Rural"
merge_1$Urbanity.CAP[merge_1$Urbanity.CAP == "" & merge_1$Abitanti >= 23036] <- "Small_Cities"

data.CAP.list <- merge_1 %>%
  select(CAP, Urbanity.CAP, Region.quota)


data.CAP.list.xx <- data.CAP.list[substr(data.CAP.list$CAP, 5, 5) == 'x',]
data.CAP.list.x <- data.CAP.list.xx[substr(data.CAP.list.xx$CAP, 4, 5) != 'xx',]
data.CAP.list.xx <- data.CAP.list.xx[substr(data.CAP.list.xx$CAP, 4, 5) == 'xx',]

data.CAP.list.x$CAP <- substr(data.CAP.list.x$CAP, 1, 4)
data.CAP.list.xx$CAP <- substr(data.CAP.list.xx$CAP, 1, 3)

generate_zip <- function(vector, zipsize){
  interval.start <- as.numeric(vector[[1]])*zipsize
  interval.end <- (as.numeric(vector[[1]])+1)*zipsize-1
  
  zip <- c(interval.start:interval.end)
  
  df <- data.frame(zip, vector[[2]], vector[[3]]) %>%
    setNames(c("CAP", "Urbanity.CAP", "Region.quota"))
  
  return(df)
}

result.x <- apply(data.CAP.list.x, 1, generate_zip, zipsize=10)
result.x <- rbindlist(result.x, fill=T)

result.xx <- apply(data.CAP.list.xx, 1, generate_zip, zipsize=100)
result.xx <- rbindlist(result.xx, fill=T)
result.xx <- result.xx[!(result.xx$CAP %in% c(9170,34170)),]

data.CAP.list.nox <- data.CAP.list[substr(data.CAP.list$CAP, 5, 5) != 'x',]
final <- data.CAP.list.nox[!duplicated(data.CAP.list.nox),]
final_2 <- data.CAP.list.nox[!duplicated(data.CAP.list.nox),]
final$CAP <- as.integer(final$CAP)
final_2$CAP <- as.integer(final_2$CAP)
final <- rbind(final, result.x) %>%
  rbind(result.xx)
final_2 <- rbind(final_2, result.x) %>%
  rbind(result.xx)


final$CAP <- sprintf("%05d", final$CAP)
final_2$CAP <- sprintf("%05d", final_2$CAP)

final <- final %>%
  rename(zipcode = CAP,
         urbanity = Urbanity.CAP,
         Region = Region.quota)

final_2 <- final_2 %>%
  rename(zipcode = CAP,
         urbanity = Urbanity.CAP,
         Region = Region.quota)


final$urbanity[final$urbanity == "Cities"] <- 1
final$urbanity[final$urbanity == "Small_Cities"] <- 2
final$urbanity[final$urbanity == "Rural"] <- 3
final$urbanity <- as.integer(final$urbanity)

final$Region[final$Region == "North-West"] <- 1
final$Region[final$Region == "North-East"] <- 2
final$Region[final$Region == "Center"] <- 3
final$Region[final$Region == "South"] <- 4



final_2$urbanity[final_2$urbanity == "Cities"] <- 1
final_2$urbanity[final_2$urbanity == "Small_Cities"] <- 2
final_2$urbanity[final_2$urbanity == "Rural"] <- 3
final_2$urbanity <- as.integer(final_2$urbanity)

final_2$Region[final_2$Region == "North-West"] <- 1
final_2$Region[final_2$Region == "North-East"] <- 1
final_2$Region[final_2$Region == "Center"] <- 2
final_2$Region[final_2$Region == "South"] <- 2



final$Region <- as.integer(final$Region)
final_2$Region <- as.integer(final_2$Region)

write.csv(final,"../data_ext/zipcode_urbanity_region/IT_zipcode_pop_2023_region4.csv", row.names=F)
write.csv(final_2,"../data_ext/zipcode_urbanity_region/IT_zipcode_pop_2023_region2.csv", row.names=F)




rm(list = ls())











data1 <- read.csv("../data_ext/source_zipcode/source_JA_zipcode.csv", sep = ",", fileEncoding = "Shift-JIS", header = F)
data.pop2 <- read.csv2("../data_ext/source_zipcode/source_JA_population.csv", sep=",", fileEncoding = "cp932", header = F, skip = 9)


data.pop2 <- data.pop2 %>%
  rename(Year = V2, Area.Code = V3,
         Area = V4, Pop = V6) %>% select(Year, Area.Code, Area, Pop)
data.pop2$Pop <- gsub(",", "", data.pop2$Pop)
data.pop2$Pop.int <- as.integer(data.pop2$Pop)


data.pop2$Prefecture<- toupper(gsub("-"," ",word(data.pop2$Area, 1)))

data.pop2$Municipality.type <- gsub(".*-","",data.pop2$Area)

data.pop2$Municipality.short2 <- toupper(gsub("-", " ", data.pop2$Area %>%
                                                word(2)))

data.pop2$Municipality.short3 <- toupper(gsub("-", " ", data.pop2$Area %>%
                                                word(3)))

data.pop2$Municipality.short <- apply(cbind(data.pop2$Municipality.short2, data.pop2$Municipality.short3), 1, 
                                      function(x) paste(x[!is.na(x)], collapse = " "))

data.pop2$Municipality.short[data.pop2$Municipality.short == "MINOH SHI"] <- "MINO SHI"

city.w.arrondissement <- c("CHIBA SHI","FUKUOKA SHI", "HAMAMATSU SHI", "HIROSHIMA SHI",
                           "KAWASAKI SHI", "KITAKYUSHU SHI", "KOBE SHI", 
                           "KUMAMOTO SHI", "KYOTO SHI", "NAGOYA SHI", "NIIGATA SHI",
                           "OKAYAMA SHI", "OSAKA SHI", "SAGAMIHARA SHI", "SAITAMA SHI",
                           "SAPPORO SHI", "SENDAI SHI", "SHIZUOKA SHI","YOKOHAMA SHI")

data.pop2.unique <- data.pop2[!(data.pop2$Municipality.short %in% city.w.arrondissement) & (data.pop2$Area!="Osaka-fu Sakai-shi"),]
sum(data.pop2.unique$Pop.int[data.pop2.unique$Municipality.type=="cho"])/sum(data.pop2.unique$Pop.int)
word(data.pop2$Municipality.short, 1)







data1 <- data1 %>% 
  select(V1, V5, V6, V7)

data1 <- data1 %>%
  rename(Postal.Code = V1, Prefecture = V5,
         Municipality = V6, Town = V7)

data1$region <- ""

data1$Region[data1$Prefecture %in% c("HOKKAIDO", "AKITA KEN", "AOMORI KEN", 
                                     "FUKUSHIMA KEN", "IWATE KEN", "MIYAGI KEN",
                                     "YAMAGATA KEN")] <- "North"

data1$Region[data1$Prefecture %in% c("HIROSHIMA KEN", "OKAYAMA KEN", "SHIMANE KEN", 
                                     "TOTTORI KEN", "YAMAGUCHI KEN", "EHIME KEN", 
                                     "KAGAWA KEN", "KOCHI KEN", "TOKUSHIMA KEN", 
                                     "FUKUOKA KEN", "KAGOSHIMA KEN", "KUMAMOTO KEN",
                                     "MIYAZAKI KEN", "NAGASAKI KEN", "OITA KEN", 
                                     "OKINAWA KEN", "SAGA KEN")] <- "South"

data1$Region[data1$Prefecture %in% c("CHIBA KEN", "GUMMA KEN", "IBARAKI KEN", 
                                     "KANAGAWA KEN", "SAITAMA KEN", "TOCHIGI KEN",
                                     "TOKYO TO")] <- "Kanto"

data1$Region[data1$Prefecture %in% c("HYOGO KEN", "KYOTO FU", "MIE KEN", "NARA KEN",
                                     "OSAKA FU", "SHIGA KEN", "WAKAYAMA KEN")] <- "Kansai"

data1$Region[data1$Prefecture %in% c("AICHI KEN", "FUKUI KEN", "GIFU KEN",
                                     "ISHIKAWA KEN", "NAGANO KEN", "NIIGATA KEN",
                                     "SHIZUOKA KEN", "TOYAMA KEN", "YAMANASHI KEN")] <- "Chubu"

data1$Municipality.short <- (data1$Municipality)

data1$Municipality.short[data1$Municipality.short == "KUMAMOTO SHI CHUO KU"] <- "KUMAMOTO SHI CHUUOU KU"

table(!(data1$Municipality.short %in% data.pop2$Municipality.short))
df <- data1[!(data1$Municipality.short %in% data.pop2$Municipality.short),]
data1 <- data1[(data1$Municipality.short %in% data.pop2$Municipality.short),]

df$N_word <- sapply(df$Municipality.short,function(x)length(unlist(gregexpr(" ",x)))+1)

df$Municipality.short[df$Municipality=="MIYAKEJIMA MIYAKE MURA"] <- "MIYAKE MURA"
df$Municipality.short[df$Municipality=="HACHIJOJIMA HACHIJO MACHI"] <- "HACHIJO MACHI"
df$Municipality.short[df$Municipality=="NISHIYATSUSHIRO GUN ICHIKAWAMISATO"] <- "ICHIKAWAMISATO CHO"
df$Municipality.short[df$Municipality.short=="MATSURA SHI"] <- "MATSUURA SHI"
df$Municipality.short[df$Municipality.short=="TAKIZAWA SHI"] <- "TAKIZAWASHI"
df$Municipality.short[df$Municipality.short=="NIHOMMATSU SHI"] <- "NIHONMATSU SHI"
df$Municipality.short[df$Municipality.short=="OTAWARA SHI"] <- "OTAWARA SHI"
df$Municipality.short[df$Municipality.short=="KATSURA SHI"] <- "KATSUURA SHI"
df$Municipality.short[df$Municipality.short=="KOZUSHIMA MURA"] <- "KOUZUSHIMA MURA"
df$Municipality.short[df$Municipality.short=="TOYOKA SHI"] <- "TOYOOKA SHI"
df$Municipality.short[df$Municipality.short=="SETOCHI SHI"] <- "SETOUCHI SHI"
df$Municipality.short[df$Municipality.short=="NISHINOMOTE SHI"] <- "NISHINOOMOTE SHI"
df$Municipality.short[df$Municipality.short=="MINAMIKYUSHU SHI"] <- "MINAMIKYUSYU SHI"

df$Municipality.short[df$N_word == 4] <- paste(word(df$Municipality[df$N_word==4], 3), word(df$Municipality[df$N_word==4], 4))



unique(df$Municipality.short[!(df$Municipality.short %in% data.pop2$Municipality.short)])
df$Municipality.short[df$Municipality.short=="NAMPORO CHO"] <- "NANPORO CHO"
df$Municipality.short[df$Municipality.short=="TOMA CHO"] <- "TOHMA CHO"
df$Municipality.short[df$Municipality.short=="TAKINOE CHO"] <- "TAKINOUE CHO"
df$Municipality.short[df$Municipality.short=="TOYORA CHO"] <- "TOYOURA CHO"
df$Municipality.short[df$Municipality.short=="HIRO CHO"] <- "HIROO CHO"
df$Municipality.short[df$Municipality.short=="HAPPO CHO"] <- "HAPPOU CHO"
df$Municipality.short[df$Municipality.short=="YAMATSURI MACH"] <- "YAMATSURI MACHI"
df$Municipality.short[df$Municipality.short=="OTAWARA SHI"] <- "OHTAWARA SHI"
df$Municipality.short[df$Municipality.short=="OI CHO"] <- "OHI CHO"
df$Municipality.short[df$Municipality.short=="FUJIKAWAGUCHIKO MAC"] <- "FUJIKAWAGUCHIKO MACHI"
df$Municipality.short[df$Municipality.short=="KOMI MACHI"] <- "KOUMI MACHI"
df$Municipality.short[df$Municipality.short=="TOYOKA MURA"] <- "TOYOOKA MURA"
df$Municipality.short[df$Municipality.short=="YAMANOCHI MACHI"] <- "YAMANOUCHI MACHI"
df$Municipality.short[df$Municipality.short=="WANOCHI CHO"] <- "WANOUCHI CHO"
df$Municipality.short[df$Municipality.short=="AMPACHI CHO"] <- "ANPACHI CHO"
df$Municipality.short[df$Municipality.short=="CHIHAYAAKASAKA MU"] <- "CHIHAYAAKASAKA MURA"
df$Municipality.short[df$Municipality.short=="NACHIKATSURA CHO"] <- "NACHIKATSUURA CHO"
df$Municipality.short[df$Municipality.short=="KOTORA CHO"] <- "KOTOURA CHO"
df$Municipality.short[df$Municipality.short=="KATSURA CHO"] <- "KATSUURA CHO"
df$Municipality.short[df$Municipality.short=="SANAGOCHI SON"] <- "SANAGOUCHI SON"
df$Municipality.short[df$Municipality.short=="SETOCHI CHO"] <- "SETOUCHI CHO"
unique(df$Municipality.short[!(df$Municipality.short %in% data.pop2$Municipality.short)])


df$N_word <- NULL
data1 <- rbind(data1, df)


merge_1 <- merge(data1, data.pop2[,c("Prefecture", "Municipality.short", "Pop.int")], by=c("Prefecture", "Municipality.short"))

merge_1$small.zip <- ""
merge_1$small.zip[merge_1$Postal.Code >= 1000000] <- substr(merge_1$Postal.Code[merge_1$Postal.Code >= 1000000], 1, 5)
merge_1$small.zip[merge_1$Postal.Code %in% c(100000:999999)] <- paste("0",substr(merge_1$Postal.Code[merge_1$Postal.Code %in% c(100000:999999)], 1, 4), sep="")
merge_1$small.zip[merge_1$Postal.Code < 100000] <- paste("00",substr(merge_1$Postal.Code[merge_1$Postal.Code < 100000], 1, 3), sep="")

duplicate.region <- merge_1 %>%
  group_by(small.zip) %>%
  summarise(dup.region = length(unique(Region))) %>%
  ungroup()
table(duplicate.region$dup.region)


pop.small.zip <- merge_1 %>%
  group_by(small.zip) %>%
  summarise(pop.max = max(Pop.int)) %>%
  ungroup()

merge_1$Rural.urban <- ""
merge_1$Rural.urban[merge_1$small.zip %in% pop.small.zip$small.zip[pop.small.zip$pop.max>=100000]] <- "Urban"
merge_1$Rural.urban[merge_1$small.zip %in% pop.small.zip$small.zip[pop.small.zip$pop.max<100000]] <- "Rural"








duplicate.urbanity <- merge_1 %>%
  group_by(small.zip) %>%
  summarise(dup.urbanity = length(unique(Region))) %>%
  ungroup()

View(merge_1[merge_1$small.zip %in% duplicate.urbanity$small.zip[duplicate.urbanity$dup.urbanity>1],])


merge_1$small.zip[merge_1$Municipality.short== "KISOSAKI CHO"] <- "49808"
merge_1$small.zip[merge_1$Postal.Code== 3840097] <- "37716"
merge_1$small.zip[merge_1$Postal.Code== 3890121] <- "37903"


merge_final <- merge_1 %>% 
  mutate(Municipality.type2 = word(Municipality.short, -1))























merge_final <- merge_final %>%
  mutate(urbanity = case_when(
    Municipality.type2 %in% c("KU", "SHI", "KEN", "TAKIZAWASHI") ~ "urban",
    Municipality.type2 %in% c("CHO", "MACHI", "MURA", "SON") ~ "rural",
    TRUE ~ NA_character_  
  ))



merge_final$small.zip3 <- sprintf("%07d", merge_final$Postal.Code)



merge_final$small.zip2 <- ""
merge_final$small.zip2[merge_final$Postal.Code >= 1e6] <- substr(merge_final$Postal.Code[merge_final$Postal.Code >= 1e6], 1, 6)
merge_final$small.zip2[merge_final$Postal.Code >= 1e5 & merge_final$Postal.Code < 1e6] <- paste0("0", substr(merge_final$Postal.Code[merge_final$Postal.Code >= 1e5 & merge_final$Postal.Code < 1e6], 1, 5))
merge_final$small.zip2[merge_final$Postal.Code < 1e5] <- paste0("00", substr(merge_final$Postal.Code[merge_final$Postal.Code < 1e5], 1, 4))


merge_final2 <- merge_final %>% 
  select(small.zip2, small.zip3, urbanity, Region, Municipality.short, Town, Pop.int)

merge_final2 <- merge_final2[!duplicated(merge_final2[ , setdiff(names(merge_final2), c("small.zip2", "Municipality.short", "Town", "Pop.int"))]), ]


duplicate_small.zip3 <- merge_final2[duplicated(merge_final2[c("small.zip3")]) | 
                                       duplicated(merge_final2[c("small.zip3")], fromLast = TRUE), ]

merge_final2[merge_final2$Town == "TAKANOSU(OKAKUSAYAMA)", c("small.zip3", "small.zip2")] <- c("9994101 ", "999410")


zipcode_to_remove <- duplicate_small.zip3[duplicate_small.zip3$urbanity == "rural", ]

zipcode_to_remove <- zipcode_to_remove %>% 
  filter(Town != "TAKANOSU(OKAKUSAYAMA)")

merge_final2 <- anti_join(merge_final2, zipcode_to_remove)




merge_final2 <- merge_final2[!duplicated(merge_final2[, !(names(merge_final2) %in% c("Pop.int", "Municipality.short", "Town", "small.zip3"))]), ]


duplicate_small.zip2 <- merge_final2[duplicated(merge_final2[c("small.zip2")]) | 
                                       duplicated(merge_final2[c("small.zip2")], fromLast = TRUE), ]

merge_final2 <- merge_final2 %>% 
  select(small.zip2, urbanity, Region)

pop_duplicated <- duplicate_small.zip2[!duplicated(duplicate_small.zip2$Pop.int), ]
sum(pop_duplicated$Pop.int)
sum(pop_duplicated$Pop.int[pop_duplicated$urbanity == "urban"])


merge_final2 <- merge_final2 %>% 
  rename(zipcode = small.zip2,
         urbanity = urbanity,
         region = Region)





municipalites_concerned <- merge_final %>%
  filter(small.zip2 %in% duplicate_small.zip2$small.zip2) %>%
  distinct(Municipality.short)

zipcodes_municipality <- merge_final %>%
  semi_join(municipalites_concerned, by = "Municipality.short") %>%
  group_by(Municipality.short) %>%
  summarise(n_zipcodes = n_distinct(small.zip2)) %>%
  arrange(desc(n_zipcodes))
sum(zipcodes_municipality$n_zipcodes)



merge_final2 <- merge_final2 %>%
  mutate(urbanity = case_when(
    urbanity == "urban" ~ 1,
    urbanity == "rural" ~ 2,
    TRUE ~ as.numeric(urbanity) 
  ))

merge_final2 <- merge_final2 %>%
  mutate(region = case_when(
    region == "Chubu" ~ 1,
    region == "Kansai" ~ 2,
    region == "Kanto" ~ 3,
    region == "North" ~ 4,
    region == "South" ~ 5,
    TRUE ~ as.numeric(urbanity) 
  ))




duplicate_small.zip2 <- duplicate_small.zip2 %>% 
  distinct(small.zip2, .keep_all = TRUE) %>% 
  select(small.zip2, urbanity, Region)

merge_final <- merge_final %>%
  mutate(zip3_prefix = str_sub(small.zip3, 1, 6))

duplicate7 <- merge_final %>%
  filter(zip3_prefix %in% duplicate_small.zip2$small.zip2) %>% 
  select(small.zip3, urbanity, Region)

duplicate7 <- duplicate7 %>% 
  rename(zipcode = small.zip3,
         urbanity = urbanity,
         region = Region)


duplicate7 <- duplicate7 %>%
  mutate(urbanity = case_when(
    urbanity == "urban" ~ 1,
    urbanity == "rural" ~ 2,
    TRUE ~ as.numeric(urbanity) 
  ))

duplicate7 <- duplicate7 %>%
  mutate(region = case_when(
    region == "Chubu" ~ 1,
    region == "Kansai" ~ 2,
    region == "Kanto" ~ 3,
    region == "North" ~ 4,
    region == "South" ~ 5,
    TRUE ~ as.numeric(urbanity) 
  ))

merge_final2 <- merge_final2 %>%
  filter(!(zipcode %in% duplicate_small.zip2$small.zip2))

merge_final2 <- rbind(duplicate7, merge_final2)

merge_final2 <- merge_final2[!duplicated(merge_final2), ]

merge_final2 <- merge_final2[!(
  (merge_final2$zipcode == "0350000" & merge_final2$urbanity == "2") |
    (merge_final2$zipcode == "7360000" & merge_final2$urbanity == "2") |
    (merge_final2$zipcode == "6100300" & merge_final2$urbanity == "2") |
    (merge_final2$zipcode == "6390200" & merge_final2$urbanity == "2") |
    (merge_final2$zipcode == "4110000" & merge_final2$urbanity == "2")
), ]

merge_final2[duplicated(merge_final2[c("zipcode")]) | 
               duplicated(merge_final2[c("zipcode")], fromLast = TRUE), ]


write.csv(merge_final2,"../data_ext/zipcode_urbanity_region/zipcode_JA.csv", row.names=F, quote = FALSE)




merge_final3 <- merge_final %>% distinct(Municipality.short, .keep_all = TRUE)

merge_final4 <- data.pop2.unique %>% 
  left_join(merge_final3 %>% select(Region, urbanity, Municipality.short), by = "Municipality.short")

unique(merge_final4$Municipality.short[!(merge_final4$Municipality.short %in% merge_final3$Municipality.short)])


sum(merge_final4$Pop.int)


merge_final4$Region[c(1012 : 1017)] <- "Chubu"

merge_final4$urbanity[c(1012 : 1017 )] <- "urban"

region <- merge_final4 %>% 
  group_by(Region) %>% 
  summarise(Tot_Pop_Region= sum(Pop.int, na.rm = TRUE)) %>% 
  mutate(Proportion = Tot_Pop_Region / sum(Tot_Pop_Region))

urb_rur <- merge_final4 %>% 
  group_by(urbanity) %>% 
  summarise(Tot_Pop_Urb_Rur= sum(Pop.int, na.rm = TRUE)) %>% 
  mutate(Proportion = Tot_Pop_Urb_Rur / sum(Tot_Pop_Urb_Rur))

sum(region$Tot_Pop_Region)
sum(urb_rur$Tot_Pop_Urb_Rur)







rm(list = ls())












data2 <- read.xlsx("../data_ext/source_zipcode/AuszugGV4QAktuell.xlsx", sheet = 2, startRow = 6, colNames = TRUE)

colnames(data2) <- c(
  "data_type", "text_code", "country", "regional_code", "district", "municipality_code",
  "municipality", "municipality_name", "area_km2", "population_total", "population_male",
  "population_female", "population_density", "zipcode", "longitude", "latitude", "region_key",
  "region_description", "density_type", "urbanization_description"
)

data2$zipcode <- as.integer(as.character(data2$zipcode))

data2 <- data2 %>%
  filter(!is.na(zipcode))

Northern <- c("01", "02", "03", "04")
Western <- c("05", "07", "10")
Central <- c("06", "16")
Eastern <- c("11", "12", "13", "14", "15")
Southern <- c("08", "09")

data2 <- data2 %>%
  mutate(
    RegionSTAR = case_when(
      country %in% Northern ~ "Others",
      country %in% Western ~ "Others",
      country %in% Central ~ "Others",
      country %in% Eastern ~ "Eastern",
      country %in% Southern ~ "Southern",
      TRUE ~ NA
    )
  ) %>%
  select(zipcode, density_type, RegionSTAR, population_total)

total_by_region <- data2 %>%
  group_by(RegionSTAR) %>%
  summarise(region_total = sum(population_total, na.rm = TRUE))

total_by_region <- total_by_region %>%
  mutate(region_share = region_total / sum(region_total))

print(total_by_region)

total_by_urbanity <- data2 %>%
  group_by(density_type) %>%
  summarise(urbanity_total = sum(population_total, na.rm = TRUE))

print(total_by_urbanity)

data3 <- data2 %>%
  select(zipcode,density_type, region="RegionSTAR")


result <- data3 %>%
  group_by(zipcode) %>%
  summarise(urbanity = min(as.integer(density_type), na.rm=TRUE),
            region = first(region)) %>%
  ungroup()
data_add <- read.csv("../data_ext/source_zipcode/zipcode_DE.csv")

missing_zipcodes <- setdiff(data_add$zipcode, result$zipcode)

missing_data <- data_add %>%
  filter(zipcode %in% missing_zipcodes) %>%
  select(zipcode, urbanity) %>%
  mutate(region = NA)

result_extended <- bind_rows(result, missing_data) %>%
  arrange(zipcode) %>%
  fill(region, .direction = "downup")



write.csv(result_extended, "../data_ext/zipcode_urbanity_region/zipcode_DE_complete.csv", row.names = FALSE, quote = FALSE)


rm(list = ls())










data <- read.csv2("../postcodes.csv", sep=',')

rural <- c("Rural village", "Rural hamlet and isolated dwellings", "Rural town and fringe", "Rural town and fringe in a sparse setting", "Rural hamlet and isolated dwellings in a sparse setting", "Rural village in a sparse setting")
rural <- c(rural,"", "Accessible rural area", "Remote rural area", "Very remote rural area", "Very remote small town", "Accessible small town", "Remote small town")
urban_town <- c("Urban city and town", "Urban city and town in a sparse setting")
urban_large <- c("Urban major conurbation", "Urban minor conurbation", "Large urban area", "Other urban area")

sum(data$Population[data$Rural.urban %in% urban_town], na.rm=T)/sum(data$Population, na.rm=T)
sum(data$Population[data$Rural.urban %in% c(rural)], na.rm=T)/sum(data$Population, na.rm=T)
sum(data$Population[data$Rural.urban %in% urban_large], na.rm=T)/sum(data$Population, na.rm=T)





southern.england <- c("South West", "South East", "East of England")
midlands <- c("West Midlands", "East Midlands")
northern.england <- c("North West", "Yorkshire and The Humber", "North East")

sum(data$Population[data$Region == "London"], na.rm = T)/sum(data$Population, na.rm = T)
sum(data$Population[data$Region %in% southern.england], na.rm = T)/sum(data$Population, na.rm = T)
sum(data$Population[data$Region %in% midlands | data$Country=="Wales"], na.rm = T)/sum(data$Population, na.rm = T)
sum(data$Population[data$Region %in% northern.england], na.rm = T)/sum(data$Population, na.rm = T)
sum(data$Population[data$Country %in% c("Scotland", "Northern Ireland")], na.rm = T)/sum(data$Population, na.rm = T)

data$Rural.urban.quota[data$Rural.urban %in% urban_town] <-"City_Town"
data$Rural.urban.quota[data$Rural.urban %in% rural] <-"Rural"
data$Rural.urban.quota[data$Rural.urban %in% urban_large] <-"Large_urban"

data$Region.quota[data$Region =="London"] <- "London"
data$Region.quota[data$Region %in% southern.england] <- "Southern England"
data$Region.quota[data$Region %in% midlands | data$Country == "Wales"] <- "Central UK"
data$Region.quota[data$Region %in% northern.england] <- "Northern England"
data$Region.quota[data$Country %in% c("Scotland", "Northern Ireland")] <- "Northern UK"

data.outcode <- data %>%
  select(Population, Postcode, Region.quota, Rural.urban.quota)

data.outcode <- data.outcode %>%
  subset(Region.quota != "")
data.outcode$outcode <- sub(" .*", "", data.outcode$Postcode)



data.outcode.pop <- data.outcode %>%
  group_by(outcode) %>%
  summarise(pop.outcode = sum(Population, na.rm=T)) %>%
  ungroup()
data.outcode <- merge(data.outcode, data.outcode.pop, by="outcode")

duplicate.urbanity <- data.outcode %>%
  group_by(outcode) %>%
  summarise(dup.urbanity = length(unique(Rural.urban.quota))) %>%
  ungroup()

data.outcode$Urbanity.outcode <- ""
data.outcode <- merge(data.outcode, duplicate.urbanity, by="outcode")
data.outcode$Urbanity.outcode[data.outcode$dup.urbanity == 1] <- data.outcode$Rural.urban.quota[data.outcode$dup.urbanity == 1]

data.outcode.urbanity <- data.outcode[data.outcode$dup.urbanity > 1,] %>%
  group_by(outcode, Rural.urban.quota) %>%
  summarise(outcode, Rural.urban.quota, share = sum(Population, na.rm = T)/pop.outcode) %>%
  ungroup()

data.outcode.urbanity <- data.outcode.urbanity[!duplicated(data.outcode.urbanity),]
data.outcode.urbanity <- data.outcode.urbanity %>%
  pivot_wider(names_from = Rural.urban.quota, values_from = share)

data.outcode.urbanity$Urbanity.outcode <- ""
data.outcode.urbanity$Urbanity.outcode[(is.na(data.outcode.urbanity$Large_urban) & is.na(data.outcode.urbanity$Rural) & is.na(data.outcode.urbanity$City_Town)) == T] <- "Rural"
data.outcode.urbanity$Urbanity.outcode[data.outcode.urbanity$outcode %in% c("DH98", "NG80", "WV98")] <- "City_Town"

data.outcode.urbanity$Large_urban[is.na(data.outcode.urbanity$Large_urban)] <- 0
data.outcode.urbanity$Rural[is.na(data.outcode.urbanity$Rural)] <- 0
data.outcode.urbanity$City_Town[is.na(data.outcode.urbanity$City_Town)] <- 0

data.outcode.urbanity$Urbanity.outcode[(data.outcode.urbanity$Large_urban > data.outcode.urbanity$Rural & data.outcode.urbanity$Large_urban > data.outcode.urbanity$City_Town)] <- "Large_urban"
data.outcode.urbanity$Urbanity.outcode[(data.outcode.urbanity$Rural > data.outcode.urbanity$Large_urban & data.outcode.urbanity$Rural > data.outcode.urbanity$City_Town)] <- "Rural"
data.outcode.urbanity$Urbanity.outcode[(data.outcode.urbanity$City_Town > data.outcode.urbanity$Rural & data.outcode.urbanity$City_Town > data.outcode.urbanity$Large_urban)] <- "City_Town"

data.outcode.urbanity <- data.outcode.urbanity %>%
  select(outcode, Urbanity.outcode)

data.outcode <- merge(x=data.outcode, y=data.outcode.urbanity, by="outcode", all.x = T)

data.outcode$Urbanity.outcode.y[is.na(data.outcode$Urbanity.outcode.y)] <- data.outcode$Urbanity.outcode.x[is.na(data.outcode$Urbanity.outcode.y)]
data.outcode <- data.outcode %>%
  rename(Urbanity.outcode = Urbanity.outcode.y)

sum(data.outcode$Population[data.outcode$Urbanity.outcode == "City_Town"], na.rm=T)/sum(data.outcode$Population, na.rm=T)
sum(data.outcode$Population[data.outcode$Urbanity.outcode == "Rural"], na.rm=T)/sum(data.outcode$Population, na.rm=T)
sum(data.outcode$Population[data.outcode$Urbanity.outcode == "Large_urban"], na.rm=T)/sum(data.outcode$Population, na.rm=T)



duplicate.region <- data.outcode %>%
  group_by(outcode) %>%
  summarise(dup.region = length(unique(Region.quota))) %>%
  ungroup()

data.outcode$Region.outcode <- ""
data.outcode <- merge(data.outcode, duplicate.region, by="outcode")
data.outcode$Region.outcode[data.outcode$dup.region == 1] <- data.outcode$Region.quota[data.outcode$dup.region == 1]
data.outcode.region <- data.outcode[data.outcode$dup.region > 1,] %>%
  group_by(outcode, Region.quota) %>%
  summarise(outcode, Region.quota, share = sum(Population, na.rm = T)/pop.outcode) %>%
  ungroup()

data.outcode.region <- data.outcode.region[!duplicated(data.outcode.region),]
data.outcode.region <- data.outcode.region %>%
  pivot_wider(names_from = Region.quota, values_from = share)

data.outcode.region$Region.outcode <- ""
outcode.central <- c("CH28", "CH29", "CH34", "CH70", "NP5", "NP6", "PE17", "S19", "S30", "S31")
data.outcode.region$Region.outcode[data.outcode.region$outcode %in% outcode.central] <- "Central UK"
data.outcode.region$Region.outcode[data.outcode.region$outcode == "WD2"] <- "London"

region <- c("London", "Southern England", "Northern England", "Northern UK", "Central UK")
data.outcode.region[,region] <- replace(data.outcode.region[,region], is.na(data.outcode.region[region]), 0)

data.outcode.region$Region.outcode[(data.outcode.region["Southern England"] > data.outcode.region["London"] & data.outcode.region["Southern England"] > data.outcode.region["Northern England"] & data.outcode.region["Southern England"] > data.outcode.region["Northern UK"] & data.outcode.region["Southern England"] > data.outcode.region["Central UK"])] <- "Southern England"
data.outcode.region$Region.outcode[(data.outcode.region["Northern England"] > data.outcode.region["London"] & data.outcode.region["Northern England"] > data.outcode.region["Southern England"] & data.outcode.region["Northern England"] > data.outcode.region["Northern UK"] & data.outcode.region["Northern England"] > data.outcode.region["Central UK"])] <- "Northern England"
data.outcode.region$Region.outcode[(data.outcode.region["Northern UK"] > data.outcode.region["London"] & data.outcode.region["Northern UK"] > data.outcode.region["Southern England"] & data.outcode.region["Northern UK"] > data.outcode.region["Northern England"] & data.outcode.region["Northern UK"] > data.outcode.region["Central UK"])] <- "Northern UK"
data.outcode.region$Region.outcode[(data.outcode.region["Central UK"] > data.outcode.region["London"] & data.outcode.region["Central UK"] > data.outcode.region["Southern England"] & data.outcode.region["Central UK"] > data.outcode.region["Northern England"] & data.outcode.region["Central UK"] > data.outcode.region["Northern UK"])] <- "Central UK"
data.outcode.region$Region.outcode[(data.outcode.region["London"] > data.outcode.region["Southern England"] & data.outcode.region["London"] > data.outcode.region["Northern England"] & data.outcode.region["London"] > data.outcode.region["Northern UK"] & data.outcode.region["London"] > data.outcode.region["Central UK"])] <- "London"

data.outcode.region <- data.outcode.region %>%
  select(outcode, Region.outcode)

data.outcode <- merge(x=data.outcode, y=data.outcode.region, by="outcode", all.x = T)
data.outcode$Region.outcode.y[is.na(data.outcode$Region.outcode.y)] <- data.outcode$Region.outcode.x[is.na(data.outcode$Region.outcode.y)]
data.outcode <- data.outcode %>%
  rename(Region.outcode = Region.outcode.y)


sum(data.outcode$Population[data.outcode$Region.outcode == "London"], na.rm = T)/sum(data.outcode$Population, na.rm = T)
sum(data.outcode$Population[data.outcode$Region.outcode == "Southern England"], na.rm = T)/sum(data.outcode$Population, na.rm = T)
sum(data.outcode$Population[data.outcode$Region.outcode == "Central UK"], na.rm = T)/sum(data.outcode$Population, na.rm = T)
sum(data.outcode$Population[data.outcode$Region.outcode == "Northern England"], na.rm = T)/sum(data.outcode$Population, na.rm = T)
sum(data.outcode$Population[data.outcode$Region.outcode == "Northern UK"], na.rm = T)/sum(data.outcode$Population, na.rm = T)

final <- data.outcode %>%
  select(outcode, Urbanity.outcode, Region.outcode)

final <- final[!duplicated(final),]


final$Urbanity.outcode[final$Urbanity.outcode=="Rural"] <- 1
final$Urbanity.outcode[final$Urbanity.outcode=="City_Town"] <- 2
final$Urbanity.outcode[final$Urbanity.outcode=="Large_urban"] <- 3

final$Region.outcode[final$Region.outcode == "London"] <- 1
final$Region.outcode[final$Region.outcode == "Southern England"] <- 2
final$Region.outcode[final$Region.outcode == "Central UK"] <- 3
final$Region.outcode[final$Region.outcode == "Northern England"] <- 4
final$Region.outcode[final$Region.outcode == "Northern UK"] <- 5
final$Region.outcode <- as.integer(final$Region.outcode)

final <- final %>%
  rename(
    zipcode = outcode,
    urbanity = Urbanity.outcode,
    region = Region.outcode
  )
write.csv(final,"../data_ext/zipcode_urbanity_region/UK_zipcode.csv", row.names=F, quote = FALSE)















library(dplyr)

data <- read.csv("../data_ext/source_zipcode/DECENNIALDHC2020.P1-Data.csv", skip=1)

data <- data %>%
  select(Geographic.Area.Name, X...Total) %>%  
  mutate(zipcode = substr(Geographic.Area.Name, nchar(Geographic.Area.Name) - 4, nchar(Geographic.Area.Name))) %>%
  select(zipcode, X...Total)

data_urb <- read.csv("../data_ext/source_zipcode/zipcode_US.csv")

data$zipcode <- as.integer(data$zipcode)
data_urb$zipcode <- as.integer(data_urb$zipcode)

merge_1 <- merge(x=data, y=data_urb, by="zipcode", all.x=TRUE)

population_by_urbanity <- merge_1 %>%
  group_by(urbanity) %>%
  summarise(total_population = sum(X...Total, na.rm = TRUE))

print(population_by_urbanity)

datacode <- read.csv("../data_ext/source_zipcode/zipcode_US.csv")

datastate <- read.csv ("../us_zip_codes_to_county.csv")

datastate_cleaned <- datastate[, c("ZIP", "COUNTY")]

datastate_cleaned <- datastate_cleaned[!duplicated(datastate_cleaned$ZIP), ]

datastate_cleaned$state <- sapply(datastate_cleaned$COUNTY, function(county) {
  if (is.na(county)) {
    return(NA)
  }
  county_length <- nchar(county)
  if (county_length <= 3) {
    return("0")
  } else {
    return(substr(county, 1, county_length - 3))
  }
})

datastate_cleaned <- datastate_cleaned[, c("ZIP", "state")]

datastate_cleaned$region <- case_when(
  datastate_cleaned$state %in% c("9", "23", "25", "33", "44", "50", "34", "36", "42") ~ "Northeast",
  
  datastate_cleaned$state %in% c("17", "18", "26", "39", "55", "19", "20", "27", "29", "31", "38", "46") ~ "Midwest",
  
  datastate_cleaned$state %in% c("10", "11", "12", "13", "24", "37", "45", "51", "54","1", "21", "28", "47", "5", "22", "40", "48") ~ "South",
  
  datastate_cleaned$state %in% c("4", "8", "16", "30", "32", "35", "49", "56", "2", "6", "15", "41", "53") ~ "West",
  
  TRUE ~ "Unknown"
)

merge_1 <- merge(x=datacode, y=datastate_cleaned, by.x="zipcode", by.y="ZIP", all.x=TRUE)

assign_state_region <- function(df) {
  for (i in 2:nrow(df)) {
    if (df$zipcode[i] >= 1000 && is.na(df$state[i])) {
      if (substr(df$zipcode[i], 1, 2) == substr(df$zipcode[i-1], 1, 2)) {
        df$state[i] <- df$state[i-1]
        df$region[i] <- df$region[i-1]
      }
    }
  }
  return(df)
}

merge_1 <- assign_state_region(merge_1)

write.csv(merge_1, "../data_ext/zipcode_urbanity_region/us_25_zipcode.csv", row.names = FALSE, quote = FALSE)


final_data <- merge_1 %>%
  transmute(
    zipcode,
    urbanity,
    region = case_when(
      region == "Northeast" ~ 1,
      region == "Midwest"   ~ 2,
      region == "South"     ~ 3,
      region == "West"      ~ 4,
      TRUE                  ~ 0
    )
  )


write.csv(final_data, "../data_ext/zipcode_urbanity_region/zipcode_US_region.csv", row.names = FALSE, quote = FALSE)












library(dplyr)


data <-read.csv("../data_ext/source_zipcode/correspondance-code-insee-code-postal.csv", sep=';')
data <- as.data.frame(data)

data <- data %>% 
  select(Code.INSEE, Code.Postal, Population) %>%  
  rename(CODGEO =  Code.INSEE, Code_Postal= Code.Postal, Population_commune = Population)

data <- data %>%
  mutate(Code_Postal = as.integer(substr(Code_Postal, 1, 5)))

data2 <-read.csv("../data_ext/source_zipcode/zipcode_FR.csv")

data2 <- data2 %>%
  mutate(zipcode=as.integer(zipcode)
  )

merge_1 <- merge(data,data2,by.x="Code_Postal",by.y="zipcode",all.x=TRUE)

population_by_urbanity <- merge_1 %>%
  group_by(urbanity) %>%
  summarise(total_population = sum(Population_commune, na.rm = TRUE))

print(population_by_urbanity)

na_urbanity <- merge_1 %>% filter(is.na(urbanity))
print(na_urbanity)



data <- read.xlsx("../data_ext/source_zipcode/estim-pop-dep-sexe-gca-1975-2025.xlsx",
  sheet = 2,
  startRow = 5
)[1:105, 1:8]

data <- data %>%
  rename(departement="X1", Name="X2", Population="Total")
head(data)




data <- data %>%
  mutate(region = case_when(
    departement %in% c("75", "77", "78", "91", "92", "93", "94", "95") ~ 1,
    departement %in% c("08", "10", "51", "52", "54", "55", "57", "67", "68", "88", "21", "25", "39", "58", "70", "71", "89", "90","59", "62", "80", "02", "60") ~ 2,
    departement %in% c("09", "12", "19", "23", "24", "31", "32", "33", "40", "46", "47", "48", "64", "65", "81", "82", "87") ~ 3,
    departement %in% c("01", "03", "07", "11", "13", "15", "26", "30", "34", "38", "42", "43", "48", "63", "66", "69", "73", "74", "83", "84") ~ 4,
    TRUE ~ 5
  ))

to_remove <- c(
  "France métropolitaine ",
  "DOM",
  "France métropolitaine et DOM",
  "Source : Insee - Estimations de population (résultats précoces arrêtés fin 2024)"
)

data<- data[ ! data$departement %in% to_remove, ]


data <- data %>%
  filter( ! departement %in% to_remove )



population_par_region <- data %>%
  group_by(region) %>%
  summarise(total_population = sum(Population, na.rm = TRUE))

print(population_par_region)

