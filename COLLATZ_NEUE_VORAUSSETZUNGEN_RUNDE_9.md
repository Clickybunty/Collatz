# Runde 9 – Neue notwendige Bedingungen und Beweise

[Katalog](COLLATZ_BEDINGUNGSKATALOG.md) · [Synergieketten](COLLATZ_SYNERGIEN_RUNDE_9.md) · [Graph](COLLATZ_ABHAENGIGKEITSGRAPH.md)

Es gilt das Modell Z des Katalogs. Alle Sätze sind **BEWIESEN** als Implikationen. Grenzaussagen setzen ausdrücklich eine gedachte Familie verschiedener Perioden voraus. Die Neuheit bezieht sich auf die dokumentierten Bedingungen der Vorarbeit. Alle Logarithmen ohne Index sind natürlich.

## K01 – Ein verbotener Anfang und sein Gegenstück am Ende

Am Minimum gilt $N\not\equiv11\pmod{64}$. Denn in dieser Klasse gilt $a_0=1$, $x_1=(3N+1)/2\equiv17\pmod{32}$ und daher $a_1=2$. Somit ist $x_2=(9N+5)/8\equiv13\pmod{8}$ und $a_2\ge3$. Es folgte

$$
x_3\le(27N+23)/64<N.
$$

Das Argument gilt auch über einen Periodenrand. Insbesondere erzwingt $N\equiv11\pmod{12}$ jetzt $N\ge23$. In diesem Fall gilt nach C01 am Eingang von $N$ ein ungerader Exponent $b\ge3$, also $3M+1\ge 2^bN\ge8N$. Die einzelne verbotene Klasse ist ein Spezialfall der Präfixmethode. Die Verbindung mit der letzten Kante wird in K02 benötigt.

## K02 – Gemeinsame Extremalschranke

$$
\boxed{M\ge2N+15.}
$$

Für $N\equiv11\pmod{12}$ liefert K01 bereits $M-2N\ge(2N-1)/3\ge15$.

Für $N\equiv7\pmod{12}$ ist $M\equiv5\pmod{12}$ nach B01. Daher ist $M-2N\equiv3\pmod{12}$. Nach J06 genügt es, die Gleichheit $M=2N+3$ zu untersuchen. Dann ist $3M+1=6N+10<8N$ wegen $N\ge7$. Alle Exponenten sind also 1 oder 2. Die unmittelbaren ungeraden Vorgänger von Minimum und Maximum lauten

$$
y=(4N-1)/3,\qquad p=(2M-1)/3=y+2.
$$

Nun liegt $y<(3N+1)/2$. Kein Anstieg aus der Periode kann so tief enden. Der Eingang von $y$ hat also Exponent 2 und folglich ist $y\equiv1\pmod3$. Damit wäre $3\mid p$, im Widerspruch zu C01. Das beweist die Behauptung.

Genauer gilt für $N\equiv11\pmod{12}$ sogar $M-2N\equiv7\pmod{12}$, also mindestens 19. Bei $M=2N+15$ ist deshalb $N\equiv7\pmod{12}$ erforderlich. Für $N>23$ erzwingt diese Gleichheit außerdem $3M+1<8N$, also ein binäres Wort. Erreichbarkeit der Gleichheit wird nicht behauptet.

## K03 – Getrennte Budgets beider Wege

Sei $t$ die Zeit von $N$ bis $M$, $u=k-t$ die Rückzeit. Die Hin- und Rückwege haben $r_+,r_-$ Anstiege, $d_+,d_-$ Abstiege und $E_+,E_-$ Zusatzhalbierungen über zwei. Setze

$$
L_+=\frac{M+1}{N+1},\quad L_-=\frac{M-1}{N-1},\quad
\lambda=\frac{3(N+1)}{4N},\quad L=\frac MN.
$$

Dann gelten

$$
L_+\le(3/2)^{r_+}\lambda^{d_+}2^{-E_+},
\qquad
L<(4/3)^{d_-}2^{E_-}(3/2)^{-r_-}.
$$

**Beweis.** Auf $x+1$ hat ein Anstieg Faktor $3/2$. Bei einem Abstieg mit Ziel $y$ ist
$(y+1)/(x+1)=3(y+1)/(2^a y+2)<2^{2-a}\lambda$, denn $y\ge N$. Multipliziere auf dem Hinweg. Rückwärts gilt $x/y=(2^a-1/y)/3<2^a/3$ auf jeder Kante. Multiplikation gibt die zweite Schranke.

Insbesondere $t\ge d_++\lceil\log_{3/2}(L_+2^{E_+}/\lambda^{d_+})\rceil$. Bei $b=\max a_i$ gilt $E_-\le(b-2)d_-$ und somit

$$
u\ge r_-+1+\left\lfloor\frac{\log L+r_-\log(3/2)}{\log(2^b/3)}\right\rfloor.
$$

Die Wege teilen sich $r,d,E$ ohne Überschneidung. Auch wenn $b$ unbeschränkt ist, erzwingt $L\to\infty$ wachsende Hinzeit. Eine wachsende Rückzeit folgt hier bei beschränktem $b$.

## K04 – Packung der lokalen Gipfel und Täler

Schreibe $v_i$ für die lokalen Minima, $p_i$ für die jeweils folgenden Gipfel und $l_i,h_i$ für die Anstiegs- und nachfolgenden Abstiegslängen. Indizes laufen modulo $s$. Es gilt

$$
p_i+1=(3/2)^{l_i}(v_i+1),\qquad
p_i-1\ge(4/3)^{h_i}2^{e_i}(v_{i+1}-1),
$$

wobei $e_i$ die Summe von $a-2$ auf diesem Abstieg ist. Die zweite Ungleichung folgt durch Multiplikation von $2^a(y-1)=3(x-1)+4-2^a\le3(x-1)$. Sie ist strikt bei $e_i>0$.

Alle Gipfel liegen in den Klassen 17 und 29 modulo 36 (B02). Für $m$ verschiedene Gipfel ist ihre Spanne mindestens

$$
P(m)=36\lfloor(m-1)/2\rfloor+12((m-1)\bmod2).
$$

Für $m$ Täler gilt entsprechend $V(m)=12\lfloor(m-1)/2\rfloor+4((m-1)\bmod2)$ nach A02. Je zwei Rangschritte in der jeweiligen Teilliste kosten mindestens einen vollen Modul, ein einzelner mindestens die kleinste Klassenlücke. Insbesondere

$$
M\ge(3N+1)/2+P(s),\qquad
(2M-1)/3\ge N+V(s).
$$

Denn jeder Gipfel liegt mindestens auf der Höhe des kleinsten möglichen Anstiegsziels und jedes Tal höchstens beim größten möglichen Anstiegsstart. Für $m$ Phasen mit $l_i\ge l$ gilt sogar $M+1\ge(3/2)^l(N+1)+P(m)$. Für $m$ Abstiege mit $(4/3)^{h_i}2^{e_i}\ge T$ gilt $M-1\ge T(N-1)+P(m)$. Beide Folgerungen verwenden die jeweiligen Gipfel als gemeinsame Ressource.

## K05 – Das Phasenbudget mit Verlusten an den Extrema

Für $0\le j<s$ setze

$$
U_j=\log_{3/2}\frac{M+1-P(j+1)}{N+1+V(j+1)},\qquad
D_j=\log_{4/3}\frac{M-1-P(j+1)}{N-1+V(j+1)} .
$$

Die Argumente sind positiv nach K04. Dann gilt

$$
r\le\sum_{j<s}U_j,\qquad d+E\log_{4/3}2\le\sum_{j<s}D_j.
$$

**Beweis.** Multipliziere die beiden Beziehungen in K04 jeweils über alle Phasen. Die zyklische Verschiebung der Täler ändert das Produkt nicht. Der $(j+1)$-größte Gipfel ist höchstens $M-P(j+1)$ und das $(j+1)$-kleinste Tal mindestens $N+V(j+1)$. Nach der Produktbildung darf man Zähler und Nenner getrennt sortieren. Logarithmieren ergibt die Grenzen. Bei $s>1$ sind beide Summen strikt kleiner als die entsprechenden rechten Seiten in D06. Für $E>0$ ist die zweite Ungleichung strikt.

## K06 – Häufigkeit und Höhe bei fester oder wachsender Phasenzahl

Schreibe $\gamma=\log_{4/3}2$, $c=1/\log(3/2)+1/\log(4/3)$ und $b_0=\log(7/6)/\log(4/3)$. K05 und D02 liefern

$$
2k-A+E\le\sum U_j,\qquad A-k+(\gamma-1)E\le\sum D_j,
$$
$$
s\ge\left\lceil\frac{k+\gamma E}{c\log L+b_0}\right\rceil.
$$

Für die letzte Formel addiere beide Schranken und verwende $L_+\le L$, $L_-\le7L/6$. Gleichzeitig gilt $P(s)\ge18(s-1)-6$ und damit

$$
18s\le M-(3N+1)/2+24.
$$

Bei $L\le C$ folgt $k+\gamma E\le(c\log C+b_0)((C-3/2)N+24)/18$. Insbesondere ist $k=O(N)$ in dieser Lage. Bei $s/k\to0$ wächst $L$ mindestens wie $\exp(((k+\gamma E)/s-b_0)/c)$. Ist $A/k\to\log_2 3$, gelten außerdem
$r/k=2-\log_2 3+E/k+o(1)$ und $d/k=\log_2 3-1-E/k+o(1)$. Bei beschränktem $L$ ist also $E/k$ um einen positiven Betrag unter $\log_2 3-1$, da $d\ge s$. Das sind bedingte Grenzfolgerungen.

## L01 – Die Schwellenfolge kodiert alle lokalen Extrema

Sortiere $y_1<\cdots<y_k$. Schreibe $\alpha_j$ für den ausgehenden, $\beta_j$ für den eingehenden Exponenten. Sei $c_h$ die Zahl der Aufwärtskanten über den Schnitt nach Rang $h$, mit $c_0=c_k=0$. Dann

$$
c_j-c_{j-1}=\mathbf1_{\alpha_j=1}-\mathbf1_{\beta_j=1}.
$$

Beim Einbeziehen eines Rangs beginnt genau dann ein neuer Aufwärtsbogen, wenn der Ausgang steigt. Ein Bogen endet genau dann, wenn der Eingang steigt. Die Differenz ist somit $+1$ an Tälern, $-1$ an Gipfeln und sonst 0. Die Gesamtvariation der Schnittzahlen ist $2s$. Jeder echte untere Rangabschnitt enthält strikt mehr Täler als Gipfel, da $c_h>0$. Insbesondere ist $c_h\le s$. Wo $c_h=s$, liegen alle Täler unten und alle Gipfel oben.

## L02 – Gegensinnige Exponentenbudgets am selben Schnitt

Setze $z_h=\#\{j\le h:\alpha_j=1\}$ und $e_h=\sum_{j\le h}(\beta_j-2)_+$, wobei $t_+=\max(t,0)$. Dann

$$
\sum_{j\le h}\beta_j=2h-z_h+c_h+e_h .
$$

Die Anzahl eingehender Einsen ist nach L01 genau $z_h-c_h$. Für $g_i=y_{i+1}-y_i$ setze
$T_h=\sum_{i=1}^{k-1}(c_h-|i-h|)_+g_i$.
Dann gilt für $0<h<k$

$$
2h-z_h+c_h+e_h>
hA/k+\frac{3T_h}{(3M+1)\log 2}.
$$

**Beweis.** Der minimale Austausch aus V4 hat für die Identität die Größe $T_h$, denn die $c_h$ Paare der nächsten Ranggruppen überspannen jede Lücke mit der angegebenen dreieckigen Vielfachheit. Für $f(y)=\log(3y+1)$ ist $f'\ge3/(3M+1)$. Der Austausch trägt daher mindestens $3T_h/(3M+1)$ bei. In V4 ist der untere Mittelwert von $\log(3+1/y)$ strikt größer als der Gesamtmittelwert. Division durch $\log 2$ liefert die Behauptung. Sie kann eine ganze zusätzliche Halbierung erzwingen, sobald die vergrößerte rechte Seite die nächste ganze Zahl erreicht.

## L03 – Mehrere Schwellen mit exakten Zweierbewertungen

Für jedes benachbarte Rangpaar $(y_i,y_{i+1})$ sei $H_i$ die Summe der längsten gemeinsamen Exponentenzukunft, $b_i$ das Minimum der beiden ersten abweichenden Exponenten, $u_i$ die Länge der gemeinsamen Vergangenheit. Setze $w_i=2^{H_i+b_i}3^{u_i}$. Aus V2 folgt $g_i\ge w_i$. Insbesondere

$$
\sum_{i<k} c_i w_i\le\frac12\sum_{\alpha_j=1}(y_j+1)
=\sum_{\rm Gipfel}p-\sum_{\rm Täler}v
\le s(M-N)-\sum_{j=1}^{s}(P(j)+V(j)).
$$

Jeder positive Schritt durchquert die von ihm überspannten Lücken einmal. Die positiven Schritte summieren sich über die Phasen zu den Gipfelhöhen abzüglich der Talhöhen. K04 beschränkt die beiden sortierten Listen. Außerdem darf in L02 jedes $g_i$ durch $w_i$ nach unten ersetzt werden.

Für **jede** Auswahl von Rängen $j_1<\cdots<j_m$ gilt eine weitere gemeinsame Verschärfung. Berechne $w(a,b)$ nach derselben Paarregel auch für nicht benachbarte Ränge. Für ein Paar $a<b$ ist $y_b-y_a$ ein **ungerades** Vielfaches von $w(a,b)$ wegen der exakten Zweierbewertung. Ist $D_0$ irgendeine bewiesene untere Grenze, so erhöhe sie auf das kleinste positive ungerade Vielfache von $w(a,b)$ mindestens $D_0$. Beginne mit $D_0=2$ für benachbarte ausgewählte Ränge. Für größere Auswahlabstände verwende als $D_0$ das Maximum aller Summen der bereits verschärften Grenzen links und rechts eines inneren ausgewählten Rangs. Induktion über die Zahl der Zwischenränge beweist die Gültigkeit, da die wirklichen Abstände sich exakt addieren. Dies kombiniert überlappende Paarforderungen ohne Addition überlappender Strecken.

## L04 – Schwellengewichte und quadratische Änderungen

Mit $Q_h=\sum_{j\le h}(\beta_j-A/k)$ gilt die quantitative Verschärfung von J04

$$
\sum_{j=1}^k(A/k-\beta_j)y_j
>\frac{3}{(3M+1)\log 2}\sum_{h<k}g_h T_h
\ge\frac{3\sum_{h<k} c_h w_h^2}{(3M+1)\log 2}.
$$

Partielle Summation ergibt links $\sum Q_h g_h$. L02 liefert die strikte Grenze und $T_h\ge c_h g_h$. Dieselben Gewichte liefern über J05 die zweite Bedingung

$$
P_1-\sum_j(2^{\beta_j}-3)y_j^2
\ge 3\sum_{h<k}c_h w_h^2.
$$

Denn das Quadrat jeder Kantenlänge enthält mindestens die Summe der Quadrate ihrer Lücken. Jede Lücke wird von $2c_h$ gerichteten Kanten benutzt. Die beiden linken Seiten messen verschiedene Größen, die gemeinsame Untergrenze ist kein Gleichheitsanspruch.

## L05 – Einzelränge und Extremzonen

An jedem Rang mit $y<(3N+1)/2$ ist $\beta\ge2$. Bei $y>(3M+1)/4$ ist $\beta=1$. Für die Ausgänge gelten dagegen $\alpha=1$ bei $y<(4N-1)/3$ und $\alpha\ge2$ bei $y>(2M-1)/3$. Alle vier Aussagen folgen durch Einsetzen der kleinsten bzw. größten zulässigen Nachbarn in 01.

Somit sind **alle** Werte unter $(4N-1)/3$ Täler und **alle** Werte über $(3M+1)/4$ Gipfel. Ist die Zahl der ersten solchen Werte $m$, dann ist $c_h=h$ für $h\le m$. Bei $n$ solchen obersten Werten gilt $c_{k-h}=h$ für $h\le n$. Zudem

$$
V(m)<(N-1)/3,\qquad P(n)<(M-1)/4
$$

durch K04 und die strikten Intervallenden. Beide Gruppen enthalten mindestens einen Wert. Eine Übertragung der Gruppenmittel von J03 auf innere Einzelränge ist dafür nicht nötig.

## M01 – Gleichzeitige Vergangenheit und Zukunft

Fixiere an einem ungeraden Zustand $y$ eine Vergangenheit $u$ der Länge $m\ge1$ und Summe $H$ in zeitlicher Reihenfolge und eine Zukunft $v$ der Länge $l\ge1$ und Summe $G$. Setze $a=2^{G+1}$, $b=3^m$. Notwendig sind

$$
2^H y\equiv B(u)\pmod b,\quad 2^H y\not\equiv B(u)\pmod{3b},
\qquad 3^l y+B(v)\equiv2^G\pmod a.
$$

Die erste Bedingung bestimmt die Ganzzahligkeit des ältesten Vorgängers $z=(2^Hy-B(u))/b$. Die zweite schließt $3\mid z$ aus. Die dritte ist 03. Wegen der invertierbaren Koeffizienten verbleiben **genau zwei Klassen modulo $3ab$** für dieses Kongruenzsystem. Sie bilden zwei der drei Hebungen einer einzigen Klasse modulo $ab$. Das ist eine Zählung vor Größen- und Schließungsprüfung.

Für die lokale Realisierung müssen außerdem die Größenbedingungen gelten. Für jeden Suffix $w$ von $u$ der Länge $j$ und Summe $F$ sowie jedes Präfix $w'$ von $v$ der Länge $i$ und Summe $I$ gilt

$$
\frac{3^jN+B(w)}{2^F}\le y\le\frac{3^jM+B(w)}{2^F},\qquad
\frac{2^IN-B(w')}{3^i}\le y\le\frac{2^IM-B(w')}{3^i}.
$$

Dies folgt aus 02 in beiden Richtungen. Die erste Kongruenz impliziert die Teilbarkeit für jeden Suffix durch Reduktion modulo $3^j$ und F03, denn die vorangestellte Zweierpotenz ist invertierbar. Alle so erhaltenen Vorgänger sind ungerade und wegen der Intervalle positiv. Bei jedem Übergang garantiert das ungerade Ziel die exakte Bewertung. Zusammen mit 03 genügt das System für einen offenen Abschnitt im Intervall mit dreierfreiem ältestem Start. Identifikationen über Periodenränder oder Verschiedenheit werden dabei nicht gefordert.

## M02 – Dichte identischer beidseitiger Wortstücke

Liegen $c\ge2$ verschiedene Zustände in den beiden Klassen aus M01 und hat der gemeinsame Intervallschnitt Länge $T$ (oberes minus unteres Ende), so gilt

$$
T\ge ab\left(3\lfloor(c-1)/2\rfloor+((c-1)\bmod2)\right).
$$

Nach Subtraktion eines Klassenvertreters und Division durch $ab$ sind nur zwei von drei Restklassen erlaubt. Zwei Rangschritte kosten mindestens drei Einheiten. Das verbessert die bloße Packung $(c-1)ab$ ab $c=3$. Für Gipfel nach mindestens $l$ Anstiegen vor mindestens $h$ aufeinanderfolgenden Zweien gilt konkret $ab=2^{2h+1}3^l$. Die Gipfel liegen zusätzlich zwischen $(3/2)^l(N+1)-1$ und $M$. So beschränkt die Lage der Zusatzhalbierungen die Häufigkeit solcher Phasengrenzen.

## M03 – Geordneter Transport der Einheit an den Gipfeln

Für einen Abstieg von $p_i$ zum Tal $v_{i+1}$ mit Exponenten $b_1,\ldots,b_{h_i}$ und $F_j=\sum_{t=1}^j b_t$ gilt

$$
p_i-1=(4/3)^{h_i}2^{e_i}(v_{i+1}-1)+
C_i,\qquad
C_i=\sum_{j=1}^{h_i}\frac{2^{F_{j-1}}(2^{b_j}-4)}{3^j}.
$$

Dies folgt durch wiederholtes rückwärtiges Einsetzen von $x-1=(2^a(y-1)+2^a-4)/3$. Für festes $h_i,e_i$ ist

$$
\frac43(2^{e_i}-1)\le C_i\le(4/3)^{h_i}(2^{e_i}-1).
$$

**Beweis der Extremallage.** Verschiebt man eine Zusatzhalbierung von einer späteren an eine frühere Stelle, so wächst $B$ nach F07. Bei festem Ziel und fester Gesamtsumme sinkt der formale Start $(2^{F_{h_i}}v_{i+1}-B)/3^{h_i}$ und damit $C_i$. Das Minimum liegt bei $(2+e_i,2,\ldots,2)$. Dort ergibt Einsetzen $4(2^{e_i}-1)/3$. Das Maximum liegt bei der letzten Stelle und ergibt die rechte Seite. Das Umordnen dient nur dem algebraischen Vergleich. Es wird keine freie Wahl der Schritte auf einer Bahn unterstellt.


Damit verschärft sich die zweite Schranke in K05 zu

$$
d+\gamma E+
\sum_i \log_{4/3}\left(\frac{M-1}{M-1-\frac43(2^{e_i}-1)}\right)
\le \sum_{j<s}D_j .
$$

Denn beim Produkt über alle Abstiege tritt anstelle von $p_i-1$ nun $p_i-1-C_i$ auf. Der Verlustfaktor $(p_i-1)/(p_i-1-C_i)$ ist mindestens der angegebene Quotient, da $p_i\le M$ und $C_i$ die bewiesene Untergrenze hat. Alle Nenner sind positiv nach der exakten Formel. Der Verlust ist bei $E>0$ strikt positiv. Für feste $s,E$ ist er mindestens

$$
s\log_{4/3}\left(\frac{M-1}{M-1-\frac43(2^{E/s}-1)}\right).
$$

Die Funktion im Summanden ist konvex auf dem positiven Nennerbereich, da die Exponentialfunktion konvex und $z\mapsto-\log(M-1-4(z-1)/3)$ dort wachsend und konvex ist. Die Mittelwertungleichung liefert die letzte Aussage. Somit hat die Verteilung der Zusatzhalbierungen über die Phasen einen quantifizierbaren Mindestpreis im Phasenbudget.

## M04 – Entfernung zur doppelten Höhe und gemeinsamer Rückweg

Schreibe $\delta=M-2N$. Dann gilt **für jede** hypothetische Periode

$$
\boxed{N\le4\delta\,3^{v_3(\delta)}\le4\delta^2,\qquad
M\ge2N+\max(15,\sqrt N/2).}
$$

Für $\delta\ge N/2$ ist die erste Ungleichung unmittelbar erfüllt. Sei nun $0<\delta<N/2$. Dann $3M+1<8N$ wegen $N\ge7$. Alle Exponenten sind 1 oder 2. Bezeichne die jeweils $i$ Schritte zurückliegenden Zustände von $N$ und $M$ mit $p_i,q_i$, also $p_0=N,q_0=M$. Die ersten Rückwärtsexponenten sind 2 bzw. 1. Somit

$$
p_1=(4N-1)/3,\qquad q_1=(4N+2\delta-1)/3.
$$

Gehe ab diesem Paar so lange mit identischen Rückwärtsexponenten weiter, bis zum ersten Paar $p_j,q_j$ mit verschiedenen **eingehenden** Exponenten. Hier ist $j\ge1$. Ein solches Paar gibt es spätestens nach einem Umlauf, da am Ausgangspaar die Eingänge verschieden sind.

Setze $C_0=1$, $C_1=4/3$ und $C_i=(2^{b_i}/3)C_{i-1}$ für $2\le i\le j$, wobei $b_i$ der gemeinsame Rückwärtsexponent von Schritt $i$ ist. Durch Einsetzen der Rückwärtsrelation folgt für $1\le i\le j$

$$
p_i=C_i(N-\epsilon_i),\quad
q_i=C_i(N+\delta/2-\epsilon_i),\qquad
\epsilon_i=\sum_{h=1}^i\frac1{3C_h}.
$$

Tatsächlich zieht jeder Rückwärtsschritt nach Division durch $C_i$ genau $1/(3C_i)$ ab. Für $i\ge1$ hat $C_i$ die Form $2^{m_i}/3^i$ mit $m_i\ge2$. Wegen $p_i\ge N$ gilt $C_i\ge1$, also $0<\epsilon_i\le i/3$. Die ganze Differenz $q_j-p_j=C_j\delta/2$ erzwingt

$$
3^j\mid\delta,\qquad j\le v_3(\delta),\qquad j\le\delta.
$$

Am ersten Unterschied liegt ein Ziel eines Anstiegs und ein Ziel eines Abstiegs vor. Ihre Eingänge sind 1 und 2, daher haben sie nach C01 **verschiedene** Reste modulo 3. Es gilt $v_3(q_j-p_j)=0$. Aus $q_j-p_j=2^{m_j-1}\delta/3^j$ folgt sogar die exakte Identität $j=v_3(\delta)$. Bei einem größeren Alphabet wäre der Schluss aus verschiedenen Exponenten auf verschiedene Paritäten unzulässig. Da $p_j<q_j$, gilt unabhängig von der Zuordnung nach L05

$$
q_j\ge(3N+1)/2,\qquad p_j\le(3M+1)/4.
$$

Nun ist $C_j\ne3/2$, genauer $|C_j-3/2|\ge1/(2\cdot3^j)$, weil der Zähler nach Bildung des gemeinsamen Nenners eine ungerade ganze Zahl ist.

* Falls $C_j<3/2$, liefert die untere Grenze für $q_j$ die Abschätzung $(3/2-C_j)N\le C_j\delta/2<3\delta/4$.
* Falls $C_j>3/2$, gilt zunächst $C_j=p_j/(N-\epsilon_j)<3$, denn $p_j\le M<5N/2$ und $\epsilon_j\le j/3\le\delta/3<N/6$. Die obere Grenze für $p_j$ gibt $(C_j-3/2)N\le3\delta/4+1/4+C_j\epsilon_j\le2\delta$.

Damit $N/(2\cdot3^j)\le2\delta$. Die Teilbarkeit und K02 liefern die Behauptung. Insbesondere kostet eine kleine additive Differenz einen langen gemeinsamen Rückweg:

$$
\log_3(N/(4\delta))\le j=v_3(\delta)\qquad(0<\delta<N/2).
$$

Für eine gedachte Familie mit $M/N\to2$ müssen also $j$ und $v_3(\delta)$ gegen unendlich gehen. Bei beschränkter Dreierbewertung $v_3(\delta)\le B$ bleibt $M/N\ge2+1/(4\cdot3^B)$. Die wachsende additive Untergrenze allein liefert keine einheitliche positive relative Lücke über 2.

## M05 – Phasen und Dichte in der Nähe des Verhältnisses 2

Angenommen $M<(9N+5)/4$. Zwei aufeinanderfolgende Anstiege ergäben aus jedem Start mindestens $(9N+5)/4$. Zudem ist $3M+1<8N$ für $N\ge7$. Daher ist jeder Anstieg isoliert, $s=r=2k-A$ und $E=0$. Alle Täler haben eingehenden Exponenten 2 und ausgehenden Exponenten 1. Somit sind sie $1\bmod3$ und wegen der exakten Anstiegslänge 1 nach D03 auch $3\bmod8$. Das ergibt

$$
v_i\equiv19\pmod{24},\qquad p_i=(3v_i+1)/2\equiv29\pmod{36},
\qquad M\ge(3N+1)/2+36(s-1).
$$

Gilt zusätzlich $M-1<(4/3)^3(N-1)$, sind nach K04 höchstens zwei Abstiege in Folge möglich. Dann gibt es genau $d-s=2A-3k$ doppelte und $2s-d=5k-3A$ einfache Abstiegsphasen, durch Zählen ihrer Längen.

In einer gedachten Familie mit $M/N\to2$ und $N\to\infty$ gelten beide strikten Annahmen schließlich. Durch H01 und die Gipfelpackung folgt

$$
s/k\to 2-\log_2 3,\qquad
\limsup k/N\le\frac{1}{72(2-\log_2 3)} .
$$

Gleichzeitig gilt die unbeschränkt wachsende Dreierbewertung aus M04. Die Dichteschranke wird nur für diese Grenzlage behauptet.
