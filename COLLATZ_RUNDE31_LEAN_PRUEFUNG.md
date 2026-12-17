# Runde 31 · Prüfbericht

**LEAN-VERIFIZIERT.** Lean 4.36.0 im Projekt formal/lean. Der vollständige Lauf von lake build endete erfolgreich mit 8173 Jobs. Danach lief lake env lean Audit31.lean erfolgreich. [Modul](formal/lean/CollatzFormal/Potentials.lean) · [Audit](formal/lean/Audit31.lean) · [Typen und transitive Axiome](formal/lean/AXIOMS31.txt). Alle 20 Theoreme in Collatz.R31 verwenden höchstens propext, Classical.choice und Quot.sound. Keine neuen Axiome, Platzhalter oder externen Rechenorakel. Der Build meldet Warnungen zum Modulsystem bei Mathlib-Importen und bestehende Linterhinweise. Beim Entwickeln wurden ein Indexnormalisierungsfehler und eine wirkungslose dsimp-Anweisung korrigiert.

| Sätze | Formale Reichweite |
|---|---|
| two, chords, potential | Über ganzen Zahlen, beliebige natürliche Indizes. Periodische gerade erste Differenzen mit Nullsumme haben genau ein normiertes gerades periodisches Potential mit allen Sehnen. |
| project, runChords | Projektion bei geschlossener Bahn und gegebener Partition mittels R30.coupled. R30.cycleRun am echten Cycle w bei expliziten Gleichheits- und Endhypothesen. |
| edge, invertible, solved, faithful, dimension | ZMod k mit positivem k. Transport entspricht gleicher Defektkoordinate. Positives G macht den Defekt bijektiv. Die gelösten Komponentenwerte sind bei surjektivem p treu. Der Kern der Auswertung bei null im Raum der Komponentenparameter hat Dimension card C minus eins, wenn die Tiefe über p faktorisiert. |
| dominance | Strikte Präfixdominanz der Tiefensummen zweier Schnitte eines Cycle w impliziert strikte Zustandsordnung. |
| envelope, capacity | Untere und obere rationale Präfixhülle am Zyklus aus R29.path und prefixCap. Positivität der Differenzklammer und natürliche Abrundung bei rationaler Obergrenze und vorgegebener Faktorisierung. |
| grid, normalized, returnGap | Relative Darstellung eines größeren ungeraden Werts, normierter Schritt am Zyklus, Rückkehr über jede Tiefe mit größerem Vorgänger und N über 1. |
| residue, parityCut | Kreuzmultiplikation zweier affiner Gleichungen mit gleichem Zusatz. Notwendige Kongruenz im Dreieck mit Koeffizienten 4,4,8. |
| fiveCut, seventeenCut | Rein ganzzahlige Widersprüche aus den in P5 angegebenen lokalen Voraussetzungen. |

**Abgrenzung.** Die Identifikation von p mit der Zusammenhangsrelation, die Kantenauswahl, Übertragung der Parameterdimension auf die Sehnen, Anwendung von segmentWidth und die Auswahl konkreter Läufe sind mathematisch begründet. Der Satz dimension allein setzt keine Graphkonstruktion um. Die HH-Maximinrechnung, logarithmische Rotation, reelle Version von Lemma B, vollständige Wortzertifikate, asymptotische Familienargumente und die räumliche Formel sind keine vollständigen Lean-Beweise. Die externen Axiomprüfungen stammen aus dem [Vorbericht](COLLATZ_EXTERNE_LEAN_FORSCHUNG.md). Die neuen Sätze importieren diese Projekte nicht.

## Reproduktion

Im Repository mit Python 3.10 oder neuer, Standardbibliothek für die Zertifikate.

```text
python -B pruefe_runde30.py
python -B pruefe_runde31.py
python -B suche_runde31.py
python -B zertifikate_runde31.py
cd formal/lean
lake build
lake env lean Audit31.lean
```

Die optionale Entdeckung per python -B entdecke_runde31.py erfordert SciPy mit milp und NumPy. Solverwahl und Zeitlimit können die gefundenen Vektoren ändern. Die fest gespeicherten Zeugen, Gitterprüfungen und Ausschlüsse benötigen den Solver nicht. Das Audit gibt den vollständigen Typ vor jeder Axiomenliste aus.
