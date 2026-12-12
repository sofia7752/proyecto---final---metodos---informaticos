## Proyecto final metodos informaticos sofia rodriguez caballero

library(httr2)

respuesta <- request("https://api.worldbank.org/v2/country/PRY;ARG;BRA;BOL;URY/indicator/SP.POP.TOTL") |>
  req_url_query(format = "json", per_page = 500) |>
  req_perform() |>
  resp_body_json()

  
