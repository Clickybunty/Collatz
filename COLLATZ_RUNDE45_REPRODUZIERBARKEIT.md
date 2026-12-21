# Reproduktion und Lieferumfang

**Eigenständig.** COLLATZ_RUNDE45_PUBLICATION_PACKAGE.zip in ein leeres Verzeichnis entpacken und README_DE.md oder README_EN.md folgen. Das Archiv enthält 24 Dateien. SHA256SUMS prüft die Nutzdateien und das Manifest. verify.py prüft Dateihashes und wiederholt control.py mit der Python-Standardbibliothek. Das Minimalprojekt hat vier Bibliotheksdateien plus Wurzel und Audit. Bei frischem Paketabruf werden Git, Elan und Netzwerk benötigt. Manifestrevisionen unverändert lassen. PDF-Erstellung per pdfLaTeX, BibTeX, zweimal pdfLaTeX. Die beiden sechsseitigen Artikel verwenden AMS, geometry, url und T1. Getestet mit MiKTeX 25.12 und Python 3.13 unter Windows. Keine Installation von Matveev für das Minimalprojekt erforderlich.

**Projektprüfung.** Vom Repository-Stamm mit vorhandenen Paketen in formal/lean/.lake/packages und Elan im Benutzerprofil ausführen.

    python -B -X utf8 tools45/rebuild.py
    python -B -X utf8 tools45/recheck.py
    python -B tools45/control.py
    python -B tools45/multiple.py
    python -B tools45/package.py
    python -B -X utf8 tools45/testzip.py
    python -B tools45/package.py docs

rebuild.py nutzt den Git-Baum des Referenzcommits als Dateiliste. Im Dokumentationsarchiv liegen die entsprechenden Quellen und Prüfprotokolle, für den historischen Gesamtprüflauf braucht man das Git-Repository. Für den Artikel genügt das separate Paket. minimal.py erzeugt den reduzierten Lean-Bestand aus dem Hauptprojekt. recheck.py erwartet die zusätzlichen Prüfer im Toolchain-Verzeichnis und den Windows-Dateinamen des Nanoda-Programms. Für andere Plattformen bietet das Paket kernel.py zur optionalen Kontrolle. Die vollständige Versionsliste steht in build.json, die Quellhashes in sources.json. Sie beziehen sich auf die tatsächlichen Buildbytes vor etwaiger Git-Zeilenumwandlung.

**Prüfmaßstab.** testzip.py arbeitet mit einer neuen Extraktion und ohne vorhandene Projekt-oleans. Es prüft die Kontrollausgabe, baut beide Artikel aus den Quellen und vergleicht das vollständige Minimal-Audit auf Textgleichheit. Der externe Paketcache wird wiederverwendet, der Projektpfad entfernt und Matveev herausgefiltert. Das ist ein sauberer Projektbau auf demselben Rechner. Keine Behauptung eines vollständigen Offline-Builds ohne Fremdpakete, eines zweiten Betriebssystems oder byteidentischer PDF-Neuerzeugung. Zeitstempel können sich ändern. Die Archivprüfung vergleicht die entpackten Bytes aller Einträge mit den Eingaben und prüft CRC. Die SHA-256-Werte beider fertigen Archive stehen separat in COLLATZ_RUNDE45_SHA256.txt, um Selbstreferenz zu vermeiden.
