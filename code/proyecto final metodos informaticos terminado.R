## Proyecto final metodos informaticos sofia rodriguez caballero

library(httr2)

respuesta <- request("https://api.worldbank.org/v2/country/PRY;ARG;BRA;BOL;URY/indicator/SP.POP.TOTL") |>
  req_url_query(format = "json", per_page = 500) |>
  req_perform() |>
  resp_body_json()

 ## continuar el commit 6
library(tidyverse)

poblacion <- map_df(respuesta[[2]], function(x) {
  tibble(
    pais = x$country$value,
    codigo = x$countryiso3code,
    anio = as.integer(x$date),
    poblacion = x$value %||% NA
  )
})
