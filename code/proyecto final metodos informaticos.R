## Proyecto final metodos informaticos sofia rodriguez caballero

install.packages("httr2")
library(httr2)

respuesta <- request("https://api.worldbank.org/v2/country/PRY/indicator/SP.POP.TOTL") |>
  req_url_query(format = "json") |>
  req_perform() |>
  resp_body_json()
