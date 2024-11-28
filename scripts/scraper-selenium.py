from selenium import webdriver # used to control web browser and interact with the elements of the page
# install selenium manager, supposed to make sure chrome binary is installed
from selenium.webdriver.chrome.service import Service # initiate webdriver instances
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.common.by import By
# from selenium.webdriver.firefox.options import Options
import csv
import logging
from newspaper import Article
from bs4 import BeautifulSoup
from time import sleep, time
from random import randint
import os
import sys
import subprocess
import pandas as pd
import time
from dotenv import load_dotenv
import os

# get the process id of python
pid = os.getpid()
# see how much memory is being used (in kilobytes)
result = subprocess.run(['ps', '-p', str(pid), '-o', 'pid,comm,rss'])
print('subprocess 1: ', result.stdout)

#### optionally include to print some debugging information ####
import logging
logging.basicConfig(level=logging.DEBUG)
################################################################

## include these chrome options
chrome_options = Options()
chrome_options.add_argument("--headless")
chrome_options.add_argument("--no-first-run")
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")
chrome_options.add_argument("--disable-metrics")
chrome_options.add_argument("--disable-translate")
chrome_options.add_argument("--bwsi")

driver = webdriver.Chrome(options = chrome_options)

################################################################

## use Selenium to do something simple
driver.get("https://www.google.com")
print(driver.title)
driver.quit()

print('Done.')

# load_dotenv() # load environmental variables
# version = os.getenv('VERSION', 'production')

# input_file = sys.argv[1]

# # paths to csvs of links
# if version == 'local':
#     data_base = '/Users/mandicai/Documents/RESEARCH/CCPP/ai-framing/newswhip_data/'
# elif version == 'production':
#     data_base = '/projects/p32531/ai-framing/newswhip_data/'

# output_base = data_base + 'scraped'

# logging.basicConfig(
#     filename = os.path.join(output_base, f'{input_file.replace(".csv", "")}_script.log'),
#     level = logging.DEBUG, # logging.INFO # logging.DEBUG
#     format = '%(asctime)s - %(levelname)s - %(message)s'
# )

# start_time = time.time()
# logging.info(f'Starting script for input file: {input_file}')
# print(f'Starting script for input file: {input_file}')
# logging.info(f'Loading CSV file: {input_file}')
# print(f'Loading CSV file: {input_file}')

# dfmain = pd.read_csv(os.path.join(data_base, input_file))
# logging.info(f'CSV file {input_file} loaded successfully.')
# print(f'CSV file {input_file} loaded successfully.')

# dfmain.info()

# list_of_urls = dfmain['link'].tolist()
# outofnum = len(list_of_urls)
# mycounter = 0

# output_file = os.path.join(output_base, f'{input_file.replace(".csv", "")}_scraped.csv')

# # # changing the user agent can prevent us from getting blocked
# # user_agent = 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.50 Safari/537.36'
# # options = webdriver.ChromeOptions() # customize behavior of web browser
# # # specify headless mode
# # options.add_argument('headless') # run script in the background
# # # specify the desired user agent
# # options.add_argument(f'user-agent={user_agent}')

# options = Options()
# # options.add_argument('--headless')

# # install driver
# # need to create a new driver with each link open, and then kill it?
# # driver = webdriver.Firefox(options = options)
# # driver = webdriver.Chrome(service = Service(ChromeDriverManager(driver_version = '98.0.4758.102').install()), options = options) # see which one works for you
# # driver = webdriver.Chrome(options = options) # This worked for me

# with open(output_file, 'w', newline='', encoding='utf-8') as csvfile:
#     fieldnames = ['url', 'text', 'title']
#     writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
#     writer.writeheader()

#     # see how much memory is being used (in kilobytes)
#     result = subprocess.run(['ps', '-p', str(pid), '-o', 'pid,comm,rss'])
#     print('subprocess 2: ', result.stdout)

#     for link in list_of_urls:
#         mycounter += 1
#         logging.info(f'Processing URL {mycounter} out of {outofnum}: {link}')
#         print(f'Processing URL {mycounter} out of {outofnum}: {link}')
#         try:
#             a = Article(url="%s" % (link), language='en')
#             a.download()
#             a.parse()

#             text = a.text
#             title = a.title

#             logging.info(f'Successfully processed using Newspaper for URL: {link}')
#             print(f'Successfully processed using Newspaper for URL: {link}')

#         except Exception as e1:
#             logging.error(f'Error during Newspaper processing for URL {link}: {e1}')
#             print(f'Error during Newspaper processing for URL {link}: {e1}')
#             text = 'N/A'
#             title = 'N/A'

#         if not text or text == 'N/A':
#             try:
#                 logging.info(f'Text was missing, attempting Selenium for URL {link}')
#                 print(f'Text was missing, attempting Selenium for URL {link}')
                
#                 driver = webdriver.Firefox(options = options)
#                 driver.get(link)
#                 sleep(randint(3, 7))
#                 response = driver.page_source
#                 soup = BeautifulSoup(response, "html.parser")
#                 driver.close()

#                 posts = soup.select_one("#main_news")
#                 if posts is None:
#                     posts = soup.select_one("div.article__body")
#                 if posts is None:
#                     posts = soup.select_one('div[data-gtm-el="content-body"]')
#                 if posts is None:
#                     posts = soup.select_one("body")

#                 text = posts.get_text() if posts else "N/A"
#                 logging.info(f'Successfully processed using Selenium for URL: {link}')
#                 print(f'Successfully processed using Selenium for URL: {link}')

#             except Exception as e2:
#                 logging.error(f'Second attempt using Selenium failed for URL {link}: {e2}')
#                 print(f'Second attempt using Selenium failed for URL {link}: {e2}')
#                 text = 'N/A'
#                 title = 'N/A'

#         row = {
#             'url': link,
#             'text': text,
#             'title': title
#         }

#         writer.writerow(row)
#         csvfile.flush()

#         logging.info(f'Finished processing URL {mycounter} out of {outofnum}: {link}')
#         print(f'Finished processing URL {mycounter} out of {outofnum}: {link}')

# logging.info(f'Script finished for input file: {input_file}')
# print(f'Script finished for input file: {input_file}')

# end_time = time.time()
# total_time = end_time - start_time
# logging.info(f'Total time taken: {total_time} seconds')
# print(f'Total time taken: {total_time} seconds')
