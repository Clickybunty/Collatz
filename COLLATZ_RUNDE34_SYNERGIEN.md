# Irredundanz bei festen Variablen

Aus dem 200er-Katalog wurden STEP, JOIN, EQUAL, VAL, PAST, HEIGHT, MIN, GRID, LOW, HIGH, DUAL und POS77 für dasselbe Wort, dieselbe Rotation und denselben Anker kombiniert. PRIME und PR134 dienen als gerichtete Vergleichsrechnung. Die Boxen und vier Fehlerdefinitionen bleiben im Folgenden fest. Die [Zeugen](research/round34/certificates.json) enthalten die zugehörigen Zustände für jede Weglassung.

## Fall A

Die vier Gruppen sind die Gleichheiten der Fehler an Positionen 0/2 bzw. 1/3 und die Nichtnegativität jeweils beider Fehler einer Tiefe. Jede Zeile erfüllt alle drei übrigen Gruppen.

| entfallen | Fehlerfolge |
|---|---|
| Gleichheit 0/2 |0,48,96,48|
| Gleichheit 1/3 |0,48,0,0|
| Vorzeichen 0/2 |−144,0,−144,0|
| Vorzeichen 1/3 |48,−288,48,−288|

Der [gewichtete Ausschluss](COLLATZ_RUNDE34_GEWICHTETE_POSITIVITAET.md) beweist die gemeinsame Unmöglichkeit. Das ergibt Inklusionsminimalität für diese vier Gruppen.

## Fall B

Die einzigen vollständig nichtnegativen Fehlerfolgen sind (36,0,24,24) und (0,0,24,24). Beide verletzen jede der zwei Bindungen. Für jede einzelne Bindung erhält man deshalb eine minimale Dreiergruppe mit den Vorzeichen der äußeren und der inneren Stellen. Ohne Bindung gilt die erste Folge. Ohne äußeres Vorzeichen funktioniert (−12,72,72,−12), ohne inneres (48,−72,−72,48). Beide erfüllen sogar beide Bindungen. Der [Budgetbeweis](COLLATZ_RUNDE34_L3_GITTERWEITEN.md) erklärt die innere Variante.

Auf dem bereits gekoppelten S sind in beiden Fällen die **zwei** Koordinatenvorzeichen die kleinste unvereinbare Gruppe. In der gröberen Zerlegung mit einer gesamten Nichtnegativitätsforderung und einer Bindung genügen in B ebenfalls zwei Gruppen. Das ist keine minimale Kardinalität über frei umformulierbare Prämissen. Beim [alten Schnitt](COLLATZ_RUNDE34_L1_DIFFERENZGRENZEN.md) reduziert eine feste Mittelbox sechs Endbedingungen auf vier. Diese Zahlen sind nur relativ zu ihrem jeweiligen Hintergrund vergleichbar.
