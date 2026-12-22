# Runde 51 nachprüfen

Die drei ZIP-Dateien beziehen sich auf den Inhaltscommit im jeweiligen MANIFEST51.json. INHALT.md listet die Dateien. Die äußere Prüfsumme in .zip.sha256 umfasst auch das Manifest. Aus dem Repository oder aus dem Verzeichnis mit den drei Archiven und Prüfsummendateien nach Entpacken der Dokumentation in einen separaten Ordner ausführen

    python -B tools51/verify.py

Dabei muss der Arbeitsordner die drei ZIPs enthalten. Alternativ den Pfad zu verify.py im entpackten Ordner angeben. Für den vollständigen Neuaufbau empfiehlt sich ein separater Klon des Inhaltscommits mit Python 3.11 oder neuer, Matplotlib, PyMuPDF und Git. Assertions aktiv lassen.

    python -B tools51/branch.py
    python -B tools51/dp.py
    python -B tools51/small.py
    python -B tools51/check.py
    python -B tools51/joint.py
    python -B tools51/budget.py
    python -B tools51/audit.py

Daten unter research/round51. Der unabhängige Solveraufruf python -B tools51/moment.py benötigt NumPy und SciPy. Er gehört nicht zur Erschöpfung, hat ein Zeitlimit und kann andere oder keine Treffer liefern. Für die beiden PDFs im Ordner manuscript51 jeweils pdflatex -halt-on-error Kern_DE.tex und pdflatex -halt-on-error Kern_EN.tex ausführen. Pfade relativ zum Manuskriptordner beibehalten. Metadaten von PDFs und Rastergrafiken können bei Neusatz variieren.

Lean unter Windows gemäß formal/lean/lean-toolchain mit den vorbereiteten externen Abhängigkeiten aus lake-manifest.json sowie leanexport und nanoda_bin.exe neben lean installieren. Aus dem Repository-Stamm python -B -X utf8 tools51/base.py starten. Das ausgegebene neue temporäre Verzeichnis nacheinander als einziges Argument an try.py, finish.py und kernel.py im Ordner tools51 übergeben. base.py nutzt Git zur Festlegung der historischen Projektpfade. Alte eigene oleans sind vom Suchpfad ausgeschlossen. finish.py verwendet die im Paket enthaltene Inventur aus audit_44. Axiomprotokoll und Nanoda-Ergebnis getrennt kontrollieren. Für die Reproduktion aus Teilarchiven ohne Git-Historie zuerst den Inhaltscommit des Repositories beziehen.

Zur Paketbildung python -B tools51/archive.py COMMIT auf die Git-Objekte des Inhaltscommits anwenden. Vorhandene Archive werden verglichen. Für die abschließende Remoteprüfung git rev-parse HEAD, git rev-parse origin/main und git ls-remote origin refs/heads/main vergleichen. Dieser Paketcommit folgt dem Inhaltscommit.
