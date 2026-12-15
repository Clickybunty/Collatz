# Runde 21 · Halbierungstiefe und Summengesetz

## Einzelgesetz

Für $r\ge1$ bedeutet $a(n)=r$ genau $3n+1\equiv2^r\bmod 2^{r+1}$. Die Lösung ist die einzige ungerade Klasse $3^{-1}(2^r-1)$ in diesem Modul. Mit relativer natürlicher Dichte unter ungeraden Starts gilt deshalb
$$
p_r=2^{-r},\qquad P(a\le r)=1-2^{-r},\qquad P(a\ge r)=2^{1-r}.
$$
Die ersten Massen sind $1/2,1/4,1/8$. Ferner $P(a-h=r\mid a>h)=2^{-r}$ für ganzes $h\ge0$. Schon erfolgte Halbierungen ohne Erreichen der nächsten ungeraden Stelle ändern das Restgesetz unter dieser Konditionierung nicht.

**FORMAL VERIFIZIERT.** `depthDensity` beweist das Einzelgesetz als Grenzwert. `depthMean` und `depthSecond` liefern die Reihenwerte 2 und 6. Der Index 0 trägt in beiden Reihen null bei. Die Varianz ist folglich $6-2^2=2$.

**MATHEMATISCH BEWIESEN.** Für $|z|<2$ gilt
$$
G(z)=E[z^a]=\frac z{2-z},\qquad E[e^{ta}]=G(e^t)\quad(t<\ln2).
$$
Wegen $G(z)=2/(2-z)-1$ sind die faktoriellen Momente $G^{(j)}(1)=2j!$ für $j\ge1$. Das gewöhnliche Moment der Ordnung d ist $\sum_{j=1}^d {d\brace j}2j!$ für $d\ge1$, mit Stirlingzahlen zweiter Art durch Entwicklung von $a^d$ in fallende Fakultäten.

## Summen für feste Länge

Die [Klassenrechnung](COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md) ergibt für $k\ge1$ unabhängige geometrische Koordinaten. Mit $A_k=\sum_{i<k}a_i$ folgt durch Kompositionen einer ganzen Zahl
$$
P(A_k=s)=\binom{s-1}{k-1}2^{-s}\quad(s\ge k),\qquad
E[z^{A_k}]=G(z)^k,\qquad E[A_k]=2k,\quad \mathrm{Var}(A_k)=2k.
$$
Bedingt auf $A_k=s$ sind alle positiven Kompositionen gleich gewichtet. Die Koordinaten sind dann im Allgemeinen abhängig. Zum Beispiel bestimmt nach Festlegung der ersten $k-1$ die Summe die letzte eindeutig. Eine zusätzliche Bindung an Schließung oder Primitivität ändert die Auswahl nochmals.

Für ganzes $b\ge0$ ist
$$
P(A_k\le b)=2^{-b}\sum_{j=k}^b\binom bj.
$$
Die Wartezeit bis zur k-ten Eins in den Bits nach der Startparität ist höchstens b genau bei wenigstens k Einsen. Das Komplement liefert die obere Flanke. Für $\epsilon>0$ ist die exakte zweiseitige Abweichungsmasse $F_k(\lfloor(2-\epsilon)k\rfloor)+1-F_k(\lceil(2+\epsilon)k\rceil-1)$ mit $F_k(b)=0$ für $b<k$.

Für $s>1$ setze
$$
I(s)=s\ln2+(s-1)\ln(s-1)-s\ln s .
$$
Mit $z=2(s-1)/s$ ergibt Markov auf $z^{A_k}$ die Schranke $(G(z)/z^s)^k=e^{-kI(s)}$ für $A_k\le sk$ bei $1<s<2$ und $A_k\ge sk$ bei $s>2$. Bei $s=1$ ist die untere Masse exakt $2^{-k}$. Das Minimum von I liegt allein bei 2, da $I'(s)=\ln z$, $I''(s)=1/(s(s-1))$. Der Entropieterm ist derselbe wie in R06. Hier steht er im Exponenten der Startdichte. Dort begrenzt er eine Fensterzahl auf einer einzelnen Periode.

## Mittelwerte über tatsächliche endliche Startintervalle

Das Verteilungsgesetz allein würde die Konvergenz unbeschränkter Momente nicht garantieren. Hier gilt sie für jedes feste k und jede feste Momentordnung. Für $1\le n\le2X-1$ ist $U(x)\le2x$, folglich $a_i\le\log_2(3\cdot2^i(2X-1)+1)$ und $A_k\le L_X=O_k(\ln(2X))$. Wähle als $L_X$ die aufgerundete Summe dieser oberen Grenzen. Bis dahin gibt es $\binom{L_X}k$ Wörter. Jedes hat absoluten Häufigkeitsfehler höchstens $1/X$. Für $A_k^d$ ist der summierte Fehler höchstens $L_X^d\binom{L_X}k/X\to0$. Der Rest der theoretischen Reihe verschwindet wegen exponentiell abfallender Massen. Das Argument gilt auch für Koordinatenmomente. Es liefert keine uniforme Aussage bei beliebig mit X wachsendem k.

**Grenze.** Die Summenformel ist ein Dichtesatz für jedes feste k. Auf dem Haarraum folgt aus summierbaren Abweichungen per Borel–Cantelli fast sicher $A_k/k\to2$. Bei natürlicher Dichte gibt es keine entsprechende allgemeine abzählbare Vereinigungskontrolle. Die [Übertragungsfrage](COLLATZ_UNENDLICHES_WACHSTUM_RUNDE_21.md) bleibt eigenständig.
