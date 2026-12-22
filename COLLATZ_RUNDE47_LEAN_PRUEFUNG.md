# P13 und Vertrauensaudit

Lean 4.36.0, Commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Alle weiteren Paketstände in research/round47/build.json und lake-manifest.json. Die Basis f90c4e7 enthält 85 Teilmodule. In einem leeren temporären Verzeichnis wurden diese, zehn neue Module und das Wurzelmodul aufgebaut. Externe Paketbibliotheken wurden mit den festgeschriebenen Git-Ständen wiederverwendet. Der lokale Projektcache war aus dem Suchpfad entfernt. Keine fremden unversionierten Module übernommen.

|Satz im Namensraum Collatz.R47|Geltung|
|---|---|
|Layer47.normalize, firstPair|Skalierung der Zyklushöhen und Klassifikation jedes ersten Abschnitts in Strip|
|Split47.decomposition|Cycle mit Minimum an Index null, tatsächliche Zählprädikate, E=c+r|
|Phase47.phaseBound|46k≤665v≤47k bei N≥4000000|
|Height47.heightBound, Rank47.rankedHeight|Injektiver Zyklus, Höhenuntergrenze N, beim ersten zusätzlich N≥20000 und Enough|
|Jump47.gaps|m≤22J, J≤E für streng aufsteigende Bandzeiten t ab null mit t(i+m)=t(i)+k|
|Quota47.relative, historical|relative Schranke und 35 ab vier Millionen, 141 bei N≥206178386 und k>20000|
|Small47.batch0 bis batch63, ThirtyFive47.fourMillion und thirtyFive|Kleinbereich, Mindesthöhe und relative Grenze samt E≥35 ohne Zusatzschranke|
|Interval47.intervalQuota|N≥1008755705 impliziert E≥214 und das Einzelpaar oder k≥79335 mit E≥358|

Die Modulnamen in der Tabelle bezeichnen Dateien. Für das vollständige Besuchsverzeichnis sortiert man die m Treffer in [0,k) beginnend bei 0 und setzt periodisch fort. Jump47 erlaubt sogar ausgelassene Einträge mit entsprechend anderer Zählung. Die automatische Konstruktion dieser Liste aus dem Zählprädikat ist in diesem Satz nicht enthalten. Split47 zählt direkt ohne Listenhypothese.

Die 64 Blöcke prüfen je 16384 Starts 4i+3 durch kernelreduzierte Boolesche Rekursion mit 330 Prüfpositionen. Für ein Minimum >1 ist die erste Tiefe eins, daher ist es 3 mod 4. Alle Kurzschritte im Zyklus sind Zweierpotenzvielfache ungerader Zyklusquellen und bleiben ≥N. Ein zertifizierter Abstieg widerspricht dem. Die Potenzvergleiche in Quota47 geben 1054/665<A/k<11025/6956. Determinante eins erzwingt k≥7621 und die Phasengrenze liefert 4625740E>20863k. Für historical trennen die Nachbarn 25781/16266 und 48400/30537 am Bruch 24727/15601. Im Gleichheitsfall ist k ein Vielfaches von 15601, sonst greift die jeweilige Nennersumme. Das ergibt k≥31202. Die historische Absicherung aus Runde 41 wird durch die unabhängige größere Abdeckung und Interval47 auf Papier ersetzt. Die große Abdeckung selbst liegt nur als exakte Rechenprüfung vor. **Keine unbedingte Lean-Aussage E≥141.**

## Reproduktion

Im Repository mit installierten Paketen und passendem leanexport sowie nanoda_bin im Lean-bin-Verzeichnis, Python 3.11 oder neuer und NumPy 2.3.2 ausführen. D bezeichnet das von base.py ausgegebene neue Verzeichnis. Nach einer Quelländerung für ein neues Audit wieder leer beginnen.

    python -B tools47/base.py
    python -B tools47/try.py D
    python -B tools47/finish.py D
    python -B tools47/kernel.py D
    python -B tools47/kernel.py D full
    python -B tools47/check.py
    python -B tools47/replay.py
    python -B tools47/coverage.py
    python -B tools47/returns.py
    python -B tools47/models.py
    python -B tools47/audit.py

Das ZIP enthält auch die Lean-Quellen für einen regulären Lake-Aufbau. Das historische Inventar in base.py benötigt den Git-Basiscommit. Die Sachrechnungen benötigen keine Git-Historie. Kein Aufruf mit deaktivierten Python-Assertions.

## Kontrollen

3757 Inventareinträge, 1218 zugeordnete Deklarationen. 903 öffentliche und 20 private Theoreme mit #print axioms und transitivem Inventar abgeglichen. In den neuen Sätzen treten höchstens propext, Classical.choice und Quot.sound auf. Keine neuen Axiome oder Platzhalter. Die konkrete Zuordnung steht in axioms.txt, inventory.tsv und declarations.json.

Nanoda hat zwei überlappende Exporte geprüft. kernel.json umfasst 37 Wurzeln einschließlich Interval47. full.json umfasst 104 einschließlich aller Kleinzertifikate, vor der Ergänzung Interval47. Die Vereinigung trifft exakt alle 105 neuen Theoreme. Beide Positivläufe endeten mit Code 0, beide Kontrollen ohne propext mit Ablehnung dieses Axioms. Prüferhash und aktivierte Nat- und String-Erweiterungen stehen in den JSON-Protokollen. Der zweite Kernel prüft exportierte Terme. Übersetzung, Hardware, Implementierungen und semantische Zuordnung bleiben Vertrauensgrenzen. Die Geltung der analytischen Kapazitätsrechnung, Dreierverfeinerung, Anschlussliste, großen Abdeckung und rationalen Beispiele wurde nicht durch diesen Export geprüft.
