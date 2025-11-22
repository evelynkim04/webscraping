# Setup and loading required libraries
pacman::p_load(robotstxt, rvest, dplyr, plotly)

# Checking whether scraping is permitted on Yahoo Finance
paths_allowed(paths = "https://finance.yahoo.com/markets/world-indices/")

# Parsing the URL of the website
library(rvest)
library(xml2)
url <- "https://finance.yahoo.com/markets/world-indices/"
parsed <- read_html(url)
parsed.sub <- html_element(parsed, xpath = '//*[@id="nimbus-app"]/main/section/section/section')

table.df <- html_table(parsed.sub)
head(table.df)

yahoo_data <- table.df %>% select("Name", "Price", "Change")

head(yahoo_data)