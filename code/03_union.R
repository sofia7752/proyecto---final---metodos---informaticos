## Preyecto final commit 9

library(tidyverse)

unique(poblacion$pais)
wiki$pais

unique(poblacion$pais)

ls()

# Antes de unir: cuántas filas tiene la tabla de la API
nrow(poblacion)

# Cada país tiene que aparecer una sola vez en wiki. Si sale alguna fila, la unión multiplicaría filas
wiki |> count(pais) |> filter(n > 1)

union <- poblacion |>
  left_join(wiki |> select(pais, pob_onu, cifra_oficial, fecha_oficial),
            by = "pais")

# Después de unir: tiene que dar lo mismo que antes
nrow(union)

# Países que quedaron sin par en Wikipedia
union |> filter(is.na(pob_onu)) |> distinct(pais)
