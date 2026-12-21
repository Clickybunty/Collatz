# Formale Prüfung und Reproduktion

Lean 4.36.0, Commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Alle externen Checkout-IDs in research/round46/build.json wurden gegen das Manifest geprüft. Basis f0257b8f56740aa61aae4eadc4baeacdab173f34. Isolierter Aufbau ohne vorhandene Projekt-oleans, mit installierten externen Paketen. 82 Basismodule, drei neue Module und Wurzel, insgesamt 86 Dateien. Die unversionierte Datei Escape44 im Modulordner war kein Projektimport und blieb unangetastet.

|Aussage|Collatz.R46|Umfang|
|---|---|---|
|Produktgrenzen|Leg.append, path, limits|Weg in Cycle mit unterer Höhe, Bandenden|
|Kegel und Zerlegung|cone, price|natürliche Parameter, positive Länge|
|Endtiefe|depth|arithmetischer Teil unter Einzelbudget und a+d≤S+1|
|Viereranstieg|four, fourLength|beliebige Leg mit L=4 und 48≤d≤68|
|Endliche Erweiterung|extension|beliebige nichtleere natürliche Finset, Relation Edge|
|Strikte Summe|splice, bill, strictBudget|streng wachsende Liste von Bandzeiten einschließlich Endpunkt|
|Mindesthöhe und Hauptsatz|small, minBound, cycleBudget|echtes Cycle am Minimum, keine numerische Zusatzannahme|
|Lokaler Laufausschluss|offset, no22|kumulative D,S und alle Unterabschnitte als Leg, 23 Bandenden|

Cycle verlangt positive ungerade Werte >1, periodische Gleichungen, Injektivität vor k und Word mit k>1. uniqueStep aus Definitions identifiziert jeden Schritt mit U. Am Minimum beginnen und alle Besuche auflisten ist mathematisch möglich. cycleBudget quantifiziert über jede solche Liste, konstruiert sie nicht selbst. Bei m=1 ist der einzige Abschnitt der vollständige Umlauf. no22 nimmt die Segmentdaten als Voraussetzungen. Ihre Gewinnung durch Addition und path ist im Papierargument erklärt. Die Folgerungen für m≤22E, das 665-Fenster, E≥35 bzw. 141, die F-Tabellen, der allgemeine Randpreis und Graphen besitzen in dieser Runde keinen vollständigen Lean-Beweis.

## Vertrauen

3378 Inventareinträge, 1094 Quelldeklarationen, 798 öffentliche und 20 private Satzabfragen. inventory.tsv enthält direkte Abhängigkeiten und transitive Axiome. axioms.txt enthält die 818 normalisierten Ausgaben. small verwendet keinerlei Axiome, Leg.append und splice nur propext, path zusätzlich Quot.sound, die übrigen neuen Sätze höchstens propext, Classical.choice und Quot.sound. Keine eigene Axiomdeklaration oder offene Beweisstelle. omega, ring, norm_num, nlinarith und decide +kernel erzeugen kontrollierte Beweise. small testet 5000 Restvertreter 4i+3 im klassischen C-Modell, minBound schließt einen Abstieg bei einer Periode aus.

Nanoda akzeptierte den leanexport aller 17 neuen Satzwurzeln samt Abhängigkeiten. Ein zweiter Lauf ohne propext scheiterte erwartungsgemäß an genau diesem Axiom. Konfiguration, Binärhash und Rückgaben stehen in kernel.json. Das ist eine weitere Kernelprüfung dieser Wurzeln, keine unabhängige menschliche Begutachtung und keine Prüfung aller Python-Sätze durch Nanoda.

## Ausführung

Im Projektstamm mit Python 3.11 oder neuer ohne Optimierung nacheinander python -B tools46/cells.py, independent.py, children.py, cert.py und graph.py aus demselben Ordner aufrufen. Das Elternprotokoll kann mehrere Minuten dauern. Für den Neuaufbau im vollständigen Git-Checkout mit installierten Lean-Abhängigkeiten python -B tools46/base.py starten und den ausgegebenen neuen temporären Pfad als einziges Argument an tools46/finish.py und danach tools46/kernel.py geben. Dazu müssen leanexport und nanoda_bin im Toolchain-bin-Verzeichnis liegen. try.py dient nur dem lokalen Einzeltest nach dem Neuaufbau. Abschließend python -B tools46/check.py. Die ZIP enthält die Projektquellen und Prüfdaten. Für den historischen Git-Lookup in base.py ist der Checkout erforderlich.
