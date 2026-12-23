
library("openxlsx")
library(dplyr)
library(tidyr)

data2 <- read.xlsx("/../../data_ext/source_zipcode/AuszugGV4QAktuell.xlsx", sheet = 2, startRow = 6, colNames = TRUE)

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
data_add <- read.csv("../../data_ext/source_zipcode/zipcode_DE.csv")

missing_zipcodes <- setdiff(data_add$zipcode, result$zipcode)

missing_data <- data_add %>%
  filter(zipcode %in% missing_zipcodes) %>%
  select(zipcode, urbanity) %>%
  mutate(region = NA)

result_extended <- bind_rows(result, missing_data) %>%
  arrange(zipcode) %>%
  fill(region, .direction = "downup")



write.csv(result_extended, "zipcode_DE_complete.csv", row.names = FALSE)
