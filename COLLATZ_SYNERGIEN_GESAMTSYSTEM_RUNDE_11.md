# Runde 11 – Beweise zum Gesamtsystem

[Modell und vollständige Klassifikation](COLLATZ_GESAMTSYSTEM_RUNDE_11.md) · [Erfüllbarkeit](COLLATZ_GEMEINSAME_ERFUELLBARKEIT_RUNDE_11.md) · [Katalog](COLLATZ_BEDINGUNGSKATALOG.md)

Z ist die hypothetische zusätzliche primitive Periode. Alle endlichen Aussagen gelten für beliebiges $N>1$, soweit ihre ausdrücklich genannten Nebenbedingungen erfüllt sind. F bezeichnet eine gedachte Familie paarweise verschiedener Perioden. Die Kennungen P01–P10 bezeichnen Einträge dieser Runde. Es wird keine historische Priorität beansprucht.

## Externer Satz – erneute Kontrolle von N03 vor seiner Verwendung

**BEWIESEN unter Verwendung des veröffentlichten Satzes.** Verglichen wurden die in Runde 10 zitierte [Fassung bei Ddamulira, Gómez und Luca, Theorem 2, S. 4–5](https://arxiv.org/pdf/1707.07519#page=4) und [Mathematica Bohemica 145, Theorem 3](https://www.dml.cz/bitstream/handle/10338.dmlcz/148061/MathBohem_145-2020-1_3.pdf#page=7). Der zugrunde liegende [Originalartikel von Matveev](https://doi.org/10.1070/IM2000v064n06ABEH000314) behandelt logarithmische Linearformen. Hier wird ausdrücklich die in beiden Folgearbeiten angegebene reelle Produktfassung verwendet. Geprüft sind Satzform und Anwendung. Ein eigener Beweis des externen Satzes wird nicht beansprucht.

Für positive reelle algebraische $\gamma_i$ in einem reellen Zahlkörper vom Grad $d$, nichtverschwindende ganze Exponenten $b_i$, $B\ge\max_i|b_i|$, $A_i\ge\max(dh(\gamma_i),|\log\gamma_i|,0.16)$ und $\Lambda=\prod_{i=1}^t\gamma_i^{b_i}-1\ne0$ gilt mit natürlichen Logarithmen

$$
\log|\Lambda|>-1.4\cdot30^{t+3}t^{4.5}d^2(1+\log d)(1+\log B)\prod A_i .
$$

Für $\mathbb Q$ ist $d=1$, für $2,3$ sind die absoluten logarithmischen Höhen genau $\log 2,\log 3$, beide größer als $0.16$. Mit $t=2$, $b_1=a>0$, $b_2=-b<0$ ist $2^a\ne3^b$ wegen der Parität. Somit

$$
|2^a3^{-b}-1|>(\mathrm e B)^{-\kappa},
\qquad \kappa=(7/5)30^5 2^{9/2}\log2\log3 .
$$

**Erste Anwendung.** Bei $0<\delta=M-2N<N/2$ gilt nach M04 für $j=v_3(\delta)\ge1$ die Darstellung $C_j=2^{m_j}/3^j$, $m_j\le2j$. Zur unabhängigen Kontrolle der oberen Seite liegen die verglichenen Vorgänger bei $C_j(N-\epsilon_j)$ und $C_j(N+\delta/2-\epsilon_j)$ mit $0<\epsilon_j\le j/3\le\delta/3$. Denn der Rückwärtsschritt zieht nach Division durch die bisherige Steigung $1/(3C_i)$ ab und $C_i\ge1$ wegen des Minimums. Also $C_j\le M/(N-\epsilon_j)<3$. Beim ersten Eingangsunterschied ist der kleinere Wert höchstens $(3M+1)/4$, der größere mindestens $(3N+1)/2$. Diese beiden Grenzen geben
$-3\delta/4\le(C_j-3/2)N\le3\delta/4+1/4+C_j\epsilon_j\le2\delta$.
Mit $(a,b,B)=(m_j+1,j+1,2j+1)$ ist $|\Lambda|\le4\delta/(3N)$. Da $j\le\log_3\delta<\log_3N$, folgt die in N03 angegebene Schranke

$$
\delta>\frac{3N}{4[\mathrm e(1+2\log_3 N)]^\kappa}.
$$

Für $\delta\ge N/2$ folgt sie unmittelbar. Der Nenner wächst langsamer als $N^\eta$ für jedes feste $\eta>0$, wie Logarithmieren zeigt. Erst für eine Familie mit $N\to\infty$ folgt daher $\delta/N^{1-\eta}\to\infty$. Eine feste relative Lücke folgt daraus nicht.

**Zweite Anwendung.** G01 gibt $k<A<2k$. Für $(a,b,B)=(A,k,2k)$ ist $0<\Lambda=R-1\le k/(3N)$ nach G09. Damit $N<k(2\mathrm e k)^\kappa/3$. Die Konstante ist sehr groß. Beide Einzelgrenzen sind exakt, ihre asymptotische Stärke ist kein Verifikationsbereich. Im Folgenden ist nur der ausdrücklich markierte Familienschluss in P04 auf diesen Satz angewiesen.

## P01 – Zeitabstand der Extrema

**BEWIESEN, Z mit $0<\delta<N/2$.** Sei $x_0=N$, $x_d=M$ mit $0<d<k$. Vergleiche $X_i=x_i$ und $Y_i=x_{i+d}$ für ganze Indizes modulo $k$. Wie in M04 und N01 sind alle Ausgänge binär. Setze $j=v_3(\delta)$, $w=v_2(3\delta-1)$ und $h$ gleich der ersten positiven Tiefe mit verschiedenen Ausgängen. Dann

$$
X_i<Y_i\quad(-j\le i\le h),\qquad
\boxed{\min(d,k-d)\ge1+\max(j,h).}
$$

Bei Tiefe 0 ist die Ordnung gegeben. Bei 1 ist der Abstand $(3\delta-1)/4>0$, bei $-1$ ist er $2\delta/3>0$. Jeder weitere gemeinsame affine Vorwärts- oder Rückwärtsschritt hat positive Steigung. Das trägt die Ordnung bis zu beiden Randpaaren einschließlich. Bei $d$ steht aber links das Maximum, bei $k-d$ rechts das Minimum. Entsprechend scheitert die Ordnung auch bei $-d$ und $-(k-d)$. Diese vier Stellen müssen außerhalb des Vergleichsintervalls liegen.

## P02 – Die zwei Bewertungen legen beide Längen und beide Summen fest

**BEWIESEN, gleicher Bereich.** Setze $S=w-2$ und $m_j$ gleich der Summe der ersten $j$ rückwärts gelesenen Exponenten ab $N$. Dann

$$
\boxed{h=\lfloor\log_3((5/3)2^S)\rfloor,\qquad
m_j=\lfloor\log_2((7/3)3^j)\rfloor.}
$$

Nach N01 ist die Halbierungssumme ab $N$ bis $X_h$ gleich $S$, denn beim ersten abweichenden Ausgang hat $Y_h-X_h$ Zweierbewertung genau 1. Nach 02 gilt $X_h=3^h N/2^S+e$. Jeder transportierte Summand liegt unter $M/(3N)<5/6$ durch Vergleich mit dem wirklichen Verhältnis auf dem entsprechenden Suffix. Also $0<e<5h/6$. Nun $h\le S\le\delta$, da $2^{\delta+2}>3\delta-1$ für positive ganze $\delta$ durch Induktion. Wegen $X_h\ge N$ und $X_h\le(2M-1)/3$ am ersten unterschiedlichen Ausgang folgt

$$
5/9<7/12<3^h/2^S<5/3.
$$

Dieses Intervall enthält bei festem $S$ höchstens eine entsprechende Dreierpotenz nach Multiplikation mit $2^S$. Das ergibt die erste Bodenfunktion.

Rückwärts ist $C_j=2^{m_j}/3^j$. Aus den beiden Vorgängergrenzen der obigen M04-Kontrolle folgt
$$
C_j\ge\frac{3N+1}{2(N+\delta/2)}>6/5>7/6,\qquad
C_j\le\frac{3M+1}{4(N-\delta/3)}
<\frac{15/2+1/N}{4(5/6)}<7/3
$$
mit $N\ge7$. Das beweist die zweite Formel. Somit bestimmt $w$ in diesem Bereich auch die Schrittzahl, sobald die Extremalbedingungen mitverwendet werden. Das präzisiert N01, wo bloßes Summieren noch keine Reihenfolge ergab.

## P03 – Überlappung, Ränge und Exponentenbudget

**BEWIESEN, gleicher Bereich.** Setze $L=j+h+1$, $I=[-j,h]\cap\mathbb Z$ und betrachte $I$ sowie $I+d$ modulo $k$. P01 gibt $L<k$. Für den Weg der Länge $t=d$ oder $t=k-d$ überlappen die Zustandsfenster dort in genau $(L-t)_+$ Positionen, insgesamt in $(L-d)_++(L-k+d)_+$. Denn die beiden möglichen positiven Abstände korrespondierender Indizes sind $d$ und $k-d$. Das ist eine Äquivalenz für die Lage der Indexmengen, keine Existenzbehauptung für die Zustände.

Bei $d\le j+h$ gilt für jede Darstellung $d=i+r$ mit $1\le i\le h$, $1\le r\le j$ zwingend
$$
X_{-r}<Y_{-r}=X_i<Y_i .
$$
Für $k-d=i+r$ gilt $X_i<Y_i=X_{-r}<Y_{-r}$. Die Dreierkette folgt aus P01 und der Identifikation derselben Zeitposition. Zwischen den äußeren Rängen müssen die zwei Abstände Platz finden. Ihre Summe ist exakt
$$
\frac{2^{m_r-1}\delta}{3^r}+\frac{3^{i-1}(3\delta-1)}{2^{S_i+1}}\le M-N
$$
nach Subtraktion der gemeinsamen Schritte, mit den Summen $m_r,S_i$ ab $N$ wie in P02. Bei den Rangabständen aus L03 müssen dieselben zwei Summanden jeweils die zulässigen ungeraden Vielfachen ergeben.

Schreibe $A_+$ und $A_-$ für die Halbierungssummen der Wege $N\to M$ und $M\to N$. Der Weg über das gemeinsame Zentrum zerfällt in ein Präfix und einen rückwärts beschriebenen Suffix. Daher

$$
d=i+r\ \Longrightarrow\ A_+=S_i+m_r-1,\qquad
k-d=i+r\ \Longrightarrow\ A_-=S_i+1+m_r .
$$

Die Vorwärtsseite ab $M$ hat am ersten Schritt eine Halbierung mehr, die Rückwärtsseite ab $M$ eine weniger. Für alle Darstellungen derselben Weglänge muss die rechte Seite konstant bleiben. Beim Wechsel von $(i,r)$ zu $(i+1,r-1)$ muss also $S_{i+1}-S_i=m_r-m_{r-1}$ gelten. Damit ist auch die elementweise Übereinstimmung auf den gemeinsam beschriebenen Kanten erfasst. Konstantheit ohne absolute Höhe der Summe reicht nicht.

## P04 – Grenze für die Überdeckung beider Wege

**BEWIESEN, elementar.** Die $L$ strikten Vergleiche aus P01 erzwingen
$$
k-L\ge\max(2,\gcd(k,d)).
$$
Die Verschiebung um $d$ auf Zeitindizes hat $\gcd(k,d)$ Bahnen. In jeder muss mindestens einmal ein Abstieg in der numerischen Ordnung vorkommen. Gäbe es nur einen solchen Abstieg insgesamt, wäre die Verschiebung ein einziger Umlauf, der ab dem kleinsten Wert strikt aufsteigend alle Ränge durchläuft. In Rangkoordinaten wäre sie Addition von 1 modulo $k$. Der gewöhnliche ungerade Nachfolger kommutiert mit dieser Verschiebung, wäre also selbst eine Rangrotation, weil das Bild des ersten Rangs alle anderen Bilder bestimmt. Bei einer nichttrivialen Rangrotation steigen alle unteren Starts zu den oberen Zielen, die übrigen fallen auf die unteren Ziele. Wegen des binären Alphabets verletzt dies J07. Somit sind mindestens zwei Abstiege nötig.

**BEWIESEN mit N03, nur F.** In einer Familie mit $0<\delta<N/2$ gilt $j\le\log_3 N$ und $h\le w\le\log_2(3N)$, also $L=O(\log N)$. Die zweite Anwendung von Matveev liefert $k>(3N/(2\mathrm e)^\kappa)^{1/(1+\kappa)}$. Deshalb
$$
L/k\longrightarrow0.
$$
Schließlich ist höchstens auf einem der beiden Wege eine Überlappung möglich, denn zwei solche Überlappungen verlangen $k\le2(L-1)$. Sogar die Vereinigung der beiden Fenster belegt nur einen gegen null gehenden Anteil der Periode. Ein einzelner kurzer Weg bleibt möglich im Sinne dieser Schranke. Ohne Matveev genügt als Zusatzannahme $k/\log N\to\infty$.

## P05 – Eindeutige Innenwörter bei zusätzlicher Größenbedingung

**BEWIESEN.** Setze $\alpha=\log_2 3$. Im Bereich P01 genügen zusätzlich
$$
N>(5h/6)2^S,\qquad N>(2j/3)3^j .
$$
Dann gilt gleichzeitig für alle $1\le i\le h$ und $1\le r\le j$
$$
S_i=\lfloor i\alpha\rfloor,\qquad m_r=\lceil r\alpha\rceil.
$$

Vorwärts gilt $X_i=3^iN/2^{S_i}+e_i$ mit $0<e_i<5i/6$. Wäre $3^i/2^{S_i}<1$, so fehlte mindestens $N/2^{S_i}>5i/6$ zum Minimum. Zugleich ist $Y_i>(3^i/2^{S_i})M/2$, also $3^i/2^{S_i}<2$. Rückwärts ist $C_r=2^{m_r}/3^r>1$ wegen $X_{-r}=C_r(N-\epsilon_r)\ge N$. Wäre $C_r>2$, so wäre
$$
Y_{-r}-M=(C_r-2)(M/2-\epsilon_r)-2\epsilon_r
\ge (N+\delta/2-r/3)/3^r-2r/3>0.
$$
Dabei $r\le j\le\delta$, $\epsilon_r\le r/3$. Gleichheit der jeweiligen Steigungen mit 1 oder 2 scheidet durch die Primfaktoren aus. Nun liefern die offenen Intervalle $(1,2)$ beide Rundungen. Differenzbildung mit $S_0=m_0=0$ legt jeden Exponenten fest. An den anderen Extrema gilt die erste Abweichung um eins wie in P03.

**Weiterführung.** Bei Überlappung mit Weglänge $t$ muss für alle zulässigen $t=i+r$ der Wert
$$
\lfloor i\alpha\rfloor+\lceil r\alpha\rceil
=\lfloor t\alpha\rfloor+\mathbf1_{\{i\alpha\}<\{t\alpha\}}
$$
gleich bleiben. Hier bedeutet $\{x\}$ den gebrochenen Anteil. Da $r>0$ und $\alpha$ irrational ist, gibt es keine Gleichheit der beiden Anteile. Auf dem Rückweg ist $2^{A_-}=3^t(M/N)\prod(1+1/(3x))>2\cdot3^t$. P03 erzwingt somit für **jede** Zerlegung $\{i\alpha\}<\{t\alpha\}$. Auf dem Hinweg gilt die umgekehrte strikte Ordnung, wenn $\prod(1+1/(3x))<M/(2N)$ über diesen Weg. Eine hinreichende, nur größenabhängige Bedingung dafür ist $(1+1/(3N))^t<M/(2N)$. Denn dann ist $2^{A_++1}<3^t$. Eine Mischung beider Ordnungen auf demselben Weg widerspricht schon der Summenkonstanz.

Die beiden Zusatzbedingungen gelten beispielsweise schließlich in jeder gedachten Familie mit $\delta\log\delta=o(N)$ im engen Bereich, denn $2^S\le(3\delta-1)/4$, $3^j\le\delta$ und $h,j=O(\log\delta)$. Aus $\delta/N\to0$ allein wurde diese stärkere Voraussetzung nicht hergeleitet.

## P06 – Überlappende Mengen als gemeinsamer Kantentest

**BEWIESEN, Z.** Für eine beliebige Rangmenge $B$ bezeichne $c(B)$ ihre Zahl ausgehender Kanten nach außen. Schreibe $e(P,Q)$ für die Zahl gerichteter Kanten von $P$ nach $Q$. Für $P=B\setminus C$ und $Q=C\setminus B$ gilt
$$
c(B)+c(C)-c(B\cap C)-c(B\cup C)=e(P,Q)+e(Q,P)\ge0 .
$$
Jede gerichtete Kante wird nach ihren Enden in den vier Bereichen $P,Q,B\cap C,(B\cup C)^c$ gezählt. Nur Kanten zwischen $P$ und $Q$ bleiben einmal stehen. Damit ist Gleichheit äquivalent zum Fehlen solcher Kanten.

Sind Schnitt und Vereinigung echt und nichtleer und $c(B)=c(C)=1$, so haben auch Schnitt und Vereinigung nach N06 je genau einen Ausgang. Zwischen den exklusiven Teilen ist jede direkte Kante verboten. Auf einem einzigen Umlauf ist $c(B)=1$ für eine echte nichtleere Teilmenge genau dann erfüllt, wenn ihre Positionen ein zusammenhängendes zyklisches Zeitintervall bilden. Denn jeder maximale Lauf endet an genau einer Austrittskante. So binden zwei überlappende numerische Intervalle über N05–N06 gleichzeitig die Zeitordnung. Ohne die Voraussetzung an die Vereinigung darf ein Austritt fehlen.

## P07 – Die Quersumme beliebiger zeitlicher Verschiebungen

**BEWIESEN, Z.** Verwende die sortierten $y_i$, Lücken $g_i$ und Rangpermutation $\pi$ aus N05. Ersetze in N05 die Permutation durch $\pi^t$ und nenne die Matrix $W^{(t)}$. Die Verschiebung um $t$ muss kein einzelner Umlauf sein. Dennoch gelten die Zählidentitäten. Für $1\le a,b<k$ folgt
$$
\sum_{t=1}^{k-1}W^{(t)}_{ab}=k\min(a,b)-ab.
$$
Jeder der ersten $b$ Starts besucht unter $0\le t<k$ genau einmal jeden Zielrang. Der Term für $t=0$ ist null. Bei $a=b$ ergeben sich genau $a(k-a)$ Querungen über alle Verschiebungen in jeder Richtung.

Für $t=d$ aus P01 zählt ferner jede Position $i\in I$ eine Aufwärtsquerung an allen Schwellen zwischen $X_i$ und $Y_i$. Setze $u_a$ gleich der Zahl dieser Paare mit $X_i\le y_a<Y_i$. Verschiedene Positionen liefern verschiedene Starts. Dann
$$
u_a\le W^{(d)}_{aa},\qquad
\sum_{t\ne d,\ 1\le t<k} W^{(t)}_{aa}\le a(k-a)-u_a.
$$
Ist $2d\ne k$, kostet die Gegenschiebung $k-d$ nochmals mindestens $u_a$, da die inverse Permutation am Schnitt dieselbe Zahl von Austritten hat. Die beiden Beiträge dürfen bei $2d=k$ nicht doppelt gezählt werden.

Mit $D_t=\sum_i(x_{i+t}-x_i)^2$ folgt aus N06 ohne Verwendung der Collatz-Kantengleichung $D_t=2\sum_{a,b}g_a W^{(t)}_{ab}g_b$. Daher
$$
\sum_{t=1}^{k-1}D_t=2(kP_2-P_1^2),\qquad
D_d\ge\sum_{i=-j}^h(Y_i-X_i)^2+4(k-L).
$$
Die erste Gleichung zählt alle geordneten Paare, die zweite nutzt die disjunkten Startpositionen und Ungeradheit. Das gibt eine gemeinsame Obergrenze für die restlichen Verschiebungen. Die erste Gleichung allein ist G07 in zeitlicher Ordnung.

## P08 – Verteilung der Zusatzhalbierungen auf passend hohe Gipfel

**BEWIESEN, Z.** Für jede Abstiegsphase $i$ mit Länge $h_i$ und $e_i$ Extras seien $p_i$ der Gipfel und $v_{i+1}$ das Folgetal. Aus M03 folgt mit $T_i=(4/3)^{h_i}$

$$
p_i\ge H_i(v_{i+1}),\qquad
H_i(v)=1+2^{e_i}T_i(v-1)+\tfrac43(2^{e_i}-1).
$$

N07 ersetzt alle Gipfel durch $M$ und Täler durch $N$. Für eine beliebige Auswahl $B$ von $b$ Phasen sortiere stattdessen die $H_i(N)$ absteigend als $z_1,\ldots,z_b$. Dann
$$
z_l\le M-P(l),\qquad
P(l)=36\lfloor(l-1)/2\rfloor+12((l-1)\bmod2).
$$
Mindestens $l$ zugehörige Gipfel liegen über oder auf $z_l$. K04 gibt den Abstand zum obersten. Für die Zuweisung an abstrakte obere Plätze $M-P(l)$ allein ist die sortierte Prüfung hinreichend durch gleichrangige Paarung. Die tatsächlichen Gipfel sind nicht frei verfügbar.

**Gemeinsame Verschärfung mit den Tälern.** Sortiere $a_i=2^{e_i}T_i$ innerhalb derselben Auswahl absteigend als $a^*_1,\ldots,a^*_b$ (hier nur lokale Gewichte, keine Blockexponenten). Setze $V(l)=12\lfloor(l-1)/2\rfloor+4((l-1)\bmod2)$. Dann

$$
\sum_{i\in B}H_i(N)+\sum_{l=1}^b a^*_l V(l)
\le bM-\sum_{l=1}^bP(l).
$$

Denn die sortierten Talüberschüsse sind mindestens $V(l)$. Ihr Skalarprodukt mit den Gewichten wird durch gegenläufige Sortierung minimal, da der Tausch zweier gleichläufig geordneter Paare den Wert um das Produkt der Differenzen vermindert. Die rechte Seite beschränkt die Summe der Gipfel. Dies gilt auch für alle Phasen zusammen mit $\sum h_i=d_{\rm ab}$, $\sum e_i=E$, $A=k+d_{\rm ab}+E$. Hier bezeichnet $d_{\rm ab}$ die Zahl der Abstiege und $d$ in P01 den zeitlichen Abstand. Ein einzelner großer Exponent vergrößert mindestens ein Gewicht exponentiell. Bei vielen Phasen wirken die Summen der beiden Packungsverluste. Bei nur einer Phase verschwinden diese Verluste, die lokale Grenze bleibt bestehen.

## P09 – Globale Bilanz der festen Eins mit exakter Gleichheitskorrektur

**BEWIESEN, Z.** Setze $z_i=x_i+1$. Nach F08 gilt $z_{i+1}=(3z_i+2^{a_i}-2)/2^{a_i}$. Daher
$$
R=2^A/3^k=\prod_i\left(1+\frac{2^{a_i}-2}{3(x_i+1)}\right).
$$
Die Gleichung ist eine Teleskopform des Schlusses. Die neue Einschränkung entsteht erst durch gemeinsame Sortierung. Für die absteigend sortierten Zahlen $b_i=(2^{a_i}-2)/3$ und aufsteigenden $y_1,\ldots,y_k$ gilt
$$
\prod_{i=1}^k(1+b_i/(y_{k+1-i}+1))
\le R\le
\prod_{i=1}^k(1+b_i/(y_i+1)).
$$
Für $b>b'$ und $u<v$ übersteigt $(1+b/u)(1+b'/v)$ das vertauschte Produkt um $(b-b')(1/u-1/v)$. Die obere Gleichheit ist ausgeschlossen, da am Minimum das Gewicht null liegt und mindestens ein positives Gewicht vorkommt. Mit $b_*=\max b_i$ verbessert der Tausch des Minimums mit einem Träger von $b_*$ das wirkliche Produkt mindestens um $b_*(1/(N+1)-1/(N+3))$, weil alle übrigen Faktoren mindestens eins sind. Also
$$
R+\frac{2b_*}{(N+1)(N+3)}
\le\prod_{i=1}^k(1+b_i/(y_i+1)).
$$
Die untere Gleichheit gilt genau bei nichtabnehmenden Gewichten in numerischer Ordnung. Im binären Fall ist das die erste Rangtrennung aus J07. Dann muss die zweite scheitern. Die Produkte prüfen die Kopplung von Exponenten und Startgrößen, N10 ordnet hingegen die Kerne der Zielschichten.

## P10 – Unabhängige Normalisierung der Differenzen

**BEWIESEN, Wortmodell mit $D>0$, primitives Wort und $k>1$.** Seien $B^{(i)}$ die Rotationszähler, $g=\gcd(D,B^{(0)})$, $q=D/g$ und $n_i=B^{(i)}/g$. Nach V1 ist $q$ zu allen $n_i$ teilerfremd. Das ist bloße Nennerbeseitigung der ursprünglichen affinen Gleichungen. Setze $T=\gcd_{i<j}|n_i-n_j|$. Dann
$$
\gcd_{i<j}|B^{(i)}-B^{(j)}|=gT,\qquad
T\mid 2^{a_{\min}}(2^b-1),\quad b=\gcd_i(a_i-a_{\min}).
$$
Alle Exponenten können nicht gleich sein. Reduktion der Rotationsgleichungen $2^{a_i}n_{i+1}=3n_i+q$ modulo $T$ ergibt für den gemeinsamen Rest $n$ die Gleichung $(2^{a_i}-3)n\equiv q$. Ein gemeinsamer Teiler von $n$ und $T$ teilte $q$, also ist $n$ invertierbar. Subtraktion zeigt $T\mid 2^{a_i}-2^{a_{\min}}$ für jedes $i$. Der euklidische Algorithmus auf den Exponenten ergibt den angegebenen ggT. Außerdem ist $v_2(T)=a_{\min}$ durch Vergleich zweier Stellen mit verschiedenen Exponenten, eine davon minimal, wie in V2.

Insbesondere gilt bei binärem Wort mit beiden Exponenten $T=2$. Dort ist
$$
\gcd_{i<j}|B^{(i)}-B^{(j)}|=2D
\iff q=1 .
$$
Dies ist ein **äquivalentes** Kriterium in diesem Teilmodell, kein zusätzlicher unabhängiger Schluss. Für allgemeine echte Perioden mit einem Exponenten 2 und Minimumsexponent 1 gilt ebenfalls $T=2$. Der Beweis beschränkt auch Wörter ohne Exponent 2. Die ggT-Idee knüpft an [Runde 7, Abschnitt 4](FORSCHUNG_GLOBALE_ZYKLUSDIFFERENZEN.md) an.

## Was offen bleibt

Die Schnitt- und Packungsungleichungen liefern ohne eine erzwungene Verletzung keinen Ausschluss. Eine Potenzannäherung in N03 ersetzt keine Schließung. Die exakten Identitäten in P07, P09 und P10 werden nicht als voneinander unabhängige Rückkehrhindernisse gezählt. Offen sind insbesondere die Realisierbarkeit einer einzelnen Überlappung im vollen Modell und die Frage, ob die gemeinsame Phasenzuweisung P08 mit der Produktanordnung P09 stets scheitert.
