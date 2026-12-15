# Zwei Auswertungen desselben Restklassenbaums

## B · Vollständige Rekursion

Unter den ersten X positiven ungeraden Starts besitzt $a\ge r$ genau die Klasse $n\equiv-3^{-1}\pmod{2^r}$ für $r\ge1$. Schreibe $3n+1=2^r t$. Die beiden Hebungen $n,n+2^r$ ändern t um 3. Daher endet genau ein Zweig mit t ungerade und der andere wird weiter geteilt. Für exakte Tiefe r lautet der Rest $(2^r-1)3^{-1}\bmod 2^{r+1}$. Die erste Halbierung ist sicher.

| Teststufe r | Anteil vor dem Test | genau r | weiter | Beispielrest für genau r |
|---:|---:|---:|---:|---|
|1|100 %|50 %|50 %|3 mod 4|
|2|50 %|25 %|25 %|1 mod 8|
|3|25 %|12,5 %|12,5 %|13 mod 16|
|4|12,5 %|6,25 %|6,25 %|5 mod 32|
|5|6,25 %|3,125 %|3,125 %|53 mod 64|
|r|$2^{1-r}$|$2^{-r}$|$2^{-r}$|Formel oben|

Nach einem Wort w der Länge k mit Summe S sind die Starts $r_w+2^{S+1}t$, ihre Enden $y_w+2\cdot3^kt$. Wegen des ungeraden Schrittfaktors $3^k$ durchläuft der Endwert modulo jeder Zweierpotenz wieder alle ungeraden Reste eines vollen Parameterzyklus. Darum startet an **jedem** endlichen Blatt derselbe Baum. Die relative Masse $P(w)=2^{-S}$ faktorisiert. Für endliches X beträgt der Fehler pro Wort höchstens $1/X$. Dies sind die [Startklassen aus Runde 21](COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md). Der Fixpunkt 1 zeigt die Grenze der zeitlichen Interpretation.

## A, B · Der Anteil an der gesamten normierten Bilanz

Gewichte jeden der X Starts mit $Q_k(n)$ und teile durch die Summe aller Gewichte. Für jede Menge E von Wörtern der Länge k gilt im Grenzwert
$$
\boxed{\widetilde P(E)=\sum_{w\in E}3^k4^{-S(w)}.}
$$
Damit ist die Hälfte aller Starts mit Tiefe 1 für **drei Viertel** der asymptotischen Summe der normierten Endwerte verantwortlich. Tiefe 2 trägt $3/16$, alle größeren zusammen $1/16$. Die gewichtete Einzeltiefe hat Mittel $4/3$. Die bedingte Fortsetzung innerhalb des Teilbarkeitstests hat jetzt Masse 1/4. Die beiden Reihenwerte hat Lean geprüft.

**Beweis mit endlichem Fehler.** Auf w ist der Hauptfaktor $L(w)=3^k2^{-S(w)}$. Es gilt $\sum_w L(w)=3^k$ und $\sum_w P(w)L(w)=(\sum_{r\ge1}3/4^r)^k=1$. Der gesamte Diskretisierungsfehler beim Hauptfaktor ist daher höchstens $3^k/X$, auch für beliebige Teilmengen. Der additive Anteil hat die Form $b_k/n$ mit $b_0=0$ und $b_{i+1}=(3b_i+1)/2^{a_i}\le(3b_i+1)/2$. Induktion gibt $b_k\le(3/2)^k-1$. Somit
$$
\left|\frac1X\sum_{n=1,3,\ldots,2X-1}Q_k(n)\mathbf1_E(n)-\widetilde P(E)\right|
\le\frac{3^k+((3/2)^k-1)(1+\ln(2X))}{X}.
$$
Für alle Wörter gemeinsam geht der Nenner der Gewichtung nach Division durch X gegen eins. Die Abschätzung ist sogar gleichmäßig für $k\le(1-\eta)\log_3 X$ mit festem $0<\eta<1$. Das ergänzt die feste Wortlänge. Die Mittelwerte von Q und von $\log_2 Q$ dürfen nicht verwechselt werden. Bei festem k geht der erste gegen 1, der zweite geteilt durch k gegen $\alpha-2$ gemäß [Momentenrechnung](COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md).

## A, B · Wie viel Gewicht bleibt bei positiven Präfixgewinnen?

Sei $E_k$ das Ereignis $A_i<i\alpha$ für alle $1\le i\le k$. Schreibe $p_k=P(E_k)$ und $u_k=\widetilde P(E_k)$. Beide Gesetze sind konsistente Produktmaße auf abstrakten Tiefenfolgen. Unter P geht $p_k$ gegen null, etwa nach Tschebyscheff aus Mittel $2k$ und Varianz $2k$ für $A_k$. Unter dem gewichteten Maß sei $u_\infty=\lim u_k$.

Beim ersten Verlassen zur Zeit t ist mit vorgegebenem überlebendem Präfix die erforderliche nächste Tiefe mindestens $r_0=\lceil t\alpha\rceil-A_{t-1}$. Unter P hat der Überschuss j darüber bedingt Masse $2^{-j-1}$. Das Gewicht $L_t$ beim Verlassen ist $2^{t\alpha-\lceil t\alpha\rceil}2^{-j}$. Sein bedingtes Mittel ist kleiner als $2/3$, denn $\sum_{j\ge0}2^{-2j-1}=2/3$. Für jede erste Austrittszeit ist die gewichtete Masse durch Summieren von $P(w)L(w)$ bestimmt. Die Austrittsereignisse sind disjunkt. Somit
$$
u_k-\tfrac23p_k\le u_\infty\le u_k.
$$
Die Zahl der überlebenden Wörter mit Summe s erfüllt $N_{0,0}=1$, sonst anfangs null, und $N_{k,s}=\mathbf1_{2^s<3^k}\sum_{h<s}N_{k-1,h}$. Daher $p_k=\sum_sN_{k,s}2^{-s}$ und $u_k=\sum_sN_{k,s}3^k4^{-s}$. Die [rationale Rechnung](research/visualizations/round25/survival.csv) bei k=512 ergibt per exaktem Bruchvergleich
$$
\boxed{0{,}5067342621900415<u_\infty<0{,}5067342621900419.}
$$
Die Schranke beruht auf einer endlichen Rechnung **mit bewiesener Restabschätzung**. Der Wert bezeichnet die Masse unendlicher abstrakter Wörter im gewichteten Maß. Er ist auch der Grenzanteil an der Summe von Q für $k(X)\to\infty$ im obigen Bereich. Er ist keine Wahrscheinlichkeit einer fliehenden positiven ganzen Zahl.

![Startdichte und Anteil an der gesamten normierten Bilanz](research/visualizations/round25/weights.png)

## D · Kontrolle

Bei den ersten 4096 ungeraden Starts hat Q nach einem Schritt Mittel 1,000403 und der erste Wachstumszweig Anteil 0,749963. Nach acht Schritten sind es 1,001221 und 0,749372. Die [vollständigen Brüche](research/visualizations/round25/means.csv) verwenden einen gemeinsamen Nenner. Die Messung dient nur der Kontrolle.
