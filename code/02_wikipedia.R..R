# Proyecto final metodos informaticos

#Este codigo abre la página, busca todas las tablas que tiene y las guarda en una lista llamada tablas.
#La última línea cuenta cuántas encontró.

library(rvest)
library(tidyverse)

url <- "https://en.wikipedia.org/wiki/List_of_South_American_countries_by_population"

pagina <- read_html(url)
tablas <- html_table(pagina)

length(tablas)
sapply(tablas, nrow)
poblacion_wiki <- tablas[[1]]
glimpse(poblacion_wiki)

## codigo para commit 8
names(poblacion_wiki)[1] <- "puesto"
wiki <- poblacion_wiki |>
  rename(pais = `Country / dependency`,
         pob_onu = `SouthAmericapopulation[1]`,
         cifra_oficial = Officialfigure,
         fecha_oficial = Officialdate) |>
  mutate(pob_onu = parse_number(pob_onu),
         cifra_oficial = parse_number(cifra_oficial))

glimpse(wiki)

wiki <- wiki |>
  mutate(fecha_oficial = str_remove(fecha_oficial, "\\[\\d+\\]"),
         fecha_oficial = dmy(fecha_oficial, locale = "English"))

glimpse(wiki)
wiki$fecha_oficial


