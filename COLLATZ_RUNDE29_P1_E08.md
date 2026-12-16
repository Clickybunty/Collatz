# Runde 29 · Das vollständige E08-Profil

**MATHEMATISCH BEWIESEN mit endlicher exakter Rechnung.** In jeder primitiven positiven ganzzahligen Zusatzperiode gilt $h\ge3$. Der Abschluss benutzt [P2](COLLATZ_RUNDE29_P2_HOEHEN.md) oder alternativ die unten angegebene längere Rechnung. [Lean](COLLATZ_RUNDE29_LEAN_PRUEFUNG.md) deckt Teile des Beweises ab. Die Kennzeichnung einzelner Teilsätze unten bezieht sich jeweils auf deren genaue Fassung.

## Voraussetzungen und Bezeichnungen

Wie in [Runde 28](COLLATZ_RUNDE28_P2_E08.md) seien $x_i$ die k verschiedenen ungeraden Werte über 1 mit $2^{a_i}x_{i+1}=3x_i+1$, $a_i>0$, periodisch fortgesetzt. Die Ungeradheit bestimmt die Bewertung exakt. Es seien $x_u=N$ minimal, $x_v=M$ maximal, $S_i(j)=\sum_{t<j}a_{i+t}$, $A=S_i(k)$,
$$
D=3^k,\quad E=2^A,\quad G=E-D,\quad \rho=E/D,\quad r=M/N,\quad \delta=M-2N,\quad c=3^{k-1}.
$$
Aus dem Produkt der Schritte folgen $1<\rho=\prod_{i<k} f(x_i)$ mit $f(x)=1+1/(3x)$ und $A<2k$. Aus J06, beyondFour und cycleTwo folgen $\delta\ge3$, $k\ge5$, $h\ge2$. Am Minimum ist $a_u=1$, sonst fällt der Folgewert. Also $N\equiv3\bmod4$, und kein Zykluswert ist durch 3 teilbar, wie der Vorgängerschritt zeigt. Daher $N\ge7$.

Für $0\le j<k$ sei $d_j=S_v(j)-S_u(j)$ als ganze Zahl, $J=\{d_j\ge2\}$ und $Z=\{d_j\le0\}$ als Indexmengen, $h=|J|$, $z=|Z|$. Es gilt $d_0=d_k=0$. Der Endpunkt zählt nur einmal.

## L und Verlustbilanz

**LEAN-VERIFIZIERT · neutralGap und lengthL.** t aufeinanderfolgende Einsen liefern genau t−1 durch die Differenzen garantierte gleiche Tiefen ab den beiden verschobenen Stellen. Die Startwerte sind verschieden, da dieselbe Verschiebung die verschiedenen Extremstellen verschieden lässt. Subtraktion der affinen Gleichungen für L gleiche Schritte mit Summe S liefert $2^S\Delta_{\rm Ende}=3^L\Delta_{\rm Start}$ für absolute Abstände. Daher ist der Startabstand ein positives Vielfaches von $2^{S+1}$ und der Endabstand eines von $2\cdot3^L$ (ungerade Endwerte). Auch L=0 ist zulässig.

Bei $M-N<2\cdot3^b$ ist somit $t\le b$. Wegen $0\in Z$ überquert kein Lauf den Schnitt vor 0. Jede Stelle liegt in einem Intervall $[i,i+b]$ nach einer Stelle aus $J\cup Z$, einschließlich i selbst. Das schließt leere Lücken und das letzte Intervall vor k ein. Somit
$$k\le(h+z)(b+1).$$
**MATHEMATISCH BEWIESEN.** Mit $b=1+\lfloor\log_3((M-N)/2)\rfloor$ folgt genau L in logarithmischer Form. Der Zuschlag 1 ist bei exakter Dreierpotenz wichtig.

Setze $T_i(j)=3^{k-1-j}2^{S_i(j)}$. Iterieren ergibt $\sum_j T_i(j)=Gx_i$. Die exakte Differenz ist
$$
G\delta+\sum_{j\in Z}(2-2^{d_j})T_u(j)
=\sum_{j\in J}(1-2^{1-d_j})T_v(j).
$$
Schreibe $P_i(j)=\prod_{t<j}f(x_{i+t})$. Dann $T_i(j)=c x_iP_i(j)/x_{i+j}$. Somit $T_u(j)\ge c/r$, $T_u(0)=c$ und $T_v(j)\le EM/(3N+1)<c\rho r$, denn im Restprodukt steht mindestens $f(x_{v+j})$.

**LEAN-VERIFIZIERT · weightL.** Jeder Verlust kostet mindestens sein volles Grundgewicht. Mit der groben Trefferobergrenze folgt
$$(3N+1)(MG\delta+zcN)\le hEM^2.$$
**MATHEMATISCH BEWIESEN.** Das gibt $h+z\le h(1+\rho r^2)$. Schärfer gilt mit jeder oberen Schranke w für $\sum_{j\in J}(1-2^{1-d_j})$, insbesondere $w=h$ oder $w=h/2$ bei $d_j\le2$,
$$
G\delta+c+(z-1)c/r\le w EM/(3N+1),\qquad z\le1+r(w\rho r-1).
$$
Insbesondere
$$
(1-2/r)(1-1/\rho)\le w/(3N+1). \tag{1}
$$
Aus $\rho\ge(1+1/(3M))^k\ge1+k/(3M)$ folgt
$$
k\delta(3N+1)\le wM(3M+k),\qquad r\le2+w(r^2/k+r/(3N)). \tag{2}
$$
Die erste Form für w=h ist **LEAN-VERIFIZIERT** als density, direkt über $kD\le3GM$.

## Zyklischer Vergleich

**MATHEMATISCH BEWIESEN.** Multiplikation der ersten j Schritte liefert
$$
y_j=\frac{x_{v+j}}{x_{u+j}}=r2^{-d_j}\frac{P_v(j)}{P_u(j)},\qquad
1/\rho\le P_v(j)/P_u(j)\le\rho .
$$
Stets $1/r\le y_j\le r$, daher $1/\rho\le2^{d_j}\le r^2\rho$. Außerhalb J gilt $y_j\ge r/(2\rho)$, auf Z sogar $y_j\ge r/\rho$. Beide Folgen durchlaufen dieselben Werte. Also $\prod y_j=1$ und
$$2^z r^{k-2h}\le(2\rho)^{k-h}.$$
**LEAN-VERIFIZIERT · cyclicProduct.** Ohne Faktor $2^z$ ist dies $(DM)^{k-h}N^h\le(2EN)^{k-h}M^h$. Das gilt auch bei $k<2h$ ohne abgeschnittene Subtraktion im Exponenten $k-2h$.

## Annahme h=2 ohne Begrenzung der Vorsprünge

**MATHEMATISCH BEWIESEN.** Aus (1) folgt
$$1-1/\rho\le2(2N+3)/(3(3N+1))\le17/33.$$
Also $\rho\le33/16$. Für $k\ge8$ würde $r\ge4$ sogar $1-1/\rho\le4/22$ liefern. Dann $r\le(22/9)^{(k-2)/(k-4)}\le(22/9)^{3/2}<4$. Folglich $r<4$, $h+z\le68$ und großzügig
$$ k<100(2+\log_3(2N)). \tag{3}$$

**Endliche Mindesthöhe.** [Prüfprogramm](pruefe_runde29.py), Funktion small_minima, durchläuft alle 66 Zahlen $7\le n<400$ mit $n\equiv3\bmod4$ und $3\nmid n$. Jede hat nach höchstens 35 echten ungeraden Schritten einen kleineren Wert. Der Ausdruck y & (−y) isoliert die kleinste gesetzte Zweierpotenz im positiven y. Ein späterer Abstieg genügt unabhängig von der Länge der angenommenen Periode. Damit $N\ge400$. Nun ist obige Schranke für $1-1/\rho$ kleiner als 1/2, also ist E genau die kleinste Zweierpotenz über D. Es gilt
$$
G/E<\ln\rho\le k/(3N),\qquad N\le U_k=\lfloor(kE-1)/(3G)\rfloor .
$$
Für $k=5,6,7$ sind $(D,E,U_k)$ der Reihe nach $(243,256,32),(729,1024,6),(2187,4096,5)$. Alle widersprechen der Mindesthöhe. Der Ausdruck $E/(E-D)$ fällt auch bei größeren E.

## Diophantischer Abschluss für k ab 8

**MATHEMATISCH BEWIESEN.** [matveev23](formal/lean/CollatzFormal/Logarithms.lean) gilt wegen $A<2k$, $D<E$. Mit $\kappa=1.4\cdot30^5\,2^{4.5}\ln2\ln3<10^9$ (benutze $2^{4.5}<23$) und $L_0=\exp(-\kappa(1+\ln(2k)))$ folgt
$$
\rho-1>L_0,\quad \ln\rho>L_0/(1+L_0)>L_0/2,\quad N<2k/(3L_0).
$$
Damit ist $\ln(2N)<\ln(2k)+10^9(1+\ln(2k))$. Wegen $\ln3>1$ muss k kleiner sein als $100[2+\ln(2k)+10^9(1+\ln(2k))]$. Bei $10^{13}$ ist dieser Ausdruck kleiner als $3.31\cdot10^{12}$, da $2\cdot10^{13}<2^{45}$ und $45\ln2<32$. Seine Ableitung $100(1+10^9)/k$ bleibt danach unter 1. Also $k<10^{13}$.

Für $\alpha=\log_2 3$ zertifiziert die Funktion certificate den gekürzten Bruch
$$
p/Q=630118245525664765/397560349370386783,\qquad
0<p/Q-\alpha<1/Q^2,\quad 10^{13}<Q<10^{25}.
$$
Für $n=2,3$ und $t=(n-1)/(n+1)$ summiert sie $2\sum_{i=0}^{99}t^{2i+1}/(2i+1)$ für $\ln n$ (Integration der geometrischen Reihe). Der positive Rest ist höchstens $2t^{201}/(201(1-t^2))$. Division der entgegengesetzten Intervallenden liefert die Schranken für $\alpha$. Die Bruchsuche selbst ist für die Gültigkeit unerheblich.

Allgemein genügen $k\le K<Q$ und $0<p/Q-\alpha<1/(KQ)$. Dann kann $A/k>\alpha$ weder unter $p/Q$ liegen (Abstand mindestens $1/(kQ)$) noch gleich sein (gekürzter Nenner). Also $\ln\rho=k\ln2(A/k-\alpha)>\ln2/Q$ und $N<kQ/(3\ln2)<10^{38}$ beim ersten Bruch. Aus $2\cdot10^{38}<3^{81}$ und (3) folgt $k<8300$.

**Zwei Endkontrollen.** Der [kurze Weg](COLLATZ_RUNDE29_P2_HOEHEN.md) reduziert auf $k<100$. Unabhängig von jener Verschärfung prüft finite alle $5\le k\le10000$. Für $U_k\ge400$ beginne mit $R=4$, $w=2$ und runde $\rho$ nach oben auf ein Vielfaches von $10^{-5}$. Sobald $R^2\rho_{\rm oben}<8$, genügt dauerhaft $w=1$. Sechsmal wird R durch das Minimum aus R und der gleichartig aufgerundeten rechten Seite von (2) mit R und $N=400$ ersetzt. Monotonie sichert $r\le R$. Runde $1+R(w\rho_{\rm oben}R-1)$ für z ab und wähle das kleinste $b\ge1$ mit $2\cdot3^b>(R-1)U_k$. Der Test verwirft nur bei $k>(2+z_{\rm oben})(b+1)$. Die genaue Aufteilung ist 331 über die Mindesthöhe, 9583 mit halbem und 82 mit vollem Treffergewicht. Zusammen sind das alle 9996 Längen. Dies ist ein endlicher Ganzzahlbeweis nach allgemeiner Reduktion, keine Stichprobe.

**Externe Kontrolle.** [Halbeisen und Hungerbühler, Einleitung (E)](https://www.math.ch/norbert.hungerbuehler/publications/Optimal_bounds_for_the_length_of_rational_Collatz_cycles.pdf#page=1) nennen die Untergrenze 17 087 915 für die Variante mit erster Halbierung im ungeraden Schritt. Ein Umlauf hat dort genau A Schritte, da jeder Übergang $a_i$ Schritte benötigt und die ungeraden Zustände verschieden sind. Schon $A<2k<16600$ widerspricht dem. Diese Kontrolle wird für den internen Abschluss nicht benötigt. Der Gewinn gegenüber cycleTwo betrifft das Differenzprofil, kein Rekord für die allgemeine Mindestperiode.
