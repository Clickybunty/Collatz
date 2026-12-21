# Vertrauensprüfung vom 21. Dezember 2026

**Ergebnis.** 83 eigene Bibliotheksmodule, 3 255 Einträge einschließlich Hilfsobjekten, 1 072 benannte Deklarationen. 781 öffentliche und 20 private Sätze. Der separate Brückentreiber kommt hinzu. Alle 17 neuen Bibliothekssätze und die Brücke verwenden genau propext (Aussagenextensionalität), Classical.choice (Auswahl) und Quot.sound (Quotientengleichheit). Keine zusätzliche Beweisannahme. Die Kontrollrechnungen sind nicht in den Beweis importiert.

## Verfahren

tools45/rebuild.py übernimmt die Modulnamen aus ad3f33edf16353f9ffd94c361bc3a1c20c6e25d8 und vier neue Module. Die Quellen kommen aus dem Arbeitsbaum, ihre Hashes aus dem temporären Neubau. Keine alten Projekt-oleans im Suchpfad. Lean 4.36.0, Windows x86_64, Commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Alle zehn Paket-HEADs einschließlich Matveev sind in research/round45/build.json gegen das Lockfile abgeglichen. Matveev ist im Minimalprojekt entbehrlich. Die externen Abhängigkeiten wurden aus dem vorhandenen Cache geladen. Ein kompletter Neubau externer Bibliotheken und der Toolchain war nicht Gegenstand der Prüfung.

audit_44/Inventory44.lean verwendet collectAxioms transitiv und erfasst unmittelbare Abhängigkeiten in Typ und Körper. audit_44/inspect44.py ordnet die Namen zu, prüft die erlaubte Menge und vergleicht #print axioms auch für private Namen im Definitionsmodul. Protokolle unter research/round45 in inventory.tsv, declarations.json, sources.json, axioms.txt und bridge.txt. Die Zusatzdatei Escape44 stammt aus audit_44. Die unversionierte Datei im Bibliotheksordner wurde nicht einbezogen.

omega, ring, linarith, norm_num, positivity und decide erzeugen nachprüfbare Beweisterme. Die kleinen geschlossenen Zahlenentscheidungen verwenden keine native Auswertung als Beweisgrundlage. Nat-Subtraktion wird bei n−1, X−D und dem inversen Schritt durch Größenbeweise gesichert. Die Bedingungen sind erfüllbar durch starts. Zum Gegencheck ist Window 11 2 1 bewohnt durch z=7. Keine Annahme der allgemeinen Konvergenz im Kern.

## Zweiter Kernel und Fehlversuche

Ein erster Gesamtbuild endete unter Speicherdruck bei bad_alloc. Ein vermeintlicher Hilfeaufruf des Checkers startete eine ungezielte Vollprüfung mit Zugriffs- und Speicherfehlern. Ein erster Modulreplay blieb ohne verwertbare Ausgabe. Der komplette Projektneubau in einem neuen Verzeichnis war erfolgreich. Lean4Lean meldete inkompatible Header bzw. erkannte den Exportmodus nicht. Diese Versuche zählen nicht als Erfolg.

tools45/recheck.py kompiliert das Minimalprojekt erneut in einem leeren Quellbaum und exportiert die 14 Kernsätze samt Abhängigkeiten per leanexport. 20 674 692 Bytes. leanchecker und leanchecker-paranoid akzeptierten den Export. Als unabhängige Implementierung prüfte [Nanoda](https://github.com/ammkrn/nanoda_lib) mit numerischer und Zeichenketten-Erweiterung und harter Axiomliste. Exit 0, bei Entzug von propext Exit 1 mit ausdrücklicher Ablehnung. Binärhash, Namen und Einstellungen in package/kernel.json. Die unabhängige Prüfung betrifft den Export der Kernwurzeln, nicht die gesamte historische Bibliothek. Vertrauen verbleibt in der Zuordnung des Exports zum Quelltext, den Werkzeugen und der menschlich zu kontrollierenden Semantik.
