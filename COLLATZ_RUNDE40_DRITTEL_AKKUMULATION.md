# P3.1 · Von der Summe zum Winkel

**A.** Für $x_i=U^i(N)$ gilt $F_{j+1}=F_j+d(x_j)$, $Q_{j+1}=Q_j(1-3d(x_j)/4)$ und $T_{j+1}=T_j+t(x_j)$ für $t=-\log_2 q$, $T=\Theta/360°$. Bei ungeradem N und $x_j>1$ steigen F und T strikt, Q fällt strikt. [accum und floorTurn](formal/lean/CollatzFormal/Phase40.lean) sichern auch $F_j\ge j d(N)$, $T_j\ge j t(N)$ vor einem Abstieg. Diese Größen hängen vom bisherigen Weg ab. Bei einem wiederholten Umlauf würden sie weiterlaufen.

**B · Quantitative Brücke.** Setze $z_i=3d_i/4$, $\bar z=3F_j/(4j)$ für j>0 und $V=\sum(z_i-\bar z)^2$. Auf $[0,1/4]$ hat $g(z)=-\ln(1-z)$ zweite Ableitung zwischen 1 und 16/9. Taylor um den Mittelwert, mit verschwindender Summe der linearen Terme, liefert
$$j g(\bar z)+V/2\le T_j\ln2\le j g(\bar z)+8V/9.$$
Zusätzlich $3F_j/4\le T_j\ln2\le F_j$ durch Integration von $1\le g'\le4/3$. Die Streuung ist messbar. Bei verschiedenen ungeraden Zuständen bis M gilt $|z_i-z_l|\ge|i-l|/(2M^2)$ nach Sortierung. Aus $jV=\sum_{i<l}(z_i-z_l)^2$ folgt $V\ge j(j^2-1)/(48M^4)$. Ohne M kann der Zusatz beliebig klein sein.

**C.** Falls das resultierende Intervall den Zielwert $(2k-A)\ln2$ ausschließt, scheitert die Belegung. Wird nur F vorgegeben, liefern gleiche Summen im Allgemeinen verschiedene Produkte, denn schon zwei Faktoren enthalten den Kreuzterm $z_1z_2$. Für die exakte Produktdifferenz gilt $1-Q_j=\sum_{i<j}Q_i z_i$ durch Teleskopieren. Die Größe ist positiv, aber bei Rückkehr wäre sie gerade $1-2^{A_j-2j}$, ebenfalls positiv. Die Richtung der Summanden erzwingt deshalb keinen Widerspruch.
