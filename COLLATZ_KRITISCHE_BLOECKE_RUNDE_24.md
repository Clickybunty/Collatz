# Welche Abstände lässt die Gewinnbilanz zu?

**Ergebnis A.** Die Längenbedingung aus [Runde 23](COLLATZ_WACHSTUM_UND_MINIMA_RUNDE_23.md) ist für die abstrakte Blockform auch hinreichend. Sie entscheidet keine unendliche positive Bahn.

Sei $x$ positiv und ungerade, $a_i=v_2(3x_i+1)$, $x_{i+1}=U(x_i)$, $\alpha=\log_2 3$, $S_j=\sum_{i<j}a_i$ und $g_j=j\alpha-S_j$. Kritisch heißt $g_i<g_j$ für **alle** $j>i$. Gleichheit scheidet wegen eindeutiger Primfaktorzerlegung aus. Auf einer Fluchtbahn geht g nach Runde 23 gegen unendlich. Daher existieren stets weitere strikte Schwanzminima.

## Vollständiger lokaler Test

Im Block ab einem Minimum setzen wir die Uhr und g auf null. Das nächste Minimum liegt beim kleinsten Gewinn unter allen positiven Zeiten. Bei Länge l gilt also
$$
0<g_l\le g_1=\alpha-1,\qquad g_j>g_l\quad(0<j<l).
$$
Der erste Exponent muss 1 sein. Setze $s=\lfloor l\alpha\rfloor$ und $\delta_l=l\alpha-s$. Somit $S_l=s$. Ein Wort positiver Tiefen besteht den Test genau dann, wenn
$$
S_l=s,\quad 2\cdot3^l\le3\cdot2^s,\qquad
2^{s-S_j}>3^{l-j}\quad(0<j<l).
$$
Die letzte Bedingung ist zugleich die Präfixschranke $S_j<j\alpha-\delta_l$ und die negative Bilanz jedes nichtleeren echten Suffixes. Insbesondere endet jeder längere Block mit Tiefe mindestens 2. Umgekehrt sind im Wort alle inneren Punkte höher als der rechte Rand. Hängt man weitere solche Wörter an, bleiben die Ränder strikte Minima und jeder innere Punkt hat einen späteren kleineren Wert.

**Existenz für jede zugelassene Länge.** Wähle $l-1$ Einsen und zuletzt $s-l+1$. Jeder echte positive Präfixgewinn ist $j(\alpha-1)\ge\alpha-1>\delta_l$ für $l>1$, denn Gleichheit würde $(l-1)\alpha\in\mathbb Z$ verlangen. Für Länge 1 genügt das Wort 1. Damit sind exakt die Längen mit $\{l\alpha\}>\alpha-1$ ausgeschlossen. Bis 40 sind es 3, 5, 8, 10, 13, 15, 17, 20, 22, 25, 27, 29, 32, 34, 37, 39. Der Test bleibt für beliebig große l ganzzahlig ausführbar, denn s ist die Bitlänge von $3^l$ minus eins.

| l | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Wörter |1|1|0|2|0|7|30|0|113|0|525|2652|

Der [Katalog](research/visualizations/round24/blocks.csv) gibt für jedes Wort den kleinsten positiven ungeraden Start x, dessen Modul, das wirkliche Ende y und die Endklasse an. Bei Länge 4 gibt es 1113 und 1122. Ihre Starts liegen bei 79 und 71 modulo 128, ihre Enden bei 20 und 10 modulo 81. Eine zweite Enumeration wählt alle $l-1$ Trennstellen unter $1,\ldots,s-1$ und prüft unabhängig die Präfixgewinne. Beide Mengen stimmen überein.

Für ein unendliches formales Wort müssen die Randgewinne für Flucht zusätzlich divergieren. Selbst dies erzwingt keine Stabilisierung des positiven Vertreters. [Anschlüsse und Hebungen](COLLATZ_BLOCKVERKETTUNG_RUNDE_24.md)
