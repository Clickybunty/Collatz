# K1 · Getrennte Zeugen

**LEAN-VERIFIZIERT** durch [glue](formal/lean/CollatzFormal/Inner.lean). Für eine beliebige Indexmenge J, lokale Typen $X_j$, einen Typ E mit Null und Relationen $R_j:X_j\times E\to\mathrm{Prop}$ gilt
$$ (\forall j\ \exists x_j,\ R_j(x_j,0))\Longrightarrow
 \exists f\in\prod_j X_j\ \forall j,\ R_j(f(j),0).$$
Man wählt jeden Zeugen bei demselben Nullvektor. Der Lean-Satz verwendet Classical.choice. Für endlich vorgelegte Listen genügt endliche Auswahl. Die leere Familie hat die leere Belegung. Jede fest vereinbarte Fehlerbelegung kann an die Stelle von null treten. Allgemein entscheidet der Schnitt der Fehlerprojektionen genau dann, wenn keine weiteren Beziehungen zwischen den lokalen Variablen bestehen.

Gleiche Anker und Wortparameter sind vor der Auswahl festzuhalten. Quantorenvertauschung von „für jeden Weg ein N“ zu „ein N für alle Wege“ ist unzulässig. Gemeinsames y, ein gemeinsames Breitenbudget, Injektivität über beide Wege oder eine Sehne zwischen zwei lokalen Zuständen sind zusätzliche Bedingungen. Bei $R_1:y=1$, $R_2:y=3$ funktioniert die Auswahl in getrennten Kopien, die Identifikation scheitert. Allgemein muss man sämtliche gemeinsamen Daten in den Projektionsraum aufnehmen. Die Existenz einer gemeinsamen Variablen ist keine Garantie für einen Konflikt.

## Zählung

Für das innere Paar mit Tiefe eins an Stelle 40 gibt es zwei Fehlerpositionen, in M2s zwei Parameter und in M2e einen. Vor Domänenbeschränkungen bestimmen zwei unabhängige Zeilen aus x und den Fehlern die beiden folgenden Zustände. Die affinen Dimensionen über Q sind daher drei und zwei. Die ganzzahligen Lösungsgitter haben denselben Rang, da die Koeffizienten ganzzahlig sind, ein ganzzahliger Punkt existiert (etwa x=y=z=1 und Fehler −2) und rationale Kernvektoren durch Nennerbeseitigung zu Gittervektoren werden. Positivität, Ordnung und Gittergrenzen sind hier noch ausgeschaltet.

Im B-Profil bei 4991 gibt es dann 1·5·4=20 Zustandsbelegungen in M2s, die Fehler sind durch jede Belegung bestimmt. Beide Fehler variieren. M2e ist leer. Ein endlicher Bereich hat keine unbeschränkte freie Richtung, auch wenn mehrere Belegungen vorkommen. Beim früheren 200er-Endtest zählten 45 Positionen als ein Symbol. Für festes N bestimmt die Endzeile mit positivem Gewicht es sogar eindeutig über Q. Eine freie Spalte ist keine nachgewiesene Variationsmöglichkeit.

K3 prüft andere Prämissen. Dort haben Einzelzeilen ganzzahlige Fehlerzeugen, aber keine gemeinsamen Nullzeugen. K4 ist eine Folgerung für eine geschlossene Restbahn. Keiner dieser Fälle widerlegt K1.
