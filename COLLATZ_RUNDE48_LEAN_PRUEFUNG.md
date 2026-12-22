# Formaler Prüfbericht 48

**Neuaufbau und unabhängige Prüfung erfolgreich für den ausgewiesenen Umfang.** Linearer Bezugspunkt d0023b59d0997cda78c098d31cf2eea7c474b618. Lean 4.36.0, Commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. [Paketstände und Modulverzeichnis](research/round48/build.json). Alle 95 versionierten Teilmodule der Basis wurden in einem neuen temporären Verzeichnis ohne lokale Projekt-Oleans übersetzt. Die fünf neuen Module und die aktualisierte Wurzel wurden dort ergänzt und nach Quellenabgleich erneut geprüft. Insgesamt 101 Dateien einschließlich Wurzel. Externe Paketbibliotheken wurden mit den Manifestständen wiederverwendet. Das fremde unversionierte Escape44.lean blieb außerhalb. Es gab keinen vollständigen Neubau aller externen Bibliotheken.

**Transitive Kontrolle.** [Inventar](research/round48/inventory.tsv) mit 3860 Zeilen, [1247 zugeordneten Deklarationen](research/round48/declarations.json), [929 öffentlichen und 20 privaten Theoremen](research/round48/axioms.txt). Das Verfahren aus R44 gleicht die transitive Axiommenge mit den Einzelabfragen ab, auch in privatem Quellkontext. Nur propext, Classical.choice und Quot.sound. Kein neuer Axiomtyp, keine Platzhalter. Der unabhängige [Nanoda-Export](research/round48/kernel.json) umfasst **alle 26 neuen Theoreme** mit Abhängigkeiten. Positivlauf Code 0, Negativlauf ohne propext mit ausdrücklicher Ablehnung. Der Hash des Prüfers und aktivierte Nat- und String-Erweiterungen sind protokolliert. Der unabhängige Export betrifft die 26 Wurzeln, nicht jede ältere unbenutzte Deklaration. Semantische Zuordnung, Übersetzer, Prüferimplementierungen und Plattform bleiben Vertrauensgrenzen.

|Datei im Namensraum Collatz.R48|Anzahl|Formale Reichweite|
|---|---:|---|
|[Band48](formal/lean/CollatzFormal/Band48.lean)|4|siblingGap, narrow, bandImage und pathInj für U. Letzterer setzt paarweise Nähe in jeder Zwischenlage voraus.|
|[Occupy48](formal/lean/CollatzFormal/Occupy48.lean)|6|modPoint, indexInj, orbit, localHall, deficit mit frei gewählten Listenzeugen und b bis k, price für skalierte Zeilen und unterstützte nichtnegative Bildpreise. Die Werte der Defizite sind zu zertifizieren.|
|[Edge48](formal/lean/CollatzFormal/Edge48.lean)|5|cop, masks, defect, forced und adaptive für die expliziten Gleichungen der offenen Wege. Die analytische Viertelperiodenschätzung ist Papierbeweis.|
|[Load48](formal/lean/CollatzFormal/Load48.lean)|5|topCount, runCover, charge, oneCost und scaledCharge. Letzterer verlangt die explizite ganzzahlige Preisgleichung, N als untere Schranke und mindestens vier Millionen.|
|[Gaps48](formal/lean/CollatzFormal/Gaps48.lean)|6|gapCharge, gapsAux, highGaps für Cycle mit Minimum an null, anchor bei Zwölfschrittgleichung, transport für Differenzgleichungen, variety für endliche Kostenlisten.|

**Abgrenzung.** Weder die Erschöpfung der 14 409 661 Präfixe noch die Gegenfamilien, die Einsetzung externer Logarithmensätze, die Identifikation optimaler Preise, die Dreier-Endrangschärfung oder die große R47-Abdeckung sind Teil der 26 Lean-Sätze. Der mathematische Übergang von Wortmasken zu den offenen Gleichungen nutzt die in P5 erläuterte Rekonstruktion und den vorhandenen Satz maskIff. Die 665er-Anwendung von deficit verwendet den in R47 bewiesenen Längenbereich und ein endliches Maximum. Bei allgemeinen Listen sind korrekte Obermengen die Verantwortung des Anwendungsbeweises.

## Reproduktion

Vom Repository-Stamm mit den festgeschriebenen Paketen, Leanexport und Nanoda im Lean-bin-Verzeichnis. Python mit aktiven Assertions und NumPy 2.3.2. D bezeichnet das frisch ausgegebene Verzeichnis. Die Basisauswahl braucht die lokale Git-Historie. Bei Änderungen des Basiscodes neu beginnen.

    python -B -X utf8 tools48/base.py
    python -B -X utf8 tools48/try.py D
    python -B -X utf8 tools48/finish.py D
    python -B -X utf8 tools48/kernel.py D
    python -B tools48/depth.py
    python -B tools48/cost.py
    python -B tools48/phase.py
    python -B tools48/models.py
    python -B tools48/small.py
    python -B tools48/figure.py
    python -B tools48/audit.py

Die Abhängigkeiten des Prüfcodes sind audit_44/Inventory44.lean, inspect44.py und clean44.py sowie für die Vergleichswerte tools47/check.py. Die Sachrechnungen sind vom Lean-Build unabhängig. Ein exportierter Kernelterm bestätigt den formalen Typ, kein stärkeres Resultat in der Begleitprosa.
