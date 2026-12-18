# P6 · Exponentenhöhen und Übergangskosten

Verwende $\alpha=\log_2 3$, $h_i=\lfloor i\alpha\rfloor$, $t_i=h_i-A_i$, $e_i=2^{h_i}/3^i$. Der Defekt ist ganzzahlig mit Vorzeichen. Vor dem ersten Koeffizientenschnitt gilt $t_i\ge0$. Aus der affinen Rekursion folgt
$$r_i=e_i2^{-t_i},\quad r_i x_i=N+c_i,\quad c_i=\frac13\sum_{j<i}r_j,\quad 1/2<e_i\le1.$$
Für festes T und $t_i\le T$ gilt daher $x_i<2^{T+1}(N+c_i)$. Hier ist N der tatsächliche Start. Die [Kompensationsgrenze](COLLATZ_RUNDE42_KOMPENSATION.md) ersetzt bei verschiedenen Quellen und globaler Mindesthöhe N das frühere $N+i/3$ durch $N\exp((H(J)+E(J))/3)$. Für Präfixe eines einzelnen Umlaufs genügt H(J) ohne Randterm. Alle zu zählenden Präfixe benutzen dasselbe J.

## B · Wie viele niedrige Schichten sind möglich?

Liegt die gesamte Kehrwertmasse der betrachteten Quellen unter oder auf W, dann gilt zugleich
$$\#\{i<k:t_i\le T\}\le 2^{T+1} N\exp(W/3)W.$$
Denn jeder der gezählten Punkte hat Kehrwert größer als der Kehrwert der gemeinsamen Höhenobergrenze. Wird die Menge leer, gilt die nichtstrikte Fassung weiterhin. Eine zweite Grenze liefert $c_k\le N(\exp(W/3)-1)$ unmittelbar durch $r_i>2^{-T-1}$ an jeder gezählten Stelle. Also ist die Anzahl höchstens $3\cdot2^{T+1}N(\exp(W/3)-1)$. Für eine injektive unendliche Bahn mit Start n und kleinerem Minimum setze in der Formel n für N und berechne W an der wirklichen Mindesthöhe. Jede feste Defektschicht wird nur endlich oft besucht. Das ergibt $t_i\to+\infty$, passend zu gainEscape und [Runde 23](COLLATZ_WACHSTUMSHOEHE_RUNDE_23.md).

Für einen hypothetischen Zyklus ab $N\ge2^{62}$ gilt im einzelnen Umlauf nach dem rechnerisch gestützten Test $\exp(W/3)<2$. Dann $x_i<2^{T+2}N$ für $t_i\le T$. Eine gemeinsame Fensterhöhe $b=\mathrm{bit}(N)+2$ genügt für alle Stellen mit t=0. Diese Wahl hängt nicht von der Länge ab. Das ist eine zusätzliche Eingabe für [windows](COLLATZ_RUNDE42_FENSTERZAEHLUNG.md).

## Kosten

Es gilt $t_{i+1}-t_i=h_{i+1}-h_i-a_i$ mit erster Differenz eins oder zwei. Eine Erhöhung um eins verlangt Tiefe eins und einen Zweiersprung von h. Eine Verringerung um d>0 verlangt $a_i=d+h_{i+1}-h_i$. Der Ausgangspunkt erfüllt dann $3x_i+1\equiv2^{a_i}\bmod2^{a_i+1}$, der Zielpunkt $2^{a_i}x_{i+1}\equiv1\bmod3$. Ein weiterer ungerader Vorgänger von $x_i$ verbietet die entsprechende Kongruenz modulo 9. Ein Anstieg von null bis T kostet mindestens T Schritte. Bei jedem neuen Niveau $u=0,\ldots,T-1$ kostet der erste Ausgang mindestens $2^{-u-1}/3$ in c, insgesamt mehr als $(1-2^{-T})/3$ bei T>0. Dieser Mindestpreis bleibt bei wachsendem T beschränkt. Ein einzelner großer Abstieg der Defekthöhe ist dadurch nicht ausgeschlossen.

Die beiden Zählungen liefern obere Grenzen für häufige niedrige Besuche. Es fehlt eine unabhängige untere Besuchszahl, die auch bei seltenen, tiefen Rücksprüngen genügt. Die Forderung $t_k=-1$ unter der Ein-Bit-Schranke erzwingt alleine keine solche Häufigkeit.
