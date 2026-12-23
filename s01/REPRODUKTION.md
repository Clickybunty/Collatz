# S01 reproduzieren

Ausgangspunkt ist das Repository auf main mit den S01-Dateien und der Geschichte bis 2b73e2397d1fe81f960679a53f9861ed38c1d268. Alle Befehle im Repository-Stamm. Die ZIP-Datei enthält die Sonderuntersuchung. Ältere Module und die beiden Eingabekataloge bleiben im Basisrepository.

## Exakte Kontrollen

Mit Python ab 3.11 ohne Optimierung ausführen.

```
python -B -X utf8 s01/replay.py
python -B -X utf8 s01/archive.py check
```

Der erste Befehl erzeugt in einem eigenen temporären Verzeichnis die Daten über verify, blocks, mosaic, extra und transfer. Er braucht v01b/bedingungen.json und v01b/nachtrag.json. Er vergleicht neun Dateien nach Normalisierung der Zeilenenden und gibt die SHA-256-Werte der neu erzeugten Dateien aus. Der zweite Befehl prüft die versionierten S01-Inhalte gegen HEAD, Pflichtdateien, Fallzahlen, ZIP-CRC, Dateiliste, internes Manifest SHA256SUMS und äußere Prüfsumme. Ein Neuarchiv mit build anstelle von check schreibt ZIP und Begleitdatei neu. Das spätere Auslieferungsprotokoll liegt wegen Selbstbezug außerhalb des Archivs.

## Formale Prüfung und Satz

Lean 4.36.0, die in build.json genannten Pakete mit ihren kompilierten Abhängigkeiten unter formal/lean, v01/base.py, leanexport und nanoda_bin im Lean-Binärverzeichnis werden benötigt. In einer separaten Arbeitskopie ausführen, weil Prüfprotokolle geschrieben werden.

```
python -B -X utf8 s01/build.py
python -B -X utf8 s01/check.py <ausgegebener-Pfad-v01lean_...> final
python -B -X utf8 s01/paper.py
```

Den Platzhalter durch die erste Pfadausgabe des erfolgreichen Aufbaus ersetzen. check verlangt eine positive und eine abgelehnte Prüfung. paper benötigt pdflatex, Latin Modern, PyMuPDF und Pillow. DE und EN werden mit je zwei Seiten erzeugt. Zeitstempel und PDF-Metadaten können die Binärdateien verändern. layout.png dient der Sichtkontrolle. graph.dot lässt sich mit Graphviz lesen. Gestrichelte Kanten sind offene Übergänge.
