# Stand vor der inhaltlichen Prüfung

Basis 5305b9055f345f2b9fb880378f03127bccf4a887. Der V01-Auftrag wurde in f3ed28a88498732a6c786d9114f98450c31e98b6 gesichert. [initial.txt](v01/initial.txt) hält die fremden 21 Löschungen und 30 unversionierten Statuszeilen fest. Git-Objekte erlauben die Prüfung der lokal gelöschten Archive ohne Wiederherstellung im Arbeitsbaum.

|Umfang|Einträge|Methode|
|---|---:|---|
|Baum des Basiscommits|1470|Git-Blob und SHA-256|
|weitere Pfad/Blob-Kombinationen|300|Änderungen aus 180 erreichbaren Commits, versions.csv|
|lokale Dateien|50|separater Hash, keine Aufnahme der Originale|
|Archiveinträge|4423|rekursive ZIP-Lektüre und CRC|
|Summe|6243|2728 unterschiedliche SHA-256-Werte|

[Prüfliste](v01/pruefliste.csv) ergänzt das Rohinventar je Eintrag. Status 1 vollständig, 2 teilweise, 3 ausschließlich automatisiert, 4 mathematisch rekonstruiert, 5 mangels Material nicht prüfbar, 6 ungeprüft. Konservativ stehen 30 Dateien auf 2 und 6213 auf 3. Rekonstruktionen betreffen einzelne Aussagen, nicht zwangsläufig die ganze Datei. Bei Status 3 kann die Kontrolle auf den Hash beschränkt sein. Kein Schluss auf Fehlerfreiheit.

Die 48 PDF-Vorkommen und 48 TeX-Vorkommen zählen Kopien. Für die deduplizierte PDF-Verarbeitung liegen 241 Seiteneinträge mit Textlänge und Rasterhash vor. Kein vollständiger visueller Satzabgleich. 29 ZIP-Vorkommen, 7605 Themenzeilen, 6339 Risikotreffer. Der Suchindex begrenzt die Länge ausgewerteter Zeilen, toleriert daher Auslassungen. Leeres errors.csv bis auf die Kopfzeile bedeutet nur fehlerfreie Verarbeitung. Nicht erfasst sind unerreichbare Git-Objekte, nicht bereitgestellte Beratungen und ignorierte Buildverzeichnisse.

Die Basis hat 147 versionierte Lean-Dateien. 108 Hauptmodule, 28 Treiber, zwei Methodenmodule, zwei Brückendateien, Inventory44 und sechs Paketdateien sind getrennt nachzuverfolgen. Der prüfende Inventartreiber ist kein zusätzliches Collatz-Resultat. Die Vorversionen wurden über den Inhaltsindex erfasst, nicht jeweils neu gebaut.

## Versions- und Zuordnungskontrolle

runden.csv findet explizite Dateinamen für R9–51 und M01/M02. R1–8 sind auf diesem Weg nicht einzeln zuweisbar. Die frühen Manuskripte und das Sammelregister der 101 Ausgangseinträge sind als gemeinsamer Bestand zu behandeln. zuordnung.csv ordnet 322 Namensverweise aus den historischen Einträgen den aktuellen Lean-Typen zu, 263 Altzeilen besitzen keine direkte Namensliste in diesem Feld. Die Zuordnung ist syntaktisch. leanversionen.csv findet unter 1759 archivierten Lean-Vorkommen 1437 bytegleiche Entsprechungen im Basisbaum und 322 ohne solche Entsprechung. 44 frühere Pfad/Blob-Paare und eine lokale Lean-Datei haben ebenfalls keine bytegleiche Entsprechung. Abweichende Zeilenenden können schon dafür genügen.
