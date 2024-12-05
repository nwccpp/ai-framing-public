# List of packages to install
packages <- c(
  "quanteda"          = "Text analysis package",
  "seededlda"         = "Latent Dirichlet Allocation (LDA) modeling package",
  "lubridate"         = "Date and time manipulation package",
  "readr"             = "Data import package",
  "dplyr"             = "Data manipulation package",
  "tidyr"             = "Data tidying package",
  "tidyverse"         = "Data science ecosystem package",
  "scales"            = "Graphical scales package",
  "ggplot2"           = "Data visualization package",
  "wesanderson"       = "Color palettes package",
  "ggthemes"          = "Additional themes for ggplot2",
  "tidyquant"         = "Financial analysis package",
  "quanteda.textplots"= "Text visualization package",
  "quanteda.textstats"= "Text statistics package",
  "rgexf"             = "GEXF graph file format package",
  "openxlsx"          = "Excel file manipulation package",
  "tidytext"          = "Text mining package",
  "readxl"            = "Excel file import package",
  "ldatuning"         = "LDA topic model tuning package",
  "writexl"           = "Excel file export package",
  "forecast"          = "Forecasting package",
  "tseries"           = "Time series",
  "segmented"         = "Structural Time Series",
  "osfr"              = "Download data from OSF"
)

# Install packages
for (package_name in names(packages)) {
  message(paste0("Installing ", package_name, "..."))
  if (!require(package_name, character.only = TRUE)) {
    install.packages(package_name)
  } else {
    message(paste0(package_name, " is already installed."))
  }
  message(packages[[package_name]])
  message("")
}

message("All packages installed.")

library(quanteda)
library(seededlda)
library(lubridate)
library(readr)
library(dplyr)
library(tidyr)
library(tidyverse)
library(lubridate)
library(scales)
library(ggplot2)
library(wesanderson)
library(ggthemes)
library(tidyquant)
library(quanteda.textplots)
library(quanteda.textstats)
library(rgexf)
library(openxlsx)
library(tidytext)
library(readxl)
library(ldatuning)
library(writexl)
library(modelsummary)
library(forecast)
library(tseries)
library(modelsummary)
library(flextable)
library(segmented)
library(osfr)

num_articles <- 5000
api_key <- 'Ye4jm2i78SOHV'
api_endpoint <- paste0('https://api.newswhip.com/v1/articles?key=', api_key) # concatenate vectors after converting to strings
get_newswhip_articles <- function(api_key, limit, start_time, end_time) {
  api_endpoint <- paste0('https://api.newswhip.com/v1/articles?key=', api_key)          
  data <- paste0('{\"filters\": [\"language:en AND country_code:us AND ((A.I.) OR (Artificial Intelligence) OR (Automated Decision Making) OR (Automated System) OR (Autonomous Driving System) OR (Autonomous Vehicles) OR (Autonomous Weapon) OR (Chat Bot) OR (Chatbot) OR (ChatGPT) OR (Computer Vision) OR (Deep Learning) OR (Deepfake) OR (Driverless Car) OR (Facial Recognition) OR (General Artificial Intelligence) OR (Generative AI) OR (GPT) OR (Image Generator) OR (Intelligence Software) OR (Intelligent Machine) OR (Intelligent System) OR (Language Model) OR (Large Language Model) OR (LLMs) OR (Machine Intelligence) OR (Machine Learning) OR (Machine Translation) OR (Natural Language API) OR (Natural Language Processing) OR (Neural Net) OR (Neural Network) OR (Predictive Policing) OR (Reinforcement Learning) OR (Self-Driving Car) OR (Speech Recognition) OR (Stable Diffusion) OR (Synthetic Media) OR (Virtual Reality) OR (Weapons System))\"],
                           \"size\": ', limit, ', 
                           \"from\": ', start_time, ',
                           \"to\": ', end_time, ',
                           \"search_full_text\": true,
                           \"find_related\": false}')
  r <- httr::POST(api_endpoint, body = data)
  httr::stop_for_status(r)         
  jsonlite::fromJSON(httr::content(r, "text", encoding = "UTF-8"), flatten = TRUE)$articles          
}

# dates you want
days <- as.character(as.Date(as.Date("2024-01-02"):as.Date("2024-01-31"), origin="1970-01-01"))

mylist <- list()
print(days)
print(paste(i, "00:00:00 EST", sep=" "))
print(as.POSIXct(paste(i, "00:00:00 EST", sep=" ")))
print(as.numeric(as.POSIXct(paste(i, "00:00:00 EST", sep=" ")))) # seconds since origin

for (i in days) {
  print("now running days:")
  print (i)
  # epoch time for central time
  # midnight on the day (the new day just started)
  start_time <- as.numeric(as.POSIXct(paste(i, "00:00:00 EST", sep=" "))) * 1000 # datetime conversion
  # 11:59:59.9999 PM on the day 
  end_time <- as.numeric(as.POSIXct(paste(as.Date(paste(i)) + 1,  "00:00:00 EST", sep=" "))) * 1000 - 1 # datetime conversion
  # fetch data
  data_temp <- get_newswhip_articles(api_key = api_key, limit = num_articles, start_time = start_time, end_time = end_time) # datetime conversion
  
  data_temp$date_time <- as.POSIXct(round(data_temp$publication_timestamp/1000), origin="1970-01-01") # datetime conversion
  data_temp$date <- as.Date(as.POSIXct(round(data_temp$publication_timestamp/1000), origin="1970-01-01")) # datetime conversion
  data_temp$relatedStories <- NULL
  data_temp$topics <- NULL
  data_temp$authors <- NULL
  data_temp$entities <- NULL
  data_temp$videos <- NULL
  try(data_temp<- data_temp |>  dplyr::select(delta_time, 
                                              recent_fb_counts, 
                                              recent_tw_counts, 
                                              predicted_interactions, 
                                              predicted_timestamp, 
                                              uuid, 
                                              publication_timestamp, 
                                              link, 
                                              headline, 
                                              excerpt, 
                                              keywords, 
                                              image_link, 
                                              has_video, 
                                              nw_score, 
                                              max_nw_score, 
                                              fb_data.total_engagement_count, 
                                              fb_data.likes, 
                                              fb_data.comments, 
                                              fb_data.shares, 
                                              fb_data.total_count_delta, 
                                              fb_data.delta_period, 
                                              fb_data.delta_period_unit, 
                                              tw_data.tw_count, 
                                              tw_data.total_count_delta, 
                                              tw_data.delta_period, 
                                              tw_data.delta_period_unit, 
                                              li_data.li_count, 
                                              li_data.total_count_delta, 
                                              li_data.delta_period, 
                                              li_data.delta_period_unit, 
                                              pi_data.pi_count, 
                                              pi_data.delta_period, 
                                              pi_data.delta_period_unit, 
                                              source.publisher, 
                                              source.domain, 
                                              source.link, 
                                              source.country, 
                                              source.country_code, 
                                              source.language, 
                                              date_time, 
                                              date))
  mylist[[i]] <- data_temp
}

data_temp1 <- do.call("rbind",mylist) %>% data.frame()

# Clean duplicate UUID and links, sum engagement and add index
dataAIMaster <- data_temp1 %>%
  dplyr::distinct(link,.keep_all = TRUE) %>%
  dplyr::distinct(uuid,.keep_all = TRUE) %>%
  tibble::rowid_to_column(var = "master_index") %>% # add a column with index starting from 1
  dplyr::rowwise() %>%
  dplyr::mutate(engagement = sum(fb_data.total_engagement_count, 
                          tw_data.tw_count,
                          li_data.li_count,
                          pi_data.pi_count)) 
dataAIMaster$dateMONTH <- format(as.Date(dataAIMaster$date), "%Y-%m")

write.csv(data_temp1, 'ai_links_2024-01-02_2024-01-31.csv', row.names=FALSE)

# Scrape full text
# lots of slimming down the file to save memory
myscrape <- dataAIMaster %>%
  dplyr::select(master_index, link, date, dateMONTH)
# rm(dataAIMaster) # to save space
# gc() # to clean up memory

# separate out links by one month and write to a CSV to ingest into python scraper
# myscrape29 <- myscrape %>%
#  dplyr::filter(dateMONTH == '2021-09' | dateMONTH == '2021-10')
# min(myscrape29$date)
# max(myscrape29$date)

write.csv(myscrape, file="ai_links_slimmed_2024-01-02_2024-01-31.csv", row.names = FALSE)
# rm(myscrape29)

# SCRAPE IN THE ACCOMPANYING PYTHON FILE
# PAUSE HERE AND GO TO THE OTHER FILE

path_scraped <- c("scrape") # create variable for path
scraped <- list.files(path = path_scraped, # Identify all CSV files
                 pattern = "*.csv", full.names = TRUE) %>%
  lapply(read_csv) %>% # read all of the files, tibbles within a list
  dplyr::bind_rows() # took out bind_rows, might need to add back

scraped <- scraped %>%
  dplyr::distinct(master_index,.keep_all = TRUE) %>% # remove any duplicates 
  drop_na(text) # record the number then drop nas

# Do further cleaning 
### create a list of search words
ai_kw<-c('A.I.', 
         'Artificial Intelligence', 
         'Automated Decision Making', 
         'Automated System', 
         'Autonomous Driving System', 
         'Autonomous Vehicles', 
         'Autonomous Weapon', 
         'Chat Bot', 
         'Chatbot', 
         'ChatGPT', 
         'Computer Vision', 
         'Deep Learning', 
         'Deepfake', 
         'Driverless Car', 
         'Facial Recognition', 
         'General Artificial Intelligence', 
         'Generative AI', 
         'GPT', 
         'Image Generator', 
         'Intelligence Software', 
         'Intelligent Machine', 
         'Intelligent System', 
         'Language Model', 
         'Large Language Model', 
         'LLMs', 
         'Machine Intelligence', 
         'Machine Learning', 
         'Machine Translation', 
         'Natural Language API', 
         'Natural Language Processing', 
         'Neural Net', 
         'Neural Network', 
         'Predictive Policing', 
         'Reinforcement Learning', 
         'Self-Driving Car', 
         'Speech Recognition', 
         'Stable Diffusion', 
         'Synthetic Media', 
         'Virtual Reality', 
         'Weapons System')

# ai_kw <- paste0('"', ai_kw, '"')
ai_kw <- paste(ai_kw, sep = " ", collapse = " | ") # make them into a list with separator for grep
scraped$text <- tolower(scraped$text) # lower case

scraped_filter<- dplyr::filter(scraped, grepl(ai_kw, text, ignore.case=TRUE)) # run the filter 
write.csv(scraped_filter, './scraped_filter.csv')

