# Runde 28 · P2 · Zwei verschiedene Längen sind notwendig

## Vorzeichen und Verteilung · MATHEMATISCH BEWIESEN

Seien u,v Minimum- und Maximumposition einer primitiven ganzzahligen Zusatzperiode der Länge k mit Werten N,M. Die früheren Lean-Sätze liefern $M\ge2N+3$ (J06), $k\ge5$ (beyondFour) und $N\ge7$ (Minimum 3 modulo 4 und kein Vielfaches von 3). Setze $G=2^A-3^k$, $\rho=2^A/3^k$, $c=3^{k-1}$, $\delta=M-2N$. Für $0\le j<k$ seien $S_i(j)$ die Tiefensummen ab i, $d_j=S_v(j)-S_u(j)$ als ganze Zahl, $T_i(j)=3^{k-1-j}2^{S_i(j)}$, $J=\{j:d_j\ge2\}$ und $h=|J|$. Setze $f(x)=1+1/(3x)$.

Subtrahiere die doppelten Minimumsterme von den Maximumstermen. Der Index 0 liefert genau $-c$, bei Vorsprung 1 entsteht null und bei negativem oder fehlendem Vorsprung ein Verlust. Daher gilt exakt
$$
G\delta+\sum_{d_j\le0}(2-2^{d_j})T_u(j)
=\sum_{j\in J}(1-2^{1-d_j})T_v(j).
$$
Die linke Seite ist positiv. Folglich ist J nicht leer und $\beta=1-2^{1-\max_{J}d_j}$ definiert. Mit $P_i=\prod_{s<i} f(n_{v+s})$ gilt $P_0=1$, $P_k=\rho$ und $T_v(j)/(3^kM)=P_{j+1}-P_j$. Für j in J ist dieser Zuwachs $\rho(f_j-1)/\prod_{s=j}^{k-1}f_s$ mit $f_s=f(n_{v+s})$. Entfernen aller Nennerfaktoren außerhalb J vergrößert die Terme. Die verbleibende Summe teleskopiert rückwärts. Die h ausgewählten ungeraden Werte sind sortiert mindestens $N+2s$. Damit folgt die vorgeschlagene Verschärfung
$$
(1-2N/M)(\rho-1)+1/(3M)
\le\beta\rho\left(1-\prod_{s=0}^{h-1}f(N+2s)^{-1}\right).
$$
Die volle Verlustsumme darf anstelle des Nullindex verwendet werden. Auch die zeitliche Lage zählt. Für jedes $j\in J$ ist $T_v(j)/(3^kM)\le\rho f(M)^{-(k-1-j)}/(3N+1)$, da alle späteren Faktoren mindestens $f(M)$ betragen. Dies bestraft frühe isolierte Vorsprünge. Vor dem ersten positiven Beitrag folgt zudem $2^{d_j}N^2\le M^2$ am ersten Treffer j, wie im folgenden Beweis.

## h mindestens zwei · LEAN-VERIFIZIERT

[cycleTwo](formal/lean/CollatzFormal/OffsetMass.lean) gilt ohne Höhenannahme für jeden Cycle mit bezeugten globalen Extrema. Angenommen, j sei der einzige Index in J. Setze $T=T_v(j)$. Die obige Identität liefert $G\delta+c\le T$ und bei $d_j=2$ sogar $2(G\delta+c)\le T$. Die Schrittgleichung am Index j und die folgenden Schritte geben
$$
(3N+1)T\le 2^A M=(G+3c)M.
$$
Für die übrigen Minimumsterme gilt
$$
3M(GN-c)\ge(k-1)(3N+1)c\ge4(3N+1)c.
$$
Denn für $1\le i<k$ ist $2^{S_u(i)}n_{u+i}\ge3^{i-1}(3N+1)$ durch die erste Addition und alle weiteren nichtnegativen Additionen. Multiplikation mit $3^{k-1-i}$ und Summation liefern die Behauptung. Insbesondere $GN>c$.

**Fall 1.** Bei $d_j=2$ wäre $2(3N+1)(G\delta+c)\le(G+3c)M$. Die Differenz links minus rechts beträgt
$$
(6N+1)G\delta-2GN+2c-3c\delta>0,
$$
denn $GN>c$ und $\delta\ge3$. Widerspruch.

**Fall 2.** Bei $d_j\ge3$ sind sämtliche früheren Maximumsterme höchstens doppelt so groß wie die entsprechenden Minimumsterme, auch in den Offsets der Länge j. Wegen $M\ge2N$ gilt daher
$$
N\,2^{S_v(j)}n_{v+j}\le M\,2^{S_u(j)}n_{u+j}.
$$
Somit $8N^2\le M^2$, also $14N\le5M$ und $\delta\ge6$ wegen $N\ge7$. Insbesondere $4(3\delta-2)>3M$ aus $M\le7\delta/2$. Andererseits liefert $(3N+1)(G\delta+c)\le(G+3c)M$ nach Umformen
$$
(3\delta-2)(GN-c)\le(3N+1)c.
$$
Zusammen mit der unteren Restsumme folgt $4(3\delta-2)\le3M$. Auch dieser Fall ist ausgeschlossen. Damit sind mindestens zwei verschiedene Längen zwingend. Für den ersten Treffer gilt insbesondere $d_j=2$ bei $M^2<8N^2$.

## Rückkehr zu P1 · BEDINGT BEWIESEN

**Unterbrechung nach dem Ausschluss des Einzelindex.** Beginnen am Minimum und Maximum zwei zyklische Lesarten mit synchronen Schnitten $0=t_0<\cdots<t_m=k$ und gleicher Tiefensumme in jedem korrespondierenden Abschnitt, so ist $d_{t_i}=0$ für alle Schnitte. Ein Vorsprung kann nur im Inneren entstehen und ist dort genau die Differenz der lokalen Präfixsummen. Insgesamt müssen mindestens zwei innere Stellen den Vorsprung 2 erreichen. Gibt es pro Abschnitt höchstens eine, müssen mindestens zwei Abschnitte betroffen sein. Für korrespondierende Blöcke der Länge zwei bedeutet das mindestens zwei verschiedene Blockpositionen mit entsprechendem Vorsprung schon nach dem ersten Schritt. Der Test braucht weder Wiederholung noch Kontraktion, aber die Lage der Extrempositionen muss aus den Rotationszählern gesichert sein. Ein einzelner Defekt, der den einzigen E08-Treffer liefert, ist jetzt auch dann ausgeschlossen, wenn die bloße Existenzbedingung aus Runde 27 erfüllt ist.

**Fortsetzung P2.** Alle inneren Stellen sind endlich abzählbar. Man kann den Abstandstest mit der vollen Verlustsumme an allen synchronen Schnitten und dem Zeitgewicht oben verbinden. Daraus folgt noch keine mit k wachsende Anzahl von Treffern. Im rationalen Beispiel 113 sind die Vorsprünge 0,2,2. Der Test $h\ge2$ allein entscheidet die Ganzzahligkeit also nicht. Der Status für eine universell wachsende Untergrenze bleibt OFFEN.
