# K4 · Gruppenweise freie Fehler

Für $L=112,\ H=113,\ V=\prod_{j=1}^n L^4 H^{h_j}$ gelte $n\ge2,\ h_j\ge2,\ h=\sum h_j$. Die ersten beiden Schritte jedes Dreierblocks seien exakt. Nur der letzte L-Schritt hat einen Fehler, innerhalb der vier L einer Gruppe denselben ganzzahligen Wert $e_j$. Das Modell erlaubt auch null. Für einen Blockstart x folgt aus $2u=3x+1,\ 2v=3u+1,\ Dy=3v+1+e$ durch Multiplikation mit 9,6,4 und Addition
$$4Dy=27x+19+4e.$$
Also gilt $16y=27x+19+4e_j$ bzw. $32y=27x+19$. Bei Verschiebungen 1 bis 3 ist jede Vierergruppe der Zweierstellen eine eigene Komponente, weil zwischen den Gruppen H liegt. Die Einsen hängen zusammen und die Dreierstellen bilden n getrennte Gruppen. Man erhält 4n offene Positionen und n symbolische Fehler. Die Nullsetzung der anderen Komponenten wird vorausgesetzt, bei echten Zyklen gilt sie definitionsgemäß. Sie folgt nicht allein aus dem Gleichheitsgraphen.

## Erste Stufe

Modulo 5 wirkt L als $2x+4+4e_j$ und H als $x+2$. Da $2^4=1$ und $1+2+4+8=0$ im Restkörper, ist jede Vierergruppe die Identität. Die Gesamtabbildung ist $x+2h$. **Genau bei $5\mid h$ ist diese Restprüfung erfüllbar**, dann sogar mit beliebigem Startrest und allen $5^n$ Fehlertupeln. Keine Aussage über die Anzahl ganzer Belegungen. Getrennte Endfehler innerhalb einer Gruppe hinterlassen $4(8e_1+4e_2+2e_3+e_4)$, womit sich jede Verschiebung kompensieren lässt. Das konstante Gruppenniveau ist wesentlich. [block, four, high, accumulated, closed](formal/lean/CollatzFormal/Inner.lean) prüfen Blockgleichung, Gruppenübergänge und Induktion über eine beliebige solche Restverkettung.

**Stufe 4 und 5 für die definierte Restklasse.** Alle Wörter dieser Gestalt mit $5\nmid h$ sind selbst im größeren Fehlermodell ausgeschlossen. Für exakte Zyklen gilt gleichzeitig $5\mid G,\ 5\nmid P$. Die Prüfung wird vom direkten Endrest erkannt. Ein Schnitt im Inneren einer Gruppe lässt sich bei einer geschlossenen Bahn zurück an einen Gruppenanfang drehen. Die Restabbildungen sind bijektiv. Für einen Höhenvergleich muss zum tatsächlichen Minimum zurückrotiert werden.

## Zweite Stufe · Reihenfolge modulo 25

Setze $H_{<j}=\sum_{i<j}h_i$. **MATHEMATISCH BEWIESEN.** Modulo 25 ist $L^4(x)=6x+20+20e_j$, $H(x)=11x+17$. Für $5\mid h$ ist $H^h(x)=x+2h$, da $H^5(x)=x+10$. Jede Vierergruppe addiert $5x+20+20e_j$. Alle nachfolgenden Steigungen sind 1 modulo 5, also verändern sie diesen Zusatz modulo 25 nicht. Vor Gruppe j ist das Argument modulo 5 gleich $x+2H_{<j}$. Vergleich mit dem Produkt allein aus den H-Blöcken ergibt nach Division durch 5 die genaue Restbedingung
$$n x+4n+2\sum_j H_{<j}+2h/5+4\sum_j e_j\equiv0\pmod5.$$
Das ist bei $5\mid h$ auch hinreichend für die Rückkehr modulo 25 der Blockabbildung. Für $5\nmid n$ bleibt genau ein Startrest modulo 5 je Fehlersumme. Für $5\mid n$ und Fehler null bleibt die Bedingung $\sum H_{<j}+h/5\equiv0\bmod5$. Auch gruppenweise Fehler mit Summe 0 modulo 5 werden damit erfasst. Bei völlig freien Fehlern kann bereits der erste Fehler den fehlenden Rest erzeugen. Das stärkere Verbot gilt dann nicht.

Unendliche Unterfamilie mit bestandenem Fünfertest: $n=5t$, alle $h_j=15$ außer einem Wert 20. Nun $h=75t+5$, die Präfixsummen sind Vielfache von 5 und $h/5=15t+1$. Also kein exakter Zyklus. Die einzelne 20 garantiert Primitivität und die Bilanz ist positiv. Dies ist ein direkter Endtest modulo 25, kein neuer Gewinn gegenüber G03. Die Ordnungsabhängigkeit zeigt der folgende Vergleich.

| Gruppen | k | G,P modulo 25 am Blockanfang | Index des rationalen Minimums | Boden Minimum | Boden Breite |
|---|---:|---|---:|---:|---:|
|12,13|99|5,20|0|152|2904|
|14,12|102|20,13|54|40|849|
|10,10,10,10,25|255|0,10|0|20|2561|
|14,12,12,11,16|255|0,0|54|34|1186|
|10,10,10,10,35|285|0,0|0|5|1263|

Alle fünf Kontrollwörter scheitern separat an G03, min900 und M02. In jedem liegen mindestens zehn H hintereinander, sodass schon zwei gleiche Fenster $H^9$ eine notwendige Breite von mindestens $2\cdot32^9$ liefern. Die beiden 255er unterscheiden sich in der Verteilung bei gleichem n und h. Vertauschen von benachbarten verschiedenen Gruppenlängen a,b verändert die Präfixsumme um $b-a$. Daher können sogar Permutationen desselben Multisets das Resultat ändern, etwa Vertauschen von 14 und 12 in der vierten Zeile. Zyklische Verschiebung um eine Gruppe ändert bei $5\mid n,h$ nichts am Test.

## Realisierbarkeit und Höhen

$k=3(4n+h)$, $S_k=16n+5h$, $\rho=(16/27)^{4n}(32/27)^h$. Ein positiver rationaler Fixpunkt des exakten Worts existiert genau für $\rho>1$ und ist dann eindeutig $P/G$. Die einzelnen zyklischen Zähler sind positiv und ungerade bei ungeradem G. Eine kürzere Periode würde dieselben exakten Tiefen wiederholen. Da die Nicht-Einsen die Dreierphase markieren und die Gruppen durch ihre Symbole erkennbar sind, ist Primitivität genau Aperiodizität der zyklischen Längenliste. Jedes H oder L liefert ein lokales Minimum in einem Zusatzzyklus, also $4n+h$ Minima. Für beliebige Fehler folgt das nicht.

Mit $\beta=4\log(27/16)/\log(32/27)$ gilt $12<\beta<13$ durch Potenzvergleich. Positivität verlangt $h>\beta n$. Für einen Zyklus am Minimum N gilt zusätzlich $0<\log\rho\le k\log(1+1/(3N))$. Wähle $h=\lceil\beta n\rceil$, bei Teilbarkeit durch 5 erhöhe um eins. Verteile nach einer 14 den Rest auf 12 und 13. Für große n ist dies möglich, da $12(n-1)\le h-14\le13(n-1)$. Die einmalige 14 garantiert Primitivität und $1<\rho<(32/27)^2$, da Gleichheit der Potenzen unmöglich ist. Für großes n widerspricht diese obere Schranke der groben Loggrenze bei N=901 nicht. Daraus folgt kein Nachweis eines ausreichend großen Minimums oder bestandener Packung. Auch die 25er-Unterfamilie hat langfristig zu großen logarithmischen Überschuss pro Schritt für N>900. Die Altverfahren begrenzen also die Bedeutung der modularen Beispiele.
