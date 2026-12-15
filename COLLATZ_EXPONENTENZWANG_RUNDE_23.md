# Runde 23 · Welche Tiefen bleiben auf einer Fluchtbahn möglich?

## Budget mit unbeschränktem Abstand

Sei $h_r(L)=\#\{0\le i<L:a_i=r\}$, $H_r(L)=\sum_{j\ge r}h_j(L)$ und $g_L=L\alpha-A_L$. Auf einer Fluchtbahn gilt [jetzt](COLLATZ_WACHSTUMSHOEHE_RUNDE_23.md) $g_L\to+\infty$. Für jedes L ist
$$
h_1(L)=(2-\alpha)L+g_L+\sum_{r\ge3}(r-2)h_r(L),
\qquad \sum_{r\ge2}H_r(L)=(\alpha-1)L-g_L .
$$
Die erste Gleichung in natürlichen Zahlen prüft `depthLedger`. Die zweite zählt die zusätzlichen Halbierungen oberhalb der ersten. Es folgt für jedes $r\ge2$
$$
(r-1)H_r(L)\le(\alpha-1)L-g_L,\qquad
\max_{i<L}a_i\le1+(\alpha-1)L-g_L .
$$
Zweien und höhere Tiefen zusammen dürfen höchstens den asymptotischen oberen Anteil $\alpha-1$ einnehmen. Die Einsen überschreiten $(2-\alpha)L$ um einen unbeschränkten Betrag, selbst wenn keine tiefen Abstiege mitgezählt werden. Eine Grenzhäufigkeit von genau $2-\alpha$ für die Einsen würde sowohl $g_L=o(L)$ als auch $\sum_{r\ge3}(r-2)h_r=o(L)$ erzwingen. Einzelne seltene sehr große Werte können deshalb auch bei zeitlicher Häufigkeit null relevant sein.

Für die disjunkten Abstände zwischen dem ersten und dem t-ten Auftreten von $a_i\ge r$ folgt bei nullbasierter Position $j_t$ jedenfalls $j_t+1\ge((r-1)t+g_{j_t+1})/(\alpha-1)$. Das ist eine kumulierte Aussage über die Lage des t-ten Treffers. Ein fester Mindestabstand zwischen benachbarten Treffern folgt daraus nicht. Ein Abschnitt der Länge l mit Summe S ab i verbraucht $S-\alpha l$ an Reserve, exakt $g_{i+l}=g_i-(S-\alpha l)$. Für jeden festen reellen Betrag K müssen alle hinreichend späten Abschnitte $S-\alpha l\le g_i-K$ erfüllen. Speziell $a_i\le g_i+\alpha-K$ für hinreichend große i. Die späte Reserve muss auch nach seltenen tiefen Schritten noch wachsen.

## Quantifizierter Abstand zum geometrischen Gesetz

Die [Startdichte](COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md) beträgt für jedes feste Wort $2^{-S_l}$ und für eine Tiefe $p_r=2^{-r}$. Für einen festen Abschneidewert $m\ge2$ ist der Erwartungswert von $\min(a,m)$ dort $2-2^{1-m}$. Zeitlich gilt auf der Fluchtbahn
$$
\sum_{r=2}^{m}\left(2^{1-r}-H_r(L)/L\right)
\ge 2-2^{1-m}-\alpha+g_L/L .
$$
Schon $m=3$ liefert eine positive feste Lücke $7/4-\alpha$. Also gilt für alle hinreichend großen L mindestens eine der beiden Ungleichungen
$$
H_2(L)/L\le1/2-(7/4-\alpha)/2,\qquad
H_3(L)/L\le1/4-(7/4-\alpha)/2.
$$
Auf der ungeraden Bahn sind $a\ge2$ und $a\ge3$ gerade die Klassen $1\bmod4$ und $5\bmod8$. Damit ist eine bleibende gemeinsame Abweichung bereits an kleinen festen Moduln zwingend. Welche der beiden Klassen das Defizit trägt, kann mit L wechseln. Die Startdichte dieser Klassen bleibt unverändert.

Ist $\nu$ ein koordinatenweiser Teilgrenzwert der zeitlichen Tiefenverteilungen, so ist er wegen $H_r(L)/L\le(\alpha-1)/(r-1)$ für große L eine Wahrscheinlichkeitsverteilung. Abschneiden und monotoner Grenzübergang liefern $\sum r\nu_r\le\alpha$. Für ein festes Wort w mit Kosten $c=\sum_{i<l}(a_i-1)>0$ können im Präfix höchstens $((\alpha-1)L-g_L)/c$ disjunkte Vorkommen liegen. Überlappende Vorkommen lassen sich nach der Startposition modulo l in l disjunkte Gruppen aufteilen. Keine dieser Ungleichungen behauptet Unabhängigkeit.

## Welche Muster werden ausgeschlossen?

- Eine dauerhafte Tiefe mindestens 2, eine schließlich periodische Bewertungskette und jede dauerhaft zu hohe Last disjunkter tiefer Blöcke sind ausgeschlossen.
- Ein dauerhaft wiederholter Ausgleich mit $A_{L_j}\ge\alpha L_j-K$ auf unbeschränkt vielen $L_j$ widerspricht der unbeschränkten Zunahme von g.
- Ein positiver Anteil von Zweien bleibt budgetseitig erlaubt. Beispielsweise hat das abstrakte periodische Wort 12 Mittel $3/2<\alpha$, aber wegen $2^3<3^2$ eine negative rationale Fixstelle. Es ist keine Fluchtbahn.
- Nichtperiodische formale Wörter mit Tiefe 2 an Quadratpositionen und sonst 1 haben $A_L=L+O(\sqrt L)$. Sie bestehen den asymptotischen Budgettest, werden dadurch aber nicht positiv ganzzahlig realisiert. Über die erste Quadratposition kann der Index ab 1 gewählt werden. Kein solcher Kandidat dient als Existenzbeweis.

Gleiche Höhenregeln an allen positiven Zahlen erzwingen somit eine arithmetisch sehr spezielle Zeitfolge bei Flucht. Ein Beweis, dass genau diese Abweichung unmöglich ist, fehlt.
