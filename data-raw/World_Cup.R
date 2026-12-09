library(rvest)
library(tidyverse)

url <- "https://en.wikipedia.org/wiki/FIFA_World_Cup_records_and_statistics"
page <- read_html(url)

all_tables <- page %>%
  html_elements("table.wikitable") %>%
  html_table(fill = TRUE)

tournaments_raw <- all_tables[[1]]
goals_raw <- all_tables[[12]]
attendance_raw <- all_tables[[17]]

tournaments_clean <- tournaments_raw %>%
  select(Year = 1, Hosts = 2) %>%
  mutate(
    Year = as.numeric(str_extract(as.character(Year), "\\d{4}")),
    Hosts = str_remove_all(Hosts, "\\[.*?\\]"),
    Hosts = str_squish(Hosts)
  ) %>%
  filter(!is.na(Year), Year <= 2026)

goals_clean <- goals_raw %>%
  select(Year = 1, Goals = 3) %>%
  mutate(
    Year = as.numeric(str_extract(as.character(Year), "\\d{4}")),
    Goals = str_remove_all(as.character(Goals), "\\[.*?\\]"),
    Goals = as.numeric(str_remove_all(Goals, "[^0-9]"))
  ) %>%
  filter(!is.na(Year), !is.na(Goals), Year <= 2026) %>%
  slice(-c(12, 25))

attendance_clean <- attendance_raw %>%
  select(Year = 1, Matches = 2, Totalattendance = 3) %>%
  mutate(
    Year = as.numeric(str_extract(as.character(Year), "\\d{4}")),
    Matches = as.numeric(str_remove_all(as.character(Matches), "[^0-9]")),
    Totalattendance = str_remove_all(as.character(Totalattendance), "\\[.*?\\]"),
    Totalattendance = as.numeric(str_remove_all(Totalattendance, "[^0-9]"))
  ) %>%
  filter(!is.na(Year), !is.na(Matches), Year <= 2026)

World_Cup <- tournaments_clean %>%
  inner_join(goals_clean, by = "Year") %>%
  inner_join(attendance_clean, by = "Year") %>%
  mutate(
    Averageattendance = Totalattendance / Matches,
    WorldCup = str_remove_all(paste(Year, Hosts, sep = ""), "\\s+")
  ) %>%
  select(WorldCup, Matches, Goals, Totalattendance, Averageattendance)

usethis::use_data(World_Cup, overwrite = TRUE)
