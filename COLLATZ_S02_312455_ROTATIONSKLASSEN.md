# S02 · Vollständigkeit des endlichen Raums

Die 16 inneren Schnittpunkte unter 26 Zwischenräumen von 27 Einheiten bestimmen ein Wort eindeutig. Daher gibt es binom(26,16)=5311735 Wörter. Eine Periode kleiner als 17 hätte einen Wiederholungsfaktor >1, der sowohl 17 als auch 27 teilt. Die freie Wirkung liefert 312455 Klassen. Spiegelung ist keine Rotation und wird nicht zusätzlich identifiziert.

Scan.rec verteilt zehn Zusatzeinheiten auf 17 anfänglich positive Stellen. Jeder Ast wählt die nächste Zahl zwischen null und dem Rest, einschließlich beider Grenzen. Damit sind Tiefen bis elf enthalten. Nur der lexikografisch kleinste Vertreter überlebt. verify.py prüft Positivität, Summe, Länge, Minimalität und Eindeutigkeit aller Zeilen. Schon diese Eigenschaften und die exakte Anzahl beweisen mathematisch Vollständigkeit. Es gibt keinen B-Filter.

Scan.check berücksichtigt 136 Paare und je 15 Mittelpunkte, also 2040 Dreier pro Klasse. Nur der Austausch der beiden positiven Koeffizienten ist redundant. Null wird beim Minimum übersprungen. In classes.csv kodiert eine Hexadezimalziffer eine Tiefe. p,i,j und t,u,v,h sind die beiden Minima mit Stellen. raw ist separat minimiert. order ist die erste erfolgreiche Ordnung ab drei bis 16 oder null. quad enthält vier Stellen in der Reihenfolge ++−−. mask wird im Matrixbericht erklärt.

Einzeltests sind extern erschöpft. Ein Lean-Beweis der Überdeckung würde einen bewiesenen Generator oder eine geprüfte kanonische Rangfunktion sowie einen Beweis der Vollständigkeit aller Zertifikate brauchen. Die bestehende Schnittzählung überträgt sich nicht automatisch in den Kernel.
