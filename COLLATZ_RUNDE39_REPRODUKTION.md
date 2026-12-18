# Reproduktion · Runde 39

Aus dem Repository-Stamm. Getestet mit Python 3.13 und der in formal/lean/lean-toolchain festgelegten Lean-Version 4.36.0. Assertions aktiv lassen. Die numerische Wiederholung schreibt die Dateien der Runde 39 neu. Ein separater Checkout des veröffentlichten Commits genügt.

~~~powershell
python -B verify37.py
python -B pilot39.py
python -B forward39.py
python -B verify39.py
python -B primes39.py
python -B prefix39.py
python -B collision39.py
python -B check39.py
~~~

pilot39 verwendet die Suchschritte von pilot37 mit neuem Budget und schreibt [anchors.json](research/round39/anchors.json). Ein einzelnes pending bei 58 ist dort erwartet. forward39 schließt es separat. verify39 startet die zweite Rechnung aus den Eingabegrenzen und prüft die Abschlusszahlen 122810, 1402, 4, 0. Das Programm benötigt die ersten beiden Ergebnisdateien, verwendet deren Übergänge aber nicht zur eigenen Eliminierung. primes39 prüft beide Arten von Konflikten. Die Zahl der benötigten Tests ist eindeutig, ein gewählter minimaler Konflikt muss nicht eindeutig sein.

check39 berechnet die Scores mit ganzen Zahlen und schreibt Tables39.lean. Für die optional erneute Suche nach einem Gewicht vor check39 kann man python -B search39.py mit SciPy ausführen (hier 1.17.1). Eine andere Solverversion kann ein anderes Gewicht vorschlagen. In diesem Fall müssen die Gewichte in Flow39 ebenfalls identisch sein. Maßgeblich sind die hinterlegten Gewichte, die unabhängige ganzzahlige Prüfung und die Lean-Auswertung.

~~~powershell
$env:ELAN_HOME="$HOME/.elan"
$env:Path="$HOME/.elan/bin;"+$env:Path
Set-Location formal/lean
lake build
Set-Location ../..
python -B audit39.py --live
python -B audit39.py
~~~

Der Live-Lauf führt den Inventarcode und die öffentlichen Axiomabfragen über lake env lean aus. Der letzte Schritt vergleicht die vorhandenen Protokolle mit dem Quellbestand und erzeugt die transitive Relation. Beim ersten Build ohne Cache werden die im Manifest gebundenen Abhängigkeiten benötigt. Die lokalen Dateien der Runde 38 sind optional. Sind sie vorhanden, vor dem Live-Audit zusätzlich im Lean-Verzeichnis lake build CollatzFormal.Pair38 CollatzFormal.Reserve38 CollatzFormal.Semantic38 ausführen. [local38.txt](research/round39/local38.txt) dokumentiert den separaten lokalen Vergleich, der ohne diese unversionierten Quellen nicht erneut erzeugt werden kann.

## Sollwerte

* 196 Eingaben, davon 87 aus den beiden vorher unterbrochenen Listen, kein offener Rest nach der zweiten Rechnung.
* 17 Kontrollwörter, kleinste Gruppengrößen 11/4/2 für Exponenten und 13/3/1 für einzelne Potenzschichten in der Reihenfolge zwei, drei, vier.
* 33 Scores zwischen 7 und 133, Historienausfälle 0/0/33/33. Kollisionszeuge 7279 bei Länge 306.
* 65 versionierte Bibliotheksmodule, 629 benannte Sätze, 20 privat, 312 Katalogdatensätze. Die genaue Lake-Jobanzahl kann je nach Buildziel und Toolchain abweichen.

Der lokale Durchlauf der früheren Prüfer verify38.py und matching38.py meldete zusätzlich 2035 Einzelprimzeugen, 17 geprüfte Minima und 13950 Matchingtests. verify37.py prüfte 33 Kandidaten und 3386 Tupel. Für die neuen Ergebnisse sind die unversionierten 38er Programme entbehrlich.
