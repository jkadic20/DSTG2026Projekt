# Oba stabla koriste iste ulazne podatke, ali imaju različite ciljeve.
# Ograničavamo dubinu radi čitljivosti. Vanjsku provjeru radimo u 03_usporedba.R.
postavke <- rpart.control(maxdepth = 4, minbucket = 10, cp = 0.01, xval = 0)

izgradi_stabla <- function(podaci, prediktori) {
  stopifnot(!any(c("ishod", "G3") %in% prediktori))

  klasifikacija <- rpart(ishod ~ ., data = podaci[c("ishod", prediktori)],
                         method = "class", parms = list(split = "gini"),
                         control = postavke)
  regresija <- rpart(G3 ~ ., data = podaci[c("G3", prediktori)],
                     method = "anova", control = postavke)
  list(klasifikacija = klasifikacija, regresija = regresija)
}

# Ova stabla prikazujemo na grafovima. Za provjeru ih iznova učimo u svakom krugu.
stabla <- lapply(varijante, function(p) izgradi_stabla(trening, p))
