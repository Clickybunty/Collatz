# Runde 18 · Die letzte ungerade Kante und der Rückweg

**Ergebnis.** Jede zusätzliche positive Periode muss $2N$ durchlaufen. Die Höhe des ungeraden Maximums liefert scharfe Tests für den Weg dorthin. Ein allgemeiner Ausschluss folgt aus den hier bewiesenen Tests bisher nicht. Die [Synergien](COLLATZ_SYNERGIEN_RUNDE_18.md) enthalten den verschärften Restklassentest, die [Lean-Prüfung](COLLATZ_LEAN_PRUEFUNG_RUNDE_18.md) grenzt den formalen Anteil ab.

## 1. Was zurückkehrt

Es gilt $C(n)=n/2$ für gerade n und $C(n)=3n+1$ für ungerade n. Eine positive Periode enthält einen ungeraden Wert, da reine Halbierungen streng fallen. Wir betrachten die erste Periode der ungeraden Teilfolge $U(x)=(3x+1)/2^{v_2(3x+1)}$ und rotieren sie zu $x_0=N$. Eine Einpunktperiode hätte $(2^a-3)N=1$ und damit $N=1$. Sonst ist $k>1$, die k ungeraden Werte sind verschieden und größer als eins. Schreibe $x_m=M$, $x_{k-1}=y$, $a=a_{k-1}$, $x_k=N$.

Ein ungerades Argument von C liefert immer eine gerade Zahl. Das einzige Urbild des ungeraden N unter C ist daher $2N$. Es gilt genau
$$
y\longmapsto 2^aN\longmapsto 2^{a-1}N\longmapsto\cdots\longmapsto2N\longmapsto N.
$$
Insbesondere $C^a(y)=2N$. Das gewöhnliche Maximum ist $3M+1$, das gewöhnliche Minimum N. M ist ungerade, $2N$ gerade. Auch wenn ein gerader Block unter M beginnt, kann er $2N$ erreichen. Jede solche Begegnung erzwingt sofort N, also gibt es vor der ersten Rückkehr keine frühere Begegnung nach dem Start.

## 2. Vollständiger lokaler Test an der letzten Kante

Für ungerades $N>1$ und ganzes $a\ge1$ ist $y=(2^aN-1)/3$ genau dann eine positive ganze Zahl, wenn $N\equiv(-1)^a\bmod3$. Sie ist dann automatisch ungerade. Wegen $3y+1=2^aN$ ist die Bewertung exakt a, äquivalent zu $3y+1\equiv2^a\bmod 2^{a+1}$. Außerdem $\gcd(y,N)=1$. Für $a=1$ wäre $y<N$, für jedes $a\ge2$ ist $y>N$ mit
$$
 y-N=((2^a-3)N-1)/3\ge(N-1)/3 .
$$
Der gesamte lokale Exponentenbereich bei vorgegebenen Extrema ist
$$
2\le a\le\left\lfloor\log_2((3M+1)/N)\right\rfloor,\quad
2^aN\equiv1\bmod3,\quad 2^aN\not\equiv1\bmod9 .
$$
Die letzte Bedingung ist genau $3\nmid y$, notwendig wegen seines eigenen Eingangs. Für die isolierte Kante ohne Vorgeschichte entfällt sie. Die Liste entscheidet die Kante mit $N<y\le M$ und Dreierfreiheit, nicht die Einbettung. Bei $y<M$ gilt sogar $2^aN\le3M-5$ wegen der ungeraden Ranglücke. Gleichheit $2^aN=3M+1$ charakterisiert $m=k-1$.

Am Minimum erzwingt A01 den Ausgang 1 und $N\equiv3\bmod4$, damit $3y+1\equiv3\cdot2^a\bmod 2^{a+2}$. Insbesondere $y\equiv9\bmod16$ bei $a=2$, sonst $y\equiv5\bmod8$. Am Maximum ist der Eingang 1 und der Ausgang mindestens 2. Für dessen Vorgänger $p$ gilt $3p+1=2M$, $p\equiv3\bmod4$. Aus $3\nmid p$ und $M\equiv1\bmod4$ folgen die Klassen $17,29\bmod36$. Bei $y=M$ muss daher $2^aN\equiv52,88\bmod108$ gelten.

| Klasse von N | Rückkehr | Auswirkung auf die Höhe |
|---|---|---|
| $7\bmod12$ | gerade a ab 2 | Bei 2 liegt y unter $2N$. Ab 4 gilt $3M+1\ge16N$. |
| $11\bmod12$ | ungerade a ab 3 | $3M+1\ge8N$, ab 5 sogar $\ge32N$. |

Bei $a=2$ ist $y<(3N+1)/2$, also kann kein Anstieg y erreichen. Sein Vorgänger z erfüllt $3z+1=2^b y$, $b\ge2$. Somit $9z\ge16N-7$. Bei $b\ge3$ gilt sogar $9M\ge32N-11$. Bei $b=2$ folgt $9\mid N-1$. Allgemein führen s abschließende Zweien von $1+(4/3)^s(N-1)$ nach N und verlangen $3^s\mid N-1$. Am anderen Ende geben genau r anfängliche Einsen $v_2(N+1)=r+1$ durch $U(x)+1=3(x+1)/2$ auf Anstiegen. A03 verbietet $a_1\ge3$ und $N\equiv3\bmod16$, K01 zusätzlich $N\equiv11\bmod64$.

## 3. Abstände und zeitliche Lage

Für $\delta=M-2N$ gelten J06, K02 und T03 zusammen, also $\delta\ge15$, in der zweiten Klasse sogar $\ge19$, sowie $\delta>cN$. Aus den beiden Eingängen folgt
$$
3(p-y)=2\bigl(M-2^{a-1}N\bigr).
$$
Der rechte Klammerausdruck ist ein ungerades Vielfaches von 3. Bei $a=2$ sind $y<p<M$, $p-y=2\delta/3>2cN/3$ und $3(M-y)=2N+3\delta+1$. Bei $a\ge3$ wechselt die Ordnung von p und y an $2^{a-1}N$, die Gleichheit ist ausgeschlossen. Hier ist $y>2N$ selbst schon hoch. Bei festem a und wachsendem $M/N$ wächst $(M-y)/N=M/N-2^a/3+1/(3N)$. Ein großer Rücksprung ist nur mit entsprechend großem a möglich.

Sei $h=k-m$ und seien $H_-,B_-$ Exponentensumme und affiner Zähler auf dem Weg von M nach N. Dann
$$
 2^{H_-}N=3^hM+B_-,\qquad
 2^{H_-}>(2+c)3^h+B_-/N.
$$
Dies ist ein Ausschluss bei zu kleiner tatsächlicher Suffixsumme. Insbesondere $H_-\ge1+\lfloor h\log_2 3+\log_2(2+c)\rfloor$. Für $h=1$ muss $a\ge3$ sein. Bei binären Exponenten gilt $(4/3)^h>2+c$, also $h\ge3$. Beim Hinweg mit Summe $H_+$ gilt wegen des Produkts
$$
 H_+<m\log_2(3+1/N)-\log_2(2+c),\quad A=H_++H_-.
$$
Beide Summen gehören zur selben Zeitordnung. Im Gesamtprodukt hebt sich der Extremquotient auf. Es bleiben $k\log_2(3+1/M)<A<k\log_2(3+1/N)$ und $A\ge k-1+a$.

Schreibe $r_\pm,d_\pm$ für die Anzahlen der Anstiege und Abstiege auf Hin- und Rückweg und $e_\pm=\sum_{\pm}(a_i-2)_+$. Aus jedem Anstieg folgt der Faktor $3/2$ für $x+1$, Abstiege verkleinern ihn. Daher $(3/2)^{r_+}\ge(M+1)/(N+1)>((2+c)N+1)/(N+1)$ und $r_+\ge2$. Insbesondere $m\ge2$. Die Rückwegforderung lautet
$$
 d_-\ln(4/3)+e_-\ln2> \ln(2+c)+r_-\ln(3/2)
$$
durch $H_-=r_-+2d_-+e_-$. Es gibt mindestens einen Abstieg, bei $a=2$ mindestens zwei. Schritte und maximale gleichgerichtete Phasen sind getrennt zu zählen. Die [Phasenprüfung](COLLATZ_SYNERGIEN_RUNDE_18.md) gibt zusätzliche Untergrenzen für ihre Anzahl. Aus der Höhe allein folgt keine hier bewiesene feste Zahl von Richtungswechseln über die zyklische Notwendigkeit hinaus.

## 4. Der offene Abschnitt und seine arithmetischen Tests

Mit $t=k-1$, $S_j=\sum_{i<j}a_i$, $A_t=S_t$, $B_0=0$, $B_{j+1}=3B_j+2^{S_j}$ gilt
$$
2^{A_t}y=3^tN+B_t,\qquad
(2^{A_t+a}-3^{t+1})N=3B_t+2^{A_t}.
$$
Die zweite Gleichung ist genau $DN=B$. Als zusätzliche Tests vor einer vollständigen Schließungsprüfung dienen die folgenden Forderungen.

* Für jedes Präfix ist $3^jN+B_j\equiv2^{S_j}\pmod{2^{S_j+1}}$. Die letzte solche Kongruenz erzwingt über $3Z_i=Z_{i+1}-2^{S_i}$ für $Z_i=3^iN+B_i$ rückwärts alle früheren Bewertungen. An der Naht muss zugleich $2^{A_t}y\equiv B_t\bmod3^t$ gelten. Für die letzten l Schritte mit Summe L und Zähler Q gilt sogar $2^LN-Q\equiv\pm3^l\bmod3^{l+1}$ wegen Dreierfreiheit des Starts. Bei vorgegebener Geschichte und Zukunft koppelt der chinesische Restsatz diese Bedingungen mit der eindeutigen Zweierklasse.
* Für $0<j<k$ gilt $(2^{S_j}-3^j)N<B_j\le2^{S_j}M-3^jN$, rechts Gleichheit genau bei m. Links beträgt der Spielraum mindestens $2^{S_j+1}$, rechts außerhalb von m ebenso. Für jeden echten Suffix zum Minimum gilt $2^L>3^l$. Jeder echte Weg ab M hat dieselbe strikte Potenzordnung, jeder echte Weg nach M erfüllt $2^L<(3+1/N)^l$.
* Aus der letzten Kante und dem offenen Weg folgt $\gcd(B_t,N)=\gcd(B_t,y)=1$, da N ungerade, $3\nmid y$ und $\gcd(N,y)=1$. An der Teilung bei M gilt mit Hinwegzähler $B_+$ sogar $\gcd(N,B_+)=\gcd(N,M)=\gcd(N,B_-)$ durch Reduktion modulo N. Für $q=1$ haben zwei gleiche l-Fenster mit Summe L Startabstand mindestens $2^{L+1}$ und Endabstand mindestens $2\cdot3^l$ durch Subtraktion und Teilerfremdheit.
* Strikte Ungleichungen für reelle Höhen liefern hier keine eigenständige feste Restklasse. Erst der Ausschluss bestimmter Exponenten und deren tatsächliche Nachbarschaft erzeugen den [modularen Test](COLLATZ_SYNERGIEN_RUNDE_18.md).

## 5. Falsifikation einer lokalen Schlussregel

**WIDERLEGT** ist die Unvereinbarkeit allein der Höhenforderung mit einer exakten letzten Kante, sogar bei $y=M$ und einem echten Eingang zu M. Setze symbolisch $N=119+432t$, $M=y=317+1152t$, $p=211+768t$ für beliebiges ganzes $t\ge0$. Es gilt $3p+1=2M$, $3M+1=8N$, $N<p<M$. Alle drei sind ungerade und dreierfrei. Wegen $c\le1/2$ und $M>(5/2)N$ ist T03 als Zahlenungleichung erfüllt. Das ist eine affine Familie lokaler Daten. Es wird kein Weg von N zu p behauptet. **OFFEN** bleibt die Existenz einer vollständigen Periode. Diese Unterscheidung ist für den Ausschlussversuch entscheidend.
