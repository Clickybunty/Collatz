# P3 · Der fehlende Anteil an 3x

**A/B.** $d(x)=D_3(x)=(1-1/x)/3$, $q=1-3d/4$. Für $x>1$ gilt $0<d<1/3$ und $3/4<q<1$ [localLoss](formal/lean/CollatzFormal/Phase40.lean). $d'=1/(3x^2)$, $d''=-2/(3x^3)$. Bei einem Umlauf mit k verschiedenen ungeraden Zuständen und Minimum N gilt
$$k\,d(N)\le F_k=k/3-\tfrac13\sum_i1/x_i<k/3.$$
Links ist die Ungleichung strikt für k>1. Schon $x_{(r)}\ge N+2r$ für nullbasierte Ränge verbessert sie.

**B · Scharfe Schranke für erlaubte Wertemengen.** Ersetze die Rangfolge durch die aufsteigende Liste der ungeraden Nichtvielfachen von drei ab N. Aufeinanderfolgende Abstände wechseln zwischen 2 und 4. Streiche reservierte Werte R, verbotene Höhen und durch alle Positionen ausgeschlossene Primklassen. Für m freie Stellen und verbleibende Vereinigung $u_1<\cdots<u_l$ gilt
$$\sum_{r=1}^m d(u_r)\le F_k-\sum_{x\in R}d(x)\le\sum_{r=l-m+1}^l d(u_r).$$
Jeder sortierte Index liegt zwischen r und l−m+r. Bei fehlender Zulässigkeit des kleinsten m-Satzes und $l>m$ kostet der erste Wechsel mindestens $(1/u_m-1/u_{m+1})/3$. Bei l<m scheitert die Injektion.

Für positionsabhängige Mindesthöhen, gerichtete Reste und tatsächliche Tiefen schneide jede Zeile vorab. Innerhalb einer Tiefe a beträgt der Abstand mindestens $2^{a+1}$, bei gleicher t-stelliger Vergangenheit zusätzlich der Faktor $3^t$. Gruppiere nach diesen Masken und verwende die jeweilige Zahl der Vorkommen. Exakte Extrema erhält man durch Minimierung bzw. Maximierung der rationalen Kosten d über injektive Zuordnungen. Gemeinsame Potenzschichten verlangen zusätzliche lineare Gleichungen der Indikatoren. Getrennte Optimierungen sind nur äußere Schranken. [P10](COLLATZ_RUNDE40_VERTRETERWECHSEL.md) behandelt die Kopplung.
