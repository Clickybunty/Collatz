# Runde 16 · Nennertests aus der tatsächlichen Rangpermutation

[Modelle und Bestand](COLLATZ_UNIVERSALITAET_RUNDE_16.md) · [Höhenbeweise](COLLATZ_SYNERGIEN_RUNDE_16.md)

In R sei $N>1$, $D>0$, $g=\gcd(D,B)$, $q=D/g$, $x_i=z_i/q=B^{(i)}/D$. Die Zähler $z_i$ sind ungerade und zu q teilerfremd. Wir verwenden die Zeitindizes i und die sortierte Liste $y_1<\dots<y_k$ getrennt. Bezeichne den Zeitindex von $y_j$ mit $i_j$, die Ranglücken mit $G_j=y_{j+1}-y_j$ und die entsprechenden Zählerdifferenzen mit $D G_j$.

## T06 · Vollständige Nennerinformation in erzwungenen Rangintervallen

**BEWIESEN in R mit $N>1$.** Bei jeder aufsteigenden Kante vom Rang a zum Rang b gilt
$$
 \operatorname{kgV}_{a\le j<b}\operatorname{den}(G_j)=q,\qquad
 \gcd(D,DG_a,\ldots,DG_{b-1})=g.
$$
Für jede Primzahlpotenz $p^e\Vert q$ müssen mindestens $\lceil r/C\rceil$ verschiedene Ranglücken den vollen Faktor $p^e$ im gekürzten Nenner tragen. Hier ist r die Zahl der Anstiege und C die maximale Zahl der aufwärts querenden Kanten an einem Schnitt. Genauer gilt mit $J_p=\{j:p^e\mid\operatorname{den}(G_j)\}$
$$
 \sum_{j\in J_p}c_j\ge r.
$$

**Aktivierung durch N05–N06 und S01.** Aus $W_{ht}=\min(h,t)-\#\{j\le t:\pi(j)\le h\}$ erhält man durch gemischte erste Differenzen von $\min(h,t)-W_{ht}$ die Indikatoren $\mathbf1_{\pi(t)=h}$. Diese Rekonstruktion benutzt nur die tatsächliche Permutation. Die Summenformel N06 für Intervalle ist mit denselben Kanten zu lesen. Für die Lücke j nimm die positive zeitliche Verbindung $i_j\to i_{j+1}$ modulo k mit Zeile $(l_j,H_j)$ aus Länge und Halbierungssumme. Diese Zeilen müssen aus den tatsächlichen Exponenten stammen. Die reine Rangmatrix liefert die Richtung, aber allgemein keine exakte Abstiegsbewertung.

Die Summe der Zeilen über $a\le j<b$ ist $(1,1)+n(k,A)$ mit $n\ge0$. Denn die Wege lassen sich in der Reihenfolge der Ränge an den Zeitendpunkten verketten und enden genau einen Zeitschritt nach dem Ausgangspunkt modulo k. Der einfache Schritt ist ein Anstieg. Also enthält das ganzzahlige Gitter aus S01 einschließlich Periodenzeile immer $(1,1)$. Ein in allen Lücken verborgener Teiler h müsste $3\equiv2\bmod h$ erfüllen. Folglich $h=1$. Dies aktiviert die Gitteraussage von S01 ohne die Hilfsannahme über kleine Minoren.

**Unabhängige Kontrolle.** Die Lücken summieren sich zu $(x_{i_a}+1)/2$ mit Nenner q, da q ungerade und $\gcd(z_{i_a},q)=1$. Alle Lückennenner teilen q. Das beweist die erste Gleichung erneut. Für die zweite gilt $\operatorname{den}(G_j)=D/\gcd(D,DG_j)$. Jede Anstiegskante benötigt somit mindestens eine Lücke mit dem vollen jeweiligen Primzahlanteil. Zählt man die Paare aus Kante und getroffener Lücke, erhält man die gewichtete Grenze und mit $c_j\le C$ die Anzahl.

**Zusätzliche Rangbindung.** Innerhalb jedes solchen Intervalls ist für $p\mid q$ das Minimum der Bewertungen $v_p(DG_j)$ genau $v_p(g)$, weil $v_p(D)>v_p(g)$. Die Summe der entsprechenden $DG_j/p^{v_p(g)}$ ist sogar von null verschieden modulo p, da der ganze Anstiegsabstand q erkennt. Die Minimalglieder dürfen sich dort nicht vollständig aufheben. Unter Z ist $g=D$ und jede Ranglücke eine gerade ganze Zahl. Für eine einzelne Schwelle mit $c_h>1$ muss die Lücke h jedoch nicht alle Primzahlen tragen. Verschiedene Primzahlen können verschiedene Lücken benutzen.

**Gemeinsame Wirkung mit Q01, Q02 und R03.** Für eine Kante des Typs V in S02 zwischen zwei Anstiegsstarts liefert dieselbe Summation der Lücken die Zeile $(2,3)$ modulo $(k,A)$, also wieder $h=1$ wegen $3^2-2^3=1$. Die R03-Garantie benötigt $N\ge7$. Bei einem wiederholten Paar aus T05 sind die Anstiegsintervalle gleichzeitig belegt. Q02 skaliert dessen Startdifferenzen, während T06 die Lücken zwischen jedem Start und seinem eigenen Ziel testet. Das sind verschiedene Verbindungen. Weder Q01 noch das gemeinsame Überqueren allein setzt den Nenner einer Differenz zwischen zwei Starts fest.

## T07 · Zwei Messungen am Extrempaar

**BEWIESEN in R.** Sei $(d,H_d)$ der tatsächliche Weg vom Minimum zum Maximum. Setze $X=M-N$, $\delta=M-2N$. Dann
$$
 \operatorname{den}(X)=\frac q{\gcd(q,3^d-2^{H_d})},\qquad
 \operatorname{den}(\delta)=\frac q{\gcd(q,3^d-2^{H_d+1})}.
$$
Die beiden Kürzungsfaktoren sind teilerfremd. Daher
$$
 \operatorname{kgV}(\operatorname{den}(X),\operatorname{den}(\delta))=q,
 \qquad\gcd(D,DX,D\delta)=g.
$$

**Beweis.** Nach 02 ist $2^{H_d}z_d=3^dz_0+q B_d$. Subtrahiere $2^{H_d}z_0$ beziehungsweise $2^{H_d+1}z_0$ und nutze, dass $2z_0$ modulo q invertierbar ist. Ein gemeinsamer Teiler der beiden Kürzungen teilte die Zweierpotenz ihrer Differenz und wäre ungerade. Also ist er eins. Alternativ ist $X-\delta=N$ bereits von vollem Nenner. Die ggT-Form folgt wie in T06. Bei $q>1$ und $p^e\Vert q$ kann höchstens einer der beiden Abstände auch nur einen Faktor p verlieren.

**Reichweite.** Die gemeinsame Ganzzahligkeit ist eine Äquivalenz zu G03. Die Aufteilung je Primzahl verfeinert diese Aussage. Der Wert $2N$ selbst ist in Z der letzte gewöhnliche Vorgänger und kein zusätzlicher ungerader Rang. Unter Z gelten wegen A02 und B02 die Klassen $\delta\equiv3$ bzw. $7\bmod12$ für $N\equiv7$ bzw. $11\bmod12$. Zusammen mit K02, M04 und T03 gilt
$$
 \delta\ge15,\quad \delta\ge\sqrt N/2,\quad \delta>cN,\quad
 \delta\ge (T/3)k^{1/\theta(A/k)}-N
$$
mit T aus P10 und c aus T03. Die letzte Grenze ist S05 mit $X=N+\delta$. Die endlichen Bewertungen aus N01, M04 gelten im dortigen engen Bereich weiter. Der in N02 untersuchte Familienfall $M/N\to2$ ist durch T02 ausgeschlossen. In R kann $\delta$ sogar negativ sein, wie die affine Schleife aus dem [Gegenbeispiel zu J06](FALSIFIKATION_EXTREMWERTSATZ_RUNDE_12.md) zeigt.

## T08 · Was bei fehlender vollständiger Paarerkennung bleiben muss

**BEDINGT BEWIESEN für R mit $N\ge7$.** Sei e das kgV der gekürzten Nenner aller Differenzen zwischen Starts desselben geordneten Exponentenpaares. Angenommen $h=q/e>1$. Dann gelten gleichzeitig folgende Einschränkungen.

1. Kein Dreierlauf aus Einsen und keiner aus Zweien kommt vor. Für jedes $a\in\{1,2\}$ haben sämtliche maximalen a-Läufe, die unmittelbar links und rechts vom jeweils anderen binären Buchstaben begrenzt werden, dieselbe Länge, falls sie vorkommen.
2. Sei $m=\#\{i:a_i\ge3\}$. Dann ist $m>0$ und mit $L=M/N$ gilt
$$
 k\le m\left(7+4\ln L/\lambda\right),\qquad
 \lambda=\min\{\ln(9/8),\ln(32/(3+1/N)^3)\}>0 .
$$
Insbesondere aktiviert eine Verletzung dieser Grenze den vollständigen gemeinsamen Paartest. Für eine Familie beschränkter relativer Höhe mit $m=o(k)$ gilt schließlich $e=q$.

**Beweis.** Ein Dreierlauf würde gleiche Paare mit Startabstand eines Schrittes liefern. Nach R02 hat der Abstand bei Exponent 1 oder 2 vollen Nenner. Damit bleiben nur Lauflängen eins und zwei. Zwei verschiedene Längen mit identischen Flanken liefern parallele Kanten im Graphen S04 mit alternierender Summe eins. Das ergäbe $h\mid3-2^a=\pm1$. Der rein binäre Fall ist unmöglich unter dieser Annahme, weil R04 bei $k>4$ greift. Die Länge $k\ge5$ folgt auch in R bei $N\ge7$ aus $3/2<A/k<5/3$ und $k=3(2A-3k)+2(5k-3A)$.

Trenne nun an den m größeren Symbolen. In jeder dazwischenliegenden binären Strecke entferne den ersten und letzten maximalen Lauf, zusammen höchstens vier Zeichen, gegebenenfalls die ganze Strecke. Die inneren Läufe alternieren mit festen Längen eins oder zwei je Symbol. Von einem Rest mit ungerader Laufzahl entferne noch den letzten Lauf, höchstens zwei Zeichen. Die übrigen vollständigen Laufpaare haben je höchstens vier Zeichen. Ein solches Paar mit i Einsen und j Zweien multipliziert den Zustand um
$$
 \frac{\prod_{\rm Paar}(3+1/x)}{2^{i+2j}}.
$$
Bei $i\ge j$ ist dieser Faktor mindestens $9/8$, da $(3/2)^i(3/4)^j\ge9/8$. Bei $i<j$ gilt zwingend $i=1,j=2$ und der Faktor ist höchstens $(3+1/N)^3/32<1$. Alle Paare der Strecke haben dieselbe Richtung, auch wenn sie mit dem Zweierlauf beginnen. Somit gibt es höchstens $\ln L/\lambda$ vollständige Laufpaare. Jede binäre Strecke hat höchstens $6+4\ln L/\lambda$ Zeichen. Zusammen mit den m Trennzeichen ergibt sich die angegebene Grenze.

**Gegenprüfung.** Die beiden Randläufe können andere Flanken haben. Darum werden sie vor der Anwendung von S04 entfernt. Das Ergebnis ist ein Erkennungssatz, kein Ausschluss des ganzzahligen Modells. Bei $q=1$ ist $e=q$ bereits trivial. Die Hypothese $h>1$ betrifft ausschließlich rationale Schleifen. Ein positives Verhältnis $m/k$ darf in der verbleibenden Klasse nicht durch Annahme beseitigt werden.

## T09 · Untergrenze für q aus der logarithmischen Höhe

**BEDINGT BEWIESEN in R.** Setze mit den Definitionen aus T01
$$
 \Psi=H-1+2/J+E+1/t .
$$
Falls $1\le H+1/J+E<2$ und $k>J$, gilt
$$
 q\ge \frac{2}{9X}(k/J)^{\alpha/\Psi}=:Q_* .
$$
Damit ist $Q_*>1$ ein hinreichendes Ausschlusskriterium für Z. Auch ohne einen Test auf einzelne Primzahlen gilt $g\le D/Q_*$. Für die beiden Abstände in T07 ist das kgV der Nenner mindestens $Q_*$.

**Beweis.** Die Voraussetzung erzwingt $\Psi>0$. T01 liefert $\log_2(k/J)\le(2+\log_3(qX/2))\Psi$. Exponentiation mit Basis 3 ergibt die Schranke. Die Verwendung von X verlangt nur den Vergleich der rationalen Rotationswerte und keine vorausgesetzte Teilbarkeit. Der Ausdruck $Q_*$ ist kein notwendig ganzzahliger Wert. Insbesondere wäre $Q_*>D$ schon mit dem rationalen Modell unvereinbar.

**Gegenprobe.** Falls $H\to1$, $E\to0$, $t\to\infty$ und $k\to\infty$ in R, muss $qX$ schneller wachsen als jede feste Potenz von k. Zu jedem Exponenten wähle zunächst ein hinreichend großes festes J. Dann konvergiert $\Psi$ gegen $2/J$ und die Schwelle in T01 ist schließlich erfüllt. So kann der Exponent der Untergrenze beliebig groß gewählt werden. Ohne separate Kontrolle von X folgt hieraus noch kein Wachstum von q allein. In Z liefert gerade die externe Potenzgrenze (*) aus T02 die fehlende Kontrolle, da dann $X=O(N)$.
