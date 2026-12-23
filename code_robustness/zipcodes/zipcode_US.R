

library(dplyr)
library("openxlsx")

data <- read.csv("../../data_ext/source_zipcode/DECENNIALDHC2020.P1-Data.csv", skip=1)

data <- data %>%
  select(Geographic.Area.Name, X...Total) %>%  
  mutate(zipcode = substr(Geographic.Area.Name, nchar(Geographic.Area.Name) - 4, nchar(Geographic.Area.Name))) %>%
  select(zipcode, X...Total)

data_urb <- read.csv("../../data_ext/source_zipcode/zipcode_US.csv")

data$zipcode <- as.integer(data$zipcode)
data_urb$zipcode <- as.integer(data_urb$zipcode)

merge_1 <- merge(x=data, y=data_urb, by="zipcode", all.x=TRUE)

population_by_urbanity <- merge_1 %>%
  group_by(urbanity) %>%
  summarise(total_population = sum(X...Total, na.rm = TRUE))

print(population_by_urbanity)

datacode <- read.csv("../../data_ext/source_zipcode/zipcode_US.csv")

datastate <- read.csv ("us_zip_codes_to_county.csv")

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

write.csv(merge_1, "us_25_zipcode.csv", row.names = FALSE)
