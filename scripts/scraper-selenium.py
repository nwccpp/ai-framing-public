from selenium import webdriver # used to control web browser and interact with the elements of the page
# install selenium manager, supposed to make sure chrome binary is installed
from selenium.webdriver.chrome.service import Service # initiate webdriver instances
# from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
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

options = Options()
options.add_argument("--headless")
driver = webdriver.Firefox(options=options)

## use Selenium to do something simple
driver.get("https://www.google.com")
print(driver.title)
driver.quit()

print('Done.')
