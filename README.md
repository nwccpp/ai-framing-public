# ai-framing

### Quickstart

- To run scraping of Newswhip links on Quest: `sbatch scheduler.sh`
- To run the jobs on the Quest's new RedHat pilot cluster, add this to `scheduler.sh`:
`#SBATCH --constraint=rhel8`
- Where the scraped data lives: `[path-to-repo]/newswhip_data/scraped/`, e.g. `/projects/p[number of your Quest allocation]/ai-framing/newswhip_data/scraped/`

- To run filtering and data joining of scraped Newswhip links on Quest: `sbatch filter.sh`
- Where the filtered and joined data lives: `[path-to-repo]/newswhip_data/filtered/`

### Troubleshooting `scraper-selenium.py`

Selenium errors:
- `Text file busy: '/home/mlc7336/.wdm/drivers/chromedriver/linux64/98.0.4758.102/chromedriver'` - previous session did not close cleanly?
- `Message: invalid session id` - need to remove `driver.close()`, it is closing the tab which doesn't allow more links to open
- `Message: unknown error: cannot find Chrome binary` – to solve this, we switched to opening up the links with Firefox using Selenium

Traceback (most recent call last):
  File "/projects/p32531/ai-framing/scripts/scraper-selenium.py", line 65, in <module>
    driver = webdriver.Chrome(service = Service(ChromeDriverManager(driver_version = '98.0.4758.102').install()), options = options) # see which one works for you
  File "/home/mlc7336/.conda/envs/my-virtenv-py38/lib/python3.8/site-packages/selenium/webdriver/chrome/webdriver.py", line 45, in __init__
    super().__init__(
  File "/home/mlc7336/.conda/envs/my-virtenv-py38/lib/python3.8/site-packages/selenium/webdriver/chromium/webdriver.py", line 66, in __init__
    super().__init__(command_executor=executor, options=options)
  File "/home/mlc7336/.conda/envs/my-virtenv-py38/lib/python3.8/site-packages/selenium/webdriver/remote/webdriver.py", line 238, in __init__
    self.start_session(capabilities)
  File "/home/mlc7336/.conda/envs/my-virtenv-py38/lib/python3.8/site-packages/selenium/webdriver/remote/webdriver.py", line 325, in start_session
    response = self.execute(Command.NEW_SESSION, caps)["value"]
  File "/home/mlc7336/.conda/envs/my-virtenv-py38/lib/python3.8/site-packages/selenium/webdriver/remote/webdriver.py", line 380, in execute
    self.error_handler.check_response(response)
  File "/home/mlc7336/.conda/envs/my-virtenv-py38/lib/python3.8/site-packages/selenium/webdriver/remote/errorhandler.py", line 229, in check_response
    raise exception_class(message, screen, stacktrace)
selenium.common.exceptions.WebDriverException: Message: unknown error: cannot find Chrome binary
