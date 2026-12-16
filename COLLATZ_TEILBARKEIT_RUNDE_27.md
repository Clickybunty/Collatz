# Runde 27 · Lokale Marken und globale Ganzzahligkeit

## Die gesamte Vorgängerkette

Sei N positiv ungerade, $N>1$, $a\ge2$ und $T=2^aN$. Dann ist $M_a=(T-1)/3$ genau dann ganzzahlig, wenn $(-1)^aN\equiv1\bmod3$. In diesem Fall ist $M_a$ ungerade, größer als N und $v_2(3M_a+1)=a$. Aus $4T-1=4(T-1)+3$ folgt $M_{a+2}=4M_a+1$. Ein zyklischer Vorgänger muss selbst Bild sein, also $3\nmid M_a$. Dies ist äquivalent zu $v_3(T-1)=1$, also $T\equiv4,7\bmod9$. Für N modulo 9 ergibt sich durch die Potenzenfolge $1,2,4,8,7,5$ folgende Tabelle.

| N mod 9 | a mod 6 |
|---|---|
| 0,3,6 | keine |
| 1 | 2,4 |
| 2 | 1,3 |
| 4 | 0,2 |
| 5 | 3,5 |
| 7 | 0,4 |
| 8 | 1,5 |

Für $r\ge2$ durchläuft $2^aN$ bei $3\nmid N$ alle Einheiten modulo $3^r$ mit Periode $2\cdot3^{r-1}$. Denn $4=1+3$ und das Kubieren von $1+3^ju$ mit $3\nmid u,j\ge1$ erhöht die Bewertung der Differenz zu 1 genau um eins, wie Ausmultiplizieren zeigt. Potenzieren mit einem zu 3 teilerfremden Exponenten ändert sie nicht, und ungerade Zweierexponenten liefern nicht einmal 1 modulo 3. Die Ordnung ist damit gleich der Einheitenzahl. Die oben zugelassenen T sind $4+9j,7+9j$ mit $0\le j<3^{r-2}$. Das gibt 6 von 18 Exponentenklassen modulo der Ordnung für 27 und 18 von 54 für 81. Ohne vorgegebene Vorgeschichte gibt es dadurch keine weitere Ausdünnung.

Bei einer festgelegten Geschichte von s Schritten **bis zu** $M_a$ mit Summe L und Offset B folgt aus $2^LM_a=3^s x+B$
$$
2^aN\equiv1+3\cdot 2^{-L}B\pmod{3^{s+1}}.
$$
Damit bleibt genau eine Exponentenklasse modulo $2\cdot3^s$ für diese Kongruenz. Für s=2 bzw. 3 liefert das den Test modulo 27 bzw. 81. Umgekehrt lässt sich ohne festgelegte Tiefen jede endliche Rückwärtskette von 3-Einheiten durch die Tabelle fortsetzen, sogar streng wachsend nach hinten durch Wahl großer Exponenten. Diese Freiheit sagt nichts über das Erreichen durch die eindeutige Vorwärtsbahn aus.

**Abstand ohne vorausgesetzte Verfehlung.** Wenn $b=a_k\ne a$, liefert Ausklammern $\Delta\ge2^{\min(a,b)}$ mit exakter Zweierbewertung. Für $k\ge1$ gilt außerdem $\Delta\ge\min_{r\in\{4,16\},j\in\mathbb Z}|T-r-18j|$ wegen der möglichen Rohwerte modulo 18. Bei passender Klasse kann die rechte Seite null sein. Auf der Vorwärtsseite fixiert ein Wort der Summe L den Start modulo $2^{L+1}$ durch $3^s x+B\equiv2^L\bmod 2^{L+1}$. Diese beiden Tests überleben das Teleskopieren der Quotienten.

## Bilanz, Approximation und kurze Perioden

Sei k die kleinste ungerade Periode. Multiplizieren der exakten Schritte und Kürzen der positiven Zustände gibt
$$
2^{A_k}=\prod_{i<k}(3+1/n_i),\qquad A_k-k\alpha=\sum_{i<k} c(n_i),
$$
mit $\alpha=\log_2 3$ und $c(x)=\log_2(1+1/(3x))$. Daher $3^k<2^{A_k}\le(3+1/N)^k<4^k$ und $k\alpha<A_k<2k$. Bei verschiedenen Zuständen und $k>1$ ist auch die mittlere obere Grenze strikt. Das Minimum wächst, also $a_0=1$, $N\equiv3\bmod4$, und $3\nmid N$, mithin $N\ge7$.

Für jede echte Präfixlänge j gilt $2^{A_j}=(N/n_j)\prod_{i<j}(3+1/n_i)<(22/7)^j$. Damit $A_1=1,A_2\le3,A_3\le4$ soweit echt. Für die Vollperiode beschränkt zunächst nur $3^k<2^A<4^k$ die Summe. Die folgenden Wörter sind sämtliche nach diesen ersten Tests verbleibenden Kandidaten. Der Test ist notwendig, er behauptet keine Bahnexistenz.

| k | A | Wörter am Minimum | G | B in gleicher Reihenfolge |
|---|---|---|---|---|
| 1 | keine | – | – | – |
| 2 | keine | – | – | – |
| 3 | 5 | 113, 122 | 5 | 19, 23 |
| 4 | 7 | 1114, 1123, 1213 | 47 | 65, 73, 85 |

Für k=1 liegt keine Zweierpotenz zwischen 3 und 4, für k=2 keine zwischen 9 und 16. Bei k=3 erzwingt $1+a_1\le3$ die angegebenen Wörter, bei k=4 zusätzlich $a_1+a_2\le3$. Die letzte Tiefe ist der Rest und jeweils mindestens 2. Einsetzen in $B_{j+1}=3B_j+2^{A_j}$ ergibt die Tabelle. Kein Quotient B/G ist ganzzahlig. Unabhängig davon sind $22^3<32\cdot7^3$ und $22^4<128\cdot7^4$ bereits ausreichend. Lean prüft den zweiten Weg. Die Kurzfälle sind auch durch stärkere Literatur abgedeckt, etwa [Hercher, JIS 2023](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html), da die Zahl der lokalen Minima höchstens k ist.

Für **beliebiges k** bleibt mit dem [Fenstersatz](COLLATZ_FENSTER_RUNDE_27.md) für jedes teilerfremde p,q mit $q>0$ das ganzzahlige Intervall
$$
\lfloor k\alpha\rfloor+1\le A_k\le
\min(2k-1,\lfloor k(\alpha+F_{p,q}(N))\rfloor).
$$
Die untere Ganzzahllücke ist $1-\{k\alpha\}$. Ist sie größer als $kF_{p,q}$, scheidet die Klasse aus. Für festes N ist aber sogar $F_{p,q}\ge c(2N)>0$ für alle p,q, also reicht dieser Test allein für große k nicht. Bei $k^2 F_{p,q}<1/2$ ist der gekürzte Bruch $A_k/k$ nach dem Legendre-Kriterium ein Kettenbruchkonvergent, denn sein Fehler ist kleiner als $1/(2k^2)$ und sein Nenner höchstens k. Die Zusatzbedingung ist nicht allgemein gesichert. Ohne diese Bedingung gibt [matveev23](formal/lean/CollatzFormal/Logarithms.lean) für $\kappa$ wie dort definiert
$$
e^{-\kappa(1+\ln(2k))}<2^{A_k}/3^k-1\le 2^{k F_{p,q}}-1.
$$
Auch diese Verbindung liefert keine universelle Trennung.

## Wie viele unausgeglichene Längen verlangt E08?

Seien u,v Positionen des Minimums N und des Maximums M. Setze $S_i(j)=A_{i+j}-A_i$ bei periodischer Fortsetzung,
$J=\{0\le j<k:S_v(j)\ge S_u(j)+2\}$, $h=|J|$ und $P=2^{A_k}/3^k>1$. Wegen [J06](formal/lean/CollatzFormal/Extremes.lean) ist $M\ge2N+3$. Definiere
$$
R_*=\left[1-(1-2N/M)(1-1/P)\right]^{-1}>1,\qquad
f(x)=1+1/(3x).
$$
Dann gilt die quantitative Bedingung
$$
\boxed{\quad \prod_{j=0}^{h-1} f(N+2j)\ \ge R_*.\quad}
$$
Insbesondere $h\ge\lceil\ln R_*/\ln f(N)\rceil$. Ein Wort mit zu wenigen solchen Längen scheidet aus. Die Größen M,N dürfen im Worttest durch die extremalen Rotationsquotienten ersetzt werden, da jede ganzzahlige Realisierung genau diese Werte hätte.

**Beweis.** Setze $T_i(j)=3^{k-1-j}2^{S_i(j)}$. Außerhalb J gilt $T_v(j)\le2T_u(j)$. Summieren liefert
$$
G(M-2N)=B_v^\circ-2B_u^\circ\le\sum_{j\in J} T_v(j).
$$
Dies ist der Kern von Lean-Satz excess27. Mit $P_j=\prod_{r<j}f(n_{v+r})$ gilt $2^{S_v(j)}n_{v+j}=3^j M P_j$ und damit $T_v(j)/(3^kM)=P_{j+1}-P_j$. Also
$$
(1-2N/M)(P-1)\le\sum_{j\in J}(P_{j+1}-P_j)
\le P\left(1-\prod_{j\in J} f(n_{v+j})^{-1}\right).
$$
Für die letzte Ungleichung schreibe jeden Summanden als $P(f_j-1)/\prod_{r\ge j} f_r$ mit $f_r=f(n_{v+r})$ und $r<k$. Entferne alle Nennerfaktoren außerhalb J. Die vergrößerten Terme teleskopieren rückwärts. Umstellen liefert die Untergrenze $R_*$. Die ausgewählten Zustände sind verschiedene ungerade Zahlen, sortiert mindestens $N,N+2,\ldots$, womit die Behauptung folgt. Noch schärfer darf man die ersten h ungeraden Nichtvielfachen von 3 ab N einsetzen.

**Reichweite.** Für h=0 entsteht sofort ein Widerspruch. Das betrifft insbesondere die rationale Grenzfamilie im Fenstersatz, denn Differenzen zweier abgerundeter linearer Präfixe ergeben bei gleicher Länge nur Boden oder Decke desselben Werts. Allgemein kann die aufgerundete Grenze bei 1 bleiben. Eine mit k zwangsläufig wachsende Anzahl ist damit nicht bewiesen.
