library(dplyr)
library(stringr)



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


write.csv(merge_final2,"../data_ext/zipcode_urbanity_region/zipcode_JA.csv", row.names=F)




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





