# Kritische Blöcke als relative Faktoren

## A, B · Lokale Form aus Runde 24

Für $l\ge1$ setze $s=\lfloor l\alpha\rfloor$, $\delta_l=l\alpha-s$. Ein lokal zulässiger Block hat positive Tiefen, Summe s und
$$
0<\delta_l\le\alpha-1,\qquad
S_j<j\alpha-\delta_l\quad(0<j<l).
$$
Äquivalent gilt für jedes echte nichtleere Suffix $2^{s-S_j}>3^{l-j}$. Die zulässigen Längen sind genau die mit $\delta_l\le\alpha-1$. Als Zeuge dienen $l-1$ Einsen und $s-l+1$. Für $l>1$ ist die Endschranke strikt kleiner als der erste Gewinn, weil $\alpha$ irrational ist. Bis Länge 12 entfallen 3, 5, 8 und 10. Das Skript liest alle 3331 Wörter des [Katalogs](research/visualizations/round24/blocks.csv) und prüft Vertreter und positive Faktoren.

Für Block W ab x ist
$$
Q_W(x)=2^{\delta_l}(1+C_W/x)>1,\quad
Q_{0,j}(x)>2^{\delta_l}\quad(0<j<l).
$$
Der Vergleich mit dem tatsächlichen Ende braucht zusätzlich $R_l-R_j$. Ein innerer Wert fällt genau dann unter das Ende, wenn $g_j-g_l<R_l-R_j$. Beide Fälle dürfen nicht aus der Hauptbilanz allein abgelesen werden. An zwei echten kritischen Rändern beträgt der Wertzuwachs mindestens 4, weil beide Werte 3 modulo 4 sind. Bei einem isolierten endlichen Block ist die nachfolgende 1 als zusätzliche Tiefe erforderlich, um diesen Rest des Endes zu garantieren.

Für W gefolgt von V gilt $Q_{WV}(x)=Q_W(x)Q_V(U^l x)$ und $C_{WV}=C_W+C_V/L_W$. Alle Starts von W sind $r_W+2^{s+1}t$, ihre Enden $y_0+2\cdot3^lt$. Für V mit Summe q entscheidet
$$
t\equiv ((r_V-y_0)/2)\,(3^l)^{-1}\pmod{2^q}.
$$
Es existiert immer eine positive endliche Verkettung. Der kleinste zulässige Parameter entscheidet über die Hebung. 12|1 führt vom Vertreter 11 zu 27. Die [20-Prozent-Schranke](COLLATZ_PLUS_EINS_STRUKTUR_RUNDE_25.md) gilt beim Anhängen **einzelner** Tiefen.

## B, C · Modell 1 und 12

Nenne die beiden Blöcke I und J. Ihre Abbildungen sind
$$
I(x)=(3x+1)/2,\qquad J(x)=(9x+5)/8 .
$$
Beide Randfolgen wachsen. Die Fixpunkte der rational fortgesetzten Funktionen sind −1 und −5. An jeder Grenze einer unendlichen Verkettung ist $m=(x+1)/4$ positiv ganz. Für den nächsten Randparameter t gilt

| Block | zulässiger Eingang | Abbildung | notwendiger Ausgang |
|---|---|---|---|
| I | m gerade | $2t=3m$ | $t=0\bmod3$ |
| J | $m=7\bmod8$ | $8(t+1)=9(m+1)$ | $t=-1\bmod9$ |

Umgekehrt erzwingen die Eingangsklassen die jeweilige Maske mit nächster 1. Für I gilt $x=7\bmod8$, für J $x=27\bmod32$. Die verbleibenden ungeraden m scheitern. Ein Lauf von h Blöcken I mit anschließendem J verlangt $v_2(m)=h$, ein Lauf von h Blöcken J mit anschließendem I verlangt $v_2(m+1)=3h$. Dies folgt durch Iterieren, da 3 und 9 ungerade sind. Beide Buchstaben müssten unendlich oft auftreten.

**Exakte Abstände.** Vergleiche zwei verschiedene innere Grenzen x und y. Haben sie dieselben nächsten Blöcke mit Gesamttiefe S bis zum ersten unterschiedlichen Block, so gilt $v_2(x-y)=S+2$. Denn am Unterschied sind die Reste 7 und 3 modulo 8, vorher werden Differenzen mit $3^l/2^S$ multipliziert. Haben sie rückwärts gemeinsame Blöcke mit insgesamt h U-Schritten bis zu verschiedenen Vorgängerblöcken, gilt $v_3(x-y)=h$. Am Unterschied kommen die Enden von Tiefe 1 bzw. 2 und besitzen verschiedene Dreierreste. Zusammen ist
$$
|Q_{x\to y}-1|=2^{S+2}3^h u/x,\quad u\ge1,\quad\gcd(u,6)=1.
$$
Hier meint $Q_{x\to y}=y/x$. Ohne beobachteten ersten Unterschied gelten nur die entsprechenden unteren Teilbarkeitsschranken. Lean prüft die lokalen Restunterschiede. Die Fortpflanzung folgt aus der affinen Formel.

**D · Gegenprobe.** Für alle 256 Wörter aus acht Modellblöcken wurde eine 1 angehängt, damit auch die letzte Grenze die nötige Startklasse besitzt. Das [Skript](research/visualizations/round25/study.py) verwendet jeweils den kleinsten positiven Vertreter. Bei 5630 Vergleichen mit sichtbarem erstem Unterschied vorwärts und 5630 rückwärts stimmten die exakten Zweier- bzw. Dreierbewertungen. Die Rechnungen prüfen die Formeln an endlichen Bahnstücken.

## A · Verteilung der formalen kritischen Blöcke

Unter dem [Q-gewichteten Wortgesetz](COLLATZ_HALBIERUNGSHAEUFIGKEIT_RUNDE_25.md) ist die mittlere Tiefe $4/3<\alpha$. Die unabhängigen Koordinaten haben endliche Varianz. Nach dem starken Gesetz der großen Zahlen geht g fast sicher gegen unendlich. Bedingt auf positive Gewinne aller Präfixe existiert daher fast sicher ein nächster strikter Schwanzminimumrand. Genau dann beginnt die Zerlegung mit W, wenn W lokal zulässig ist und der folgende Schwanz wieder lauter positive Gewinne hat. Die Bedingung an den Schwanz hat dieselbe positive Wahrscheinlichkeit $u_\infty$ wie am Anfang, unabhängig vom Präfix. Nach Kürzung beträgt die bedingte Wahrscheinlichkeit eines bestimmten ersten Blocks $3^l/4^s$. Iteration liefert unabhängige Blöcke in diesem abstrakten Maß.

Insbesondere summieren sich diese Gewichte über **alle** zulässigen Blöcke zu 1. I und J tragen zusammen $3/4+9/64=57/64$. Bedingt auf durchgehend positive Gewinne haben die ersten h Blöcke daher mit Wahrscheinlichkeit $(57/64)^h$ ausschließlich diese beiden Typen. Die unendliche Modellmenge hat Maß null. Das entscheidet ihre positive ganzzahlige Realisierung nicht. Der [Fenstertest](COLLATZ_STRUKTURELLE_KOMPENSATION_RUNDE_25.md) schließt darin eine bestimmte nichtperiodische Teilfamilie aus.

## A · Verbindung zur Längenzählung

Sei $b_l^*$ die Summe der Gewichte $3^l/4^s$ aller zulässigen Blöcke der Länge l. Für ein endliches Wort aus $E_k$ wähle das eindeutige Minimum von $g_1,\ldots,g_k$. Sein Index l liefert genau einen zulässigen ersten Block. Der Rest liegt relativ zum neuen Anfang in $E_{k-l}$. Auch die Umkehrung gilt. Das liefert die Rekursion
$$
u_0=1,\qquad u_k=\sum_{l=1}^k b_l^*u_{k-l}.
$$
Das Reproduktionsskript prüft alle zwölf ersten Gleichungen gegen den unveränderten Blockkatalog. Für $0<z<1$ folgt
$$
(1-z)\sum_{k\ge0}u_k z^k =
\left(\sum_{l\ge1} b_l^*(1+z+\cdots+z^{l-1})\right)^{-1}.
$$
Hier wurde $\sum b_l^*=1$ eingesetzt. Die linke Seite geht gegen $u_\infty$, denn der Beitrag jedes festen Anfangsstücks verschwindet und der Rest ist ein geometrisch gewichtetes Mittel. Rechts gilt monotone Konvergenz. Somit hat die formale Blocklänge den endlichen Mittelwert $1/u_\infty\approx1{,}97342$. Das verbindet die endliche Klassifikation mit dem Anteil an der normierten Bilanz. Die Identität betrifft keine beobachteten Abstände auf einer festen ganzzahligen Bahn.
