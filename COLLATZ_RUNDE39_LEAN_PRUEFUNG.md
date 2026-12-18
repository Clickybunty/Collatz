# Formale Prüfung und Zielgleichheit

**A.** [Bridge39](formal/lean/CollatzFormal/Bridge39.lean) beweist mit target die Äquivalenz ClassicalGoal ↔ WordGoal. Es gibt keinen Beweis eines der beiden Operanden.

1. In [Definitions](formal/lean/CollatzFormal/Definitions.lean) halbiert C gerade Eingaben und liefert sonst 3n+1. Die Multiplizität der 2 in 3n+1 ist endlich. exactStep und oddU geben den exakten ungeraden Quotienten. Die Funktionen sind auf ℕ total, die Aussagen verlangen n>0 bzw. ungerades n>1.
2. expand zählt für k U-Schritte genau k plus die Summe der Tiefen als klassische Zeit. compress entfernt aus einem Weg mit ungeraden Enden immer einen vollständigen Block. Ein Abbruch im Innern ergäbe ein gerades Ende. Positive Laufzeit bleibt positiv. Bei geradem Beginn wird die Rückkehr auf n/2 rotiert und durch starke Induktion behandelt. closed erhält die Menge 1,2,4 unter C. Der bekannte Umlauf bleibt zulässig.
3. wordIff wählt mit Nat.find die erste positive U-Rückkehr. Periode eins würde nach fixed den Wert 1 erzwingen. [firstReturn](formal/lean/CollatzFormal/ModelCheck.lean) gibt für die erste Periode k>1 genau den Cycle mit allen Werten >1, ungeraden Zuständen, exaktem Schritt, Periodizität und Injektivität auf der ersten Periode. [Cycle.primitive](formal/lean/CollatzFormal/Budget.lean) liefert Wortprimitivität. Die Umkehrung verwendet die Rückkehr an Position null. Die Mindestwertrotation folgt separat aus extrema und R36.move.

## Neue tragende Sätze

|Modul|Reichweite|
|---|---|
|[Length39](formal/lean/CollatzFormal/Length39.lean)|min7000, logBarrier, horizon, tenthPower, run12 und bedingte Eindeutigkeit endRoots für einen tatsächlichen Cycle am Minimum|
|[Conflict39](formal/lean/CollatzFormal/Conflict39.lean)|Allgemeines Zertifikatsprinzip, projizierte Gleichungen, einseitige Resthebung, beliebige ganzzahlige Momente und Restschichten|
|[Square39](formal/lean/CollatzFormal/Square39.lean)|Kernprüfung der 105 Zellen aus Zeile 9 und minimale Größe zwei für die zwei definierten gerichteten Auslöser Bad9|
|[Flow39](formal/lean/CollatzFormal/Flow39.lean) und [Tables39](formal/lean/CollatzFormal/Tables39.lean)|Beweis der Ausschlussregel bei Listenmitgliedschaft und Wortübereinstimmung. 33 per decide +kernel berechnete Summen auf R37.Data.grid. Die Zuordnung der externen JSON-Zeilen und der Suchgraph bleiben separat.|

## Vollständiger Build und Axiome

Lake hat im Verzeichnis formal/lean den Standardbuild CollatzFormal mit 8205 Jobs erfolgreich beendet. Der Schlussstand enthält die stärkere binäre Schranke. Frühere Zwischenstände mit Exponent fünf sind überholt. Die unveränderten drei lokalen 38er Module wurden zusätzlich geprüft. Es gab Linter- und Modulsystemwarnungen in Abhängigkeiten. Keine neuen Zusatzaxiome und keine offenen Platzhalter in den geprüften Ergebnissen.

[Inventory35](formal/lean/Inventory35.lean) liest die Lean-Umgebung einschließlich generierter Hilfsdeklarationen, collectAxioms verfolgt externe Abhängigkeiten transitiv. [Inventar](formal/lean/INVENTORY39.tsv), [609 öffentliche Abfragen](formal/lean/Audit39.lean) und [Ausgabe](formal/lean/AXIOMS39.txt) sind maschinell abgeglichen. Die übrigen 20 privaten Sätze sind über collectAxioms erfasst. Unter den 629 benannten Sätzen verwenden 502 alle drei Standardaxiome, 60 nur propext, 57 propext und Quot.sound, einer nur Classical.choice und neun keines. Die lokalen 28 aus 38 verteilen sich auf 21 mit allen drei, fünf mit propext und zwei mit propext und Quot.sound.

propext identifiziert logisch äquivalente Aussagen, Classical.choice wählt aus nichtleeren Typen, Quot.sound identifiziert äquivalente Quotientenvertreter. target, logBarrier und run12 verwenden alle drei. Es gibt keinen weiteren transitiven Axiomnamen. Das ist eine Vertrauensaussage über die kompilierten Terme. Die Motivation eines Filters und seine Python-Implementierung erfordern eine gesonderte Prüfung.

[Reproduktion](COLLATZ_RUNDE39_REPRODUKTION.md) · [Graph](COLLATZ_RUNDE39_ABHAENGIGKEITSGRAPH.md)
