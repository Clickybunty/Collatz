# M02 reproduzieren

Aus dem Wurzelverzeichnis mit Python 3.13 und aktiven Assertions. Für die ersten beiden Schritte reichen die Standardbibliothek und das ausgepackte Archiv.

~~~powershell
python -B -X utf8 methodM02/check.py
python -B -X utf8 methodM02/figures.py
python -B -X utf8 methodM02/archive.py --check
~~~

check.py schreibt results.json neu. Die Bilddateien sind SVG mit gerundeten Koordinaten. Unterschiedliche Mathematikbibliotheken können letzte Stellen der Darstellung ändern. archive.py --check prüft im ausgepackten Paket alle in SHA256SUMS aufgeführten Einträge. Vor einem Neuaufbau kann man dieselbe Prüfung ausführen. Die ZIP-Datei hat eine eigene externe Prüfsumme. Die Inhaltsliste und MANIFEST.json zählen die Nutzdateien, SHA256SUMS erfasst zusätzlich das Manifest und die Inhaltsliste.

Für den formalen Lauf ist die Lean-Umgebung aus dem Projekt erforderlich. Das Archiv enthält die Versionsdateien unter pins. Im Repository liegen sie unter formal/lean. Für eine separate Kopie dort die drei Dateien aus pins verwenden und die im Lake-Manifest bezeichneten Pakete samt kompilierten Abhängigkeiten bereitstellen. Zusätzlich braucht es Elan und die im Projekt verwendeten ausführbaren Dateien leanexport und nanoda_bin im bin-Verzeichnis der Toolchain. Große externe Bibliotheken und Programme sind nicht eingebettet.

~~~powershell
python -B -X utf8 methodM02/verify.py
~~~

Der Prüfer baut Basin.lean in einem frischen Verzeichnis, prüft die transitiven Axiome und exportiert neun Wurzeln für den positiven und den absichtlich abgelehnten Lauf. kernel.json hält den Befund fest. Ein versionsabhängiger Binärhash ist zu erwarten.

Im Repository erzeugt der folgende Befehl das Archiv aus einer expliziten Auswahl, normalisiert Zeilenenden auf LF und kontrolliert per Rücklesen, CRC, SHA-256 und erneutem Datenlauf in einer temporären Kopie.

~~~powershell
python -B -X utf8 methodM02/archive.py
~~~

Die Git-Prüfung nach dem Push verwendet git rev-parse HEAD, git rev-parse origin/main und git ls-remote origin refs/heads/main. Den finalen Hash extern festhalten, da ein inhaltlich geänderter Commit einen anderen Hash erhielte.
