# Lean 4 · Prüfung Runde 33

**LEAN-VERIFIZIERT im jeweiligen Typumfang.** Der vollständige Build der vorhandenen Projektkonfiguration mit Lean 4.36.0 meldete 8177 erfolgreiche Jobs. Es gab Hinweise zur Modulschnittstelle älterer Mathlib-Importe. Die neuen Beweise enthalten weder sorry noch admit noch neue Axiome. [Quellmodul](formal/lean/CollatzFormal/Inner.lean) · [Prüfdatei](formal/lean/Audit33.lean) · [vollständige Typen mit allen Quantoren und transitiven Axiomen](formal/lean/AXIOMS33.txt) · [Umgebungsinventar](formal/lean/INVENTORY33.tsv).

## Semantische Prüfung

| Sätze im Namensraum Collatz.R33 | Reichweite |
|---|---|
| glue | Beliebige abhängige lokale Typen, identischer Nullfehler, getrennte Koordinaten. Auswahlaxiom. |
| same, elimCut, residue | Defektgleichheit aus einer transportierten Sehne, exakte Elimination und Teilbarkeit der Differenz für beliebige ganzzahlige Daten. Keine versteckte Division. |
| inner40, minConflict, translateConflict | Ganzzahlige Intervall- und CRT-Hypothesen, gemeinsame Schritte, reduzierte Gleichung und homogene Translation. Die Binomialgrenze der ganzen Progression ist mathematisch. |
| inner134, witnesses | Ausgeschriebene Endmengen bzw. arithmetische Zeugen bei 40. Ableitung der Siebenerklassen und Mitgliedschaft per Python und Rechnung. |
| nextSum, forward, cycle40 | Unmittelbarer Anschluss an Collatz.Cycle. Für Start und globale Untergrenze 4991 wird die doppelte Hülle induktiv bewiesen. S40=62 und die Tiefen 38 bis 42 genügen zum Widerspruch. Das Typstatement braucht weder die Wortlänge 200 noch einen Endrest. Die Feststellung dieser sechs Wortdaten erfolgt über die endliche Wortkontrolle. |
| dual, twoRows | Abstrakter endlicher Zeilenkombinationssatz und konkreter Widerspruch für die zwei ausgeschriebenen Zeilen. Die Herleitung der Koeffizienten aus den beiden Abschnitten ist separat nachgerechnet. |
| block, four, high | Exakte drei Schritte mit variablem Endfehler, vier L mit demselben Fehler, ein exaktes H. |
| accumulated, closed | Induktion über Walk mit beliebigen neutralen Restübergängen und exakten H. Die Übersetzung der Vierergruppen verwendet four, die Liste der Tiefen ist nicht Teil des Typs. |
| repeatAffine, geometric, kill, identityNotSum | Ganze affine Iteration und Restfolgen einschließlich n=0. Das Gegenbeispiel hat a=1 und n=2. |
| lift25 | Nur die Teilkongruenz für einen L-Schritt bei durch 5 teilbarem Fehler. Die vollständige 25er-Gruppenformel ist mathematisch bewiesen, nicht durch diesen Satz formalisiert. |
| ascentCut, ascentImpossible, splitErrors | Bézout-Annahme, beide Randteilbarkeiten und die zwei verschobenen Weggleichungen sind explizit. Der Satz über alle Parameter der Wortfamilie und deren Höhen liegt als mathematischer Beweis vor. |
| positiveJoin, positiveWitness, positiveGrid | Genau zwei mögliche Tripel im angegebenen gemeinsamen Gitter, Zahlenidentitäten der Zeugen und Unmöglichkeit mit positivem Beitrag. Die Hüllen für 77 bis 79 werden separat aus dem Wort geprüft. |

## Projektweiter Audit

51 mathematische Quelldateien mit 7634 physischen Zeilen, 93 benannte Definitionen, fünf Strukturen, ein induktiver Typ und 462 explizite Theoreme. Einschließlich der Prüfdateien 69 Lean-Dateien und 8569 Zeilen. Alle 442 öffentlichen Namen stehen in den Axiomprüfungen, die 20 privaten sind ebenfalls über collectAxioms im Inventar erfasst. Der zusätzlich referenzierte externe Matveev-Satz zählt nicht als eigene Deklaration. Die 1382 Theoremobjekte der importierten eigenen Module umfassen auch automatisch generierte Objekte.

| Transitive Abhängigkeiten expliziter Theoreme | Anzahl |
|---|---:|
| propext, Classical.choice, Quot.sound |415|
| propext, Quot.sound |32|
| propext allein |9|
| Classical.choice allein |1|
| keine |5|

## Reproduktion

Im Verzeichnis formal/lean mit aktiver Projekt-Toolchain ausführen. Die Datei Inventory32.lean ist ein allgemeiner Scanner der aktuell importierten Projektumgebung. Das ältere Ergebnis INVENTORY32.tsv bleibt ein historischer Stand.

~~~powershell
[Console]::OutputEncoding = [Text.Encoding]::UTF8
lake build
lake env lean Audit33.lean | Set-Content -Encoding utf8 AXIOMS33.txt
lake env lean Inventory32.lean | Set-Content -Encoding utf8 INVENTORY33.tsv
~~~

Jeden Rückgabewert prüfen. Aus dem Projektstamm mit Python ab 3.10 ausführen.

~~~text
python -B -X utf8 audit_runde33.py
python -B -X utf8 pruefe_runde33.py --discover --reference
~~~

Ohne --reference bleibt die vollständige Rückkehr aus der inneren Rechnung heraus. --save schreibt die jeweiligen generierten JSON-Dateien neu. Der Audit prüft die Archivprotokolle der Runden 32 und 33 gegen die aktuelle Umgebung und lehnt zusätzliche Axiome auch bei generierten Objekten in eigenen Modulen ab. Ein sauberer Axiomlauf prüft nicht die Auswahl der Vergleichsmodelle.
