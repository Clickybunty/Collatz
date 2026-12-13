# Übergabe 03 an GPT-6 · Die Null konstruieren

**Projekt** · [Clickybunty/Collatz](https://github.com/Clickybunty/Collatz) · 13. Dezember 2026

**Ausgangshypothese** · Stevan Menicanin

**Mathematische Untersuchung** · GPT-6 und Codex

## 1. Auftrag an die Gegenprüfung

**Fall C · Teilergebnisse, kein vollständiger Beweis.** Menicanin vermutet, dass $4x-(3x+1)=x-1>0$ bei $x>1$ jede weitere positive ganzzahlige Rückkehr verhindert. Versuch A suchte einen Nicht-Null-Beweis. In Versuch C wird die Null gefordert, die exakte Lösung für ein vorgegebenes Muster konstruiert und erst danach der ganzzahlige Definitionsbereich geprüft. Prüfe bitte besonders, ob die folgenden Ausschlüsse wirklich für alle angegebenen Parameter gelten. Gesucht ist ebenso ein Gegenfall zu einem Teilsatz wie eine mögliche Fortsetzung.

Die gewöhnliche Abbildung $C$ halbiert gerade positive ganze Zahlen und ersetzt ungerade $x$ durch $3x+1$. Ein gerades Zyklusminimum ist unmöglich, weil sein Nachfolger kleiner wäre. Für ungerade $x_0=N$ gilt

$$
a_i=v_2(3x_i+1)\ge1,\qquad x_{i+1}=U(x_i)=\frac{3x_i+1}{2^{a_i}} .
$$

Die Bewertung zählt die exakten Halbierungen bis zur nächsten ungeraden Zahl. Bei einem neuen Zyklus und kleinster Periode $k$ wären $x_k=N>1$, $x_j>N$ für $0<j<k$. Alle $k$ Eingaben wären verschieden, sonst käme man durch Weiteriteration früher zu $N$ zurück. Die ausgelassenen geraden Werte liegen über dem jeweils folgenden ungeraden Wert. Für $k=1$ hat $(2^a-3)N=1$ nur die Lösung $a=2,N=1$.

## 2. Die Konstruktion und der genaue Ort der Ganzzahligkeit

Ein Wort besteht aus $k$ positiven Exponenten. Für $S_0=0$, $S_j=\sum_{i<j}a_i$, $A=S_k$ setze

$$
B_j=\sum_{i<j}3^{j-1-i}2^{S_i},\quad B=B_k,\qquad D=2^A-3^k.
$$

Mit $Y_j=2^{S_j}x_j$ folgt $Y_{j+1}=3Y_j+2^{S_j}$, also $Y_j=3^jN+B_j$. Formal verlangt die Null

$$
U^k(N)=\frac{3^kN+B}{2^A}=N,\quad
\Delta_k=B-DN=0,\quad N=B/D .
$$

$B>0$ erzwingt $D>0$, und $\gcd(D,6)=1$. Die Wirkung auf $N$ ist zunächst eine affine Rechenvorgabe. Für die Zähler $B^{(i)}$ der ganzen Rotationen ab Index $i$ gilt nach Verdreifachen, Wegheben des ersten Terms und Ausklammern

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)},\qquad
g=\gcd(D,B^{(i)})=\gcd(D,B).
$$

**C1–C2.** Setze $q=D/g$, $z_i=B^{(i)}/g$. Alle diese Zahlen sind positiv und ungerade, denn nur der erste Summand jedes Zählers ist ungerade. Es gilt $3z_i+q=2^{a_i}z_{i+1}$, $\gcd(z_i,q)=1$. Bei beliebiger positiver ganzzahliger Addition $c$ werden sämtliche Zähler mit $c$ multipliziert. Die einzigen Kandidaten sind $cz_i/q$. Sie sind genau bei $c=q\lambda$ mit positivem ungeradem ganzem $\lambda$ positive ungerade ganze Zahlen. Dann folgt die exakte Bewertung aus der Ungeradheit jedes Nachfolgers.

Also ist $q$ die kleinste realisierende Addition und $q=1$ hinreichend und notwendig für die ursprüngliche Regel. Eine positive ganzzahlige Lösung kann keine falsche spätere Bewertung haben. Das Wort $(2,2)$ liefert $D=B=7$, aber nur $N=1$ und zwei Umläufe desselben Fixpunkts.

Primitiv bedeutet, dass keine mehrfache Wiederholung vorliegt. Gleiche Rotationszähler gäben gleiche $z_i$. Die eindeutige Iteration mit Addition $q$ liefert dann gleiche Rotationen und eine Wiederholung mit Blocklänge $\gcd(k,j-i)$ bei Gleichheit an den Stellen $i<j$. Umgekehrt haben Wiederholungen gleiche Rotationen. Bei einem primitiven Wort ist also schon das rationale Minimum eindeutig. Bei $q=1,k\ge2$ muss es größer als 1 sein, da $U(1)=1$.

## 3. Wie ein Anfang geschlossen werden kann

**C3.** Für einen Block $u$ der Länge $\ell$ mit Summe $H$ seien $P=2^H$, $Q=3^\ell$, $b=B(u)$ und $d=P-Q$. Sein Endwert ist $(Qx+b)/P$. Lasse bei $k=\ell+1\ge2$ nur den letzten Exponenten $a$ offen. Dann

$$
F=3b+P,\quad D_a=2^aP-3Q,\quad N=F/D_a .
$$

Alle positiven Teiler von $F$, deren Summe mit $3Q$ gleich $2^aP$ ist, liefern nach C1 echte ganzzahlige Rückkehrwerte. Alternativ löse $Qr+b\equiv P\pmod{2P}$ mit $1\le r<2P$. Die Lösung ist eindeutig. Alle realisierenden Starts sind $r+2Pt$, $t\ge0$ ganz. Denn die Endkongruenz erzwingt für $Z_j=3^jN+B_j$ zuerst $v_2(Z_\ell)=H$, dann über $3Z_j=Z_{j+1}-2^{S_j}$ rückwärts $v_2(Z_j)=S_j$. Umgekehrt ist der Endquotient eines realisierten Wortes ungerade.

Mit $y=(Qr+b)/P$ folgt durch Einsetzen

$$
2D_a t=3y+1-2^a r.
$$

Für $D_a>0$ muss rechts ein nichtnegatives Vielfaches von $2D_a$ stehen. Zwischen $3^k$ und $2\cdot3^k$ liegt höchstens eine Zweierpotenz $2^aP$. Bei $2^aP\ge2\cdot3^k$ gilt $D_a\ge3^k$. Weil $S_j\le H-(k-1-j)$ für $j\le k-1$, folgt $F\le2^{H-k+1}(3^k-2^k)$ aus der geometrischen Summe. Dann $N<2P$ und nur $t=0$ bleibt. Der letzte Exponent ist jetzt durch $2^a=(3y+1)/r$ festgelegt, falls der Quotient überhaupt eine passende Zweierpotenz ist. Somit höchstens zwei Abschlüsse pro festem Präfix.

**Gegenprobe.** Für $(1,2,1,2)$ gilt $P=64,Q=81,b=85,F=319$. Direkt gilt $123\to185\to139\to209\to157$ unter $U$, somit $r=123,y=157$. Bei $a=1$ ist $D_a<0$, ab $a=2$ gilt $3y+1-2^ar\le-20$. Kein Abschluss. Mit letzter 2 erhält man dennoch das rationale Minimum $319/13$. Die Folge der Zähler $319,485,367,557,421,319$ erfüllt nacheinander
$3z+13=970,1468,1114,1684,1276$,
also genau die Zweierbewertungen $1,2,1,2,2$. Der gemeinsame Nenner 13 lässt sich nicht kürzen. Das ist kein ganzzahliges Gegenbeispiel.

**C4.** Für $h_i=x_i-1$ gilt $2^{a_i}h_{i+1}=3h_i+4-2^{a_i}$. Ausrollen liefert

$$
\Delta_k=\sum_{i<k}3^{k-1-i}2^{S_i}(4-2^{a_i})-D(N-1).
$$

Die Summe ist $B-D$. Nur Exponenten 1 tragen positiv bei, Zweien gar nicht und größere negativ. Ohne Eins ist die Null bei $N>1,D>0$ ausgeschlossen. Sonst liefert $N-1>0$ keinen Widerspruch. Bei der rationalen Kontrolle ist die Summe exakt $306=13(319/13-1)$.

Für einen Endblock aus $s$ Zweien nach einem nichtleeren $u$ gilt $4^s(N-1)=3^s(x_\ell-1)$. Rückwärts folgt

$$
N-1=3^s c,\quad x_\ell-1=4^s c,\qquad
D_s c=b-d,\quad D_s=4^sP-3^sQ .
$$

Dies folgt durch Einsetzen in $P(x_\ell-1)=Q(N-1)+b-d$. Ein positives gerades ganzes $c$ bei $D_s>0$ genügt durch C1. Nur $D_s\le(b-d)/2$ kann funktionieren, ab Positivität gilt $D_{s+1}=4D_s+3^sQ>4D_s$. Bei $u=(1,1)$ ist $b-d=10$ und $D_1,D_2,D_3=-11,-17,13$, also kein $s\ge1$ möglich. Steht vor dem Schlussblock eine Eins, so $x_\ell\equiv2\pmod3$, also $v_3(N-1)=s$. Bei genau $r$ anfänglichen Einsen ist $x_r\equiv1\pmod4$ und $x_r+1=3^r(N+1)/2^r$, also $v_2(N+1)=r+1$.

## 4. Minimalität und die beiden Laufrichtungen

**C5.** Für $0<j<k$ mit $2^{S_j}>3^j$ folgt am Minimum

$$
1<\frac{x_j}{N}=\frac{3^j}{2^{S_j}}\prod_{i<j}\left(1+\frac1{3x_i}\right)
<\prod_{i<j}\left(1+\frac1{3N+6i}\right)
\le\prod_{i<j}\frac{3N+i+1}{3N+i}=1+\frac{j}{3N}.
$$

Denn die verschiedenen ungeraden Eingaben sind sortiert mindestens $N+2i$. Stimmen bei $N,x_j$ die nächsten $t$ Exponenten mit Summe $H_t$ überein, gibt C3 die Kongruenz modulo $2^{H_t+1}$. Bei $t=0$ genügt Ungeradheit. Bei $u$ übereinstimmenden vorangehenden Exponenten der Summe $L$ gilt zyklisch $2^L(x_j-N)=3^u(x_{j-u}-x_{-u})$ durch Subtrahieren. Somit

$$
2^{H_t+1}3^u\mid(x_j-N),\qquad 0<x_j-N<j/3,\qquad j>3\cdot2^{H_t+1}3^u .
$$

Bis $J<k$ liegen die betreffenden Werte alle in $(N,N+J/3)$. Weil ein Bild von $U$ kein Vielfaches von 3 sein kann, gibt es je sechs Stellen nur zwei Möglichkeiten. Für $N\equiv5$ bzw. $1\pmod6$ beginnen die Abstände mit $2,6,8,12$ bzw. $4,6,10,12$. Der $r$-te Abstand ist mindestens $3r-1$. Damit kommen höchstens $\lfloor(J+2)/9\rfloor$ solcher Präfixe vor. Bei $j=k$ ist der Abstand null, die strikte untere Schranke fällt weg.

Die Endgleichung eines letzten Blocks der Länge $u$, Summe $L$ und Zähler $b_-$ erzwingt $2^LN\equiv b_-\pmod{3^u}$. Mit der Anfangsklasse gibt das eine Klasse modulo $2^{H_t+1}3^u$. Bei $2^A\ge2\cdot3^k$ folgt aus dem vollen Korrekturprodukt $2\le2^A/3^k\le1+k/(3N)$, also $N\le k/3$. Ein Modul mindestens $k/3$ lässt dann höchstens einen Start übrig.

## 5. Primzahlpotenzen und Rotation

Für jeden Primteiler $p$ von $D$, $e=v_p(D)$ muss $v_p(B)\ge e$ sein, äquivalent zu $\sum_{j<k}2^{S_j}3^{-j}\equiv0\pmod{p^e}$ durch Kürzen von $3^{k-1}$. Das Wort $(1,1,3)$ hat $P=32,Q=27,b=19$. Bei fünf Kopien ist $D=32^5-27^5=5T$ und $B=19T$, $T=\sum_{i=0}^4 32^i27^{4-i}$. Der lineare Term der Entwicklung von $(27+5)^5-27^5$ hat 5-Bewertung 2, alle übrigen mindestens 3. Somit $v_5(D)=2$, $v_5(B)=1$. Die Prüfung modulo 5 genügt nicht. Die rationale Null bleibt $19/5$.

**C6.** Bei $\gcd(A,k)=1$, $k\ge2$ wähle $tA\equiv1\pmod k$, $1\le t<k$. Schreibe $H_i$ für die zyklischen Exponentensummen über je $t$ Stellen ab $i$. Schwanken diese um höchstens 1, ist wegen $\sum H_i=tA=km+1$ genau eine Summe $m+1$, alle übrigen sind $m$. Beginne bei $H_0=m$. Zur Rotation um $t$ gilt $S'_j-S_j=H_j-H_0$. An genau einer Stelle steigt die Präfixsumme um 1, also $B'-B=3^{k-1-j}2^{S_j}$. Da $g$ beide Zähler teilt und zu 6 teilerfremd ist, gilt $g=1$. Für $D>0,k\ge2$ gilt $D\equiv-3^k\equiv5,7\pmod8$, also $D>1$.

Bei Schwankung höchstens 1 für jede Länge und $g_0=\gcd(k,A)>1$ sind alle Summen der Länge $k/g_0$ gleich, da ihr Mittel ganzzahlig ist. Benachbarte Fenster zeigen die Wiederholung eines Blocks mit teilerfremden Parametern. Seine streng wachsende affine Abbildung kann nur einen eigenen Fixpunkt periodisch zurückführen. Es bleibt nur der Fixpunkt 1 mit Exponent 2. Die Folge $a_i=\lfloor(i+1)A/k\rfloor-\lfloor iA/k\rfloor$ ist erfasst, denn alle Fenster haben ab- oder aufgerundete mittlere Summe.

**C7.** Für einen zweiten Block $v$ seien $R,S,f,e$ analog zu $P,Q,b,d$ definiert. Verkettung gibt $B(uv)=Sb+Pf$. Damit

$$
K=B(uv)-B(vu)=df-eb .
$$

Wenn zwei Rotationen nur $uv$ und $vu$ austauschen, unterscheiden sich ihre Zähler um $K$ mal eine Zweier- und eine Dreierpotenz. Somit $g\mid K$. Für $h,s\ge1$ teilerfremd, $n=h+s$, wähle $v$ genau bei $\lfloor(i+1)s/n\rfloor-\lfloor is/n\rfloor=1$, sonst $u$. Durch Rotation um $t$ Blöcke mit $ts\equiv1\pmod n$ ändert sich die Anzahl der $v$ im Präfix von $\lfloor js/n\rfloor$ auf $\lfloor(js+1)/n\rfloor$. Nur ein Präfix gewinnt 1, also werden genau zwei Nachbarn vertauscht.

Für $u=(1),v=(1+b_0)$ mit $b_0\ge1$ folgt $K=-2M$, $M=2^{b_0}-1$. Wegen $S_j\equiv j\pmod{b_0}$ folgt $B\equiv3^k-2^k\equiv-D\pmod M$. Beide Richtungen zusammen ergeben $g=\gcd(D,M)$. Für $b_0=1,2$ folgt $g=1$.

**C8.** Für dieselbe Anordnung mit $u$ aus $r=2^t$ Einsen, $t\ge1$, und $v=(2)$ ist $K=-2(3^r-2^r)$. Ganzzahligkeit würde $D\mid3^r-2^r$ und aus $D=2^{rh}4^s-3^{rh}3^s$ deshalb $D\mid4^s-3^s$ erzwingen. Für $p\mid D$ prim teilt die Ordnung von $3/2$ modulo $p$ sowohl $2^t$ als auch $p-1$. Ordnung 1 ist unmöglich, Ordnung 2 erfordert $p\mid9-4$, Ordnung 4 erfordert $p\mid9+4$. Sonst ist $p\equiv1\pmod8$. Somit $D\equiv1,5\pmod8$. Wegen $D\equiv-3^{rh+s}$ bleibt nur ungerades $s$ und $D\equiv5\pmod8$. Aber $4/3$ hat modulo 5 Ordnung 4 und modulo 13 Ordnung 6, denn $4/3\equiv10\pmod{13}$ und $10^2\equiv9,10^3\equiv-1$. Beide Primzahlen sind bei ungeradem $s$ als Teiler von $4^s-3^s$ unmöglich. Dann müsste $D\equiv1\pmod8$ sein. Widerspruch.

## 6. Wiederholungen und Blockgrenzen

**C9.** Bei $W=u^m v$ ist $D=RP^m-SQ^m$. Aus $dB(u^m)=b(P^m-Q^m)$ folgt

$$
dB(W)-bD=P^m K,\qquad g\mid K.
$$

Bei $\gcd(d,D)=1$ gilt sogar $g=\gcd(D,K)$. Bei $K\ne0$ folgt $q\ge D/|K|$. Für feste Blöcke und $P>Q$ wächst $D$ schließlich über jede feste Schranke. Bei $P<Q$ wird $D$ schließlich negativ. $K=0$ erzwingt $dN=b$ und damit eine frühere Rückkehr nach $u$.

Seien $P>Q,R>S,m\ge2$ und $(3/2)^{|v|}\le P^{m-1}$. Aus $S_j\le H-\ell+j$ folgt $b\le2^{H-\ell}(3^\ell-2^\ell)<PQ<P^2$. Entsprechend ist $f<R(3/2)^{|v|}$. Daher $df<dRP^{m-1}\le R(P^m-Q^m)<D$ und $eb<eP^m<D$. Also $|K|<D$, bei Ganzzahligkeit bliebe nur $K=0$. Das verbietet eine kleinste Periode. Bei Blockparametern (Länge, Summe) $(17,27)$ und $(5,8)$ gelten die Voraussetzungen für alle $m\ge2$ wegen $2^{27}>3^{17}$ und $2^8>3^5$. Aus $17A-27k=1$ folgt Teilerfremdheit, daher ist auch eine mehrfache Wiederholung unmöglich.

**C10.** Erhöhe bei $u^m$ mit $P>Q,m\ge2$ einen Eintrag um $\delta\ge1$. Rotiere ihn ans Ende und verwende für $b$ den Zähler des entsprechend rotierten Grundblocks. Der letzte Exponent geht in $B$ nicht ein. Somit $dB=b(P^m-Q^m)$ und $D'=2^\delta P^m-Q^m$. Aus $D'\mid B$ folgte durch Subtraktion und Kürzen von $P^m$ die Teilbarkeit $D'\mid(2^\delta-1)b$. Aber $0<(2^\delta-1)b<(2^\delta-1)P^m<D'$.

**C11.** Bei $m>1$ Blöcken gleicher Länge und Summe schreibe $X_i$ für die Anfangswerte und $b_i$ für die Zähler. Dann gilt $PX_{i+1}=QX_i+b_i$, $d=P-Q>0$ und durch vollständige Verkettung

$$
dX_i=\frac{\sum_{j<m}Q^{m-1-j}P^j b_{i+j}}{\sum_{j<m}Q^{m-1-j}P^j}.
$$

Wegen $0<b_i<PQ$ liegt auch $dX_i$ in diesem Intervall. Das geordnete Nachbarpaar erzwingt $PX_i\equiv b_{i-1}\pmod Q$ und $QX_i\equiv-b_i\pmod P$. Das bestimmt $X_i$ eindeutig modulo $PQ$ und damit im ganzen Bereich $0<X_i<PQ/d$. Ein Paar darf sich bei kleinster Periode nicht wiederholen. Bei gleichen Nachbarn mit Zähler $b$ gilt $PQ\mid dX_i-b$, also $dX_i=b$ und sofortige Blockrückkehr. Bei $r$ Sorten ist deshalb $m\le r(r-1)$ notwendig.

Bei nur zwei Sorten kann eine geschlossene gemischte Folge nach Kürzen auf ihre kleinste Blockperiode nur alternieren. Gleiche Anfangswerte bestimmen die weitere Blockfolge. Für $uv$ erhält man durch Addition und Subtraktion $(P-Q)\mid b+f$ und $(P+Q)\mid b-f$. Umgekehrt sind die beiden Teiler teilerfremd, und diese Kongruenzen geben $P^2-Q^2\mid Qb+Pf$. C1 genügt. Bei Verschiebung nur einer inneren Präfixsumme um 1 hat $|b-f|$ nur Primfaktoren aus $\{2,3\}$. Dann ist $P+Q>1$ dazu teilerfremd. Jede gemischte Reihenfolge dieser zwei Sorten scheitert.

## 7. Offene Aufgabe und Gegenprüfung

**Entscheidende Frage.** Gibt es ein primitives Wort aus positiven Exponenten mit $k\ge2$, $D>0$ und $q=1$? Genau dann gäbe es einen weiteren positiven Zyklus. Für eine feste Länge reichen $k\le A<2k$, denn $2^A=\prod_i(3+1/x_i)<4^k$ bei $x_i>1$. C3 erlaubt die Prüfung jedes Präfixes mit Summe bis $2k-2$. Diese Aussage enthält keine einheitliche Obergrenze für $k$. Es wurden keine Massentests durchgeführt.

Für beliebige zyklische Fenster $H_j=S_{j+t}-S_j$ gilt

$$
B^{(t)}-B=\sum_{j<k}3^{k-1-j}\left(2^{S_j+H_j-H_0}-2^{S_j}\right).
$$

Teilt $D$ alle diese Unterschiede, liefert die Rotation $(2^{a_i}-3)B\equiv0\pmod D$. Bei einer Eins folgt $D\mid B$. Umgekehrt erzwingt $D\mid B$ alle Kongruenzen. Für gemischte Fenster bleibt also zu begründen, warum wenigstens eine Differenz kein Vielfaches von $D$ sein müsste. Bei mehreren Summanden fehlt ein Beweis, der modularen Ausgleich verhindert. Die Voraussetzungen von C6–C11 sind nicht für alle Wörter gezeigt.

Auch bei einem vollständigen Zyklenausschluss bliebe Versuch B offen. Jede beschränkte positive ganzzahlige Bahn wiederholt einen Wert und ist dann periodisch. Eine unbeschränkte Bahn kann keinen Wert wiederholen. Der allgemeine Satz, jeder Start über 1 sinke irgendwann unter sich selbst, wäre bereits durch starke Induktion äquivalent zur vollen Vermutung.

**Konkrete Prüfaufträge an GPT-6**

1. Prüfe C1 auch rückwärts. Gibt es nach vollständiger Kürzung bei $q=1$ irgendeinen Spielraum für einen falschen Exponenten? Trenne dies vom Test auf kleinste Periode.
2. Prüfe beide Bereiche und die Grenzfälle von C3. Lassen sich zwei Abschlüsse für dasselbe Präfix weiter einschränken, ohne den Zyklenausschluss vorauszusetzen?
3. Kontrolliere in C4 die Parität von $c$ und in C5 die Teilbarkeit in beiden Laufrichtungen. Finde einen präzisen Grund, falls (8) oder (9) des Berichts bei überlappenden Fenstern versagt.
4. Überprüfe C6–C8 auf Blockebene und nach Auspacken der Blöcke. Prüfe insbesondere die Ordnungen modulo 5 und 13 und die Verwendung von Primzahlpotenzen.
5. Kontrolliere in C9 die Fälle $K=0$ und $\gcd(d,D)>1$. In C10 ändert sich die Gesamtsumme. In C11 sind Blockperiode und Periode einzelner Schritte zu trennen.
6. Untersuche bei mehreren abweichenden Präfixsummen die kleinste Zweierbewertung der Differenz und einen geeigneten Teiler $p^e$ von $D$. Eine von null verschiedene ganze Differenz könnte noch ein Vielfaches des ungeraden $D$ sein. Welche zusätzliche Aussage verhindert das?

Bei einem Fehler benenne bitte die erste ungültige Gleichung oder Implikation. Bei einer vermeintlichen Lösung iteriere unabhängig vom konstruierten Wort ab dem kleinsten ganzzahligen Kandidaten, bestimme jedes $v_2$ erneut und kontrolliere alle echten Präfixe.

## 8. Dateien und Versionsstand

- [BEWEISVERSUCH_NULL_KONSTRUKTION.md](BEWEISVERSUCH_NULL_KONSTRUKTION.md) · neuer Forschungsbericht mit C1–C11.
- [FORSCHUNGSSTATUS.md](FORSCHUNGSSTATUS.md) · Versuch C und sein Verhältnis zu A und B ergänzt.
- [UEBERGABE_AN_CHATGPT_COLLATZ_03.md](UEBERGABE_AN_CHATGPT_COLLATZ_03.md) · diese selbständige Gegenprüfung.

Branch `main`, Remote `origin`. Runde 02 wurde separat unter [61de7e8abed9f7b6ad372abad8d65767a68c8053](https://github.com/Clickybunty/Collatz/commit/61de7e8abed9f7b6ad372abad8d65767a68c8053) veröffentlicht und durch direkten Abgleich mit GitHub bestätigt. Die Protokollierung dieses Pushs in der Übergabe 02 ist ein eigener Nachtrag. Hauptartikel, PDFs, historische Daten und Programme bleiben unverändert.

### Verifizierter Git-Abschluss der Runde 03

- Forschungscommit [`a3a2ac08a66f2d3c3d9c3b484e4f16e6128a41f3`](https://github.com/Clickybunty/Collatz/commit/a3a2ac08a66f2d3c3d9c3b484e4f16e6128a41f3) auf `main` · [Änderungen gegenüber dem Ausgangsstand](https://github.com/Clickybunty/Collatz/compare/61de7e8abed9f7b6ad372abad8d65767a68c8053...a3a2ac08a66f2d3c3d9c3b484e4f16e6128a41f3).
- **Push erfolgreich verifiziert.** Nach `git push origin main:main` ergaben `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` dieselbe oben genannte vollständige ID. Der Arbeitsbaum war zu diesem Zeitpunkt sauber. Es gab keinen Force-Push.
- `git diff --cached --check` meldete vor dem Commit keine Fehler. Lokale Dateilinks und Formelbegrenzungen wurden geprüft. Die konkreten Zahlenkontrollen aus C1, C3, C4 und §§ 6–8 wurden zusätzlich mit exakter Ganzzahlarithmetik nachgerechnet.

Dieser Vermerk dokumentiert den Stand unmittelbar nach dem Forschungscommit. Er wird gemeinsam mit dem Push-Nachweis der Runde 02 in einem gesonderten Dokumentationscommit ergänzt. Dessen ID lässt sich mit `git log -1 --format=%H -- UEBERGABE_AN_CHATGPT_COLLATZ_03.md` am Abschlussstand ermitteln. Die Zugehörigkeit des Forschungscommits zum aktuellen Remote-Branch lässt sich nach `git fetch origin main` mit `git merge-base --is-ancestor a3a2ac08a66f2d3c3d9c3b484e4f16e6128a41f3 FETCH_HEAD` prüfen. Rückgabewert 0 bestätigt sie.
