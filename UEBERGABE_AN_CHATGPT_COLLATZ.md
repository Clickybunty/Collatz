# Übergabe an ChatGPT · unabhängige Prüfung zweier Collatz-Beweisversuche

**Stevan Menicanin** · Ausgangshypothese

**GPT-6** · Algebraische Formalisierung und Beweisversuche · 13. Dezember 2026

**Projekt** · [Clickybunty/Collatz](https://github.com/Clickybunty/Collatz)

## 1. Prüfauftrag und logische Abhängigkeiten

**Kein vollständiger Beweis.** Menicanin vermutet, dass die bei jeder ungeraden Eingabe fortbestehende additive Asymmetrie eine weitere positive ganzzahlige Rückkehr verhindert. Die zweite Frage lautet, ob selbst unter diesem hypothetischen Zyklenausschluss eine unbeschränkte Bahn möglich bleibt. Bitte prüfe die folgenden Argumente von den Definitionen aus. Die Formulierung eines äquivalenten Beweisziels zählt dabei noch nicht als Beweis dieses Ziels.

Auf den positiven ganzen Zahlen sei $C(n)=n/2$ für gerade und $C(n)=3n+1$ für ungerade $n$. Bei ungeradem Start $x_0=N$ verwenden wir

$$
a_i=v_2(3x_i+1)\ge1,\qquad x_{i+1}=U(x_i)=\frac{3x_i+1}{2^{a_i}} .
$$

$v_2$ zählt die exakten Halbierungen des vollständigen Ergebnisses bis zum nächsten ungeraden Wert. Die Exponenten sind für jeden Start eindeutig. Ein **Wort** ist eine Liste positiver Exponenten. Seine Realisierbarkeit an einem bestimmten Start verlangt einen Beweis.

| Ziel | Quantoren und Bedeutung | Stand |
|---|---|---|
| A | Kein positiver Zyklus außer $1\to4\to2\to1$ | Offen |
| B | Für jedes $n\ge1$ gibt es $H(n)$ mit $C^t(n)\le H(n)$ für alle $t\ge0$ | Offen |
| D | Für jedes $n>1$ gibt es $t\ge1$ mit $C^t(n)<n$ | Offen |
| $\mathcal C$ | Jedes $n\ge1$ erreicht 1, gegebenenfalls nach null Schritten | Offen |

**Bewiesene Verknüpfung (B1).** Es gilt $\mathcal C\iff\mathrm D\iff(\mathrm A\land\mathrm B)$. Wer 1 erreicht, hat bei einem Start über 1 diesen unterschritten. Umgekehrt liefert D den Induktionsschritt von allen kleineren positiven Starts auf $n$, mit Basis 1. Die volle Vermutung erzwingt A und B. Jede beschränkte Bahn wiederholt einen Wert, ab dann erzwingt die deterministische Vorschrift Periodizität. Mit A erreicht sie 1.

Eine unbeschränkte Bahn kann keinen Wert wiederholen und verlässt daher jede endliche Menge endgültig. Sie strebt gegen $+\infty$, ohne monoton wachsen zu müssen. Umgekehrt ist eine Bahn mit lauter verschiedenen Werten unbeschränkt. Ein gerader Start sinkt sofort. Bei ungeradem Start genügt die Beobachtung von $U$, denn die geraden Werte zwischen $x_i$ und $x_{i+1}$ sind größer als $x_{i+1}$ und höchstens $3x_i+1$.

Scheitert D, kann **unter A** nur eine unbeschränkte Bahn die Ursache sein. Ohne A kämen auch ein anderer Zyklus und sein Zulauf infrage. Umgekehrt hat jede unbeschränkte Bahn ein kleinstes Element, das wegen der Halbierungsregel ungerade ist. Dort neu gestartet bleibt sie strikt über diesem Start. A wird im Folgenden für keinen bedingungslosen Teilsatz vorausgesetzt.

## 2. Gemeinsame Algebra

Für $j\ge0$ setze

$$
S_j=\sum_{i<j}a_i,\qquad B_j=\sum_{i<j}3^{j-1-i}2^{S_i},\qquad D_j=2^{S_j}-3^j,
\qquad S_0=B_0=0.
$$

Mit $Y_j=2^{S_j}x_j$ folgt $Y_{j+1}=3Y_j+2^{S_j}$. Induktion ab $Y_0=N$ liefert $Y_j=3^jN+B_j$. Die Addition an Stelle $i$ wird mit $2^{S_i}$ gewichtet und danach noch $j-1-i$ Mal verdreifacht. Die erste Ausgangsformel (A2) lautet

$$
\boxed{U^k(N)=\frac{3^kN+B_k}{2^{S_k}},\quad
R_k=U^k(N)-N,\quad \Delta_k=B_k-D_kN=2^{S_k}R_k.}
$$

Die zweite Ausgangsformel (B2) folgt durch Multiplikation der Schrittquotienten und Kürzen. Für $P_0=Q_0=1$ gilt

$$
P_k=\prod_{i<k}\left(1+\frac1{3x_i}\right),\quad Q_k=\frac{2^{S_k}}{3^k},
\qquad
\boxed{\frac{x_k}{N}=\prod_{i<k}\frac{3+1/x_i}{2^{a_i}}=\frac{P_k}{Q_k}.}
$$

Da $Q_{i+1}x_{i+1}=Q_i x_i+Q_i/3$, verbindet eine Summation beide Darstellungen,

$$
Q_kx_k=NP_k=N+\frac{B_k}{3^k}=N+\frac13\sum_{i<k}Q_i. \tag{I}
$$

$Q_kx_k$ wächst streng. Für $k\ge1$ ist $\Delta_k$ als skalierte Differenz zweier ungerader Zahlen durch $2^{S_k+1}$ teilbar.

- **Positiv** bedeutet $Q_k<P_k$ und $x_k\ge N+2$. Eine spätere Rückkehr bleibt denkbar.
- **Negativ** bedeutet $Q_k>P_k$ und $x_k\le N-2$. Dies widerspricht der Minimalität auf einer angenommenen, diesen Wert enthaltenden Periode.
- **Null** bedeutet $Q_k=P_k$ und $x_k=N$. Es muss $D_k>0$ gelten. Für $D_k<0$ ist der Rest stets positiv. Die reinen Potenzen können für $k\ge1$ wegen der Parität nie gleich sein.

**Exakte Zulässigkeit (A4, B3).** Ein Wort der Länge $k$ wird genau dann von $N$ durchlaufen, wenn

$$
3^kN+B_k\equiv2^{S_k}\pmod{2^{S_k+1}}. \tag{II}
$$

Die Notwendigkeit folgt aus dem ungeraden Endwert. Rückwärts hat $Z_k=3^kN+B_k$ genau $S_k$ Zweierfaktoren. Aus $3Z_j=Z_{j+1}-2^{S_j}$ und $S_{j+1}>S_j$ folgt $v_2(Z_j)=S_j$. Die positiven ungeraden Quotienten $Z_j/2^{S_j}$ realisieren also alle Schritte. Da $3^k$ ungerade ist, ergibt sich genau eine Startklasse modulo $2^{S_k+1}$. Jedes endliche Wort ist bei unendlich vielen Starts möglich.

## 3. Versuch A · Welche Null müsste man verbieten?

**Minimum (A1).** Ein Zyklus hat ein ungerades Minimum, weil ein gerades halbiert würde. Die einzige Lösung von $(2^a-3)N=1$ ist $N=1,a=2$. Für die kleinste weitere Periode wäre $N>1$, $k\ge2$ und $x_0,\ldots,x_{k-1}$ wären verschieden, sonst käme man durch Weiteriteration früher zu $N$ zurück. Die offene Aussage A ist exakt

$$
\forall N>1\text{ ungerade},\ \forall k\ge1:\quad
(\forall\,0<j<k:\ x_j>N)\ \Longrightarrow\ \Delta_k\ne0 .
$$

Jeder Gegenfall ist eine erste Rückkehr vom Minimum, jeder neue Zyklus liefert einen solchen Gegenfall. Auf echten Präfixen wäre $B_j-D_jN\ge2^{S_j+1}$, bei $D_j>0$ also $N\le(B_j-2^{S_j+1})/D_j$.

**Lokale Differenz (A3).** Nur bei $x=1$ gilt $4x-(3x+1)=x-1=0$. Die Anteile $1/(3x+1)$ und $1/(3x)$ fallen mit $x$, mit Maxima $1/4$ und $1/3$. Die absolute Addition bleibt 1. Aus $Y_{i+1}=4Y_i-2^{S_i}(x_i-1)$ erhält man

$$
\Delta_k=(4^k-2^{S_k})N-\sum_{i<k}4^{k-1-i}2^{S_i}(x_i-1).
$$

Für $N>1$ ist die Summe positiv, also $\Delta_k<0$ bei $S_k\ge2k$. Sonst könnten sich zwei positive Größen genau ausgleichen. Das ist die erste Lücke. Auch $\Delta_{j+1}=3\Delta_j+2^{S_j}(1-(2^{a_j}-3)N)$ hat Zusätze beider Vorzeichen. Bei $7\to11\to17\to13\to5$ unter $U$ ergeben die Exponenten $1,1,2,3$ nacheinander $\Delta_j=8,40,96,-256$. Damit scheitert die Übertragung des Vorzeichens. Ein Nullrest wurde dadurch weder erzeugt noch allgemein ausgeschlossen.

**Randbedingungen (A5).** Für ein Minimum über 1 muss $a_0=1$, also $N\equiv3\pmod4$ sein, sonst $x_1<N$. Die Klasse $3\bmod16$ entfällt, da $16\mid9N+5$ dann $x_2\le(9N+5)/16<N$ erzwingt. Es bleiben $7,11,15\bmod16$. Jeder Bildwert erfüllt $x_{i+1}\equiv(-1)^{a_i}\pmod3$. In einer Periode ist daher $N\equiv7,11\bmod12$ und $N\ge7$. Der letzte Exponent $a$ ist mindestens 2. Es gilt $2^aN\equiv1\pmod3$, aber $2^aN\not\equiv1\pmod9$, sonst wäre der Vorgänger durch 3 teilbar.

Schreibe im Rest von Versuch A $A=S_k$, $D=D_k$ als Zahlen. Für echte Präfixe gilt $2^{S_j}<\prod_{i<j}(3+1/x_i)\le(3+1/N)^j$. Bei Rückkehr folgt $3^k<2^A\le(22/7)^k$. Aus $22^3<32\cdot7^3$ folgt $3A<5k$, somit $\#\{i:a_i=1\}-\sum_{a_i\ge3}(a_i-2)=2k-A>k/3$.

**Schranke aus Paaren (Satz A1).** Sortiere die verschiedenen ungeraden Werte als $y_0<\cdots<y_{k-1}$. Da je sechs aufeinanderfolgende ganze Zahlen nur zwei ungerade Nichtvielfache von 3 enthalten, gilt mit $M=N+6s$ jeweils $y_{2s}\ge M$, $y_{2s+1}\ge M+2$. Für $0<t<1/4$ gilt $(1+t)^9-1<9t/(1-4t)$, denn beim Ausmultiplizieren mit $1-4t$ verschwindet der quadratische Term und alle höheren Koeffizienten sind negativ. Bei $t=1/(3y)$ ist also $(1+t)^9<(3y+5)/(3y-4)$.

$$
\frac{(3M+5)(3M+11)}{(3M-4)(3M+2)}<\frac{M+4}{M-2},
\qquad
\frac{3M+5}{3M-4}<\frac{M+1}{M-2}.
$$

Die Differenzen der Kreuzprodukte sind $9M+78$ und 6. Da $M$ um 6 steigt, kürzen sich die Paarschranken, gegebenenfalls mit dem letzten Einzelfaktor. Damit $P_k^9<1+3k/(N-2)$. Dasselbe gilt für jeden Abschnitt aus verschiedenen ungeraden Nichtvielfachen von 3 mit Minimum $N>2$. Bei Rückkehr gilt zusätzlich $P_k=2^A/3^k$ und somit

$$
(N-2)(2^{9A}-3^{9k})<3k\,3^{9k}.
$$

## 4. Versuch A · Teilbarkeit, Invarianten und Teilausschlüsse

**Rotation (A6–A7).** Sei $B^{(i)}$ die Summe über das gesamte zyklisch bei $a_i$ beginnende Wort, $B^{(0)}=B^{(k)}=B_k$. Verdreifachen, den ersten Term $3^k$ abziehen und $2^A$ hinzufügen ergibt nach Ausklammern

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)}.
$$

$D$ ist teilerfremd zu 6, also ist $\gcd(D,B^{(i)})$ invariant. Jedes $B^{(i)}$ ist positiv und ungerade. Genau bei $D>0$ und $D\mid B_k$ liefern daher die $B^{(i)}/D$ eine positive ganzzahlige Rückkehr mit exakt den geforderten Bewertungen. Umgekehrt folgt die Teilbarkeit aus $\Delta_k=0$. Auch auf einem offenen tatsächlichen Abschnitt gilt für $E_i=Dx_i-B^{(i)}$ durch Subtraktion

$$
2^{a_i}E_{i+1}=3E_i,\qquad 2^{S_j}E_j=3^jE_0=-3^j\Delta_k .
$$

Die Invariante bewahrt auch die Null. Bei erster Rückkehr vom strikten Minimum wäre $B^{(j)}-B_k=D(x_j-N)\ge2D$ für $0<j<k$. Umgekehrt genügt bei Teilbarkeit ein eindeutiges kleinstes $B^{(0)}>D$ für eine solche Periode. Die **offene, zu A äquivalente Teilbarkeitsaussage** für alle Wörter der Länge $k\ge2$ ist damit

$$
\bigl(D>0,\quad B^{(0)}>D,\quad B^{(0)}<B^{(j)}\ (0<j<k)\bigr)
\ \Longrightarrow\ D\nmid B^{(0)}. \tag{III}
$$

**Verkettung (A8).** Für ein Wort $w$ seien $H(w)$ die Exponentensumme, $|w|$ die Länge und $B(w)$ die gewichtete Summe, jeweils null für das leere Wort. Aufteilen der Summe ergibt $B(uv)=3^{|v|}B(u)+2^{H(u)}B(v)$. Bei gleicher Länge $c$ und Summe $h$ haben verschiedene Wörter unterschiedliche $B$. An der ersten abweichenden Präfixsumme tritt die kleinere Zweierpotenz in der Differenz genau einmal mit ungeradem Koeffizienten auf, alle späteren Potenzen sind höher. Aus $S_j\le h-c+j$ folgt für nichtleere Wörter $0<B(u)\le2^{h-c}(3^c-2^c)$ durch die geometrische Summe.

**Veränderte Wiederholungen (Satz A2).** Sei $w$ ein nichtleerer Block, $\ell=|w|$, $H=H(w)$, $p=2^H>q=3^\ell$, $m\ge2$. Für $W=w^m$ gilt

$$
G=\sum_{i=0}^{m-1}p^i q^{m-1-i},\quad D=(p-q)G,\quad B(W)=G B(w).
$$

Ersetze in $W=sut$ den Abschnitt $u$ durch ein verschiedenes $v$ gleicher Länge $c$ und Summe $h$. Es bleibt $D$ erhalten. Die Änderung ist $3^{|t|}2^{H(s)}(B(v)-B(u))$. Ist $2^{h-c}(3^c-2^c)\le G$, hat die Klammer Betrag strikt zwischen 0 und $G$. Wegen $\gcd(G,6)=1$ teilt $G$ die neue Summe nicht. Das schließt jede Rückkehr mit diesem Wort und seinen Rotationen aus.

- Bei $u=w^r$ genügt $11r\le8(m-1)$. Aus $3^5<2^8$ folgt $(3/2)^8<3^3$, also $(2^{h-c}3^c)^8=p^{8r}(3/2)^{8r\ell}<p^{8r}q^{3r}<p^{11r}\le p^{8(m-1)}<G^8$.
- Wird nur eine innere Grenze $S_j$ um $d\ne0$ verschoben und bleiben alle Exponenten positiv, ändert sich nur ein Summand. Bis auf Vorzeichen und Zweier- und Dreierpotenzen ist die Differenz $2^{|d|}-1$. Wegen $|d|<H$ liegt sie nach Entfernen dieser Faktoren strikt zwischen 0 und $G$. Dies genügt auch bei $m=2$.

Die Methode braucht eine solche Wiederholungsstruktur. Bei $\gcd(A,k)=1$ kann schon die Vorlage mit denselben Gesamtparametern nicht existieren.

**Ein Abstieg (Satz A3).** Bei $k\ge2$ und genau einem Abstieg besteht das Wort ab dem Minimum aus $k-1$ Einsen und $b+1$, wobei $b=A-k\ge1$. Dann $B_k=3^k-2^k$ und $D+B_k=2^k(2^b-1)$. Also müsste $D\mid2^b-1$ gelten und $0<D/2^A<2^{-k}$. Wäre $g=\gcd(A,k)>1$, dann mit $u=2^{A/g}>v=3^{k/g}$ durch Faktorisieren $D=u^g-v^g>u^{g-1}\ge2^{A/2}>2^b$, da $A<2k$. Folglich $g=1$.

Bei geradem $A$ wären $k,b$ ungerade. Für jeden Primteiler $p$ von $D$ wäre $2^b\equiv1\pmod p$, also 2 ein Quadrat modulo $p$. Setze $s=(p-1)/2$. Die Vertreter von $2,4,\ldots,2s$ in $[-s,s]$ haben paarweise verschiedene Absolutbeträge $1,\ldots,s$, weil $2i\equiv\pm2j$ nur $i=j$ zulässt. Genau $s-\lfloor p/4\rfloor$ sind negativ. Multiplikation und Kürzung von $s!$ ergibt $2^s\equiv(-1)^{s-\lfloor p/4\rfloor}$. Links steht wegen der Quadrateigenschaft und Fermats kleinem Satz 1 modulo $p$, rechts ist das Vorzeichen nur für $p\equiv\pm1\pmod8$ positiv. Somit $D\equiv\pm1\pmod8$, im Widerspruch zu $D\equiv-3^k\equiv5\pmod8$. Für diese Familie ist daher auch ungerades $A$ nötig. Die Rechnung allein erledigt die verbleibenden Fälle nicht.

## 5. Versuch B · Dauerhafte Nicht-Unterschreitung

Nehmen wir $N>1$ ungerade und $x_k\ge N$ für alle $k$ an. Dann gilt

$$
Q_k\le P_k\le(1+1/(3N))^k,\qquad
x_k/N\le((3+1/N)/2)^k .
$$

Beide oberen Schranken wachsen. Stets gilt auch $x_k+1\le(3/2)^k(N+1)$ durch $U(x)+1\le3(x+1)/2$. Ein von $k$ unabhängiges Maximum folgt daraus nicht. Unter A wäre jeder Vergleich $x_k>N$ für $k\ge1$ strikt und die Bahn unbeschränkt.

**Restklassen und Wiederholung (B3).** Auch hier bleiben nur $7,11,15\bmod16$. Der Start selbst kann ohne Vorgänger durch 3 teilbar sein. Spätere Minima der verbleibenden Bahn sind Bildwerte und daher $7$ oder $11\bmod12$. Es fehlt eine letzte Rückkehrbedingung. Für jedes $L\ge1$ liefert $N=2^{L+1}-1$ durch Einsetzen $x_j=3^j2^{L+1-j}-1$ für $0\le j\le L$. Die ersten $L$ Schritte haben also $a_i=1$ und steigen. Umgekehrt erzwingen $L$ solche Schritte $x_L+1=3^L(N+1)/2^L$ und $2^{L+1}\mid N+1$. Beliebig lange Anstiege bei wechselndem Start ergeben keinen unbegrenzten Anstieg bei einem festen Start.

Für einen wiederholten Block der Länge $\ell$, Summe $H$ und gewichteten Summe $b$ setze $d=2^H-3^\ell$. Aus $2^Hy=3^\ell x+b$ folgt $2^H(dy-b)=3^\ell(dx-b)$. Nach $m$ unmittelbaren Wiederholungen ab $x_i$ gilt somit

$$
2^{mH}(d x_{i+m\ell}-b)=3^{m\ell}(d x_i-b),\qquad 2^{mH+1}\mid(d x_i-b).
$$

Die Klammern sind gerade und auf einer injektiven Bahn ungleich null, da eine Null eine Rückkehr nach einem Block ergäbe. Somit $2^{mH+1}\le|d x_i-b|$. Ein schließlich periodisches Exponentenwort scheidet aus. Bei wechselnden Blöcken variiert auch die rechte Seite.

## 6. Entscheidende Zählung und Kehrwertsumme

**Lemma B4.** Definiere $T(n)=n/2$ bei geradem und $T(n)=(3n+1)/2$ bei ungeradem $n$. Dann $T^{S_k}(N)=x_k$. Die Abbildung überspringt nur gerade Zwischenwerte von $C$. Sei $V$ die Menge der Werte **einer** injektiven $T$-Bahn oder der verschiedenen Werte **einer** $T$-Periode. Auf $V$ ist $T^h$ injektiv, da die Indizes auf der ersten Bahn eindeutig sind beziehungsweise $T$ auf der Periode permutiert. Global gilt das nicht, denn $T(1)=T(4)=2$.

Für ganze $m\ge1$ setze $h=5m$. Bei $1\le n\le2^h=32^m$ seien $t_0<\cdots<t_{u-1}$ die Positionen der ungeraden Eingaben unter den ersten $h$ Schritten, ab Index 0. Induktion über die Schritte liefert

$$
2^hT^h(n)=3^u n+\sum_{j<u}3^{u-1-j}2^{t_j}.
$$

Zwei Starts mit demselben Paritätswort unterscheiden sich nach Subtraktion um ein Vielfaches von $2^h$. Jedes Wort kommt im Intervall höchstens einmal vor.

- Bei $u\le3m$ gilt wegen $2^{t_j}\le2^{h-1}$ die Schranke $T^h(n)\le3^u+(3^u-1)/4<2\cdot27^m$. Die Endwerte der Starts in $V$ sind verschiedene positive ganze Zahlen. Dies beschränkt ihre Anzahl.
- Bei $u>3m$ gibt es höchstens $\sum_{u>3m}^{5m}\binom{5m}u\le(2/3)^{3m}(1+3/2)^{5m}=(3125/108)^m<29^m$ Wörter, durch Gewichtung mit $(3/2)^u$ und den binomischen Satz.

Damit $\#(V\cap[1,32^m])<3\cdot29^m$. Das Intervall $32^{m-1}\le n<32^m$ trägt höchstens $96(29/32)^m$ zur Kehrwertsumme bei. Summation über $m\ge s+1$ liefert für jede ganze Zahl $s\ge0$

$$
\boxed{\sum_{n\in V,\ n\ge32^s}\frac1n\le928(29/32)^s.} \tag{IV}
$$

**Satz B5.** Alle ungeraden Eingaben einer unbeschränkten Bahn sind verschieden und in $V$ enthalten. Daher $\sum_i1/x_i\le928$. Setze $t_i=1/(3x_i)$ und $z_i=t_i/1024$. Dann $\sum z_i\le928/3072<1/2$. Für jede endliche Teilfolge gilt $1+t_i\le(1+z_i)^{1024}\le(1-z_i)^{-1024}$ und durch Induktion $\prod(1-z_i)\ge1-\sum z_i$. Somit für $k\ge1$

$$
1<P_k\le(1-\sum_{i<k}z_i)^{-1024}<2^{1024}.
$$

Auf Abschnitten mit allen Eingaben $\ge32^s$ gilt für $\varepsilon_s=(928/3)(29/32)^s<1$ sogar $P_{\rm Abschnitt}\le(1-\varepsilon_s)^{-1}$ durch dieselbe Ungleichung mit $t_i$ selbst. Der Faktor wird auf späten Abschnitten gleichmäßig in der Länge beliebig nahe an 1 liegen.

**Zusatz zu A.** Auf einer kleinsten Periode sind die ungeraden Werte ebenfalls in $V$ enthalten und dürfen genau einmal gezählt werden. Für ein Minimum $N\ge32^s$ und $\varepsilon_s<1$ gilt daher $1<2^A/3^k=P_k\le(1-\varepsilon_s)^{-1}$, also $0<(2^A-3^k)/2^A\le\varepsilon_s$. Diese Bedingung ist unabhängig von der Länge, liefert aber keine Nichtteilbarkeit in (III).

## 7. Vom Korrekturprodukt zum Potenzkriterium

**Satz B6.** Für einen festen ungeraden Start gilt

$$
\boxed{\text{Bahn unbeschränkt}\iff\sum_{j\ge0}Q_j<\infty\iff Q_j\to0.}
$$

Auf einer unbeschränkten Bahn gilt nach (I) und B5 $\sum_{j<k}Q_j=3N(P_k-1)<3N(2^{1024}-1)$. Die positiven Partialsummen sind beschränkt. Konvergenz erzwingt $Q_j\to0$. Umgekehrt folgt dann $x_j\ge N/Q_j\to\infty$. Auf jeder beschränkten Bahn mit $x_i\le H$ gilt hingegen $Q_k=NP_k/x_k\ge(N/H)(1+1/(3H))^k\to\infty$.

Auf der unbeschränkten Seite steigt $P_k$ gegen ein endliches $P_\infty>1$. Somit gilt

$$
x_k<2^{1024}N\frac{3^k}{2^{S_k}},\quad
\frac{x_k}{3^k/2^{S_k}}\to NP_\infty=N+\frac13\sum_{j\ge0}Q_j,\quad
\frac{B_k}{2^{S_k}}=\frac{N(P_k-1)}{Q_k}\to\infty .
$$

Die gesamte relative Korrektur bleibt beschränkt, der absolute gewichtete Zusatz würde divergieren. Eine feste exponentielle Wachstumsrate folgt daraus nicht. Für einen festen Start ist Beschränktheit sogar äquivalent zur Existenz eines $k\ge1$ mit $B_k\ge(2^{1024}-1)N3^k$. Das ist nach (I) genau $P_k\ge2^{1024}$. Auf beschränkten Bahnen wächst $P_k\ge(1+1/(3H))^k$ über jede Grenze. Auf unbeschränkten verbietet B5 das Erreichen der Schwelle.

**Satz B7.** Die Beschränktheit **aller** positiven Bahnen ist äquivalent zur folgenden Aussage

$$
\boxed{\forall N\ge1\text{ ungerade}\quad\exists k\ge1:\quad 2^{S_k(N)}>3^k .} \tag{K}
$$

Unter B folgt (K) aus $Q_k\to\infty$. Bei einer unbeschränkten Bahn beginne am ersten ungeraden Wert. Wegen $Q_0=1$ und $Q_j\to0$ gibt es einen globalen Maximalindex $p$. Er ist eindeutig, denn gleiche Werte an zwei verschiedenen Stellen ergäben gleiche positive Potenzen von 2 und 3. Ab $M=x_p$ neu gerechnet gilt deshalb für jedes $h\ge1$

$$
Q_h(M)=Q_{p+h}(N)/Q_p(N)<1,\qquad 2^{S_h(M)}<3^h . \tag{V}
$$

Dies widerspricht (K). Umgekehrt kann ein Start mit (V) wegen $Q_h\to\infty$ bei Beschränktheit keine beschränkte Bahn haben. Auch auf jedem späteren Teil einer unbeschränkten Bahn wäre diese Wahl möglich.

**Wo der Widerspruch ausbleibt.** Unter A würde ein Gegenfall zu D eine unbeschränkte Bahn und damit einen Start $M>1$ wie in (V) liefern. Dort ist $x_h/M=P_h(M)/Q_h(M)>1$ für alle $h\ge1$. Die positive Addition verstärkt die Ungleichung. Um einen Widerspruch zu erhalten, muss die Realisierbarkeit von (V) widerlegt werden. B7 benutzt den Wechsel des Startpunkts und den Allquantor in (K). Für einen einzelnen Schritt ist der Abstieg genau $Q_k>P_k$. Es wird keine Gleichheit der ersten Zeitpunkte von $Q_k>1$ und $Q_k>P_k$ behauptet.

## 8. Dichte, Stabilisierung und verbleibende Beweisziele

**Folgerung B8.** Für ganze $m\ge1$ gibt es unter $1\le M\le32^m$ weniger als $29^m$ ungerade Starts mit $2^{S_j(M)}<3^j$ für alle $1\le j\le5m$. Denn unter den ersten $5m$ Eingaben von $T$ seien $u$ ungerade, mit Vielfachheit. Ihre Positionen sind $S_0,\ldots,S_{u-1}$, die nächste liegt bei $S_u\ge5m$. Also $1\le u\le5m$ und $3^u>2^{S_u}\ge32^m>27^m$, somit $u>3m$. Die zweite Teilzählung in B4 genügt. Bis $32^{m-1}\le X\le32^m$ beträgt die Anzahl der Starts mit (V) geteilt durch $X$ höchstens $32(29/32)^m$. Natürliche Dichte null ist mit einzelnen oder unendlich vielen Ausnahmen vereinbar. Die Zählung betrifft nur (V), nicht alle möglichen Zuläufe.

**Lemma B9.** Zu einem abstrakten unendlichen Wort bestimme für jedes Präfix den kleinsten positiven Vertreter $r_k$ der Klasse (II) modulo $L_k=2^{S_k+1}$. Mit $r_0=1,L_0=2$ gilt wegen der Verschachtelung

$$
r_{k+1}=r_k+c_kL_k,\qquad c_k\in\mathbb Z,\quad 0\le c_k<2^{a_k}.
$$

Genau dann, wenn $r_k$ schließlich konstant ist, realisiert eine positive ungerade Zahl das ganze Wort. Ein gemeinsamer Start $M$ würde die nicht fallenden ganzen $r_k$ durch $M$ beschränken. Umgekehrt erfüllt der stabilisierte Wert sämtliche Kongruenzen. Er ist eindeutig, weil $L_k\to\infty$.

**Offener Schritt für B.** Für jedes unendliche Wort mit $2^{S_k}<3^k$ für alle $k\ge1$ müsste $c_k>0$ unendlich oft auftreten. Das wäre nach B7 und B9 äquivalent zu B. Nach B6 wäre es ebenso ausreichend und notwendig, Stabilisierung für alle Wörter mit $\sum_k Q_k<\infty$ zu verbieten. Die beiden globalen Ausschlussziele sind äquivalent, ohne dass die abstrakten Wortklassen übereinstimmen müssen. Ein Kontrollfall ist $a_i=1$ für alle $i$. Es gilt $Q_k=(2/3)^k$, aber $r_k=2^{k+1}-1$ nach § 5. Alle endlichen Präfixe sind realisierbar. Der gemeinsame positive Start fehlt.

**Unterschied der Wortklassen.** Wähle $S_0=0$ und $2^{S_k}<3^k<2^{S_k+1}$ für jedes $k\ge1$. Das ist wegen der Parität eindeutig möglich. Multiplikation mit 3 zeigt, dass $S_{k+1}-S_k$ stets 1 oder 2 ist. Dann gilt $1/2<Q_k<1$ für alle $k\ge1$, also divergiert die Reihe. Dieses Wort kann wegen B6 bei keinem positiven Start vorkommen, da $Q_k$ weder gegen null noch gegen unendlich geht. Umgekehrt ist beim Wort $(2,1,1,\ldots)$ die Reihe geometrisch ab Index 1 und konvergiert, obwohl $Q_1=4/3$.

**Ausschluss für lange Anstiegsblöcke (Satz B10).** Stehen ab Index $i$ mindestens $L\ge1$ Einsen hintereinander, starte bei $r_{i+L}$. Dann ist $2^{L+1}\mid x_i+1$ und $x_i+1\le(3/2)^i(r_{i+L}+1)$. Somit

$$
r_{i+L}+1\ge2^{L+1}(2/3)^i .
$$

Ist diese rechte Seite über die Blöcke unbeschränkt, verhindert B9 einen gemeinsamen positiven Start. Auf jeder realisierten Bahn enthält daher für alle großen $i$ der Bereich $i,\ldots,2i-1$ mindestens einen Exponenten über 1, sonst wäre $N+1\ge2(4/3)^i$ für beliebig große $i$.

Betrachte das nicht schließlich periodische Wort mit $a_j=2$ genau bei $j=2^t$, $t\ge1$ ganz, und sonst $a_j=1$. Die wachsenden Abstände der Zweien schließen spätere Periodizität aus. Da nur positive gerade Indizes eine Zwei tragen, gilt $S_k\le3k/2$, also $Q_k^2\le(8/9)^k$. Sowohl (V) als auch Summierbarkeit sind erfüllt. Mit $i=2^t+1$ und $L=2^t-1$ folgt jedoch $r_{2^{t+1}}+1\ge(2/3)(4/3)^{2^t}\to\infty$. Dies schließt auch jedes Wort aus, das nur an einer Teilmenge dieser Stellen Zweien hat und sonst Einsen. Für durchgehend kurze Anstiegsblöcke liefert die Schranke keinen solchen Schluss.

**Fazit.** Die Beweisversuche liefern echte Teilausschlüsse und zwei offene arithmetische Ziele. Versuch A benötigt (III) für alle Längen. Versuch B benötigt das Verbot der Stabilisierung unter (V). Kein Argument aus der bloßen Positivität von $x-1$ oder aus der geringen Dichte von Kandidaten schließt diese Lücken. Ein Beweis beider Ziele oder ein direkter Beweis von D würde die vollständige Vermutung entscheiden. Hier liegt keiner dieser vollständigen Beweise vor.

## 9. Fragen an GPT-6 zur unabhängigen Gegenprüfung

1. Prüfe (II) in beiden Richtungen. Erzwingt die letzte Kongruenz wirklich an jeder Zwischenstelle die **exakte** Bewertung? Prüfe getrennt, ob (III) kürzere Perioden korrekt behandelt.
2. Suche in der Paarschätzung und beim Austausch eines Blocks nach Randfällen. Bleiben die strikten Ungleichungen bei ungeradem $k$, bei zwei Kopien und bei Gleichheit in der Schranke für $G$ erhalten?
3. Kann für teilerfremde $A,k$ ein anderer Teiler von $D$ die Rolle von $G$ übernehmen? Welcher Schritt müsste bei primem $D$ grundsätzlich anders ausfallen?
4. Rekonstruiere (IV) unabhängig. Wo ist die Injektivität von $T^h$ auf $V$ nötig? Prüfe die Fälle $u=0$, $u=3m$, $n=32^m$, die Konstante 928 und den Übergang von der Summe zum Produkt.
5. Suche nach einem Zirkelschluss in B6 oder B7. Wird irgendwo A, ein bereits bewiesener Abstieg oder eine Aussage über typische Paritäten benötigt? Rechtfertige den Wechsel von $N$ zu $M$ mit allen Quantoren.
6. Prüfe den Übergang von $T$-Zeiten zu $S_u$ in B8 und den Unterschied zwischen Dichte null und Leerheit. Kann die Zählung auf verschachtelte Klassen desselben Starts verschärft werden?
7. Untersuche als nächsten Ansatz die Ziffer $c_k$ in B9. Setze $y_k=(3^kr_k+B_k)/2^{S_k}$. Dann ist der Wert nach $k$ Schritten ab $r_k+c_kL_k$ gleich $y_k+2\cdot3^kc_k$. Folglich bestimmt
   $3y_k+1+2\cdot3^{k+1}c_k\equiv2^{a_k}\pmod{2^{a_k+1}}$
   die nächste Ziffer eindeutig im genannten Bereich. Lässt sich daraus unter der Bedingung (V) unendlich häufig $c_k>0$ erzwingen, ohne die Behauptung über den Start schon vorauszusetzen?

Bitte benenne bei einem Fehler die erste unbegründete Implikation und die nach ihrer Entfernung noch gültigen Aussagen. Bei einem neuen Beweisansatz prüfe besonders, ob ein einziges $N$ für alle Präfixe festgehalten wird.

## 10. Einordnung und Arbeitsstand

Die Rechnungen verwenden exakte Arithmetik, endliche Abzählungen für allgemeine Parameter und geometrische Reihen. Es gab keine empirischen Massentests. Die Zählidee und die Verbindung zu Kehrwertsummen haben Vorläufer. Die selbständige Herleitung erhebt keinen Prioritätsanspruch.

- Garcia und Tal, [A note on the generalized 3n + 1 problem](https://matwbn.icm.edu.pl/ksiazki/aa/aa90/aa9033.pdf), *Acta Arithmetica* 90 (1999), 245–250, Gl. (1), Satz 1, Gl. (6), Korollar 1. Relevant ist die Variante $T$ mit $d=2,m=3$ und Restvertretern $0,-1$.
- [Frage 513539 auf MathOverflow](https://mathoverflow.net/questions/513539/is-it-known-that-a-divergent-collatz-trajectory-must-have-summable-reciprocals) und [Antwort 516809](https://mathoverflow.net/questions/513539/is-it-known-that-a-divergent-collatz-trajectory-must-have-summable-reciprocals#516809) zur Summierbarkeit und zum Zählen von Paritätsmustern. Die Diskussion dient der Einordnung, alle hier benötigten Abschätzungen stehen in § 6.
- Rozier und Terracol, [Paradoxical behavior in Collatz sequences](https://arxiv.org/pdf/2502.00948#page=3), Definition 1.2 und Diskussion auf S. 3 zur Unterscheidung der Abstiegszeit und der Zeit für den reinen Koeffizienten von $T$. Bei $S_k$ ist dieser Koeffizient $1/Q_k$.

**Dateien dieser Runde**

- [BEWEISVERSUCH_NICHT_NULL.md](BEWEISVERSUCH_NICHT_NULL.md) · § 11 angefügt, vorherige Abschnitte erhalten.
- [BEWEISVERSUCH_UNBESCHRAENKT.md](BEWEISVERSUCH_UNBESCHRAENKT.md) · neuer Bericht mit B1–B10.
- [FORSCHUNGSSTATUS.md](FORSCHUNGSSTATUS.md) · neue Übersicht der Ergebnisse und offenen Schritte.
- [UEBERGABE_AN_CHATGPT_COLLATZ.md](UEBERGABE_AN_CHATGPT_COLLATZ.md) · diese eigenständige Prüfgrundlage.

**Git-Ausgangsstand.** Branch `main`, Upstream `origin/main`, Remote [Clickybunty/Collatz](https://github.com/Clickybunty/Collatz). Vor Beginn war der Arbeitsbaum sauber. Ausgangscommit war [34d935f](https://github.com/Clickybunty/Collatz/commit/34d935f30a6cfd2e26d81c3e3d9291ea4ed79800). Die Hauptarbeit in Version 1.1, die historischen Fassungen, die Messdaten und die Prüfprogramme bleiben unverändert.

### Verifizierter Git-Abschluss der Runde 02

- Forschungscommit [`61de7e8abed9f7b6ad372abad8d65767a68c8053`](https://github.com/Clickybunty/Collatz/commit/61de7e8abed9f7b6ad372abad8d65767a68c8053) auf `main` · [Änderungen gegenüber dem Ausgangsstand](https://github.com/Clickybunty/Collatz/compare/34d935f30a6cfd2e26d81c3e3d9291ea4ed79800...61de7e8abed9f7b6ad372abad8d65767a68c8053).
- **Push erfolgreich verifiziert.** Nach `git push origin main:main` ergaben `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` dieselbe oben genannte vollständige ID. Der Arbeitsbaum war zu diesem Zeitpunkt sauber. Es gab keinen Force-Push.
- `git diff --cached --check` meldete vor dem Commit keine Fehler. Lokale Dateilinks und Formelbegrenzungen wurden geprüft.

Dieser Vermerk dokumentiert den Stand unmittelbar nach dem Forschungscommit. Er wird gemeinsam mit dem Push-Nachweis der Runde 03 in einem gesonderten Dokumentationscommit ergänzt. Dessen ID lässt sich mit `git log -1 --format=%H -- UEBERGABE_AN_CHATGPT_COLLATZ.md` am Abschlussstand ermitteln. Die Zugehörigkeit des Forschungscommits zum aktuellen Remote-Branch lässt sich nach `git fetch origin main` mit `git merge-base --is-ancestor 61de7e8abed9f7b6ad372abad8d65767a68c8053 FETCH_HEAD` prüfen. Rückgabewert 0 bestätigt sie.
