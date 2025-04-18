library(dplyr)
library(tidyr)
# setwd('~/Documents/RESEARCH/CCPP/ai-framing/scripts')
# load('.RData')

#### load links (slimmed for scraping)

path_links = '../newswhip_data/01_fetched/slimmed/'
links = list.files(path = path_links,
                   pattern = '*.csv', full.names = TRUE) %>%
  lapply(read.csv) %>%
  bind_rows()

#### load links (full engagement data)

path_full_links = '../newswhip_data/01_fetched/full/'
full_links = list.files(path = path_full_links,
                        pattern = '*.csv', full.names = TRUE) %>%
  lapply(read.csv) %>%
  bind_rows() %>%
  select(master_index, uuid, link, publication_timestamp, date_time, date, dateMONTH, source.publisher, source.domain, source.link,
         source.country, fb_data.total_engagement_count, tw_data.tw_count, li_data.li_count, pi_data.pi_count, engagement)

#### count links

nrow(links)

#### filter by keywords

path_scraped = c('../newswhip_data/scraped/')
AI = list.files(path = path_scraped,
                pattern = "*.csv", full.names = TRUE) %>%
  lapply(read.csv) %>%                             
  bind_rows()  

AI_dropna = AI %>%
  distinct(url, .keep_all = TRUE) %>% 
  filter(text != 'N/A', !is.na(text), text != '')

AI_dropna$text = tolower(AI_dropna$text) # lower case

ai_kw = c('A\\.I\\.', # escape the periods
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

ai_kw_pattern = paste(ai_kw, collapse = '|') # make them into a list with separator for grep

AI_filter = AI_dropna %>% 
  filter(grepl(ai_kw_pattern, substr(text, 1, pmin(1000, nchar(text))), ignore.case = TRUE)) # run the filter on the first 500 words of each article / first couple of paragraphs

#### join filtered scraped data back with full link data 

AI_filter = AI_filter %>% 
  rename(link = url) %>% 
  left_join(full_links, by = 'link')

#### join with media bias fact check data

mbfc = read.csv('data/mbfc_05.30_edit_ecn.csv')

mbfc = mbfc %>% 
  rename(source.domain = Website)

AI_filter = AI_filter %>% 
  left_join(mbfc, by = 'source.domain')

#### write to folder

write.csv(AI_filter, '../newswhip_data/filtered/ai_links_filtered.csv')
