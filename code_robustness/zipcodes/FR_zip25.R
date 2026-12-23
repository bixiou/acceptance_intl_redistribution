

library(dplyr)
library("openxlsx")

data <-read.csv("../../data_ext/source_zipcode/correspondance-code-insee-code-postal.csv", sep=';')
data <- as.data.frame(data)

data <- data %>% 
  select(Code.INSEE, Code.Postal, Population) %>%  
  rename(CODGEO =  Code.INSEE, Code_Postal= Code.Postal, Population_commune = Population)

data <- data %>%
  mutate(Code_Postal = as.integer(substr(Code_Postal, 1, 5)))

data2 <-read.csv("../../data_ext/source_zipcode/zipcode_FR.csv")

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
