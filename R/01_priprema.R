# 1 red 1 ucenik, g3 zavrsna ocjena 0-20
ucenici <- read.csv("podaci/student-por.csv", stringsAsFactors = TRUE)
stopifnot(nrow(ucenici) == 649, ncol(ucenici) == 33, !anyNA(ucenici),
          all(ucenici$G3 %in% 0:20))
ucenici$ishod <- factor(ifelse(ucenici$G3 < 10, "pad", "prolaz"),
                        levels = c("prolaz", "pad"))

# iz skupa predikatora micemo oba oblika odgovora
s_ocjenama <- setdiff(names(ucenici), c("G3", "ishod"))
bez_ocjena <- setdiff(s_ocjenama, c("G1", "G2"))
varijante <- list(s_ocjenama = s_ocjenama, bez_ocjena = bez_ocjena)

# podjela podataka
set.seed(2026)
po_ishodu <- split(seq_len(nrow(ucenici)), ucenici$ishod)
test_id <- unlist(lapply(po_ishodu, function(i) sample(i, round(length(i) * 0.2))))
trening <- ucenici[-test_id, ]
test <- ucenici[test_id, ]

# 5 dijelova za unakrsnu  provjeru na podacima za ucenje
dio <- integer(nrow(trening))
for (klasa in levels(trening$ishod)) {
  i <- which(trening$ishod == klasa)
  dio[i] <- sample(rep(1:5, length.out = length(i)))
}
stopifnot(nrow(test) == 130, all(table(dio, trening$ishod) > 0),
          !any(rownames(test) %in% rownames(trening)))
cat("Učenje:", nrow(trening), " | Završni test:", nrow(test), "\n")
print(table(ucenici$ishod))
podjela <- data.frame(redak = seq_len(nrow(ucenici)), skup = "test", dio = NA_integer_)
podjela$skup[-test_id] <- "ucenje"
podjela$dio[-test_id] <- dio
write.csv(podjela, "rezultati/podjela.csv", row.names = FALSE)
