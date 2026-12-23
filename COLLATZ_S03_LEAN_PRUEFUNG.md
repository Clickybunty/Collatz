# S03 · Formale Reichweite und Abhängigkeiten

Die Namen tragen das Präfix Collatz.S03. [theorems.json](s03/theorems.json) verzeichnet pro Wurzel die Lean-Signatur, Modulimporte, transitive Axiomausgabe und beide Prüfstatus. Bei Abschnittsvariablen gilt zusätzlich der umgebende Lean-Quelltext. Die vollständige maschinenlesbare Beweisabhängigkeit liegt als proofs.ndjson in proofs.zip.

Modul | Bedeutung und Schnittstelle
---|---
Intervals | inheritD und inheritCore von S02.allDiv zur beliebigen ganzzahligen Form, multiplier, interval, gaps und five bei positivem Kern. finish benutzt für Länge >1 die bestehende Cycle-Brücke. moreClean, defect, primeProduct und primeCapacity verwenden explizite Teilbarkeitsdaten.
Transport | weightedStep bis columnTransfer für exakte Präfixspalten. boundaryEq und oddBoundary verwenden untere Exponentengrenze und ungeraden Rand. backwardResidue liefert den Rückwärtsrest.
Extensions | exakte Dreierprüfung, Kernerhaltung und zusätzliche Bereinigung einschließlich gap35.
Cases | tinyData, tinyAll, tinyExclusion sowie columns, bit28, rebound und über fastSpec die Wortauswertung bis bigCycle. Die Hexziffern ab der niedrigsten kodieren aᵢ−1. audit.py vergleicht alle 306 Ziffern mit S02.
Packing | sumCapacity für sortierte verschiedene Werte, pairCapacity für die Wortanwendung, energy, edgeDeficit und transfer für vorgegebene endliche Daten bzw. einen bestehenden Cycle. Keine allgemeine Konstruktion positiver Defizite.
Lattice und Bridge | lokale Kongruenz, Nenner, zyklische Hülle, segment und cutFamily mit vorgegebenen Schnitten. modelSudoku und matrixObstruction beweisen die gemeinsame Unverträglichkeit.
Hull und RunBound | cyclicLower, hull, blockPrice, runBound und equalRun. Für geschlossene ganzzahlige Blockdaten mit fixiertem Lauf, Teilerfremdheit, ungeraden Größen, verschiedenen ersten Randwerten und rationaler Hülle [lo/den,hi/den] folgt 2sʰ den≤qb(hi−lo) für Fixpunkt c/b. Bei gleichen s,r gilt 2sʰ≤q(hi−lo) für Extremwerte der affinen Konstanten. Die Herleitung aller Voraussetzungen für beliebige primitive Wortzerlegungen bleibt offen.
Certificate | checkPair und coverage leiten aus erfolgreicher Bool-Prüfung und Listenzugehörigkeit den Ausschluss ab. Die Erzeugung und vollständige Auswertung der Liste sind extern. asynchronous liefert die gewichtete Korrektur und primeExcess die Potenzteilbarkeit nach Abzug des D-Anteils.

Die Basis wurde in einem frischen Verzeichnis für die 108 versionierten Projektmodule der Beratungsrevision aufgebaut. Externe Paketartefakte wurden wiederverwendet. Danach wurden Grain, Diff, More und die zehn neuen Module übersetzt. Keine Einbeziehung unversionierter historischer Experimente. Ein Beweis über variable Blockdaten setzt deren explizite Bedingungen voraus. Die formalen Resultate schließen weder alle primitiven Wörter noch allein durch ihren Typ die externe CSV-Abdeckung ein.
