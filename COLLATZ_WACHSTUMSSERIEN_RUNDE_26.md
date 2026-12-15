# Die Vierfachmarke bei aufeinanderfolgenden Anstiegen

## Ein und zwei Anstiege [A,B,C für den Zweischrittkern]

Für positive ungerade Zahlen wächst genau der Schritt mit Tiefe 1. Er verlangt $N\equiv3\bmod4$, ergibt $x_1=(3N+1)/2$ und $D_1=-(N+5)/2$. Das Vorzeichen springt bereits beim ersten Anstieg. Es gilt $Y_1-Y_0=3(N+1)/2$. Zwischen den beiden Rohwerten liegt die Marke, ohne dass ein Rohwert sie trifft.

Bei $a_0=a_1=1$ ergibt nochmaliges Einsetzen
$$
x_2=(9N+5)/4,\quad Y_2=(27N+19)/4,\quad
D_2=-(11N+19)/4,
$$
$$
d_2=-(11N+19)/(16N),\qquad L_2=\log_2((27N+19)/(16N)).
$$
Notwendig und hinreichend ist $N\equiv7\bmod8$. Endet die Serie genau nach zwei Schritten, gilt $N\equiv7\bmod16$. Der kleinste Überschuss ist 24 bei 7. Der relative Überschuss nähert sich von oben $11/16$. Ein direkter Treffer ist ausgeschlossen.

## r Anstiege [A,B,C für die Potenzform]

Bei Tiefe 1 gilt $x_{i+1}+1=3(x_i+1)/2$. Solange $4\mid x_i+1$, sinkt dessen Zweierbewertung um eins. Somit sind mindestens r Anstiege äquivalent zu $2^{r+1}\mid N+1$ und genau r zu $v_2(N+1)=r+1$. Iteration liefert
$$
x_r+1=(3/2)^r(N+1),\qquad D_r=4N+2-3(3/2)^r(N+1).
$$
Die relative Abweichung ist $D_r/(4N)$ und die logarithmische $\log_2((3(3/2)^r(N+1)-2)/(4N))$. Bei $r\ge1$ ist der Überschuss streng wachsend in N. Einsetzen des kleinsten Starts $2^{r+1}-1$ ergibt die scharfe Schranke
$$
|D_r|\ge 6\cdot3^r-2^{r+3}+2.
$$
Die Schrittweite ist $Y_{i+1}-Y_i=(Y_i+2)/2$. Die Garantie endet mit der Serie.

## Kritische Blöcke [A,B]

Bei neuer Referenz am Blockanfang gilt nach [Runde 24](COLLATZ_KRITISCHE_BLOECKE_RUNDE_24.md) für $\alpha=\log_2 3$, $s=\lfloor l\alpha\rfloor$ und $\delta=l\alpha-s$ die Bedingung $\delta\le\alpha-1$ sowie $A_i<i\alpha-\delta$ für $0<i<l$. In der [Offsetformel](COLLATZ_PLUS_EINS_AKKUMULATION_RUNDE_26.md) ist daher das größte zulässige innere Präfix $\lfloor i\alpha-\delta\rfloor$. Gleichheit des reellen Arguments mit einer ganzen Zahl wäre wegen $i<l$ unmöglich. Die Grenzen bilden mit 0 und s eine zulässige Folge, weil die reelle Steigung größer als 1 ist. Die kleinsten Präfixe sind i. Einsetzen ergibt scharfe B-Grenzen über die lokal zulässigen Wörter.

Die Wörter 1 und 12 verdeutlichen den Unterschied zur Rückkehr. Beim Wort 1 ist $D_1<0$. Beim Wort 12 gilt $N\equiv11\bmod16$, $Y_2=(27N+23)/8$, $D_2=(5N-23)/8\ge4$. Trotz $x_2>N$ bleibt der Rohwert unter der Marke. Allgemein entscheidet für hinreichend große N das Vorzeichen von $3\cdot2^\delta-4$, da der additive Rest bei fester Länge beschränkt bleibt. Eine Verkettung verlangt die erneute Berechnung der Referenz oder durchgehend dasselbe ursprüngliche N.
