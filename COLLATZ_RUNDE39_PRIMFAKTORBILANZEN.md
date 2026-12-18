# Primfaktorbilanzen und Restklassenflüsse

## A und G · Was die Gleichungen aussagen

Schreibe $y_i=U(x_i)$ bei korrekt vorgeschriebenen Ausgangstiefen. Die Produktgleichheit ist genau $\prod y_i=\prod x_i$. Da beide Produkte ungerade sind, ist dies durch eindeutige Primzerlegung äquivalent zu allen ungeraden Exponentenbilanzen. Auf einem exakten Umlauf ergibt sich die Gleichheit durch zyklische Umordnung. Ein nicht kompensierbarer Primüberschuss lässt sich dort nicht zusätzlich postulieren.

Stärker ist in freien Listen die Forderung
$$\sum_i [q\mid y_i]=\sum_i[q\mid x_i]$$
für jede einzelne Potenz $q=p^j$. Summation über j liefert die Exponentenbilanz. Eine andere Schicht desselben p kann darin ein Defizit verdecken. Dieselbe Regel gilt für jede Restklasse und jeden Modul, wie [layers und moment](formal/lean/CollatzFormal/Conflict39.lean) zeigen. Der gerichtete Graph hat je Wert x einen Pfeil von x mod q nach U(x) mod q. Jede Position muss **einen** Pfeil wählen, und dieselbe Wahl muss in allen Graphen gelten. Jeder Knoten braucht gleichen Ein- und Ausgangsgrad. Dies ist ein Test vor dem Zusammensetzen exakter Kanten.

## D · Vergleich aller 17 Kontrollwörter

[primes39.py](primes39.py) rekonstruiert die Gitter aus [Runde 37](research/round37/checks.json). Die Listen jedes Wortes sind disjunkt. Die Nullsuche kombiniert die projizierten Bewertungsvektoren pro Position. Jede erfüllende Belegung liefert eine Menge verletzter Tests. Jeder Konflikt muss diese Menge treffen. Nach der Suche prüft das Programm die Obergrenze durch vollständige Kombination der verschiedenen lokalen Vektoren und die Untergrenze durch Bitmaskenschnitt für jede Teilmenge der Größe m−1. Kleinere Mengen können ergänzt werden. Alle auftretenden Primzahlen ab 5 bzw. Potenzen solcher Primzahlen werden erfasst. Dreierfreiheit und die Tiefen behandeln 3 und 2.

|Testfamilie|Minimum 2|Minimum 3|Minimum 4|
|---|---:|---:|---:|
|Exponenten|11|4|2|
|Einzelne Potenzschichten|13|3|1|

[Alle Konflikte](research/round39/cores.json) sind in der Reihenfolge Exponent, Schicht gespeichert. In Zeile 9 sinkt die Größe von vier auf zwei, in Zeile 10 von drei auf zwei. Zeile 11 braucht in beiden Systemen vier. Diese Zahlen sind Kardinalitäten von Testgruppen auf den ursprünglichen Listen vor den H-Abschnitten.

* Zeile 9 hat an Position 31 nur 1121 und 1145. Bei 1121 ist $3x+1=4\cdot29^2$, während kein Listenwert durch 841 teilbar ist. Bei 1145 fehlt für den Nennerteiler 229 jeder Zähler. [minimal9](formal/lean/CollatzFormal/Square39.lean) prüft genau dieses Paar und seine lokale Minimalität. Die globale Minimalität über alle Schichten ist D.
* Bei reinen Exponenten verhindern 157, 229 und 2393 die Wahlen 2407, 1145 und 1595. Dann liefert 1121 zwei Einheiten bei 29, höchstens eine kann bei 1943 abfließen. Die entsprechenden sechs Indikatoren stehen in fourCut. Die Projektion auf die Indikatoren ist ein eigener endlicher Rechenschritt.
* Zeile 10 hat an Position 32 die Wahl 847 oder 859. Die 121 in der ersten Wahl erzeugt nach Aufhebung des festen Paars 161 → 121 ein Defizit. Für $3\cdot859+1=2\cdot1289$ fehlt das Gegenstück.
* In Zeile 11 verbieten 97 und 211 die Werte 1067 und 1055. Der verbleibende Wert 1079 verlangt über 1619 denselben Wert 1619 an Position 25. Dessen Zähler trägt 347. Die feste Bilanz aus 3701 und 347 ist bereits ausgeglichen.

## A · Ein gemeinsames Potential für 33 Wörter

Suche ein ganzzahliges F auf den Resten modulo 81 und setze $d_i(x)=F((3x+1)/2^{a_i})-F(x)$ mit periodischer Auswertung von F. Für jede Wahl ist die Gesamtdifferenz mindestens $\sum_i\min_{x\in X_i}d_i(x)$. Auf einem Zyklus muss sie null sein. Ein positives Minimum widerlegt daher unmittelbar jede gemeinsame Wahl mit ausgeglichener 81er-Verteilung.

[Die Suche](search39.py) verwendete nur die 17 Kontrollwörter und lineare Ungleichungen mit einer unteren Schranke je Position. Die [ganzzahligen Gewichte](research/round39/potential.json) gelten auch für die 16 übrigen Zeilen. Die 33 [Scores](research/round39/scores.json) liegen zwischen 7 und 133. Lean berechnet sie mit den Gitterdefinitionen neu. Die Fließkommasuche ist keine Beweisprämisse. Eine Minimalität des Moduls wird nicht behauptet. Durch [Dreierhistorien](COLLATZ_RUNDE39_RUECKKOPPLUNGEN.md) gibt es auf diesen Daten bereits eine einfachere Trennung.

**B · Transfer.** Für feste Tiefen bleibt die lokale Differenz bei jeder Verschiebung um ein Vielfaches von $81\cdot2^{a_i}$ erhalten. Gerade Vielfache sichern auch die korrekte Tiefe. Jede Listenfamilie, deren mögliche Paare aus Quell- und Zielrest pro Position Teilmengen der geprüften Paare sind, behält die untere Schranke. Auch Verkettungen ganzer solcher Blöcke mit beliebigen weiteren Blocktypen nichtnegativer Gesamtschranke scheitern, sobald ein strikt positiver Block vorkommt. Die Phasenabdeckung muss für den ganzen Block bewiesen sein. Dies ist eine Aussage über Zustandsklassen und erlaubte Übergänge.

## B · Unbeschränkt große Konflikte

In freien gerichteten Listen existiert keine absolute Obergrenze. Fixiere ein beliebiges positives Tiefenwort und für jede Stelle r Optionen. Wähle die Zellen nacheinander. Die Bedingungen $3x+1\equiv2^{a_i}\pmod{2^{a_i+1}}$ und $2^{a_{i-1}}x\equiv1\pmod3$ geben eine gemeinsame Progression. Für jede bislang aufgetretene Primzahl p ≥ 5 verbiete zusätzlich die zwei Reste 0 und $-1/3$ modulo p. Der chinesische Restsatz erlaubt beliebig hohe neue Werte. Wähle x>1. Dann hat x einen Primteiler ab 5, der in keiner anderen Zelle auftreten kann, auch nicht im eigenen Zähler.

Somit haben alle Zellen disjunkte Primträger ab 5. Mit weniger als r Tests bleibt in jeder Liste eine unberührte Wahl. Je ein Nennerteiler pro Zelle **einer** Liste liefert umgekehrt einen Konflikt der Größe r. Das gilt auch mit ersten Potenzschichten. [lowerCertificate](formal/lean/CollatzFormal/Conflict39.lean) formalisiert das Injektionsprinzip. Die freie CRT-Konstruktion erzwingt weder die V2-Intervalle noch exakte Anker oder lokale Kanten. Für echte V2-Familien bleibt die Größenfrage E.
