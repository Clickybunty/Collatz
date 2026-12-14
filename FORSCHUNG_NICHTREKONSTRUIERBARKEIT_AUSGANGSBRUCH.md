# Wann kann der rekonstruierte Ausgangsbruch vom Original abweichen?

14. Dezember 2026 · [Ausgangsbericht](FORSCHUNG_BRUCHREKONSTRUKTION_COLLATZ.md) · [Bisherige Übergabe](UEBERGABE_AN_CHATGPT_BRUCHREKONSTRUKTION.md)

**BEWIESEN.** Auf jeder echten ganzzahligen Strecke ist der rekonstruierte Bruch ein ganzzahliges Vielfaches des Originals. Der Multiplikator liegt in $1+6\mathbb Z$. Für eine Klasse von Exponentenfolgen schließt die Reihenfolge den Multiplikator 1 sogar dann aus, wenn die Prüfung modulo 5 keinerlei Hindernis zeigt (§ 6).

**OFFEN.** Ob der Multiplikator bei einem neuen primitiven Minimum jemals 1 sein kann. Eine bereits geschlossene Periode erzwingt die Gleichheit. Um einen Zirkelschluss zu vermeiden, untersuchen wir zunächst offene Kandidaten.

## 1. BEWIESEN – Exakte Kürzung der ganzen Reststrecke

Sei $x_0=N$ positiv ungerade und $k\ge1$. Wir schreiben

$$
a_i=v_2(3x_i+1),\quad x_{i+1}=(3x_i+1)/2^{a_i},\quad
S_j=\sum_{i<j}a_i,\quad A=S_k,\quad L=3N+1,\quad f_i=(3x_i+1)^{-1}.
$$

Für einen Minimumsversuch fordern wir $x_i>N$ für $0<i<k$. Ein Endwert unter $N$ beendet den Versuch sofort. Gerade Zwischenwerte sind größer als der nächste ungerade Wert. Die Identitäten gelten auch ohne Minimumsannahme.

In der Definition des Sollbruchs aus dem Ausgangsbericht ist der Restfaktor

$$
Q=\prod_{i=1}^{k-1}(1-f_i)
=\prod_{i=1}^{k-1}\frac{3x_i}{2^{a_i}x_{i+1}}
=\frac{3^{k-1}x_1}{2^{A-a_0}x_k}.
$$

Auch für $k=1$ ergibt das 1. Weil $2^{a_0}x_1=L$, folgt

$$
\boxed{\widehat f_0=1-\frac{3^k}{2^A Q}=1-\frac{3x_k}{L}
=\frac{1+3(N-x_k)}{L}}.
$$

Mit $R_k=\widehat f_0/f_0$ und $\Delta_k=\widehat f_0-f_0$ gilt somit

$$
R_k=1+3(N-x_k),\qquad
\boxed{\Delta_k=\frac{3(N-x_k)}{L}=(1-f_0)E_k(N)},\quad E_k(N)=1-x_k/N.
$$

Der Index $k$ bezieht sich auf den tatsächlich durchlaufenen Anfangsabschnitt. Der Vergleich mit dem neuen lokalen Bruch wäre eine andere Differenz, nämlich $f(x_k)-f_0=\Delta_k/(3x_k+1)$. Auch der transportierte Anteil $f_0Q$ ist eine andere Größe.

Aus $2^{S_{i+1}}x_{i+1}=3\cdot2^{S_i}x_i+2^{S_i}$ folgt mit $B_0=0$ durch Iteration

$$
B_{i+1}=3B_i+2^{S_i},\quad B_k=\sum_{j<k}3^{k-1-j}2^{S_j},
\quad 2^A x_k=3^kN+B_k.
$$

Setze $D=2^A-3^k$. Beide vorgelegten Formen stimmen exakt,

$$
\Delta(N,k,A)=\frac{3N(DN-B_k)}{L\,2^AN}
=\frac{3(DN-B_k)}{L\,2^A}
=\frac{3(N-x_k)}{L}.
$$

Bei abstrakten Exponentenwörtern hängt $B_k$ zusätzlich von der Reihenfolge ab. Auf der echten Bahn ist sie durch $N$ bestimmt.

## 2. BEWIESEN – Arithmetik und strikte Lücke um den Gleichheitsfall

Der gekürzte Ausgangsbruch hat Zähler 1, Nenner $L=2^{a_0}x_1\equiv1\bmod3$. Bei jedem späteren Bruch gilt dieselbe Zerlegung mit dem zugehörigen ungeraden Nachfolger. Auch $1-f_i$ ist gekürzt, da sein Zähler um eins kleiner als sein Nenner ist. Die Zweierbewertungen addieren sich im Produkt der Komplementäranteile zu $-A$. Bei ungeraden Primzahlen kürzen sich alle inneren Zustände wie in § 1.

Da $N$ und $x_k$ ungerade sind, ist $R_k\equiv1\bmod6$. Vollständig gekürzt hat $\widehat f_0$ den Nenner

$$
\frac L{\gcd(L,R_k)}=\frac L{\gcd(x_1,x_k)},
$$

denn $R_k=L-3x_k$ und $3\nmid L$. Sein Zweieranteil bleibt exakt $2^{a_0}$. Für $\Delta_k$ ist der gekürzte Nenner $L/\gcd(L,N-x_k)$, auch bei null. Allgemein gilt für jede Primzahl $p$ bei Nichtnull

$$
v_p(\Delta_k)=v_p(3)+v_p(N-x_k)-v_p(L).
$$

Im affinen Zähler steckt bereits $DN-B_k=2^A(N-x_k)$, also mindestens der Faktor $2^{A+1}$. Die Bewertung liefert keine endliche Obergrenze im Nullfall. Ein gemeinsamer ungerader Primteiler von $x_1$ und $x_k$ schließt die Gleichheit aus, weil dann der Sollnenner schrumpft. Bei Rückkehr wäre allerdings $\gcd(x_1,N)=1$ bereits durch $2^{a_0}x_1=3N+1$ gesichert.

| Endpunkt | Zwingende Folgerung |
|---|---|
| $x_k>N$ | $R_k\le-5$, also $\widehat f_0\le-5f_0$ |
| $x_k=N$ | $R_k=1$, also $\widehat f_0=f_0$ |
| $x_k<N$ | $R_k\ge7$, also $\widehat f_0\ge7f_0$ |

Insbesondere gilt bei Nichtgleichheit $|\Delta_k|\ge6f_0$. Unter $x_k\ge N$ ist schon $\widehat f_0>0$ äquivalent zum Schluss. Die Schärfe beider Randwerte zeigt die echte Strecke $7\to11\to17\to13\to5$ auf der unteren Seite des Endwerts und $3\to5$ auf der oberen. Der erste Abstieg bei 7 ergibt $R_4=7$. Der Start 3 dient nur zur Prüfung der offenen Identität.

**WIDERLEGT.** Der Sollbruch muss auf einem noch oberhalb des Minimums verlaufenden Abschnitt keineswegs positiv sein. Auch gleichbleibende Nenner beweisen keine Rekonstruktion. Ab 7 ist bei $k=2$ der Sollbruch $-29/22$ bereits gekürzt.

## 3. BEWIESEN – Was die Größenasymmetrie erzwingt

Für $N>1$ ist $f_0<1/4$. Bei $k>1$ und striktem innerem Minimum gilt $f_i\le1/(3N+7)<f_0$ für $0<i<k$. Setze $c=1-1/(3N+7)$ und $r=3^k/2^A$. Dann

$$
c^{k-1}\le Q<1,\qquad
1-r/c^{k-1}\le\widehat f_0<1-r.
$$

Die linke Grenze ist strikt, sobald wenigstens ein innerer Wert über $N+2$ liegt. Eine Rückkehr verlangt $(1-f_0)c^{k-1}\le r<1-f_0$. Bereits $r\ge1-f_0$ schließt sie aus. Die Faktoren dürfen in diesem Produkt vertauscht werden, ihre Erzeugung unterliegt jedoch der Reihenfolge. § 6 nutzt diese Bindung.

**WIDERLEGT als reines Größenargument.** Die rationalen Werte $19/5,31/5,49/5$ schließen unter den Exponenten $(1,1,3)$ exakt, mit Brüchen $5/62>5/98>5/152$ und $Q= (93/98)(147/152)$. Der Sollbruch ist $5/62$. Das testet selbst strikte Abnahme zusammen mit der affinen Reihenfolge und exakten Zweierbewertungen. Die Zähler der gekürzten Brüche sind hier 5. Dies ist ausdrücklich kein ganzzahliges Gegenbeispiel. Auf echten Strecken ist selbst die Abnahme von Schritt zu Schritt falsch, wie $17\to13$ zeigt.

## 4. BEWIESEN – Fixpunkt, Fehleränderung und letzter Vorgänger

Setze $\Delta_0=0$ als Anfangswert. Für $j\ge0$ folgt aus § 1

$$
\Delta_{j+1}-\Delta_j=\frac{3}{L}(x_j-x_{j+1}),\qquad
2^{a_j}\Delta_{j+1}=3\Delta_j+\frac{3}{L}((2^{a_j}-3)N-1).
$$

Ein Exponent 1 senkt den Fehler, ein Exponent ab 2 erhöht ihn für $x_j>1$. Der Fehler ändert sich also bei jedem Schritt oberhalb 1. Ob ein Anstieg genau null trifft, ist damit unentschieden.

Bei $N=1$ gilt $a_0=2$, $L=4$, $Q=1$ für $k=1$. Der konstante Term der Fehlerrekursion verschwindet, weil $(4-3)1=1$. Die einzelne affine Abbildung $(3x+1)/4$ fixiert 1 und verkleinert den Abstand zu 1 exakt um den Faktor $3/4$. Der Sollbruch ist $1-3/4=1/4$. Allgemein fordert ein einzelner positiver ganzzahliger Fixpunkt $(2^a-3)N=1$, also eindeutig $a=2,N=1$. Für ein neues Minimum muss $a_0=1$ gelten, denn $(3N+1)/4<N$. Somit $N\equiv3\bmod4$, $v_2(L)=1$ und der erste Fehler ist strikt negativ. Mehrere affine Schritte können konstante Terme verschiedenen Vorzeichens haben.

Vor einer Rückkehr steht nach der vorletzten Einzeloperation $z=2x_k$. Daher

$$
\Delta_k=\frac{3(2N-z)}{2L}.
$$

Für $b=a_{k-1}$ muss der letzte ungerade Vorgänger $y=(2^bN-1)/3>N$ sein, also $b\ge2$ und $2^bN\equiv1\bmod3$. Da kein ungerader Nachfolger durch 3 teilbar ist, muss zusätzlich $2^bN\not\equiv1\bmod9$ gelten. Für 7 wäre $z=14$, $b$ gerade und $b=2$ wegen $y=9$ ausgeschlossen. Diese lokalen Tests können Kandidaten vorab verwerfen. Bei einer echten geschlossenen Bahn folgen sie bereits aus der Rückkehr.

## 5. BEWIESEN – Gemeinsamer Teiler aller bisherigen Fehler

Für eine echte Strecke mit $a_0=1$ und mindestens einem $a_i>1$ setze

$$
g=\gcd_{0\le i<k}(a_i-1),\quad M=2^g-1,\quad G=\gcd(N+1,M).
$$

Dann gilt für die ganzzahligen Fehler in Einheiten des Ausgangsbruchs

$$
\boxed{\gcd_{1\le j\le k}|R_j-1|=6G.}
$$

**Beweis.** Setze $d_j=x_j-N$. Es gilt $d_1=(N+1)/2$ und

$$
2^{a_i}d_{i+1}=3d_i+(N+1)-2(2^{a_i-1}-1)N.
$$

Jeder gemeinsame ungerade Teiler aller $d_j$ teilt $N+1$, ist teilerfremd zu $N$ und teilt nach der Rekursion jedes $2^{a_i-1}-1$. Deren ggT ist $M$ durch den euklidischen Algorithmus an den Exponenten. Umgekehrt teilt $G$ induktiv alle $d_j$, weil 2 modulo $G$ invertierbar ist. Alle $d_j$ sind gerade. Wären sie sämtlich durch 4 teilbar, wären alle $x_j\equiv N\equiv3\bmod4$, also alle $a_i=1$. Somit ist der genaue ggT der Abstände $2G$. Wegen $R_j-1=-3d_j$ folgt die Behauptung.

Insbesondere bleibt $x_j\equiv-1\bmod G$ auf der ganzen Strecke erhalten. Für einen festen Teiler von $N+1$ genügt dazu, dass er jede Zahl $2^{a_i-1}-1$ teilt. Beim Verlängern der Strecke kann der gemeinsame Teiler kleiner werden. Diese Aussage über eine einzelne Strecke unterscheidet sich vom [ggT über Permutationen](BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md).

**Folgerung für eine angenommene primitive Periode.** Ordnet man ihre verschiedenen ungeraden Werte als $y_0<\dots<y_{k-1}$, so ist $y_j\ge N+2Gj$. Somit

$$
\frac{2^A}{3^k}
=\prod_{j<k}\left(1+\frac1{3y_j}\right)
\le\prod_{j<k}\left(1+\frac1{3N+6Gj}\right).
$$

Jede Verletzung schließt Gleichheit aus. Der ggT allein verbietet den letzten Fehler null nicht, da null durch $6G$ teilbar ist.

## 6. BEWIESEN – Ein Nichtgleichheitssatz aus der Reihenfolge

Wir verschieben alle Zustände um 1, damit jeder Schritt mit $a_i=1$ seinen konstanten Term verliert. Für $w_i=x_i+1$ gilt

$$
2^{a_i}w_{i+1}=3w_i+2(2^{a_i-1}-1).
$$

Iteration wie in § 1 liefert

$$
C=2\sum_{i<k}3^{k-1-i}2^{S_i}(2^{a_i-1}-1)=B_k+D,\qquad
2^A(N-x_k)=D(N+1)-C.
$$

Die Verschiebung allein ist äquivalent zur alten Gleichung. Der folgende Test verwendet eine unabhängig am Wort prüfbare Restklasse.

**Satz.** Seien alle $a_i=1+4t_i$ mit ganzen $t_i\ge0$, und sei $25\mid D$. Falls

$$
\boxed{\sum_{i=0}^{k-1}(-1)^i t_i\not\equiv0\pmod5,}
$$

dann gilt für jeden echten ganzzahligen Start dieses Wortes $\widehat f_0\ne f_0$. Genauer ist $v_5(R_k-1)=1$.

**Widerspruchsbeweis.** Angenommen, eine weitere primitive Periode mit diesen Eigenschaften existiert. Dann wäre $C=D(N+1)$ durch 25 teilbar. Aus $16=1+15$ folgt $2^{4t_i}-1\equiv15t_i\bmod25$. Da $S_i\equiv i\bmod4$ und $2/3\equiv-1\bmod5$, erhalten wir nach Division durch 5

$$
\frac C5\equiv6\sum_{i<k}3^{k-1-i}2^i t_i
\equiv3^{k-1}\sum_{i<k}(-1)^i t_i\pmod5.
$$

Die rechte Seite ist von null verschieden. Also $5\mid C$, aber $25\nmid C$, ein Widerspruch. Auf jeder offenen Realisierung hat $D(N+1)-C$ exakt Bewertung 1 bei 5. Die Faktoren 3 und $2^A$ ändern diese Bewertung nicht. Das beweist auch die stärkere Aussage für $R_k-1$. Für den unnormierten Fehler muss man $v_5(L)$ abziehen.

**Verallgemeinerung.** Sei $p>3$ prim, $h$ die multiplikative Ordnung von 2 modulo $p$, $e=v_p(2^h-1)$ und $a_i=1+h u_i$. Gilt $p^{e+1}\mid D$, dann ist bei Schluss notwendig

$$
\sum_{i<k}(2/3)^i u_i\equiv0\pmod p.
$$

Denn mit $c=(2^h-1)/p^e$ ergibt die binomische Formel $(2^{hu_i}-1)/p^e\equiv c u_i\bmod p$. Außerdem gilt $2^{S_i}\equiv2^i\bmod p$. Nach Division von $C$ durch $p^e$ bleibt daher die angegebene Summe mal der Einheit $2c3^{k-1}$. Die Forderung entfällt als allgemeines Werkzeug für Wörter mit $g=1$ aus § 5, weil dann kein $h>1$ alle Differenzen $a_i-1$ teilt.

**Unendliche Klasse und Gegenkontrolle.** Wähle $k=10m$ mit $m\ge1$, $t_{k-2}=1$, $t_{k-1}=5s-1$ mit $s\ge1$, sonst alle $t_i=0$. Das Wort ist primitiv, da der Exponent 5 genau einmal erscheint. Es gilt $A=k+20s$ und $25\mid D$, denn $2^{20}\equiv1$ und $2^{10}\equiv3^{10}\equiv-1\bmod25$. Die alternierende Summe ist $2-5s$. Damit greift der Satz, auch für $D>0$, etwa bei $s=m$. Ein Test nur modulo 5 sieht stets $B_k\equiv D\equiv0$.

Für ein Beispiel mit positivem rationalem Fixpunkt über 1 wähle $m=17,s=5$. Bei $k=170,A=270$ stehen nach 168 Einsen die Exponenten 5 und 97. Es gilt exakt

$$
0<2^{270}-3^{170}<3^{170}/2,\qquad
B_k=3^{170}-2^{170}+30\cdot2^{168}>3^{170}.
$$

Die erste Ungleichung lässt sich direkt durch ganzzahliges Potenzieren prüfen. Die zweite Formel folgt aus der geometrischen Summe für $S_i=i$ mit der Änderung $S_{169}=173$. Somit ist $B_k/D>1$. Alle echten inneren Präfixe haben $3^j>2^{S_j}$, auch $3^{169}>2^{173}$. Der rationale Fixpunkt ist daher striktes Minimum. Für die Rotationen gilt durch Verschieben der Summanden $3B^{(i)}+D=2^{a_i}B^{(i+1)}$ mit ungeraden Zählern und ungeradem $D$. Damit stimmen die Bewertungen rational exakt. Die Ganzzahligkeit scheitert an $B_k\equiv5\bmod25$.

Verschiebt man die 5 von Index 168 auf 167 und belässt die 97 an Index 169, bleibt die Exponentenmultimenge gleich. Die alternierende Summe ist nun $-25$, also $B_k\equiv0\bmod25$. Der Test schweigt. Daraus folgt keine ganzzahlige Rückkehr.

**Realisierbarkeit als echte Abschnitte.** Für beide Wörter bestimmt

$$
3^kN+B_k\equiv2^A\pmod{2^{A+1}}
$$

genau eine ungerade Startklasse. Tatsächlich hat $Z_k=3^kN+B_k$ dann Bewertung $A$. Aus $3Z_i=Z_{i+1}-2^{S_i}$ folgt rückwärts $v_2(Z_i)=S_i$. Also sind alle vorgeschriebenen Schritte echt. Auch beim verschobenen Wort gilt $3^j>2^{S_j}$ für $0<j<k$, da der zusätzliche Exponentenbetrag 4 erst ab $j=168$ wirkt. Damit liegen alle inneren Werte über dem Start. Ein eventueller Abstieg am Endpunkt wird nicht als Teil einer Periode gewertet.

## 7. OFFEN – Genau die fehlende Aussage

Für ein primitives Wort positiver Exponenten mit $D>0$ sei $B_*=\min_i B^{(i)}$ der kleinste Zähler über alle Rotationen. Bei $D\le0$ ist Rückkehr schon wegen $B_k>0$ unmöglich. Die verbleibende Vermutung lautet

$$
\boxed{B_*>D\quad\Longrightarrow\quad D\nmid B_*.}
$$

Denn eine einzige Teilbarkeit überträgt sich wegen $\gcd(D,6)=1$ durch die Rotationsgleichung auf alle Zähler. Die Quotienten sind dann positive ungerade ganze Zahlen mit genau den verlangten Exponenten. Gleiche Rotationswerte würden wegen der deterministischen Fortsetzung gleiche zyklische Exponentenfolgen liefern, entgegen der Primitivität. Der kleinste Quotient wäre somit ein striktes Minimum über 1. Umgekehrt liefert jede neue primitive Periode genau eine solche Verletzung. Ihr Wort kann keine echte Potenz sein, da eine streng wachsende affine Abbildung einen Punkt nach einer Verschiebung nicht durch Wiederholung zurückholen kann.

Äquivalent fehlt bei $D>1$ für jedes verbleibende Wort ein Primteiler $p\mid D$ mit $v_p(B_*+D)<v_p(D)$. Für $D=1$ wäre $B_*>1$ direkt auszuschließen. § 6 findet einen solchen Zeugen bei 5 für eine ganze Klasse. § 5 begrenzt die Abstände, lässt aber null zu. Weder die Größenasymmetrie noch der Schritt über $2N$ liefert bisher den fehlenden Zeugen für alle anderen Wörter. Das ist eine exakte Reduktion der offenen Frage, kein Beweis der Unmöglichkeit weiterer Ansätze.
