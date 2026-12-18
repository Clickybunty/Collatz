# Lean und reproduzierbare Prüfungen

**Stand dieser Runde.** Erfolgreicher Projektbuild mit 8221 Lake-Jobs einschließlich wiederverwendeter Ergebnisse. Kein Löschen des Caches. Bei Potential41 meldet Lean zum Import Mathlib.FieldTheory.Finite.Basic eine Warnung zum Modulsystem. Es gab keinen abschließenden Buildfehler. Der Zugriff auf die installierte Toolchain erforderte die freigegebene Ausführung außerhalb der Windows-Sandbox. Während der Entwicklung korrigierte Beweisfehler sind im Endbuild behoben. Ein separater Diagnoseaufruf mit leerem Startintervall hatte kein Histogrammmaximum. Die beiden vollständigen Läufe verwenden das nichtleere dokumentierte Intervall.

|Modul|Reichweite|
|---|---|
|[Cut41](formal/lean/CollatzFormal/Cut41.lean)|Mengenäquivalenzen, ganzzahliger Rest, Schnittalternative, rationale Hüllen, Blöcke, Bitbarriere, Defektpreis, Momentenkerne und Multimengenstreichung|
|[Support41](formal/lean/CollatzFormal/Support41.lean)|Konkrete Präfixboxen, Bilderhöhen, Primzahlpotenzträger und Anschluss über R39.target|
|[Potential41](formal/lean/CollatzFormal/Potential41.lean)|Auf- und Rückwege und beide Monotonieverbote|

73 eigene geprüfte Moduldateien, 712 benannte Sätze einschließlich 20 privater, zuvor 673. Alle 39 neuen öffentlichen Sätze sind in [24 Einträgen](research/round41/catalog.json) zugeordnet. 692 öffentliche Ausgaben von #print axioms aus [Audit41](formal/lean/Audit41.lean) stimmen mit dem über die Lean-Umgebung erzeugten [Inventar](formal/lean/INVENTORY41.tsv) überein. [Vollständige Ausgabe](formal/lean/AXIOMS41.txt).

|Transitive Axiome|Gesamt|Neu|
|---|---:|---:|
|propext, Classical.choice, Quot.sound|577|38|
|propext, Quot.sound|60|1 (cancelPair)|
|propext|65|0|
|Classical.choice|1|0|
|keine|9|0|

Keine weiteren Axiome, kein sorryAx. Der Audit prüft auch erzeugte Hilfsdeklarationen der Projektmodule. Er ist keine externe Zweitimplementierung des Lean-Kernels.

## Reproduktion aus dem Repository

Im eingerichteten Projekt mit den festgelegten Lake-Abhängigkeiten und Python ohne Optimierung ausführen.

~~~powershell
Set-Location formal/lean
lake build
Set-Location ../..
python -B audit41.py --live
python -B audit41.py
python -B research41.py
python -B verify41.py
python -B controls41.py
python -B bundle41.py
~~~

Der zweite Audit prüft die gespeicherten Dateien, der erste erzeugt sie. Die beiden Suchverfahren verwenden Ganzzahlen und rationale Zahlen. Keine maschinelle Lean-Vollständigkeitsbescheinigung für 34361898 Starts. Die Schärfe durch Gleichverteilung, Fensterzählung, Rangabschätzung, Sortierfamilie, allgemeine Schichtverkettung, konkrete H3-Listenlogik und Fallanalyse offener Permutationen sind Papierargumente. L1 und L2 stehen in keinem bewiesenen Satz als pauschale Ausschlussfolgerung.
