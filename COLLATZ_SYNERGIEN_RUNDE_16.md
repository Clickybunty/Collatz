# Runde 16 · Fenster, logarithmische Höhe und der Abstand zu 2N

[Modelle und Bestand](COLLATZ_UNIVERSALITAET_RUNDE_16.md) · [Nenner und Schwellen](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_16.md) · [Grenzen](COLLATZ_FEHLENDER_BAUSTEIN_RUNDE_16.md)

## T01 · Endliche Zählung mit der tatsächlichen logarithmischen Lage

**BEWIESEN in R.** Setze $X=M-N$, $H=\log_2(M/N)$, $\alpha=\log_2 3$, $\rho=A/k$, $t=k/\gcd(A,k)$ und
$$
 E=A-k\alpha=\sum_{i=0}^{k-1}e_i,\qquad e_i=\log_2(1+1/(3x_i)).
$$
E bezeichnet hier ausschließlich den logarithmischen Überschuss. Für jede ganze Zahl $J\ge1$ mit $1\le H+1/J+E<2$ gilt
$$
 \boxed{\quad \log_2(k/J)\le
 (l+1)(H-1+2/J+E+1/t),\qquad
 l=1+\lfloor\log_3(qX/2)\rfloor .\quad}
$$
Damit wird die Lage aller Zustände an denselben k Zeitstellen verwendet. Die Zahl der möglichen Fenster wird bei kleiner relativer Überschreitung der doppelten Höhe eingeschränkt.

**Beweis aus 02, E04, G01 und R06.**

1. Rotiere zum Minimum. Mit $S_i$ als Halbierungssumme und $u_i=\log_2(x_i/N)$ gilt exakt
$$
 u_i=i\rho-S_i+d_i,\qquad
 d_i=\sum_{j<i}e_j-iE/k,\qquad 0\le u_i\le H.
$$
Setze die Summen über k hinaus fort. Dann ist $d_{i+k}=d_i$. Für $0\le i<j\le k$ ist $d_j-d_i$ die Differenz zweier Zahlen in $[0,E]$, also $\max d_i-\min d_i\le E$. Hier ist wesentlich, dass sämtliche Additionen dasselbe Vorzeichen haben.

2. Alle k Fenster der Länge l sind verschieden. Denn gleiche Exponenten ergäben an verschiedenen Enden einen Abstand der ungeraden normierten Zähler von mindestens $2\cdot3^l>qX$ durch Subtraktion der affinen Gleichungen. Dies ist der Teil von [R06](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md), der auch für beliebig viele Umläufe gilt. Die Endstellen sind die um l verschobenen Startstellen.

3. Teile $[0,1)$ in J halboffene Intervalle der Länge $1/J$. Gruppiere die Starts i nach $f_i=\{i\rho\}$. In einer Gruppe mit linkem Rand b gilt für $0\le j\le l$
$$
 n_{ij}:=S_{i+j}-\lfloor i\rho\rfloor
 \in [b+j\rho+d_{\min}-H,\ b+j\rho+1/J+d_{\min}+E].
$$
Die ganzen $n_{ij}$ bestimmen durch aufeinanderfolgende Differenzen das Fenster. Die Intervalllänge ist $1+w$ mit $w=H-1+1/J+E\in[0,1)$. Somit gibt es höchstens zwei Möglichkeiten pro Position. Zwei sind nur möglich, wenn die obere Intervallgrenze modulo 1 in $[0,w]$ liegt. Das folgt durch Abziehen ihrer Abrundung. Der Fall eines ganzzahligen Randes ist eingeschlossen.

4. Für einen konkreten Start mit $f_i$ statt b liegt daher bei jeder solchen Doppelwahl
$$
 \{f_i+j\rho+1/J+d_{\min}+E\}
$$
im festen Kreisbogen von 0 bis $w+1/J$ modulo 1. Bei festem j durchlaufen die k Werte ein verschobenes Gitter von t Punkten mit gleicher Vielfachheit, da $\rho$ gekürzt Nenner t hat. Ein geschlossener Bogen der Länge a enthält höchstens $ta+1$ Punkte, bei $a\ge1$ genügt die triviale Grenze t. Der mittlere Anteil der Starts in Gruppen mit Doppelwahl ist daher höchstens $w+1/J+1/t$. Die zweite Intervallbreite $1/J$ berücksichtigt ausdrücklich den Wechsel vom Gruppenrand zum einzelnen Start.

5. Sei $m_b$ die Zahl der Doppelwahlpositionen in einer besetzten Gruppe mit $k_b$ Starts. Schritt 3 und die Verschiedenheit geben $k_b\le2^{m_b}$. Mit $p_b=k_b/k$ gilt
$$
 \log_2 k=\sum p_b\log_2 k_b+\sum p_b\log_2(1/p_b)
 \le\sum p_b m_b+\log_2 J .
$$
Die letzte Schranke folgt durch Konkavität des Logarithmus, weil $\sum p_b/p_b$ die Zahl besetzter Gruppen ist. Schritt 4 summiert über $l+1$ Positionen liefert T01.

**Gegenprüfung.** Das Mittel der Doppelwahlzahlen ist keine Schranke für jede einzelne Gruppe. Deshalb ist Schritt 5 nötig. Gezählt werden ganzzahlige Präfixsummen der Exponenten, keine gerundeten rationalen Zustände. Nur die normierte Breite $qX$ kontrolliert l. Ohne q wäre der Beweis in R falsch. Für große H ist T01 nicht anzuwenden.

## Externer Eingang für T02 und T03

Wir verwenden die reelle Produktfassung von Matveev nach [Ddamulira, Gómez und Luca, Theorem 2, S. 4–5](https://arxiv.org/pdf/1707.07519#page=4), wie in [Runde 11](COLLATZ_SYNERGIEN_GESAMTSYSTEM_RUNDE_11.md). Der externe Satz wird zitiert, seine Anwendung hier vollständig geprüft. Für positive reelle algebraische Zahlen $\gamma_j$ in einem reellen Zahlkörper vom Grad d, nichtverschwindende ganze $b_j$ und $\Lambda=\prod_{j=1}^n\gamma_j^{b_j}-1\ne0$ gilt
$$
 \ln|\Lambda|>-1.4\cdot30^{n+3}n^{4.5}d^2(1+\ln d)(1+\ln B_*)\prod_j A_j,
$$
wenn $B_*\ge\max |b_j|$ und $A_j\ge\max(dh(\gamma_j),|\ln\gamma_j|,0.16)$ mit absoluter logarithmischer Höhe h.

Bei Z sind $n=2$, der Körper $\mathbb Q$ mit $d=1$, die Basen 2 und 3 und die Exponenten $A,-k$ beide ungleich null. Die Höhen sind $\ln2,\ln3>0.16$ nach der Höhenformel für gekürzte rationale Zahlen. Genau diese Werte genügen als $A_j$. Nach G01 gilt $k<A<2k$, also genügt $B_*=2k$. Die Potenzen haben verschiedene Parität. Mit
$$
 \kappa=(7/5)30^5 2^{9/2}\ln2\ln3,\qquad K=1+\kappa
$$
folgt $(2\mathrm e k)^{-\kappa}<D/3^k=2^E-1$. Für $0<E\le1$ gilt durch Konvexität $2^E-1\le E$ und aus Schritt 1 $E<k/(3N\ln2)<k/N$. Somit
$$
 N<(2\mathrm e)^\kappa k^K .\tag{*}
$$
Damit wird nur der Längenteil von N03 benötigt. T01 selbst ist elementar.

## T02 · Eine positive relative Lücke für wachsende Familien

**BEWIESEN für Z mit dem angegebenen externen Satz.** Für jede hypothetische Familie mit $N\to\infty$ oder $k\to\infty$ gilt
$$
 \boxed{\liminf M/N\ \ge\ 2\cdot3^{1/K}>2.}
$$

**Beweis.** Nach R07 wachsen beide Größen. Ist der Limes inferior mindestens 4, reicht $K>2$. Sonst wähle eine Teilfolge mit $H\to H_*<2$ am Limes inferior. J06 liefert $H\ge1$. Die relative Höhe ist hier beschränkt, also gilt $E\to0$ nach R07. Weiter gilt $t\to\infty$, da $\rho\to\alpha$ irrational ist. Bei beschränkten Nennern gäbe es in $[1,2]$ nur endlich viele solche Brüche. Die Irrationalität folgt aus $2^a\ne3^b$ für positive ganze a,b.

Für jedes hinreichend große **feste** J gilt schließlich die Breitenvoraussetzung von T01. Da $q=1$ und $N<X<3N$, gilt $(l+1)/\ln N\to1/\ln3$. T01 liefert
$$
 \limsup\frac{\ln k}{\ln N}
 \le\frac{\ln2}{\ln3}(H_*-1+2/J).
$$
Erst jetzt J gegen unendlich gehen lassen. Andererseits gibt (*) den Limes inferior mindestens $1/K$. Damit $H_*\ge1+\alpha/K$ und die behauptete Grenze folgt durch Potenzieren.

**Unabhängige Kontrolle am Rand.** Bei $M/N\to2$ ergäbe schon der elementare obere Teil $\ln k/\ln N\to0$, also Wachstum langsamer als jede feste positive Potenz von N. Die untere Potenz aus (*) schließt genau das aus. Ein allgemeines unbeschränktes Höhenverhältnis wurde nicht als beschränkt behandelt. Nur die Teilfolge am endlichen unteren Grenzwert wird gebraucht.

## T03 · Explizite universelle Distanz von der doppelten Höhe

**BEWIESEN für jeden einzelnen Z mit Matveev.** Folgende sehr konservative Konstanten dienen der Quantorenkontrolle. Setze
$$
 J=\lceil16K\rceil,\quad \theta_0=\theta(8/5),
$$
$$
 N_*=\max\left\{2,\ \frac1{2^{8/5}-3},\ (3^J3^{\theta_0})^{1/(1-\theta_0)},\ \left[(2\mathrm e)^\kappa(4J)^K\right]^2\right\},
$$
$$
$$
$$
 c=\min\{1/N_*,\ 2^{1+1/J}-2\}>0 .
$$
Dann gilt
$$
 \boxed{\delta=M-2N>cN.}
$$

**Beweis ohne asymptotisches Einsetzen in einen Einzelzyklus.** Der [vollständige Beweis J06](FALSIFIKATION_EXTREMWERTSATZ_RUNDE_12.md) gibt $\delta\ge3$. Insbesondere ist für $N<N_*$ bereits $\delta>cN$. Nun sei $N\ge N_*$ und hypothetisch $H\le1+1/J$. Dann $1<H<\log_2 3$, $X<2N$ und nach G01 $\rho<\log_2(3+1/N)\le8/5$. [R06 und die Potenzvergleiche aus R07](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md) liefern $0<\theta_0<1$ und
$$
 k\le(3X/2)^{\theta_0}\le(3N)^{\theta_0},\qquad E<k/N\le3^{-J}.
$$
Für $g_0=\gcd(A,k)$ gilt $2^E-1\ge 2^{A/g_0}/3^t-1\ge3^{-t}$ wegen des positiven ganzzahligen Zählerunterschieds. Da $2^E-1\le E$, folgt $t>J$. Damit gilt die Breitenannahme von T01 und $H-1+2/J+E+1/t\le5/J$. Ferner $l+1\le2+\log_3 N$. Folglich
$$
 k\le J\,2^{(5/J)(2+\log_3 N)}\le4J N^{1/(2K)}
$$
wegen $J\ge16K$ und $\ln2<\ln3$. Mit (*) folgt $N<(2\mathrm e)^\kappa(4J)^K\sqrt N$, im Widerspruch zur letzten Grenze in $N_*$. Also gilt dort $H>1+1/J$. Dies schließt den Beweis für alle N ab.

**Zweite Kontrolle des Mittelungsschritts für T03.** Für die besetzten Gruppen gilt auch direkt $\sum_i 2^{-m_{b(i)}}=\sum_b k_b2^{-m_b}\le J$. Das geometrische Mittel der k Summanden ist daher höchstens $J/k$. Andererseits ist es wegen der Gitterzählung mindestens $2^{-(l+1)5/J}$. Dies ergibt erneut die verwendete obere Grenze für k, ohne einer einzelnen Gruppe einen durchschnittlichen Wert aufzuzwingen.

**Falsifikation und Einordnung.** $N_*$ ist eine hergeleitete Fallgrenze. Der gesamte Bereich darunter wurde symbolisch durch J06 abgedeckt. Es ist keine numerische Verifikationsgrenze. Ein fester Faktor aus T02 allein dürfte nicht ohne Weiteres für jedes N eingesetzt werden. T03 hat deshalb seine eigene kleinere Konstante. Insbesondere entsteht kein Ausschluss des ganzen engen Bereichs $4M<9N+5$. Die relative Lücke kann praktisch sehr klein sein. Es wird keine Priorität gegenüber der Literatur beansprucht.

## T04 · Lokale Fenstermittel an denselben Rängen

**BEWIESEN in R.** Für beliebige m verschiedene Endstellen I und beliebige Fensterlänge $b\ge1$ sei $\rho_I$ die durchschnittliche Exponentenhöhe der b Schritte unmittelbar vor jeder dieser Stellen. Setze $u_i=\log_2(x_i/N)$ wie oben. Dann
$$
 b(\rho_I-\alpha)=\frac1m\sum_{i\in I}\left(u_{i-b}-u_i+\sum_{j=i-b}^{i-1}e_j\right).
$$
Schreibe $a_N=\log_2(3+1/N)$ und analog $a_M$. Für Endwerte in $[Y,Z_0]$ folgt
$$
 a_M+\frac{\log_2(N/Z_0)}b
 \le\rho_I\le a_N+\frac{\log_2(M/Y)}b .
$$
Für $m<k$ gilt gleichzeitig $m(\rho_I-\rho)=-(k-m)(\rho_{I^c}-\rho)$.

**Beweis.** Logarithmieren und Teleskopieren der b tatsächlichen Kanten liefert die Gleichung. Die Einzelbeiträge $\alpha+e_j$ liegen zwischen $a_M$ und $a_N$. Die komplementäre Bilanz folgt aus E04. Überlappungen zählen mehrfach. Für Zukunftsfenster ab derselben Gruppe kehrt der Randterm seine Rolle um, die Grenzen lauten dann $a_M+\log_2(Y/M)/b$ und $a_N+\log_2(Z_0/N)/b$.

**Anwendungen.** Bei einem gemeinsamen Wort ist die Summe fest, bei gemeinsamen Zeitverschiebungen bleiben die Endstellen verschieden. An N gilt für die Vergangenheit die untere Grenze $a_M$, an M die obere $a_N$. Bei echten lokalen Extrema ist für Länge eins der Eingang am Tal mindestens zwei und am Gipfel eins. Für längere Fenster sind Lokalextrema keine globalen Extremwerte. Im Schnitt nach $y_h$ sind die querenden Anstiegsstarts mindestens $Y=\max(N,(2y_{h+1}-1)/3)$ und höchstens $y_h$. Bei begrenztem $M/N$ und $b,N\to\infty$ folgt **gleichmäßig für jede Auswahl** $\rho_I\to\alpha$. Ohne Höhenbegrenzung reicht $\log(M/N)=o(b)$, für die obere Seite allein $\log(M/Y)=o(b)$. Die globale Mittelhöhe ist im Allgemeinen kein Ersatz für die lokale.

## T05 · Wie oft muss ein Paar am stärksten Schnitt wiederkehren?

**BEWIESEN in Z.** Setze $L=M/N$, $C=\max c_h$, $B_*=\lfloor\log_2((3M+1)/N)\rfloor$. An **jedem** maximal belegten Schnitt beginnen mindestens $\lceil C/B_*\rceil$ seiner querenden Anstiege mit demselben Paar $(1,a)$. Falls an einem maximalen Schnitt alle diese Paare verschieden sind, gilt
$$
 k<\frac{3\ln L\,\ln(4L)}{\ln(3/2)\ln2}.
$$

**Beweis.** B03 begrenzt alle zweiten Symbole durch $B_*$. Der erste Buchstabe ist dort immer 1. Die Schubfachzählung gilt für genau diese Starts. Bei lauter verschiedenen Paaren ist $C\le B_*$. Andererseits folgen aus Q01, D02 und Q05
$$
 C\ge\frac{r\ln(3/2)}{\ln((M+1)/(N+1))}
 >\frac{k\ln(3/2)}{3\ln L},
$$
während $B_*\le\log_2(4L)$. Das gibt die Alternative.

**Folgekette.** Bei festem $L\le L_0$ liegen somit linear viele Starts desselben Paartyps am selben Maximalschnitt. Es wird kein fester Typ über verschiedene Zyklen verlangt. Ohne Wiederholung folgt mit $a=\ln4$ und $d=\ln(3/2)\ln2/3$ sogar $\ln L>(\sqrt{a^2+4dk}-a)/2$. Bei $m=\lceil C/B_*\rceil\ge2$ wähle m passende Starts. Ihre Spanne $X_I$ erfüllt mit $b=1+\lfloor\log_3(X_I/T)\rfloor$, $T$ aus P10, und $p(m)$ aus Q02
$$
 \max\{2^{a'+2}p(m),\ (T/3)m^{1/\theta(a_N+\log_2(M/Y)/b)}\}
 \le X_I\le y_h-(2y_{h+1}-1)/3
$$
für das gewählte Paar $(1,a')$. Der erste Term ist Q02, der zweite folgt aus S06 und T04 durch Monotonie von $\theta$ aus R07. Die Bilder haben Spannen $3X_I/2$ und $9X_I/2^{1+a'}$. Q10 bleibt für alle C Starts aktiv. Bei beschränktem L wachsen m und b mit k, denn $X_I/T\ge m-1$. Damit fordert bereits diese gemeinsame Gruppe $\liminf\ln X_I/\ln k\ge1/\theta(\alpha)>1$.

**Gegenprüfung.** Ein mehrfaches Paar am selben Schnitt ist kein Beweis, dass seine Startdifferenzen den ganzen Nenner erkennen. Die Klassen der zweiten Symbole können sich an verschiedenen Schnitten ändern. Für $L\to\infty$ bleibt die endliche Alternative gültig, ein linearer Anteil ist dann nicht zugesichert.
