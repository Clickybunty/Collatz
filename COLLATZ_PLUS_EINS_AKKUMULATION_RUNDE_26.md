# Wo die einzelnen Einsen bleiben

## Zwei exakte Zerlegungen [A]

Sei $S=A_k$. Jede Eins vor dem letzten Rohwert wird noch multipliziert und geteilt. Aus der [affinen Gleichung](COLLATZ_ASYMMETRIEFORMEL_RUNDE_26.md) folgt
$$
Y_k=3^{k+1}N/2^S+E_k,\qquad
E_k=1+\sum_{i<k}3^{k-i}2^{A_i-S}.
$$
Weil $S-A_i\ge k-i$, gilt $1\le E_k\le 3(3/2)^k-2$. Der obere Wert wird bei lauter Einsen erreicht. Dieselbe Rechnung mit $Y_i=4x_i-(x_i-1)$ gibt durch wiederholtes Einsetzen
$$
2^S Y_k=4^{k+1}N-\sum_{i=0}^k4^{k-i}2^{A_i}(x_i-1).
$$
Im Induktionsschritt multipliziert man die vorige Zeile mit 4 und subtrahiert $2^{A_{k+1}}(x_{k+1}-1)$. Der erste Verlust $N-1$ trägt das Gewicht $4^k$. Für $2^S D_k$ kommt zur positiven Summe aber noch $(4\cdot2^S-4^{k+1})N$ hinzu. Dieser Term kann negativ sein.

Äquivalent gilt
$$
Y_k/(4N)=2^{2k-S}\prod_{i=0}^k\left(1-\frac{x_i-1}{4x_i}\right).
$$
Die lokalen Faktoren liegen zwischen $3/4$ (offen) und 1. Für $N>1$ und $S\ge2k$ folgt $D_k\ge4N-2^{2k-S}(3N+1)\ge N-1$. Gleichheit in der ersten Schranke verlangt $x_i=1$ für $1\le i\le k$. Die Zerlegungen sind äquivalent, die Schranke benutzt die Positivität der Zustände.

## Ordnung und Extremwerte [A]

Bei k positiven Tiefen und Summe S gilt für $0<i<k$ die scharfe Doppelungleichung $i\le A_i\le i+S-k$. Alle unteren Grenzen werden gleichzeitig durch $(1,\ldots,1,S-k+1)$ erreicht, alle oberen durch das umgekehrte Wort. Summation der geometrischen Reihen gibt für $k\ge1$
$$
3^k-2^k\le B_k\le 3^{k-1}+2^{S-k+1}(3^{k-1}-2^{k-1}).
$$
Beispiel mit Summe 3 und Länge 2. Das Wort 12 hat $B=5$, das Wort 21 hat $B=7$. Für dasselbe N sind beide nie gleichzeitig möglich. Jedes Wort besitzt jedoch eine positive Startklasse, weil 3 modulo Zweierpotenzen invertierbar ist.

Bei einer Schranke $1\le a_i\le m$ und $k\le S\le mk$ ersetzt man die Präfixgrenzen durch
$$
\max(i,S-m(k-i))\le A_i\le\min(mi,S-k+i).
$$
Aufeinanderfolgende Differenzen liegen jeweils zwischen 1 und m. Beide Randfolgen sind daher zulässig und liefern exakte Extrema durch Einsetzen in B. Ohne S genügen für die Hülle die Wörter mit konstant m bzw. 1, da jeder zusätzliche Nennerfaktor alle betroffenen positiven Summanden verkleinert. Die [Vorhersage](COLLATZ_VORHERSAGEFORMEL_RUNDE_26.md) nutzt die Lücken zwischen benachbarten Summen.
