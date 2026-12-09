library(readxl)
library(tidyverse)

WorldPopulation <- read_excel("data-raw/World_Population.xlsx",
                              sheet = "ESTIMATES",
                              skip = 16) %>%
  filter(str_detect(Type, "^Country")) %>%
  select(Country = `Region, subregion, country or area *`, `1950`:`2020`) %>%
  pivot_longer(`1950`:`2020`, names_to = "Year", values_to = "Population") %>%
  filter(str_detect(Year, "^[0-9]{4}$")) %>%
  mutate(
    Year = as.numeric(Year),
    Population = as.numeric(Population)
  )

usethis::use_data(WorldPopulation, overwrite = TRUE)
