# Kernelstand und Übersetzungsprüfung

Lean 4.36.0, Commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Die vollständigen Paketstände stehen in v01/build.json. base.py vergleicht Paket-HEADs und Manifest, verwendet deren bestehende Bibliotheken und entfernt das Projekt-Buildverzeichnis aus dem Suchpfad. Die 108 Projektmodule wurden aus dem Basiscommit in einem neuen Verzeichnis gebaut. Das ist kein Bootstrap des Compilers oder Neubau aller Bibliotheken.

declarations.json enthält die Quellzeilen, inventory.tsv die tatsächlichen Typen, Referenzen und Axiome, axioms.txt die 1000 Einzelberichte. Die 28 gesonderten Treiber stehen in drivers.json. Revision.lean.txt, Basin.lean.txt, TransportM.lean.txt und die beiden Brückenprotokolle sind separat. Zugelassene transitive Axiome sind propext, Classical.choice, Quot.sound. Revision.knownFour benötigt keines, lastDepth, fall, four und newPredecessor nur propext und Quot.sound. Der Rest der zehn neuen Sätze verwendet alle drei.

|Text|Tatsächliche Aussage und Übersetzung|
|---|---|
|Primitive U-Periode|Definitions.lean ab 71 verlangt Cycle mit Injektivität und periodischen Werten. Loop verwendet rationale Werte ohne dieselbe Injektivitätsforderung. mn steht außerhalb von Cycle.|
|Dreierfreiheit|Revision.noThree verlangt positive Zeit, positiven Start und wirkliche Rückkehr unter C. oddImage betrifft nur das Bild.|
|4N|Revision.four liefert einen Iterationsindex ab 3y+1 unter y>N und der letzten Gleichung. Die Existenz des Vorgängers und die Zuordnung zum klassischen Umlauf stehen im Papierbeweis.|
|E≥141|Quota47.historical verlangt mn, mindestens 206178386 und k>20000. relative verlangt mn und mindestens vier Millionen.|
|k≥79335, E≥358|Interval47.intervalQuota ab 1008755705 liefert zunächst E≥214 und eine Disjunktion mit (47468,75235). Der Alternativfall ist Teil des Satzes.|
|R51 Mindeststreuung|Balance51.cycleSpread ab Zeile 90 verlangt 1<N, einen Boden und die rationale Mittelgleichung. Bewiesen wird die schwache ummultiplizierte Ungleichung. Die strikte Fassung braucht eine einfache Kante.|
|Jensen|Balance51.jensen ab Zeile 190 arbeitet über reellen positiven Werten mit Mittel und Obergrenze. Einsetzen von 3+1/x und Verknüpfung mit der rationalen Varianz bleiben Papierarbeit.|

## Kürzerer Kontrollweg für die drei Schwellen

Revision.threshold beweist alle drei Schlüsse für Cycle mit mn und N≥1500000000. Die exakten Potenzvergleiche mittels decide +kernel liefern 50508/31867 < A/k < 75235/47468. Beide Kreuzdifferenzen sind positive ganze Zahlen. Ihre gewichtete Summe ist

    47468(31867A−50508k)+31867(75235k−47468A)=k.

Also k≥79335. Wegen 20863·79335>357·4625740 folgt E≥358 aus relative. Hier entfällt die R47-Fallrechnung. Die Höhe beruht in V01 auf descent.py, außerhalb des Kernels. Damit ist die Lücke für die numerische Anwendung enger lokalisiert. Ein axiomfreier Lean-Satz vom beliebigen klassischen Umlauf bis zur Endquote liegt nicht vor.

Für das Gesamtinventar ersetzt die Typenerfassung keine vollständige menschliche Prüfung auf Vakuosität. Insbesondere wäre jeder Satz aus Cycle bei Wahrheit des Ausschlussziels vakuos. Das ist kein interner Widerspruchsnachweis. Archivkopien, frühere Fassungen und externe Bibliotheken sind nicht als jeweils eigener Neubau freigegeben.
Das separate R45-Paket mit sechs Dateien ist in package.txt dokumentiert. trace.py prüft die erlaubte Axiommenge nochmals über alle 4042 Umgebungszeilen. zuordnung.csv enthält die verfügbaren direkten Verweise der R44-Altzeilen samt Typ, Modul und Zeile.
