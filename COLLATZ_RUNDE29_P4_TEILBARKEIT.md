# Runde 29 · Nennerzeugnis aus dem gesamten gemeinsamen Stück

**MATHEMATISCH BEWIESEN.** Für ein primitives positives Tiefenwort mit $G=2^A-3^k>0$ seien $B_i$ die affinen Rotationszähler und $x_i=B_i/G$. Wegen $2^{a_i}B_{i+1}=3B_i+G$ und $\gcd(6,G)=1$ ist $g=\gcd(G,B_i)$ invariant. Also $q=G/g$, $Z_i=B_i/g$ ungerade, $x_i=Z_i/q$ und $2^{a_i}Z_{i+1}=3Z_i+q$. Gleiche Zustände würden wegen der eindeutigen Zweierbewertung dieselbe Fortsetzung und damit eine kleinere Wortperiode liefern. N und M sind hier die rationalen Extremwerte.

Seien $X<Y$ die Startzähler eines gemeinsamen Stücks der Länge L, Summe S, mit Präfixsummen $S_i$. Für die zyklische Verbindung X nach Y mit t Schritten und Summe H setze
$$F=\gcd(q,|2^H-3^t|).$$
Aus $2^HY=3^tX+qB_{\rm seg}$ folgt $F\mid Y-X$, weil zwei modulo F invertierbar ist. Die gemeinsame Fortsetzung liefert $2^S\Delta_L=3^L(Y-X)$ für die positive Enddifferenz der Zähler. Die ungeraden Endzähler erzwingen $2^{S+1}\mid Y-X$. Da F ungerade ist, teilt $2^{S+1}F$ den Startabstand. Dies ist der Inhalt von [segmentDiv](COLLATZ_RUNDE28_P3_TEILBARKEIT.md).

An jeder Zwischenstelle i ist die Zählerdifferenz genau $(Y-X)3^i/2^{S_i}$ und höchstens $q(M-N)$. Damit folgt die Verschärfung
$$
\boxed{\frac qF\ge\frac{2}{M-N}\max_{0\le i\le L}3^i2^{S-S_i}
\ge\frac{2\max(2^S,3^L)}{M-N}.}
$$
[segmentWidth](formal/lean/CollatzFormal/Neutral.lean) verifiziert die Endpunktrechnung nach Übergabe der Teilbarkeit. Der Zwischenwert folgt auch durch Anwendung der Endrechnung auf jedes Präfix mit dem zusätzlichen Zweierfaktor aus dem verbleibenden Suffix.

**BEDINGT BEWIESEN.** Ist die Breite kleiner als das Doppelte des Maximums, dann $q/F>1$. Es gibt ein $p\mid G$ mit
$$
v_p(G)-\min(v_p(G),v_p(B_0))=v_p(q)>v_p(|2^H-3^t|).
$$
Denn genau dann bleibt ein Primfaktor nach Herausnahme des ggT übrig. Damit $G\nmid B_0$. Dies ist ein hinreichendes geometrisches Zeugnis, keine Voraussetzung an die zu beweisende Nichtteilbarkeit. Für eine Prüfung allein an Wortdaten kann man $M-N=(\max B_i-\min B_i)/G$ einsetzen. Bei Gleichheit reicht die Schranke nicht.

**Gegenproben.** Bei 113 sind die Zähler 19,31,49 über 5. Mit Minimum an Stelle 0 und Maximum an 2 ist das Profil $(0,2,2)$. Die beiden Einsen geben L=1, F=1, Breite 6 und rechte Seite genau 1. Das zeigt zugleich, warum die Zweitrefferaussage nicht auf rationale Werte übertragbar ist. Bei 1123 sind die Zähler 73,133,223,179 über 47 (direkt $2^{a_i}Z_{i+1}=3Z_i+47$). Die ersten beiden Starts geben L=1, t=H=1, F=1 und Breite $150/47<6$. Das Zeugnis greift strikt.

**Rückprüfung P3 → P1.** Für jeden neutralen Lauf mit t Positionen gilt L=t−1. Bei $q=1$ ist F=1 und der Test exakt der Zwischenabstand aus [P3](COLLATZ_RUNDE29_P3_BLOCKMUSTER.md). Für $h=2,k\ge100$ und die Breite aus dem zweiten Bruch wäre $L\ge18$ und $M-N<2\cdot3^{11}$, also wäre ein solcher gemeinsamer Abschnitt mit Ganzzahligkeit unvereinbar. Die Breite wurde dort unter der ganzzahligen Annahme gewonnen. Sie gilt nicht automatisch für rationale Umläufe. Für kurze Stücke bleibt ein erzwungener Primfaktor offen.
