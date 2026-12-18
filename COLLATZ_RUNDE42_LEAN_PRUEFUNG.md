# Lean-Prüfung der Runde 42

Der Standardbuild in formal/lean endete erfolgreich mit 8231 Jobs. Lake verwendete seinen Cache. Es gab keinen vollständigen Neuaufbau aller externen Pakete. Beim Entwickeln wurden Parser- und Inferenzfehler sowie die Seitenzuordnung der affinen Offsets korrigiert. Die Warnung über eine ungenutzte Hypothese in Matveev/Lemma142.lean betrifft den Altbestand.

## Umfang

Die fünf Module [Inverse42](formal/lean/CollatzFormal/Inverse42.lean), [Barrier42](formal/lean/CollatzFormal/Barrier42.lean), [Shell42](formal/lean/CollatzFormal/Shell42.lean), [Window42](formal/lean/CollatzFormal/Window42.lean) und [Synthesis42](formal/lean/CollatzFormal/Synthesis42.lean) erweitern den Import des Hauptmoduls um 54 öffentliche Sätze. Die [Abhängigkeiten](COLLATZ_RUNDE42_ABHAENGIGKEITSGRAPH.md) trennen die beiden globalen Ziele von den Zwischensätzen.

[Inventory35](formal/lean/Inventory35.lean) ermittelt die transitiven Axiome einschließlich privater und generierter Deklarationen. Für die Zählung eigener benannter Sätze gelten die Filter in [audit42.py](audit42.py). [Audit42](formal/lean/Audit42.lean) prüft 746 öffentliche Sätze mit #print axioms. Siehe [Ausgabe](formal/lean/AXIOMS42.txt) und [Inventar](formal/lean/INVENTORY42.tsv). Unter 766 eigenen Sätzen in 78 Modulen sind 20 private.

|Transitive Axiome|Gesamt|Neu|
|---|---:|---:|
|propext, Classical.choice, Quot.sound|628|51|
|propext, Quot.sound|62|2|
|propext|65|0|
|Classical.choice|1|0|
|keine|10|1|

Die beiden neuen Sätze ohne Auswahlaxiom mit propext und Quot.sound heißen along und addBound. stable benötigt kein Axiom. Keine weiteren Axiome oder Platzhalter. Insbesondere geht die numerische Massengrenze nicht als Axiom ein. uniquePower hat die Massengrenze ausdrücklich als Voraussetzung. Die Progressionsverallgemeinerung, die gemeinsame Schalenoptimierung und der Klassentest stehen außerhalb des formalen Beweises.

## Reproduktion ab Projektwurzel

~~~powershell
Set-Location formal/lean
lake build
Set-Location ../..
python -B audit42.py --live
python -B audit42.py
python -B research42.py
python -B verify42.py
python -B bounds42.py
python -B dual42.py
python -B controls41.py
python -B bundle42.py
~~~

Python mit aktivierten Assertions verwenden. Der Live-Lauf benötigt die passende Lean-Toolchain und Lake-Abhängigkeiten. Der anschließende Offline-Audit wertet gespeicherte Protokolle aus. Das ZIP enthält Quelltexte und Prüfsummen, keine lokale Lake-Installation.
