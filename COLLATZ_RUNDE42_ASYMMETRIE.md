# P8 · Die Eins in beiden Richtungen

**B/G.** Vorwärts gilt $4x-(3x+1)=x-1$. Rückwärts ist $P_a(y)-y=((2^a-3)y-1)/3$. Für a=1 ist dies negativ, bei a=2 gleich $(y-1)/3$ und nur für y=1 null, bei größeren a positiv. Die Umkehr mit zwei Halbierungen ist auf ungeraden Zielen allein bei $y\equiv1\bmod3$ erlaubt. Die relative Rückwärtsabweichung bei a=2 ist die Drittelabweichung am Ziel y. Auf derselben Kante $x=P_a(y)$ ist $x-y$ genau die Negation der Vorwärtsdifferenz. Ein und dieselbe Abweichung kann deshalb nicht zweimal als unabhängige Forderung zählen.

Aus [Runde 40](COLLATZ_RUNDE40_FEHLERFORTPFLANZUNG.md) und [Runde 41](COLLATZ_RUNDE41_STAUBKORN.md) folgt für echte Wege
$$2^{A_j}(x_j-N)=(4^j-2^{A_j})N-\sum_{i<j}4^{j-1-i}2^{A_i}(x_i-1)=B_j-(2^{A_j}-3^j)N.$$
Der Vergleich zur idealen Vervierfachung bleibt gerichtet. Für die feste Marke ist $1-N/x_j=(x_j-N)/x_j$. Positivität jeder Quelle liefert keinen unabhängigen Test für den Rest null. Verschiedene ungerade Enden sind mindestens zwei auseinander, doch Verschiedenheit am Periodenende ist das offene Problem.

**Unabhängige Konsequenzen.** Die feste Eins legt den Offset, die ternären Endklassen und die exakt zugehörige binäre Startklasse fest. Verschiedene Wege derselben Komponente können darum an einem kleineren Start zusammenlaufen. Umgekehrt sperrt die Einserfolge der Tiefen zusammen mit hoher Dreierteilbarkeit alle kurzen Umwege. Die feste Eins in $3x+1$ und die Tiefe eins in der Operationsfolge sind verschiedene Größen.

Der einzige positive ungerade Fixpunkt folgt aus $(2^a-3)x=1$. Längere Perioden bleiben davon unberührt. Für 113 schließt der rationale Start $19/5$ trotz strikt positiver lokaler Fehlbeträge. Seine Nennerfreiheit scheitert an $D=5$, $B=19$. Auf dem Zählergitter steht $3x+5$. Das ist die veränderte Abbildung aus den [Kontrollen](COLLATZ_RUNDE42_GEGENMODELLE.md).
