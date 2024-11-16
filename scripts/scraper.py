import nltk
import newspaper
import pandas as pd
import csv
from newspaper import Article
from pprint import pprint
from random import randint
import os
import time
from time import sleep
import sys  
import logging
from datetime import datetime

input_file = sys.argv[1]
output_base = '/projects/p32531/ai-framing/newswhip_data/2021-2023_by_month_output'

logging.basicConfig(
    filename = os.path.join(output_base, f'{input_file.replace(".csv", "")}_script.log'), 
    level = logging.INFO, 
    format = '%(asctime)s - %(levelname)s - %(message)s'
)

start_time = time.time()
logging.info(f'Starting script for input file: {input_file}')

# Load the CSV file
logging.info(f'Loading CSV file: {input_file}')
dfmain = pd.read_csv(os.path.join('/projects/p32531/ai-framing/newswhip_data/2021-2023_by_month', input_file))
logging.info(f'CSV file {input_file} loaded successfully.')
dfmain.info()

list_of_urls = dfmain['link'].tolist()
outofnum = len(list_of_urls)
mycounter = 0

output_file = os.path.join(output_base, f'{input_file.replace(".csv", "")}_OUTPUT.csv')

with open(output_file, 'w', newline='', encoding='utf-8') as csvfile:
    fieldnames = ['url', 'author', 'text', 'title']
    writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
    writer.writeheader()

    for link in list_of_urls:
        mycounter += 1
        logging.info(f'Processing URL {mycounter} out of {outofnum}: {link}')
        try:
            a = Article(url="%s" % (link), language='en')  # Change language if needed
            a.download()
            a.parse()

            author = a.authors
            text = a.text
            title = a.title

            row = {'url': link,
                   'author': author,
                   'text': text,
                   'title': title}

        except Exception as e:
            logging.error(f'Error processing URL {link}: {e}')
            row = {'url': link,
                   'author': 'N/A',
                   'text': 'N/A',
                   'title': 'N/A'}

        writer.writerow(row)
        csvfile.flush()  
        
# Merge with the original data and save
logging.info('Merging scraped data')
df_v1 = pd.read_csv(output_file) # Load the scraped data back
dfmaster = dfmain.merge(df_v1, left_on='link', right_on='url')
dfmaster.to_csv(output_file, index=False)
logging.info(f'Merged data saved to {output_file}')

end_time = time.time()
total_time = end_time - start_time
logging.info(f'Script completed total time: {total_time:.2f} seconds.')
