# Podaci o uspjehu učenika

Koristimo podatke o uspjehu 649 učenika iz portugalskog jezika u dvije portugalske škole. Datoteka ima 33 stupca. Vrijednosti su odvojene zarezom pa se u R-u učitavaju funkcijom `read.csv()`.

| Stupac | Značenje |
|---|---|
| G1 | Ocjena iz prvog razdoblja |
| G2 | Ocjena iz drugog razdoblja |
| G3 | Završna ocjena od 0 do 20 |

Za regresiju predviđamo G3. Za klasifikaciju iz G3 izvodimo prolaz (10 ili više) i pad (manje od 10).

## Izvor

Cortez, P. (2008). [Student Performance](https://doi.org/10.24432/C5TG7T). UCI Machine Learning Repository.

[Izvorni CSV](https://archive.ics.uci.edu/static/public/320/data.csv) spremili smo pod nazivom student-por.csv. Podaci su dostupni pod licencijom [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
