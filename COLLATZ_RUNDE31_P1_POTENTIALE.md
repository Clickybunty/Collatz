# Runde 31 · Lemma A

**MATHEMATISCH BEWIESEN.** Verwende $k\ge3$, $D=\{1,2\}$, allgemeiner $1\in D\subset[1,k-1]$. Tiefen $a_i>0$, $A=\sum a_i$, $G=2^A-3^k>0$. Indizes auf $\mathbb Z/k$, auch beim Lesen über null. In der linearen Relaxation fordern wir Nullsumme der ersten Differenzen, die folgenden Sehnengleichungen und Transport nur bei gleicher Tiefe.

## Potential und Projektion

Setze $z_0=0$, $z_i=\sum_{j<i}d_j^1$. Wegen der Nullsumme ist die Fortsetzung periodisch. Die Rekursion erzwingt jeden Wert eindeutig und erhält gerade Ganzzahligkeit. Teleskopieren ergibt
$$d_i^s=z_{i+s}-z_i=\sum_{j<s}d_{i+j}^1,\qquad d_i^2=d_i^1+d_{i+1}^1.$$
Umgekehrt liefert jedes normierte Potential solche Daten. Das gilt auch für $s=0,k$ mit Wert null und für mehrere Umläufe. Für $g=\gcd(k,s)$ schließen genau g Bahnen nach je $k/g$ Schritten. Die Summe ab b ist $z_{b+(k/g)s}-z_b=0$. Dies erfasst auch den Gegenpunkt bei geradem k und $s=k/2$, wo Gegenrichtungen Negative sind. Bei k=3 ist 2 bereits die Gegenrichtung zu 1. Bei k=2 gibt es nur 1, bei k=1 keine echte Sehne. Ohne 1 müsste man alle Wegsummen auf dem Verschiebungsgraphen kontrollieren und je Zusammenhangskomponente eine Konstante festlegen.

Für einen primitiven Zyklus ist $z_i=x_i-x_0$. Je Lauf ab b mit L gleichen Schritten, Endminimum m und Präfixsummen $S_i$ erzwingt [cycleRun](formal/lean/CollatzFormal/ShiftRuns.lean)
$$d_{b+i}^s=2^{m+S_L-S_i}3^i n_R,\quad 0\le i\le L,\quad n_R\text{ ungerade}.$$
Die Primitivität verhindert einen endlosen Gleichlauf, denn eine gleiche Vollrotation bestimmt denselben affinen Fixpunkt. Bei L=0 bleibt die Endbewertung. Die Positionen vom ersten Start nach einer Ungleichheit bis zur nächsten Ungleichheit einschließlich partitionieren den Kreis. Summieren je Bahn liefert genau coupled mit einer belegten Spalte pro Position. Vorzeichen bleiben im Lauf konstant. Bei einem Teilstück der Länge l mit Summe H gilt für geordnete Start- und Endpaare $2^H(j-i)=3^l(y-x)$. Aus $2^{H+1}F\mid y-x$ folgt bei beidseitiger Breite W nach [segmentWidth](formal/lean/CollatzFormal/Neutral.lean) $2\max(2^H,3^l)F\le W$. Beim ganzen Lauf ist $F=2^{m-1}|n_R|$, bei Teilstücken werden die übrigen Faktoren mitgenommen. Der maximale Koeffizient darf im Inneren liegen. Projektion erhält alle diese Bedingungen. Die Umkehrung scheitert in [P5](COLLATZ_RUNDE31_P5_FAMILIEN.md).

## Dimension

Verbinde i mit i+s bei $a_i=a_{i+s}$, ungerichtet, einschließlich isolierter Knoten. Bezeichne die Komponentenabbildung mit p und ihre Zielgröße mit c. Der Defekt $Bz(i)=2^{a_i}z_{i+1}-3z_i$ hat auf einer Kante genau dann gleiche Werte, wenn $2^{a_i}d_{i+1}^s=3d_i^s$. Entlang von Wegen ist das äquivalent zu $Bz=f\circ p$. Aus $Bz=0$ folgt $2^{S_i}z_i=3^iz_0$ und $Gz_0=0$. Damit ist B über den Rationalen bijektiv. Die Lösungen vor Normierung sind exakt $B^{-1}(f\circ p)$, injektiv in f wegen Surjektivität von p. Auswertung bei null ist surjektiv, denn für die konstante Lösung t genügt $f(p(i))=(2^{a_i}-3)t$. Rang-Nullität gibt **c−1**. Die Sehnendarstellung verliert keine weitere Dimension. Algebraisch reicht $G\ne0$, für die Höhen benötigen wir Positivität.

Jede neue Verschiebung senkt die Dimension um die Zahl erfolgreicher Vereinigungen zuvor verschiedener Komponenten. Ein bloßer Zyklusschluss im Graphen senkt sie um null. Genauer in [P6](COLLATZ_RUNDE31_P6_EXTERNE_ERWEITERUNGEN.md). Die Aussage vergleicht Räume in denselben Potentialkoordinaten, keine Produkte unabhängiger Einzelmatrizen.

**WIDERLEGT** ist die Folgerung, gleicher Rang erhalte jede ganzzahlige Belegung. Bei 1324 sind alle Tiefen verschieden, c=4 für beide Graphen. Die erste Zeile $(18,-4,-12,-2)$ erfüllt Nullsumme und alle exakten Endbewertungen. Das gerade Potential $(0,18,14,2)$ hat Breite 18. Bei i=1 wäre die Sehne −16, verlangt ist Bewertung 3. Allgemein muss für benachbarte Werte $4a,4b$ und gefordertes $8d$ mit d ungerade $a+b\equiv2\bmod4$ gelten. Dieses Beispiel isoliert die Bewertung, es ist kein Höhenkandidat. Auch die zusätzlichen Paarintervalle können vorher zulässige Summen abschneiden. Bei bereits global geforderter Spanne bewirkt die gleiche reine Breitenschranke für neue Sehnen nichts.

[Lean und Abgrenzung](COLLATZ_RUNDE31_LEAN_PRUEFUNG.md) · [Matrix](COLLATZ_RUNDE31_P3_GANZZAHLIGE_MATRIX.md)
