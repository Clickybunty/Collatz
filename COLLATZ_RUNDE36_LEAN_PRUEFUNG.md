# Lean und unabhängige Prüfung

Vollständiger Build mit Lean 4.36.0 erfolgreich, 8185 Jobs. Die Ausgaben enthalten Warnungen aus älteren Modulen. Es wurden keine vorhandenen Beweiskörper verändert. Die beiden neuen Module sind über CollatzFormal importiert.

[Phase.lean](formal/lean/CollatzFormal/Phase.lean) · [Cover36.lean](formal/lean/CollatzFormal/Cover36.lean) · [Audit](formal/lean/Audit36.lean) · [Typen und Axiome](formal/lean/AXIOMS36.txt)

| Theoreme in Collatz.R36 | Geprüfte Aussage |
|---|---|
| generalPhase, phase, phaseGap | allgemeine ganzzahlige 1221-Elimination und Widerspruch aus der Spanne |
| readBlock, ends66943, cycle66943 | Präfixsummen des konkret codierten Wortes, exakte Randwerte, Höhen, Restklassen und Widerspruch ab Cycle |
| modularCut | Teilbarkeit für eine gegebene aggregierte ganzzahlige Zeile |
| crtStop | endliches Abbruchkriterium unter Eindeutigkeit der verbotenen Parameter |
| productDual | rationale multiplikative Preisschranke unter Injektivität |
| seam, seam14 | Mengenwiderspruch und konkrete Rechnung für 10087 |
| widePhase, wideGap | sechs ganzzahlige Zeilen für 25727 und Ausschluss per drei Indexgrenzen |
| chainCut | Schlussregel für drei Relationen |
| shift | homogene Translation einer Fehlerzeile |
| modCycle, cycleBudget, coverExcludes | periodische Reduktion, V2- und Budgetbedingungen, Minimumsrotation und bedingter Zyklusausschluss |

## Welche Brücke geschlossen wurde

Der Typ von cycle66943 verlangt einen Cycle w, $w.k=306$, für alle $i<306$ die Gleichheit der Tiefe mit digit i, $C.x(0)=66943$ und $66943\le C.x(i)$ an jeder Stelle. Er folgert False. Das Basis-512-Numeral enthält die 307 Präfixsummen einschließlich null. digit nimmt die Differenz zweier Summen. Der externe Prüfer vergleicht jeden Eintrag mit dem historischen Wort. Innerhalb Lean liefern die positiven Worttiefen die zulässige Subtraktion. Die Randwerte folgen aus den 28 Einzelrekursionen, die Höhen aus R35.anchor. Die Abhängigkeitsprüfung bestätigt generalPhase, phase, phaseGap, readBlock, ends66943, R35.anchor und R33.nextSum als transitive benannte Vorläufer. Der alte numerische Satz gap35 und ein falscher Präfix nach dem Budget werden nicht benutzt.

Cover ist eine hinreichende abstrakte Deckungsbedingung. Die Verbindung von H zu dieser Bedingung über die Preiswahl ist im [mathematischen Beweis](COLLATZ_RUNDE36_HYPOTHESE_H.md) erläutert. Lean beweist keine Existenz einer solchen Überdeckung. Die konkrete quantifizierte Optimierung, sämtliche 306er-Nahtwörter bis Cycle, die Berechnung der Normalformen, der vollständige CRT-Vorlauf, die Transferkonstruktion und die endliche Graphsuche sind nicht vollständig in Lean formalisiert. Die konkreten Nahtbeweise setzen ihre Zeilen und Indexgrenzen voraus.

## Inventar

[Inventar](formal/lean/INVENTORY36.tsv) und [Graph](formal/lean/GRAPH36.tsv) stammen aus zwei Läufen. Das [Prüfprogramm](audit_runde36.py) kontrolliert Übereinstimmung von Modul, Art, Name und Axiomen sowie die Zuordnung der eigenen Sätze. 55 Dateien ergeben 1735 Theoremdeklarationen einschließlich erzeugter Hilfssätze, 211 Definitionen und 25 sonstige Deklarationen. 535 eigene benannte Theoreme, davon 20 privat, stehen 517 zuvor gegenüber. Der explizite Axiomenausdruck erfasst alle 515 öffentlichen und separat das externe Matveev.matveev_real. Der transitive Scan umfasst auch private Aussagen.

| Axiome | Zahl |
|---|---:|
| propext, Classical.choice, Quot.sound |469|
| propext, Quot.sound |49|
| propext |10|
| Classical.choice |1|
| keine |6|

Kein weiteres Axiom, kein sorryAx. Besonders chainCut benötigt keines, generalPhase, phase, phaseGap, ends66943 und wideGap verwenden propext und Quot.sound. cycle66943 und coverExcludes verwenden alle drei. Es gibt 6934 direkte projektinterne Referenzen und 3157 transitive Paare benannter Theoreme. 112 erreichen Cycle im Typ oder Beweis. Das ist keine Zählung logisch unabhängiger Sätze.

## Reproduktion in PowerShell ab Repository-Wurzel

~~~powershell
Set-Location formal/lean
lake build
lake env lean Audit36.lean | Set-Content -Encoding utf8 AXIOMS36.txt
lake env lean Inventory32.lean | Set-Content -Encoding utf8 INVENTORY36.tsv
lake env lean Inventory35.lean | Set-Content -Encoding utf8 GRAPH36.tsv
Set-Location ../..
python -B -X utf8 audit_runde36.py
~~~

Bei den ersten Versuchen verhinderten ein gesperrter Lake-Zugriff und danach eine zu große gemeinsame Arithmetikrechnung den Abschluss. Die Endfassung benutzt die installierte Toolchain, einzeln bewiesene Randübergänge und eine kompakte Summencodierung. Alle abschließenden Prüfungen liefen erfolgreich.
