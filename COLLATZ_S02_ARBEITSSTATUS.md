# S02 · Reproduktion und Wiederaufnahme

Basis 1ebb7069ca066ae63be7b33e80593d058ab8425e auf main. Auftrag 687893b, Rechenstand 9ac2621, erste Kernelprüfung e245e34. Der spätere Stand ergänzt die Viererzeugen, Prefix und beide Manuskripte. V01-B bleibt bei T0051. V01-C, V01-D, M03 und Runde 52 bleiben zurückgestellt. Keine Einreichung.

In einer separaten Kopie mit PowerShell und Python ohne Optimierung aus dem Projektstamm ausführen. Die Programme überschreiben ihre eigenen Ergebnisdateien.

    Add-Type -Path "$PWD/s02/Scan.cs"
    [Scan]::Run()
    python -B -X utf8 s02/verify.py
    python -B -X utf8 s02/cert.py
    python -B -X utf8 s02/paper.py

Die Gegenmodelle sind Eingabedaten für verify.py. Zur erneuten heuristischen Suche dienen valley.py und more.py mit Suchkern search.py. Die Verifikation benötigt keine Wiederholung der Zufallssuche. paper.py benötigt pdflatex, Latin Modern, PyMuPDF und Pillow. Bei Quelltexten LF normalisieren, PDF-Metadaten können variieren. Die Lean-Befehle stehen im [Prüfbericht](COLLATZ_S02_LEAN_PRUEFUNG.md). Nächste formale Arbeit ist die Zertifizierung der Vollständigkeit des Generators. Die drei Archive sind Ergänzungen zum Basisrepository.


Mit python -B s02/extra.py die Minimalmengen, 36000 allgemeine Blockfälle und das Spektrum der 305 Ordnungen prüfen. python -B s02/archive.py git vergleicht Archive, CRC, SHA-256 und HEAD. Textdateien werden vor der Hashbildung auf LF normalisiert. Der Parameter build erzeugt die Archive neu.
