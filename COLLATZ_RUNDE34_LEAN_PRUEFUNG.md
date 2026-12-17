# Formale Prüfung · Runde 34

Lean 4.36.0, vollständiger erfolgreicher Projektbuild mit 8179 Jobs. Ältere Module melden Hinweise zu Mathlib-Importen. [Quellmodul](formal/lean/CollatzFormal/Signs.lean), [Audit](formal/lean/Audit34.lean), [vollständige Typen und Axiome](formal/lean/AXIOMS34.txt), [transitives Inventar](formal/lean/INVENTORY34.tsv).

| Gegenstand | geprüfter Umfang |
|---|---|
| L1 | difference, lattice, rounded, boundLow, boundHigh, attain, short77, grid77middle. Koprimheit ist eine explizite Eingabe. Die Wahl der gerundeten Endpaare steht im mathematischen Beweis. |
| L2 | lowerPath, minimal für Listen endlicher ganzzahliger Mengen einschließlich leerer Mengen |
| L3 und Dualität | gridCost für eine positive Stelle, separate für beliebige endliche rationale Summen, obstruction für zwei Vektoren in zwei Dimensionen |
| A | windowA aus den parametrisierten Boxen und Fehlergleichheiten, ohne eigene Beschränkung von c |
| B | windowB, projectB, witnessesB, twoBranches, noWeightB für Erreichbarkeit, Vollständigkeit der Fehlerliste und Unmöglichkeit einer Gewichtung |
| Zyklus | exactStep, envelope, cycleB. Für jedes Cycle mit Minimum 16367 an 0, Summe 126 bis 80 und Tiefen 4,1,2,2,1,2 ab 79 folgt False. Keine Annahme der Positivität von Modellfehlern als unbegründetes Axiom. |
| Transfer | shift, shiftBox, floorStable, transferFloor für Translation und Abrundung. Die Binomialabschätzung und die gesamte Familie sind mathematisch bewiesen. |

Die 52 Projektdateien enthalten 488 benannte Theoreme, davon 20 privat. 468 öffentliche eigene Namen sind in den Audits erfasst. Der zusätzliche externe Name ist Matveev.matveev_real. Unter allen 1682 importierten Projektdeklarationen einschließlich automatisch erzeugter Objekte fand der Scan keine unerlaubten Abhängigkeiten. Bei den 488 benannten Sätzen verwenden 436 die drei Standardaxiome propext, Classical.choice und Quot.sound, 37 nur propext und Quot.sound, neun nur propext, einer nur Classical.choice und fünf keine. Keine neuen Axiome oder offenen Beweisstellen.

## Reproduktion

Im Verzeichnis formal/lean mit der Projekt-Toolchain unter PowerShell, nach jedem Befehl Exitcode null prüfen.

~~~powershell
lake build
lake env lean Audit34.lean | Set-Content -Encoding utf8 AXIOMS34.txt
lake env lean Inventory32.lean | Set-Content -Encoding utf8 INVENTORY34.tsv
~~~

Im Projektstamm mit Python 3.13 (verwendete Version) ausführen.

~~~powershell
python -B -X utf8 audit_runde34.py
python -B -X utf8 pruefe_runde34.py
python -B -X utf8 familie_runde34.py
~~~

Für die erneute Entdeckung und Wortkonstruktion schreibt python -B wort_runde34.py die Dateien A.json und B.json neu. Der unabhängige Prüfer liest diese und die vollständige Vergleichsdatei. Nur mit --save erzeugt er letztere neu. Die Suche und die Prüfung aller 306 Wortstellen einschließlich der Vergleichsfilter sind nicht als Ganzes in Lean übersetzt. Ein universeller Zyklusausschluss ist kein Ergebnis des Builds.
