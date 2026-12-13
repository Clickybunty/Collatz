# Die Null konstruieren · Forschungsversuch C

**Runde 03 · 13. Dezember 2026**

**Ausgangshypothese** · Stevan Menicanin

**Mathematische Untersuchung** · GPT-6 und Codex

**Ergebnis · Fall C, Teilresultat.** Für jedes vorgegebene endliche Halbierungsmuster gibt es höchstens einen rationalen Start, der die Null erzwingt. Für positiven Nenner lässt sich die zugehörige geschlossene Bahn immer mit einer eindeutig bestimmten kleinsten positiven ganzzahligen Addition konstruieren. Gesucht ist genau die Addition 1. Der Bericht gibt eine Vorschrift zum Vervollständigen offener Muster, begrenzt die Zahl möglicher Abschlüsse und schließt mehrere unendliche Familien aus. Weder ein neuer positiver ganzzahliger Zyklus noch ein allgemeiner Widerspruch wurde gefunden.

## 1. Was konstruiert werden soll

Menicanin vermutet, dass die fortbestehende Asymmetrie $4N-(3N+1)=N-1>0$ bei $N>1$ jede weitere positive ganzzahlige Rückkehr verhindert. Hier setzen wir den Rückkehrrest ausdrücklich **gleich null** und leiten die Eigenschaften einer Lösung ab.

Auf positiven ganzen Zahlen halbiert $C$ gerade Werte und ersetzt ungerade $x$ durch $3x+1$. Ein Zyklusminimum ist ungerade, denn ein gerades hätte einen kleineren Nachfolger. Vom ungeraden $x_0=N$ aus sei

$$
x_{i+1}=U(x_i)=\frac{3x_i+1}{2^{a_i}},\qquad a_i=v_2(3x_i+1)\ge1.
$$

$v_2$ zählt die Zweierfaktoren des vollständigen Ergebnisses. Ein Wort $w=(a_0,\ldots,a_{k-1})$ aus positiven ganzen Zahlen ist zunächst eine Vorgabe. Es muss sich am konstruierten Start exakt ergeben. Wir suchen für $k\ge2$ gleichzeitig

$$
N>1,\quad x_j>N\ (0<j<k),\quad x_k=N,\quad
x_0,\ldots,x_{k-1}\text{ positiv, ganz und ungerade}.
$$

Damit ist $k$ die kleinste Periode. Ihre Werte sind paarweise verschieden, da eine Wiederholung durch Weiteriteration eine frühere Rückkehr liefern würde. Alle ausgelassenen geraden Zwischenwerte liegen über dem jeweils folgenden ungeraden Wert. Für $k=1$ ergibt $(2^{a_0}-3)N=1$ nur $a_0=2,N=1$.

**Bezug zur Vorarbeit.** [Versuch A, §§ 2–8](BEWEISVERSUCH_NICHT_NULL.md) liefert Iteration, exakte Startklasse, Rotation, Minimumsschranke und einen Ausschluss für geänderte Wiederholungen mit gleicher Länge und Summe. [Versuch B, §§ 2–3 und 7](BEWEISVERSUCH_UNBESCHRAENKT.md) trennt offene Abschnitte von Rückkehr und untersucht verschachtelte Klassen. [Forschungsstatus](FORSCHUNGSSTATUS.md) und [Übergabe 02, §§ 2–5](UEBERGABE_AN_CHATGPT_COLLATZ.md) dokumentieren die Abhängigkeiten. Kapitel 9 des [Hauptartikels](DAS_PARADOXON_DER_EINS.md#L237-L343) und die entsprechenden Stellen der [deutschen](Das_Paradoxon_der_Eins_DE.tex#L312-L416) und [englischen](The_Paradox_of_One_EN.tex#L314-L418) Fassung behandeln die Differenz zum Vierfachen und die gekürzten Nenner. Die folgenden Resultate sind Ergänzungen zu diesem Projektstand. Es wird keine historische Priorität beansprucht.

## 2. Die exakte Null und die kleinste mögliche Addition

Setze $S_0=0$, $S_j=\sum_{i<j}a_i$, $A=S_k$, ferner

$$
B_j=\sum_{i<j}3^{j-1-i}2^{S_i},\qquad B=B_k,\qquad D=2^A-3^k.
$$

Für $Y_j=2^{S_j}x_j$ gilt $Y_{j+1}=3Y_j+2^{S_j}$. Induktion ab $Y_0=N$ liefert die beiden Formen der Nullgleichung

$$
U^k(N)=\frac{3^kN+B}{2^A},\qquad
\Delta_k=2^A(U^k(N)-N)=B-DN=0,\qquad N=\frac BD. \tag{1}
$$

Solange die Exponenten ungeprüft sind, bezeichnet die rechte affine Formel nur die formale Verkettung. $D$ ist ungerade und zu 3 teilerfremd. Weil $B>0$, kommt nur $D>0$ infrage.

Bezeichne mit $B^{(i)}$ die Summe für die ganze Rotation ab $a_i$, zyklisch indiziert. Der erste Summand ist jeweils ungerade, alle anderen sind gerade. Verdreifachen, Abziehen von $3^k$ und Hinzufügen von $2^A$ ergibt nach Ausklammern

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)},\qquad
g=\gcd(D,B^{(i)})=\gcd(D,B). \tag{2}
$$

Die zweite Gleichheit folgt aus $\gcd(D,6)=1$.

### Satz C1. Konstruktive Normalisierung

Für jedes Wort mit $D>0$ setze $q=D/g$ und $z_i=B^{(i)}/g$. Dann sind $q,z_i$ positiv und ungerade, $\gcd(q,z_i)=1$ und

$$
3z_i+q=2^{a_i}z_{i+1},\qquad z_k=z_0.
$$

Für eine beliebige positive ganzzahlige Addition $c$ erzeugt genau dann eine Bahn mit positiven ungeraden ganzen Werten dieses geschlossene Wort, wenn $c=q\lambda$ für eine positive ungerade ganze Zahl $\lambda$ ist. Dann sind ihre Werte genau $\lambda z_i$.

*Beweis.* Die erste Aussage folgt durch Division von (2) durch $g$. Bei Addition $c$ wird jeder Summand von $B$ mit $c$ multipliziert. Die eindeutigen rationalen Kandidaten sind also $cB^{(i)}/D=cz_i/q$. Ganzzahligkeit erzwingt $q\mid c$, Ungeradheit einen ungeraden Faktor. Umgekehrt liefert Multiplikation der Gleichungen für $z_i$ mit diesem Faktor alle Schritte. Die ungeraden Nachfolger garantieren die exakte Zweierbewertung. $\square$

**Konsequenz für das Originalproblem.** Die kleinste Addition ist $q$. Bei $q=1$ folgt die volle Collatz-Regel automatisch. Ein positiver ganzzahliger Kandidat aus (1) mit $D>0$ kann daher **an keiner späteren Halbierung oder ungeraden Zwischenzahl scheitern**. Für $q>1$ gibt es zwar eine exakte ganzzahlige Konstruktion mit anderer Addition, aber keinen solchen Start für $3x+1$ mit diesem Wort.

### Satz C2. Was die Minimalität noch prüft

Ein Wort heißt primitiv, wenn es keine mehrfache Wiederholung eines kürzeren Wortes ist. Bei $D>0$ sind alle $B^{(i)}$ genau dann paarweise verschieden, wenn das Wort primitiv ist.

*Beweis.* Eine Wiederholung erzeugt gleiche Rotationen. Umgekehrt impliziert $B^{(i)}=B^{(j)}$ die Gleichheit $z_i=z_j$. Bei fester ungerader Addition $q$ bestimmt der Wert durch $v_2(3z_i+q)$ den nächsten Exponenten und den nächsten Wert eindeutig. Somit stimmen beide Rotationen vollständig überein. Das Wort ist dann periodisch mit Schritt $j-i$ modulo $k$, also eine Wiederholung eines Blocks der Länge $\gcd(j-i,k)$ für $0\le i<j<k$. $\square$

Jede primitive rationale Konstruktion hat bereits eine eindeutige kleinste Rotation. Die Ordnung der Werte $z_i/q$ stimmt mit der Ordnung der $B^{(i)}$ überein. Bei $q=1$ können wir dort beginnen. Wäre das Minimum 1, würde $U(1)=1$ lauter Zweien erzwingen. Somit ist **jede** primitive Lösung mit $k\ge2$ und $q=1$ ein Gegenbeispiel. Die freie Wahl der kleinsten Rotation liefert keinen weiteren Widerspruch. Bei $D>0$ kann man auch direkt aus (2) rückwärts rechnen,

$$
x_i=\frac{2^{a_i}x_{i+1}-1}{3}.
$$

Bei einem beliebig geratenen Nachfolger ist dazu $2^{a_i}x_{i+1}\equiv1\pmod3$ nötig, für einen zyklischen Vorgänger zusätzlich $\not\equiv1\pmod9$, weil kein Bild von $U$ durch 3 teilbar ist. Bei $q=1$ sind diese Bedingungen bereits erfüllt.

**Kontrollfall mit ganzzahliger Null.** Das Wort $(2,2)$ hat $B=3+4=7=D$, also $N=1$. Beide Schritte sind exakt, aber $N>1$ und die strikte Minimalität scheitern. Die kleinste Periode ist 1. Einen positiven ganzzahligen Kandidaten $N>1$ mit falschem $v_2$ zu konstruieren, würde Satz C1 widersprechen.

## 3. Ein offenes Wort am letzten Schritt schließen

Schreibe für jeden Block $u$ der Länge $\ell$ mit Exponentensumme $H$

$$
P=2^H,\quad Q=3^\ell,\quad b=B(u),\quad d=P-Q.
$$

Seine affine Wirkung ist $x\mapsto(Qx+b)/P$. Für ein vorgegebenes Präfix $u$ der Länge $k-1\ge1$ bleibt der letzte Exponent $a$ zu bestimmen. Durch Anfügen ändert sich der Zähler zu $F=3b+P$, **unabhängig von $a$**. Also

$$
D_a=2^aP-3Q,\qquad N=F/D_a. \tag{3}
$$

Ein erster exakter Konstruktionsweg nimmt alle positiven Teiler $f$ von $F$ und prüft, ob $f+3Q=2^aP$ mit ganzem $a\ge1$. Dann liefert $N=F/f$ nach C1 eine wirkliche Rückkehr. Bei Start am strikten Minimum muss außerdem $a\ge2$ gelten, denn eine einzige Halbierung vom größeren Vorgänger aus würde nochmals erhöhen.

### Satz C3. Höchstens zwei Abschlüsse pro Präfix

Die möglichen Starts für das Präfix bilden genau die Klasse

$$
Qr+b\equiv P\pmod{2P},\qquad N=r+2Pt,\quad 1\le r<2P,\quad t\ge0. \tag{4}
$$

Dabei ist $r$ eindeutig, da $Q$ ungerade ist. Zum Nachweis der Exaktheit setze $Z_j=3^jN+B_j$. Die Kongruenz gibt $v_2(Z_\ell)=H$. Aus $3Z_j=Z_{j+1}-2^{S_j}$ folgt wegen $S_{j+1}>S_j$ rückwärts $v_2(Z_j)=S_j$. Die Quotienten $Z_j/2^{S_j}$ sind die verlangten positiven ungeraden Werte. Umgekehrt ergibt der letzte ungerade Quotient (4).

Setze $y=(Qr+b)/P$. Einsetzen von (4) in (3) ergibt für $D_a>0$ den exakten Test

$$
2D_a t=3y+1-2^a r . \tag{5}
$$

Die rechte Seite muss ein nichtnegatives Vielfaches von $2D_a$ sein. Dies genügt nach (3) und C1. Es bleiben höchstens zwei Möglichkeiten.

1. **$3^k<2^aP<2\cdot3^k$.** In diesem offenen Intervall liegt höchstens eine Zweierpotenz. Für ihren Exponenten genügt (5).
2. **$2^aP\ge2\cdot3^k$.** Dann ist $D_a\ge3^k$. Da für ein Wort der Länge $k$ und Summe $A$ immer $S_j\le A-k+j$ gilt, folgt $B\le2^{A-k}(3^k-2^k)$. Für die Schranke mit festem Präfix benutzen wir genauer $S_j\le H-(k-1-j)$ für $j\le k-1$. Damit
   $F\le2^{H-k+1}(3^k-2^k)$ und $N=F/D_a<2^{H-k+1}<2P$. In (4) ist also $t=0$ und $N=r$. Es bleibt nur zu testen, ob $(3y+1)/r$ eine passende Zweierpotenz ist.

Beide Wege sind vollständig für das feste Präfix. Man braucht weder alle Startzahlen noch unbeschränkt viele Schlusswerte von $a$ zu probieren. Dass zwei verschiedene Abschlüsse tatsächlich auftreten, wird nicht behauptet. $\square$

**Exakte Kontrolle.** Wähle $u=(1,2,1,2)$. Es gilt $P=64$, $Q=81$, $b=85$ und $F=319$. Aus (4) ergibt sich $r=123$, direkt bestätigt durch $123\to185\to139\to209\to157$ unter $U$. Für $a=1$ ist $D_a<0$. Schon bei $a=2$ ist $3y+1-4r=472-492=-20$, für größere $a$ ist der Wert noch kleiner. Dieser Anfang lässt sich bei **keinem** positiven ganzzahligen Start schließen.

Trotzdem schließt das Wort $(1,2,1,2,2)$ mit $D=13$ exakt über den rationalen Zahlen. Die Rotationszähler sind $319,485,367,557,421$. Als direkte Gegenprobe gilt

$$
3\cdot319+13=2\cdot485,\quad 3\cdot485+13=4\cdot367,\quad
3\cdot367+13=2\cdot557,
$$

$$
3\cdot557+13=4\cdot421,\qquad 3\cdot421+13=4\cdot319.
$$

Nach Division aller Gleichungen durch 13 erhält man eine rationale Rückkehr mit Addition 1 und striktem Minimum $319/13>1$. Wegen $\gcd(319,13)=1$ bleibt $q=13$. Genau die Ganzzahligkeit fehlt.

## 4. Die Asymmetrie als Konstruktionsgleichung

Die Differenz $4x-(3x+1)=x-1$ legt nahe, den Abstand zur Eins als eigene Variable $h_i=x_i-1$ zu verfolgen. Direktes Einsetzen ergibt

$$
2^{a_i}h_{i+1}=3h_i+4-2^{a_i}.
$$

Iteration wie in § 2 ergibt auch ohne Rückkehr

$$
2^A(U^k(N)-N)=
\sum_{i=0}^{k-1}3^{k-1-i}2^{S_i}(4-2^{a_i})-D(N-1). \tag{6}
$$

Damit ist die Summe genau $B-D$. Während in der ursprünglichen Rechnung jede Addition positiv ist, trägt im Abstand zur Eins eine einzige Halbierung $+2$, eine doppelte Halbierung 0 und jede höhere Anzahl einen negativen Term bei, jeweils vor Gewichtung. Für einen Kandidaten $N>1$ muss die gewichtete Summe strikt positiv und **exakt** $D(N-1)$ sein. Sind alle $a_i\ge2$, ist dies unmöglich. Bei gemischten Vorzeichen gibt die lokale Positivität von $N-1$ keine strikte Ungleichung zwischen den beiden Seiten. Die rationale Schleife aus § 3 erfüllt (6) mit Summe $319-13=306=13(319/13-1)$.

### Satz C4. Einen Endblock von Zweien rückwärts ansetzen

Sei $w$ ein beliebiges nichtleeres Präfix $u$, gefolgt von $s\ge1$ Einträgen mit Wert 2. Die Größen $P,Q,b,d$ beziehen sich hier auf das beliebige nichtleere $u$. Jede dieser letzten Abbildungen multipliziert den Abstand zur Eins mit $3/4$. Deshalb gilt bei Rückkehr

$$
N-1=3^s c,\qquad x_\ell-1=4^s c,\qquad
(4^sP-3^sQ)c=b-d. \tag{7}
$$

*Beweis.* Die erste Gleichheit folgt aus $4^s(N-1)=3^s(x_\ell-1)$ und Teilerfremdheit, die zweite daraus durch Kürzen. Einsetzen von $P(x_\ell-1)=Q(N-1)+b-d$ liefert die dritte. Bei $N>1$ muss $c$ positiv, gerade und ganz sein. Umgekehrt ergibt jedes solche $c$ bei positivem $D_s=4^sP-3^sQ$ aus (7) eine formale Rückkehr mit ganzzahligem $N=1+3^s c$, also nach C1 eine exakte ganzzahlige Bahn. Die Position des Minimums und die kleinste Periode sind nach C2 zu prüfen. $\square$

Für festes $u$ kann nur $0<D_s\le(b-d)/2$ funktionieren. Sobald $D_s>0$, gilt $D_{s+1}=4D_s+3^sQ>4D_s$. Das liefert eine exakte Abbruchgrenze für das Anfügen beliebig vieler Zweien. Ist der unmittelbar davor stehende Exponent 1, so gilt $x_\ell\equiv2\pmod3$, also $3\nmid c$ und sogar $v_3(N-1)=s$.

Am anderen Ende erzwingen genau $r\ge1$ anfängliche Einsen vor einem Exponenten $\ge2$ die Gleichung $x_r+1=3^r(N+1)/2^r$. Da $x_r\equiv1\pmod4$, folgt $v_2(N+1)=r+1$. Beide Ränder schränken somit verschiedene Nachbarn von $N$ ein. Beispielsweise hat $u=(1,1)$ die Daten $P=4,Q=9,b=5,b-d=10$. Für $s=1,2$ ist $D_s=-11,-17$, dann $D_3=13>5$. Keine Anzahl angefügter Zweien schließt dieses Präfix bei $N>1$.

## 5. Die beiden Richtungen am Minimum verbinden

### Satz C5. Enge Abstände und gemeinsame Exponenten

Unterstelle eine kleinste weitere Periode mit Minimum $N$. Ist $0<j<k$ und $2^{S_j}>3^j$, so gilt

$$
0<x_j-N<j/3. \tag{8}
$$

*Beweis.* Die $j$ verschiedenen ungeraden Eingaben $x_0,\ldots,x_{j-1}$ sind aufsteigend sortiert mindestens $N+2i$ an Stelle $i$. Der Quotient $x_j/N$ ist ein Produkt von Schrittquotienten. Daher

$$
\frac{x_j}{N}=
\frac{3^j}{2^{S_j}}\prod_{i<j}\left(1+\frac1{3x_i}\right)
<\prod_{i<j}\left(1+\frac1{3N+6i}\right)
\le\prod_{i<j}\frac{3N+i+1}{3N+i}
=1+\frac{j}{3N}.
$$

Die strikte untere Schranke ist die Minimalität. $\square$

Stimmen an den Positionen 0 und $j$ die nächsten $t$ Exponenten überein, mit Summe $H_t$, dann erzwingt (4) die Teilbarkeit der Differenz durch $2^{H_t+1}$. Bei $t=0$ genügt die Ungeradheit. Stimmen auch die jeweils **vorhergehenden** $u$ Exponenten in gleicher Reihenfolge überein, dann gilt für deren Summe $L$ durch Subtraktion der beiden affinen Blockgleichungen

$$
2^L(x_j-N)=3^u(x_{j-u}-x_{-u}).
$$

Die Indizes werden zyklisch gelesen. Folglich müssen gleichzeitig gelten

$$
2^{H_t+1}3^u\mid(x_j-N),\qquad
\boxed{j>3\cdot2^{H_t+1}3^u.} \tag{9}
$$

Die Ungleichung gilt unter der Voraussetzung $2^{S_j}>3^j$. Sie kombiniert die Vorwärts- und Rückwärtsbedingungen. Schon $t=u=0$ verbietet ein solches echtes Präfix für $j\le6$. Beginnt die Periode am Minimum mit zwei Kopien eines Blocks der Länge $j$ und $2^{S_j}>3^j$, könnte man $t=j$ setzen. Wegen $H_t\ge j$ ist (9) unmöglich.

**Anzahl solcher Präfixe.** Bis zu einer beliebigen Länge $J<k$ liegen die zugehörigen verschiedenen Werte alle im Intervall $(N,N+J/3)$. Sie sind ungerade und nicht durch 3 teilbar. In jedem Sechserabschnitt gibt es zwei zulässige Positionen. Der $r$-te mögliche Wert über $N$ ist mindestens $N+3r-1$, denn die kleinsten möglichen Abstände sind $2,6,8,12,\ldots$ für $N\equiv5\pmod6$ und $4,6,10,12,\ldots$ für $N\equiv1\pmod6$. Also $J>9r-3$. Es können höchstens $\lfloor(J+2)/9\rfloor$ dieser Präfixe vorkommen.

**Grenze.** Ein echter Anfangsabschnitt kann $2^{S_j}<3^j$ haben. Dann liefert das reine Potenzverhältnis einen Anstieg. Bei $j=k$ fehlt die strikte untere Schranke in (8). Genau an der angestrebten Null wäre es falsch, (9) zu verlangen.

### Konstruktion aus beiden Rändern

Für vorgegebene erste $t$ und letzte $u$ Exponenten eines Wortes liefert (4) eine Klasse modulo $2^{H_t+1}$. Der letzte Block mit Summe $L$ und Zähler $b_-$ erzwingt $2^L N\equiv b_-\pmod{3^u}$. Beide Klassen ergeben durch Teilerfremdheit genau eine Klasse modulo $2^{H_t+1}3^u$. Das ist ein Filter für die Nullgleichung. Die Zwischenpositionen sind noch zu prüfen.

Für einen besonders weit über $3^k$ liegenden Nennerterm $2^A\ge2\cdot3^k$ ergibt das Produktargument aus (8) mit $j=k$ und $x_k=N$ die Bedingung $2\le2^A/3^k\le1+k/(3N)$, also $N\le k/3$. Bereits ein Randmodul $\ge k/3$ lässt dann höchstens einen positiven Kandidaten übrig. Die frühere Schranke aus [Versuch A, Satz 1](BEWEISVERSUCH_NICHT_NULL.md#L162-L213) verschärft dies zu $N<2+3k/511$, da $(2^A/3^k)^9-1\ge511$. Bei eng benachbarten Potenzen entfällt diese letzte Vereinfachung.

## 6. Primfaktoren und Unterschiede von Rotationen

Für jeden Primteiler $p$ von $D$ gilt $p\ge5$. Für die volle Null muss $v_p(B)\ge v_p(D)$ gelten. Bei $e=v_p(D)$ lässt sich die Bedingung auch als gewichtete Kongruenz lesen,

$$
2^A\equiv3^k\pmod{p^e},\qquad
\sum_{j=0}^{k-1}2^{S_j}3^{-j}\equiv0\pmod{p^e}.
$$

Die zweite folgt durch Division von $B$ durch die Einheit $3^{k-1}$. Die erste folgt bereits aus der Definition von $D$. Eine Prüfung nur modulo $p$ kann zu früh Erfolg melden.

**Gegenprobe mit einer Primzahlpotenz.** Für $u=(1,1,3)$ gilt $P=32,Q=27,b=19$. Bei fünf Kopien gilt $D=32^5-27^5=5T$ und $B=19T$ mit $T=\sum_{i=0}^4 32^i27^{4-i}$. Durch Entwickeln von $(27+5)^5-27^5$ hat der erste Term $25\cdot27^4$ Bewertung 2 bei 5, jeder weitere mindestens 3. Daher $v_5(D)=2$, $v_5(B)=1$. Modulo 5 bestehen beide die Nullprüfung, modulo 25 scheitert der Zähler. Die rationale Lösung bleibt $19/5$.

### Satz C6. Ein einziges Fenster bei teilerfremden Parametern

Seien $k\ge2$, $D>0$, $\gcd(A,k)=1$. Wähle $1\le t<k$ mit $tA\equiv1\pmod k$ und setze $H_i=\sum_{h=0}^{t-1}a_{i+h}$ zyklisch. Gilt $\max H_i-\min H_i\le1$, so ist sogar $\gcd(D,B)=1$.

*Beweis.* Die Summe aller Fenster ist $tA=km+1$. Also haben alle Fenster Summe $m$ bis auf genau eines mit Summe $m+1$. Rotiere so, dass $H_0=m$. Für den Vergleich mit der Rotation um $t$ gilt

$$
S'_j-S_j=H_j-H_0 .
$$

Genau eine echte Präfixsumme, etwa die an Position $j$, erhöht sich um 1. Folglich $B'-B=3^{k-1-j}2^{S_j}$. Nach (2) teilt der gemeinsame Teiler $g$ beide Zähler, er ist aber zu 6 teilerfremd. Dies erzwingt $g=1$. Weil $k\ge2$ und $D>0$ auch $A\ge4$ implizieren, gilt $D\equiv-3^k\equiv5$ oder $7\pmod8$, insbesondere $D>1$. Die ganzzahlige Rückkehr scheitert. $\square$

Bei $(1,2,1,2,2)$ aus § 3 ist $t=2$, die Fenstersummen sind $3,3,3,4,3$. Der Unterschied $367-319=48=3\cdot2^4$ bestätigt die Formel. Sie funktioniert auch bei primem $D$.

**Folgerung.** Wenn bei jeder Fensterlänge die Summen um höchstens 1 variieren, bleibt nur das Wort aus Zweien als positive ganzzahlige Lösung. Denn bei $g_0=\gcd(k,A)>1$ haben Fenster der Länge $k/g_0$ den ganzzahligen Mittelwert $A/g_0$ und müssen alle gleich sein. Subtraktion zweier benachbarter Fenster zeigt $a_i=a_{i+k/g_0}$. Das Wort wiederholt also ein Grundwort mit teilerfremden Parametern. Eine streng wachsende affine Funktion kann nur dann nach mehreren Anwendungen zum Ausgangspunkt zurückkehren, wenn bereits die erste Anwendung ihn festhält. Das Grundwort schließt folglich selbst. Bei Länge über 1 greift C6, bei Länge 1 die Fixpunktgleichung. Insbesondere erfasst dies alle Wörter

$$
a_i=\left\lfloor\frac{(i+1)A}{k}\right\rfloor-
\left\lfloor\frac{iA}{k}\right\rfloor ,
$$

denn ihre Fenstersummen sind durch Teleskopieren jeweils Abrundung oder Aufrundung von $tA/k$.

## 7. Zwei Blöcke gezielt vertauschen

Für zwei nichtleere Wörter $u,v$ seien $(P,Q,b,d)$ wie in § 3 und $(R,S,f,e)$ die entsprechenden Größen für $v$, insbesondere $e=R-S$. Durch Aufteilen der Summe gilt $B(uv)=Sb+Pf$. Daraus folgt

$$
B(uv)-B(vu)=df-eb=:K. \tag{10}
$$

### Satz C7. Teilbarkeit durch Vergleich zweier Anordnungen

Sind zwei Rotationen desselben Wortes bis auf den Tausch $uv\leftrightarrow vu$ gleich, so gilt $g\mid K$. Tatsächlich multiplizieren der gemeinsame Anfang und das gemeinsame Ende die Differenz (10) nur mit einer Zweier- und einer Dreierpotenz. Diese sind Einheiten modulo $g$. Bei Ganzzahligkeit ist somit $D\mid K$ nötig.

Eine konkrete Art, diesen Tausch zu erhalten, besteht darin, $h$ Blöcke $u$ und $s$ Blöcke $v$ mit $h,s\ge1$ und $\gcd(h,s)=1$ in folgender Reihenfolge anzuordnen. Setze $n=h+s$ und schreibe $v$ genau an den Stellen, an denen $\lfloor(i+1)s/n\rfloor-\lfloor is/n\rfloor=1$ ist, sonst $u$. Die Rotation auf Blockebene um $t$ mit $ts\equiv1\pmod n$ erhöht die Zahl der $v$ in den ersten $j$ Blöcken genau für das eine $j$ mit $js\equiv-1\pmod n$ um 1. Denn die neuen Präfixzahlen sind $\lfloor(js+1)/n\rfloor$. Beim Bilden der Differenzen wird genau ein benachbartes Paar vertauscht. Nach Auspacken der Blöcke ist dies eine gewöhnliche Rotation, auch bei verschiedenen Blocklängen.

**Beispiel mit zwei Exponentengrößen.** Für $u=(1)$ und $v=(1+b_0)$ mit $b_0\ge1$ ist $K=-2(2^{b_0}-1)$. Also teilt $g$ die Zahl $M=2^{b_0}-1$. Umgekehrt gilt $S_j\equiv j\pmod{b_0}$ und $A\equiv k\pmod{b_0}$, daher modulo $M$

$$
B\equiv\sum_{j<k}3^{k-1-j}2^j=3^k-2^k\equiv-D .
$$

Somit ist $g=\gcd(D,M)$ exakt. Die Null ist hier äquivalent zu $D\mid M$ bei $D>0$. Für $b_0=1,2$ ist $M=1,3$, also $g=1$. Damit scheiden auch diese gleichmäßig verteilten Anordnungen von Einsen und Dreien aus. Für größeres $b_0$ liefert die Gleichung eine konkrete kleinere Teilbarkeitsaufgabe.

### Satz C8. Eine Familie beliebig langer Blöcke von Einsen

Nimm in der beschriebenen Anordnung $u$ aus $r=2^t$ Einsen mit ganzem $t\ge1$, $v=(2)$ und beliebige positive teilerfremde Anzahlen $h,s$. Es gibt keine positive ganzzahlige Rückkehr.

*Beweis.* Es genügt $D>0$ zu betrachten. Hier ist $b=3^r-2^r=-d$, $e=f=1$ und $K=-2(3^r-2^r)$. Nach C7 müsste

$$
D\mid3^r-2^r,\qquad
D=2^{rh}4^s-3^{rh}3^s,\qquad D\mid4^s-3^s
$$

gelten. Die letzte Teilbarkeit folgt aus der ersten durch Kürzen von $2^{rh}$ modulo $D$.

Sei $p\mid D$ prim. Die multiplikative Ordnung von $3/2$ modulo $p$ teilt $2^t$ und nach Fermats kleinem Satz auch $p-1$. Sie ist nicht 1. Bei Ordnung 2 teilt $p$ die Zahl $9-4=5$, bei Ordnung 4 teilt $p$ die Zahl $9+4=13$, da das Quadrat dann $-1$ ist. Bei höherer Ordnung gilt $p\equiv1\pmod8$. Somit ist $D\equiv1$ oder $5\pmod8$.

Wegen $k=rh+s$ und $D\equiv-3^k\pmod8$ bleibt nur $s$ ungerade und $D\equiv5\pmod8$. Modulo 5 hat $4/3\equiv3$ die Ordnung 4, modulo 13 hat $4/3\equiv10$ die Ordnung 6, denn $10^2\equiv9$ und $10^3\equiv-1$. Bei ungeradem $s$ kann deshalb weder 5 noch 13 die Zahl $4^s-3^s$ teilen. Jeder Primteiler von $D$ wäre nun $1\pmod8$. Das widerspricht $D\equiv5\pmod8$. $\square$

Der Ausschluss erfasst auch Parameter, die den Vorzeichentest und $3A<5k$ aus Versuch A bestehen. Für $h=1$, $r\ge16$ und $s=3r/2-1$ gilt
$2^A/3^k=(256/243)^{r/2}(3/4)>1$, da $(256/243)^8\ge1+8\cdot13/243>4/3$. Hier ist $s<2r$ und $\gcd(k,A)=\gcd(r,s)=1$, weil $s$ ungerade ist.

## 8. Eine Wiederholung mit frei gewähltem Schlussblock

### Satz C9. Zwei feste Blöcke und eine variable Wiederholungszahl

Sei $W=u^m v$ mit $m\ge1$ und den Blockgrößen aus § 7. Nun gilt $D=RP^m-SQ^m$. Aus der geometrischen Summe für $B(u^m)$ folgt

$$
d B(W)-bD=P^m(df-eb)=P^mK . \tag{11}
$$

Tatsächlich ist $dB(u^m)=b(P^m-Q^m)$ und $B(W)=S B(u^m)+P^m f$. Weil $D$ ungerade ist, folgt $g=\gcd(D,B(W))\mid K$, diesmal ohne Annahme eines benachbarten Tauschs. Falls $\gcd(d,D)=1$, ergibt (11) sogar $g=\gcd(D,K)$.

Für $K\ne0$ ist der gekürzte Nenner mindestens $D/|K|$. Bei festem $u,v$ und $P>Q$ geht $D=P^m(R-S(Q/P)^m)$ gegen unendlich. Somit kommen nur endlich viele $m$ infrage. Sobald $D>|K|$ ist, gilt für die nächste Länge $D_{\rm neu}=P D+S Q^m(P-Q)>D$. Für $P<Q$ wird $D$ schließlich negativ und bleibt es. Bei $K=0$ folgt hingegen $dN=b$ aus (11), also eine Rückkehr schon nach $u$. Für eine kleinste Periode $W$ ist das unmöglich.

**Ausschluss mit zwei verschiedenen Blocktypen.** Seien $P>Q$, $R>S$, $m\ge2$ und $c=|v|$. Gilt $(3/2)^c\le P^{m-1}$, so kann $W$ keine kleinste Periode sein. Wegen $B(u)\le2^{H-\ell}(3^\ell-2^\ell)$ aus § 3 gilt $b<PQ<P^2$. Entsprechend ist $f<R(3/2)^c$. Daher

$$
0<df<dRP^{m-1}\le R(P^m-Q^m)<D,\qquad
0<eb<eP^m<D .
$$

Es folgt $|K|<D$, sodass $D\mid K$ nur für $K=0$ möglich ist. Die Aussage lässt verschiedene Längen und Summen zu. Sie greift insbesondere für $|v|\le(m-1)|u|$, da $P\ge2^{|u|}$.

**Familie ohne gemeinsamen Parameterteiler.** Wähle $|u|=17,H=27$ und $|v|=5$ mit Exponentensumme 8. Es ist $2^{27}=134217728>129140163=3^{17}$ und $2^8=256>243=3^5$. Für jedes $m\ge2$ gilt die Längenvoraussetzung. Hier sind $k=17m+5$ und $A=27m+8$ teilerfremd, denn $17A-27k=1$. Eine kürzere Periode würde das Wort in identische Kopien zerlegen, deren Anzahl beide Parameter teilt. Somit ist **jede** positive ganzzahlige Rückkehr dieser Form ausgeschlossen, unabhängig von der inneren Anordnung beider Blöcke.

### Satz C10. Genau eine zusätzliche Gruppe von Halbierungen

Bei $u^m$ mit $P>Q$ und $m\ge2$ erhöhe einen einzigen Exponenten um eine beliebige ganze Zahl $\delta\ge1$. Keine Rotation des Ergebnisses kann ganzzahlig schließen.

*Beweis.* Verschiebe den geänderten Eintrag ans Ende. Vor der Änderung besteht das Wort weiterhin aus $m$ Kopien derselben Rotation von $u$. Sei $b$ der Zähler dieser Blockrotation. Der letzte Eintrag geht nicht in $B$ ein. Es bleiben somit $dB=b(P^m-Q^m)$ und der neue Nenner $D'=2^\delta P^m-Q^m$. Aus $D'\mid B$ würde durch Subtraktion und Kürzen von $P^m$ folgen

$$
D'\mid(2^\delta-1)b .
$$

Aber $0<(2^\delta-1)b<(2^\delta-1)P^m<D'$, weil $b<P^2$ und $P>Q$. Widerspruch. $\square$

Im früheren Austauschargument in Versuch A, § 7 blieb die Gesamtzahl der Halbierungen erhalten. Hier ändert sie sich. Eine Verringerung ist durch diesen Größenvergleich nicht allgemein erledigt.

## 9. Welche Blöcke nebeneinander liegen können

### Satz C11. Wiederholte Blockgrenzen

Teile eine kleinste weitere Periode in $m>1$ Blöcke derselben Länge $\ell$ und Summe $H$. Sie dürfen verschiedene innere Muster haben. Schreibe $b_i$ für ihre Zähler, $X_i=x_{i\ell}$ für die Blockanfänge. Aus $D=P^m-Q^m>0$ folgt $d=P-Q>0$. Es gilt

$$
PX_{i+1}=QX_i+b_i,\qquad
dX_i=\frac{\sum_{j=0}^{m-1}Q^{m-1-j}P^j b_{i+j}}
{\sum_{j=0}^{m-1}Q^{m-1-j}P^j}.
$$

Die zweite Formel folgt durch Verketten bis zur Rückkehr. Damit ist $dX_i$ ein gewichteter Mittelwert und $0<dX_i<PQ$, weil $0<b_i<PQ$.

Das vorherige und das nächste Blockmuster bestimmen $X_i$ eindeutig. Denn $PX_i\equiv b_{i-1}\pmod Q$ und $QX_i\equiv-b_i\pmod P$ legen wegen der Teilerfremdheit eine Klasse modulo $PQ$ fest. Im Intervall $0<X_i<PQ/d$ liegt höchstens ein Vertreter. Kein geordnetes Nachbarpaar darf daher zweimal vorkommen.

Sind die beiden Nachbarblöcke sogar identisch mit Zähler $b$, so gilt $dX_i-b\equiv0$ sowohl modulo $P$ als auch modulo $Q$. Wegen $|dX_i-b|<PQ$ folgt $dX_i=b$ und damit $X_{i+1}=X_i$, im Widerspruch zur kleinsten Periode. Bei $r$ verschiedenen Blockmustern folgt insgesamt

$$
m\le r(r-1).
$$

**Zwei Sorten.** Bei zwei Sorten bleiben nur zwei alternierende Blöcke $u,v$. Für eine beliebige geschlossene Anordnung mit beiden Sorten gilt dasselbe nach Verkürzung auf die kleinste Periode der Blockfolge. Denn gleiches $X_i$ bestimmt alle künftigen Blöcke. Für $uv$ lautet die exakte Bedingung

$$
(P+Q)\mid(b-f),\qquad (P-Q)\mid(b+f).
$$

Durch Subtraktion und Addition der Schrittgleichungen erhält man $(P+Q)(X_1-X_0)=b-f$ und $(P-Q)(X_1+X_0)=b+f$. Umgekehrt sind $P+Q,P-Q$ teilerfremd und beide Kongruenzen zusammen erzwingen $P^2-Q^2\mid Qb+Pf=B(uv)$. Dann greift C1. Das sichert eine Rückkehr, die kleinste Periode auf Ebene der Einzelschritte ist gesondert zu prüfen.

Für zwei verschiedene Blöcke gleicher Länge und Summe, deren einzige unterschiedliche innere Präfixsumme um 1 verschoben ist, hat $|b-f|$ nur Primfaktoren aus $\{2,3\}$. Da $P+Q>1$ zu 6 teilerfremd ist, kann **keine gemischte Anordnung** dieser beiden Blöcke eine positive ganzzahlige Rückkehr erzeugen. Das gilt unabhängig von der Anzahl und Reihenfolge der Kopien.

## 10. Entscheidungsverfahren und Beweisgrenze

**Für eine vorgegebene Länge $k\ge2$.** Eine weitere kleinste Periode müsste $3^k<2^A$ und nach (6) mindestens einen Exponenten 1 haben. Auch $2^A=\prod_i(3+1/x_i)<4^k$ folgt bei $x_i>1$ durch Kürzen. Damit genügen die endlich vielen $k\le A<2k$ und positiven Zerlegungen von $A$ in $k$ Teile. Äquivalent kann man alle positiven Präfixe der Länge $k-1$ mit Summe höchstens $2k-2$ bilden und C3 anwenden. Bei jedem Ergebnis sind die folgenden Prüfungen vollständig.

1. Berechne die Zähler durch $B_{j+1}=3B_j+2^{S_j}$ ab $B_0=0$ und $D=2^A-3^k$. Verwerfe $D\le0$.
2. Kürze durch $g=\gcd(D,B)$. Bei $q>1$ dokumentiert $q$ die fehlende Ganzzahligkeit. Kein Runden ist zulässig.
3. Bei $q=1$ wähle die kleinste Rotation. Prüfe $N>1$ und strikte Minimalität gegenüber den übrigen Rotationen. Mehrfach auftretende Minima verlangen Verkürzung.
4. Zur unabhängigen Kontrolle bilde ab $N$ jeweils $3x+1$, halbiere bis zum nächsten ungeraden Wert, vergleiche jede tatsächliche Halbierungszahl mit dem Wort und verlange am Ende Gleichheit mit $N$.

Diese Vorschrift gilt für beliebiges endliches $k$. Sie wurde hier symbolisch untersucht. Die einzigen konkreten Rechnungen sind die angegebenen Kontrollen und Familienbeweise. Es gab keine Suche über Startzahlen, keine empirische Längengrenze und keine Gleitkommarechnung.

**Erste offene Stelle.** Nach (6) müsste eine Differenz positiver Größen verschwinden. Ihr Verschwinden ist im rationalen Bereich möglich. C1–C2 zeigen, dass bei einem primitiven Wort das Erzwingen der kleinsten Rotation keine zusätzliche Bedingung an den gekürzten Nenner stellt. Die offene Aussage lautet genau

$$
\boxed{\text{Für jedes primitive Wort der Länge }k\ge2
\text{ mit }D>0\text{ gilt }q=\frac{D}{\gcd(D,B)}>1.} \tag{12}
$$

Satz C6 entscheidet eine Klasse durch einen einzigen Unterschied von Rotationen. Für allgemeine Fenster treten mehrere gewichtete Unterschiede auf, die sich modulo $D$ ausgleichen könnten. C9 benötigt einen kontrollierten Restblock, C11 eine Zerlegung mit gleichen Blockparametern. Keine dieser Voraussetzungen ist für beliebige primitive Wörter gezeigt. Auch der Fall eng benachbarter Zweier- und Dreierpotenzen in C3 bleibt offen.

**Nächster konkreter Versuch.** Für eine Verschiebung $t$ setze $H_j=S_{j+t}-S_j$ mit periodisch fortgesetztem Wort. Dann gilt exakt

$$
B^{(t)}-B=\sum_{j<k}3^{k-1-j}
\left(2^{S_j+H_j-H_0}-2^{S_j}\right).
$$

Ein Nachweis, dass für jedes verbleibende Wort wenigstens eine dieser Differenzen kein Vielfaches von $D$ ist, würde (12) liefern. Umgekehrt würden bei Teilbarkeit aller Differenzen nach (2) für alle $i$ die Kongruenzen $(2^{a_i}-3)B\equiv0\pmod D$ gelten. Für einen Eintrag $a_i=1$ folgt dann $D\mid B$. Bei Wörtern mit mindestens einer Eins ist dieser nächste Schritt somit genau so stark wie das Ziel. Gesucht wäre eine echte Kontrolle der Summe mehrerer Terme, etwa an einem Primzahlpotenzteiler von $D$.

**Schlussbewertung.** Fall C. Die Konstruktion liefert überprüfbare Ausschlüsse und positive rationale Rückkehrwerte. Ein Gegenbeispiel zur Collatz-Vermutung liegt nicht vor. Auch eine Lösung von (12) würde erst die Zyklusfrage entscheiden. Der in Versuch B untersuchte Ausschluss unbeschränkter Bahnen bliebe offen.
