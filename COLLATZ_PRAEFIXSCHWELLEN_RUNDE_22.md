# Runde 22 · Startabhängige Schwellen und Ganzzahligkeit

Für ungerades $n>1$ setze $\alpha=\log_2 3$, $\beta=\log_2(10/3)$ und $\beta(n)=\log_2(3+1/n)$. Ein Mindeststart bedeutet $x_i=U^i(n)\ge n$ für alle i. Diese Zusatzannahme ist für ein beliebiges Element von E nicht gegeben.

## Exakte Ganzzahlform

Aus $n(3x_i+1)\le(3n+1)x_i$ folgt durch Multiplikation
$$
n^k2^{A_k}x_k\le(3n+1)^k n,\qquad
n^k2^{A_k}\le(3n+1)^k .
$$
[`groundProduct` und `groundBudget`](formal/lean/CollatzFormal/MinimumBudget.lean) prüfen diese Aussagen. Die zweite Ungleichung ist für $k\ge1$ strikt, da $n>1$ zu $3n+1$ teilerfremd ist. Entsprechend ist $\beta(n)$ irrational. Ein rationaler Wert $p/q$ würde $2^p n^q=(3n+1)^q$ verlangen. Für $\alpha$ folgt Irrationalität aus $2^p\ne3^q$.

**FORMAL VERIFIZIERTE ÄQUIVALENZ** in `localBalance`
$$
\mathcal R=\mathbb N_{>0}
\iff
\forall n>1\text{ ungerade}\ \exists k\ge1:\ (3n+1)^k<n^k2^{A_k}.
$$
Bei universeller Rückkehr gilt die globale Überschreitung aus Runde 21 und damit die lokale, weil $\beta(n)\le\beta$. Umgekehrt müsste ein kleinstes Gegenbeispiel ungerade sein und alle seine Zustände wären mindestens so groß. Dann verbietet die Produktrechnung die verlangte Überschreitung. Die lokale Schranke ist für $n>3$ strenger für den Ausnahmestart. Sie ist als universelle Existenzforderung an ein überschreitendes Präfix leichter zu erfüllen.

## Ganzzahliger Spielraum

Mit $\eta_n=\beta(n)-\alpha$ gilt
$$
\frac1{(3n+1)\ln2}\le\eta_n<\frac1{3n\ln2},\qquad
A_k\le\lfloor k\alpha+k\eta_n\rfloor.
$$
Die Schranken folgen durch Integration von $1/(1+t)$. Mit $g_k=\lceil k\alpha\rceil-k\alpha>0$ gilt exakt
$$
k\eta_n<g_k\iff\lfloor k\beta(n)\rfloor=\lfloor k\alpha\rfloor.
$$
Insbesondere genügt $n>k/(3g_k\ln2)$. In diesem Fall ist $2^{A_k}<3^k$ und zwingend $x_k>n$. Das schließt jede Rückkehr in dieser Länge aus. Für ein ganzes Fenster bis l nimmt man das Maximum der endlich vielen symbolischen Schwellen. Die Irrationalität liefert für alle k einzeln einen positiven Abstand, keine positive uniforme Untergrenze. Schon weil $\eta_n>0$ ist, wächst $k\eta_n$ bei festem n über 1 hinaus.

Nach einem Präfix ist der nächste Exponent auf $1,\dots,\lfloor(k+1)\beta(n)\rfloor-A_k$ beschränkt. Ist die obere Grenze 1, muss der aktuelle Zustand $3\bmod4$ sein. Bei ausgeschöpftem bisherigen Budget gibt die Differenz der Bodenfunktionen 1 oder 2, bei nicht ausgeschöpftem Budget ist zusätzlicher Spielraum vorhanden. Die Folge aller Bodenfunktionsdifferenzen ist nur der Fall fortwährender Ausschöpfung.

**Strikte Trennung an einer Maske.** Das Präfix 122 erfüllt die globale Schranke, denn $5/3<\beta$. Für Mindeststarts im Zweig 12 gilt $n\equiv11\bmod16$, also $n\ge11$. Hier ist $(3+1/n)^3<32$, sodass die lokale Schranke 122 ausschließt. Direkt wäre $x_3=(27n+23)/32<n$. Dies trennt endliche Filter ohne Behauptung, dass ein Element von E mit diesem Präfix existiert.

## Rationale Approximation und weitere Verschärfung

Eine Periode ab n benötigt $0<A_k/k-\alpha<1/(3n\ln2)$. Daher gilt $n<k/(3g_k\ln2)$. Bei $2k^2<3n\ln2$ ist der vollständig gekürzte Bruch $A_k/k$ nach dem [in Runde 20 dokumentierten Legendre-Kriterium](COLLATZ_BEKANNTE_THEOREME_RUNDE_20.md) ein oberer Kettenbruchkonvergent. Die Kürzung kann seinen Nenner verringern. Es wird nicht angenommen, dass ein primitives Exponentenwort teilerfremde Länge und Summe besitzt. Für beliebig lange offene Abschnitte fehlt die untere Annäherungsrichtung.

Eine zusätzliche Schranke bei verschiedenen ungeraden $x_0,\dots,x_{k-1}\ge n$ folgt durch Sortierung. Für $W_k\le0$ gilt
$$
A_k-k\alpha\le R_k
\le\sum_{j<k}\log_2(1+1/(3(n+2j)))
\le \frac{1/n+\tfrac12\ln(1+2(k-1)/n)}{3\ln2}.
$$
Die erste obere Summe verbessert $k\eta_n$ strikt bei $k>1$. Die Integralabschätzung gilt für $k\ge1$. Sie betrifft alle Abschnitte einer injektiven Mindestbahn und den ersten Umlauf einer primitiven Periode. Beim Wiederholen einer Periode wäre die Sortierung ohne Wiederholungen unzulässig. Diese Verbesserung schließt weder Wörter mit niedrigen Summen noch alle hinreichend guten oberen Approximationen aus.
