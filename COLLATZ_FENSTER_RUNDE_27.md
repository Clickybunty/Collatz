# Runde 27 · Eine obere Schranke aus der Verteilung der Höhen

## Satz für beliebige Fenster

Seien $\alpha=\log_2 3$, $c(x)=\log_2(1+1/(3x))$, $N>1$ und $q\ge1$. Für teilerfremde ganze $p,q$ setze
$$
b=\max(|\alpha-p/q|,|\alpha+c(N)-p/q|),\qquad R=(q-1)b.
$$
Für **jedes** Fenster aus q aufeinanderfolgenden ungeraden Bahnwerten $x_0,\ldots,x_{q-1}\ge N$ gilt
$$
\frac1q\sum_{i<q} c(x_i)
\le F_{p,q}(N):=\frac1q\sum_{j<q}c\left(N\,2^{\max(0,j/q-R)}\right).
$$
Der Beweis benötigt ganzzahlige Halbierungstiefen und die exakten Schrittgleichungen. Er gilt auch bei rationalen Zuständen mit diesen Gleichungen. Er setzt keine Rückkehr voraus.

**Beweis.** Setze $y_i=\log_2(x_i/N)\ge0$ und $E_i=y_i-ip/q+A_i$, wobei $A_i$ ab Fensteranfang zählt. Dann ist
$E_{i+1}-E_i=\alpha-p/q+c(x_i)$, also $|E_{i+1}-E_i|\le b$.
Mit $H=\max_{i<q}E_i$ gilt $0\le H-E_i\le R$. Die nichtnegativen Zahlen
$$
z_i=y_i+H-E_i=H+ip/q-A_i
$$
besitzen als Nachkommateile in sortierter Reihenfolge genau $\theta+j/q$, $0\le j<q$, $\theta=\{qH\}/q$. Denn Multiplikation mit p permutiert die Restklassen modulo q. Für den Index mit Rang j gilt deshalb $y_i\ge\max(0,j/q-R)$. Die Monotonie von c liefert die Behauptung. Die Verschiebung **nach oben** ist wesentlich, da sonst beim Übergang über eine ganze Zahl ein falscher Rang entstehen kann.

Für eine Periode k summiere über alle k Fensteranfänge, auch bei $q>k$. Jede Position zählt mit Vielfachheit q. Damit
$$
0<A_k/k-\alpha\le F_{p,q}(N)\le c(N).
$$
Bei $q>1$ und $b<1/q$ ist die letzte Ungleichung strikt. Für q=2, p=3 ist bei $N\ge3$ der Wert $b=\alpha+c(N)-3/2$ und die zweite Höhenschwelle $4N/(3+1/N)$. Die exakte Nachbarrechnung unten ist schärfer, denn $(4N-1)/3>4N/(3+1/N)$ für $N>1$.

**Ganzzahlige Ergänzung.** Sortiere die q tatsächlichen Werte aufsteigend ab Rang 0. Der Wert auf Rang j ist mindestens $N2^{\max(0,j/q-R)}$, denn mindestens q−j Werte erfüllen diese Schranke nach der Zuordnung im Beweis. In einer primitiven ganzzahligen Periode kommt jeder Zustand im Fenster höchstens $m=\lceil q/k\rceil$ Mal vor. Ist $u_s$ die ab 0 gezählte s-te ungerade Zahl ohne Faktor 3 ab N, so liegt Rang j zugleich mindestens bei $u_{\lfloor j/m\rfloor}$. Man darf also im Argument von c das Maximum beider Untergrenzen einsetzen. Dies gilt auch für das letzte angebrochene Periodenstück. Die Verschärfung benutzt die diskreten Zustände und gilt nicht allgemein für rationale Umläufe.

## Exakte benachbarte Zustände

Schreibe $x\to y$. Bei Tiefe 1 gilt $y\ge(3N+1)/2>(4N-1)/3$. Andernfalls gilt $3x+1\ge4N$. Also ist jeweils mindestens ein Wert $\ge(4N-1)/3$. Multiplikation der k Paarabschätzungen ergibt
$$
(2^{A_k}/3^k)^2\le
\left[(1+1/(3N))(1+1/(4N-1))\right]^k.
$$
Jeder Faktor zählt zweimal. Das ist der Lean-Satz für Paare. Da das Minimum wachsen muss, ist mindestens ein Paar strikt. Genauer, bei t Schritten der Tiefe 1 gilt
$$
2^{2A_k}\le (9+5/N)^t (9+21/(4N-1))^{k-t}.
$$
Denn das Wachstumspaar liefert höchstens $(3+1/N)(3+2/(3N+1))$ und das andere Paar höchstens $(3+1/N)(3+3/(4N-1))$. Es gilt $t\ge2k-A_k$ durch Summieren der Tiefen. Der erste Faktor ist kleiner, also darf t für eine schwächere, allein von $k,A_k,N$ abhängige Grenze durch $2k-A_k$ ersetzt werden. Die gewichtete Variante ist handbewiesen.

## Gleichmäßiger Grenzwert und Grenze der Methode

Aus $\ln(1+s)\le s$ folgt durch die geometrische Summe
$$
3N\ln 2\cdot F_{p,q}(N)\le
\frac{2^R}{2q(1-2^{-1/q})}.
$$
Für jede hypothetische Familie mit $N\to\infty$ folgt daher
$$
\limsup 3N\ln 2\,(A_k/k-\alpha)\le\frac1{2\ln 2}.
$$
Zuerst p/q festhalten, dann gegen $\alpha$ mit $|\alpha-p/q|<1/q^2$ und $q\to\infty$ approximieren. Solche Brüche existieren, denn unter den $L+1$ Nachkommateilen von $j\alpha$ für $0\le j\le L$ liegen zwei im selben der L gleich langen Teilintervalle. Die Differenz gibt $|q\alpha-p|<1/L$ mit $q\le L$. Kürzen verschlechtert die verlangte Schranke nicht. Die Nenner sind unbeschränkt, da $2^p=3^q$ unmöglich ist. Im iterierten Grenzübergang geht R gegen null und $q(1-2^{-1/q})\to\ln 2$. Keine Größenbeziehung zwischen k und N wurde vorausgesetzt.

**Schärfe für rationale Umläufe.** Wähle $p=\lceil q\alpha\rceil$ mit $\delta=p-q\alpha\to0^+$ und gekürzten Brüchen. Zur Existenz genügt die obige Approximation. Liegt $q\alpha$ knapp über einer ganzen Zahl mit Abstand $\epsilon$, multipliziere q mit $\lfloor1/\epsilon\rfloor$. Der neue Abstand von unten ist positiv und kleiner als $\epsilon$. Kürzen verkleinert ihn weiter. Setze $A_i=\lfloor ip/q\rfloor$ für $0\le i\le q$. Die Differenzen sind 1 oder 2 für hinreichend große q. Der Fixpunkt $x_0=B_q/(2^p-3^q)$ erzeugt einen positiven rationalen Umlauf. Für alle $i<q$ gilt
$$
\log_2(x_i/x_0)=\{ip/q\}-i\delta/q+\sum_{j<i}c(x_j).
$$
Die volle Summe ist $\delta$, daher weicht die linke Seite höchstens um $\delta$ vom jeweiligen Gitterpunkt ab. Mit $N=\min x_i$ gilt $-\delta\le\log_2(N/x_0)\le0$ und wegen $c(N)\le\delta$ geht N gegen unendlich. Somit weichen $\log_2(x_i/N)$ höchstens um $2\delta$ von der permutierten Gitterfolge ab. Wegen $s/(1+s)\le\ln(1+s)\le s$ unterscheidet sich $3N\ln 2\,c(x_i)$ von $N/x_i$ gleichmäßig um höchstens $1/(3N)$. Das Mittel konvergiert folglich gegen $\int_0^1 2^{-t}\,dt=1/(2\ln 2)$.

Die rationale Familie hat nach Kürzung ungerade, zu 3 teilerfremde Zähler und Nenner, wie die Rotationsgleichung im [Audit](COLLATZ_AUDIT_RUNDE_27.md) zeigt. Die Tiefen stimmen also auch bewertungstheoretisch. Damit ist die Konstante für diese Erweiterung optimal. Ob ein solcher Umlauf ganzzahlig ist, folgt aus dieser Rechnung in keiner Richtung. Die Grenzaussage und der Fenstersatz für allgemeines q sind analytische Beweise ohne Lean-Zertifikat.
