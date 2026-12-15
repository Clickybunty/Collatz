# Fibonacci-Reste als Anschlussbedingung

Seien $F_0=0,F_1=1,F_{i+2}=F_{i+1}+F_i$. Die Matrix $Q=\left(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\right)$ liefert für $i\ge1$ die Zeilen $(F_{i+1},F_i)$ und $(F_i,F_{i-1})$ in $Q^i$. Sie ist modulo jedem m invertierbar. Die Rückkehr des Paares (0,1) ist äquivalent zu $Q^i=I\bmod m$. Die kleinste solche Zeit heißt Pisano-Periode.

## Primzahlpotenzen (A)

Für $k\ge1$ gilt
$$
\pi(2^k)=3\cdot2^{k-1},\qquad \pi(3^k)=8\cdot3^{k-1}.
$$
Die Grundperioden sind 3 und 8 durch direktes Durchlaufen der Paare. $Q^3-I$ hat Zeilen (2,2),(2,0), $Q^6-I$ hat (12,8),(8,4). Damit steigt die minimale Zweierbewertung beim ersten Quadrieren von 1 auf 2. $Q^8-I$ hat (33,21),(21,12), minimale Dreierbewertung 1. Für $I+p^eD$ mit mindestens einem Eintrag von D ungleich 0 modulo p gilt beim Potenzieren mit p modulo $p^{e+2}$ das Ergebnis $I+p^{e+1}D$ für p=3 ab e=1 und p=2 ab e=2. Das folgt durch Ausmultiplizieren. Da die alte Ordnung jede neue teilt, ist der Faktor jeweils genau p. [Kontrollzählung bis k=8](research/visualizations/round24/fib.csv).

Eine Maske mit Summe s prüft man durch Durchlaufen der Periode modulo $2^{s+1}$. Die eingehende Dreierklasse der Länge l lässt sich mit der Periode modulo $3^l$ kombinieren. Die Indexreste müssen modulo dem ggT beider Perioden übereinstimmen. Das ist eine echte Einschränkung gegenüber freien Ganzzahlen. Modulo 8 erscheinen die ungeraden Werte 1,3,5,7 mit Häufigkeiten 3,1,3,1 pro Periode. Darum beträgt der Anteil Tiefe 1 unter den ungeraden Fibonacci-Werten 2/8. Für das Wort 12 ist es 1/16 unter den ungeraden Werten einer Periode modulo 16. Diese Häufigkeiten gewichten Indizes. In den Bildern zählt jeder Wert einmal.

## Innerer kritischer Fibonacci-Knoten (A, Teile F)

Sei $x=F_i$ ein kritischer Zustand mit mindestens einem U-Vorgänger und eingehender Tiefe b. Dann ist $x\equiv3\bmod4$, also $i\equiv4\bmod6$ nach der Periode 0,1,1,2,3,1. Da $2^b x\equiv1\bmod3$, ist $3\nmid x$. Die Periode modulo 3 hat Nullstellen genau bei $4\mid i$. Damit bleibt $i\equiv10\bmod12$.

| i modulo 24 | x modulo 48 | b | ausgehendes Präfix | zusätzliche Folge |
|---|---:|---|---|---|
| 10 | 7 | gerade | 112 | $i\equiv34\bmod48$ |
| 22 | 47 | ungerade | 111 | $16\mid x+1$ |

Die Restpaare folgen aus den Perioden 24 und 8. Bei 15 modulo 16 liefern drei Anwendungen der Maske 3 modulo 4 das Wort 111. Bei 7 modulo 16 beginnen die Tiefen mit 11, die dritte ist mindestens 2. Eine dritte Tiefe ab 3 ergäbe $32x_3\le27x+19<32x$ für $x\ge7$, ein Widerspruch. Das Wort 112 verlangt $x\equiv7\bmod32$. Die beiden Möglichkeiten $F_{10},F_{34}$ sind 23 und 7 modulo 32. Die Periode 48 entscheidet daher den Index.

**Konsequenz.** Weder ein abgehender Block 12 noch ein eingehender Block 1 mit anschließendem 1122 ist an diesem Fibonacci-Knoten möglich. Bei gerader Eingangstiefe scheitert 1113. Die freie positive Verkettung bleibt jeweils möglich. Der Beweis setzt kein Primzahlverhalten voraus. Er gibt keinen Grund, warum eine Fluchtbahn überhaupt einen solchen Knoten besuchen müsste.
