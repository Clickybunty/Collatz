# M01 reproduzieren

Aus dem Wurzelverzeichnis mit Python 3.11 oder neuer ohne -O arbeiten. Möglichst in einer eigenen Arbeitskopie prüfen. Die Prüfer schreiben ihre jeweiligen Ergebnisdateien neu.

~~~text
python -B -X utf8 methodM01/check.py
python -B -X utf8 pruefe_numerische_integritaet.py --examples
~~~

Die erste Ausgabe mit check.log vergleichen. Sie regeneriert data.json und cuts.svg. Die zweite Routine zeigt den Test bei 73 Bit und die drei linearen Formen. Diese beiden Läufe genügen für die eigenständigen Zahlenbeispiele. Sämtliche Eingabelisten stehen im Quelltext. search.py benötigt NumPy und SciPy und dient nur der zeitbeschränkten Suche. Das Finden derselben Lösung ist keine Voraussetzung. Die Laufzeitgrenze oder das Fehlen einer Solverlösung beweist nichts.

## Historische Prüfungen

Vollständiger Klon mit Commit ada959a693737eba15e525a1d6b5d74255a92c0e erforderlich. Keine Änderungen an dessen Dateien. Das Paket enthält die M01-Arbeit sowie direkt referenzierte Hintergrundtexte, keine Kopie der gesamten Git-Historie.

~~~text
python -B -X utf8 pruefe_numerische_integritaet.py
python -B -X utf8 methodM01/replay_numeric.py
~~~

Die erste Routine schreibt numeric.json und numeric_scan.csv. Die zweite führt sechs historische Prüfer in einem separaten Temporärverzeichnis aus und vergleicht Ergebnisse mit der Git-Basis. Die beiden Änderungen an der temporären R49-Kopie sind im Quelltext sichtbar. Die Basis wird über ihre volle Objektkennung gelesen. Abweichungen im letzten Bit einer Bibliotheksfunktion auf verschiedenen Plattformen sind möglich. Die rationalen und ganzzahligen Tests sind maßgeblich.

## Formaler Teil

Im Projektklon unter Windows mit den installierten Werkzeugen aus formal/lean, Lean 4.36.0, den gebauten Mathlib-Abhängigkeiten, leanexport und nanoda_bin im Toolchain-bin-Verzeichnis ausführen.

~~~text
python -B -X utf8 methodM01/verify.py
~~~

Der Prüfer baut TransportM.lean isoliert, prüft die acht Axiomausgaben und exportiert die genannten Wurzeln für Nanoda. Die positive Prüfung erlaubt propext, Classical.choice und Quot.sound. Die Negativkontrolle muss ohne propext scheitern. kernel.json enthält Version, Axiome, Hash des Prüfers und Rückgabewerte. Die numerischen Regressionsprogramme und die asymptotischen Papierargumente sind keine Lean-Sätze.

## Integrität

Im vollständigen Klon die Inhaltsrevision aus MANIFEST.json als letztes Argument verwenden. Die Prüfung erwartet ZIP und seine .sha256-Datei im Repository-Stamm. Die Erzeugung ohne --verify benötigt eine Inhaltsrevision vor dem Archivcommit. Die innere Prüfliste erfasst alle Dateien außer sich selbst. Die äußere Prüfsumme erfasst das ganze Archiv.

~~~text
python -B methodM01/package.py --verify INHALTSREVISION
~~~

Unabhängig von Git lassen sich der SHA-256-Wert mit Get-FileHash, die CRCs mit python -m zipfile -t COLLATZ_M01_DOKUMENTATION.zip sowie die einzelnen Dateigrößen und SHA-256-Werte mit MANIFEST.json vergleichen.
