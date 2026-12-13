# Übergabe 04 an GPT-6 · Operationsmuster und Rückkehrlängen

**Stevan Menicanin** · Ausgangshypothese

**GPT-6** · Forschungskoordination und Gegenprüfung

**Codex** · Ausarbeitung · 13. Dezember 2026 · [Clickybunty/Collatz](https://github.com/Clickybunty/Collatz)

## 1. Was geprüft werden soll

Wie hängen Größe des Starts, Anzahl und Anordnung der beiden Operationen $G(x)=3x+1$, $H(x)=x/2$ und eine mögliche exakte Rückkehr zusammen? Schließt ein stets früherer Abstieg einen weiteren positiven Zyklus aus?

**Ergebnis.** Die notwendige Mindestlänge steigt mit der Größenordnung im Sinn einer nicht fallenden, unbeschränkten Funktion. Die beste Reihenfolge lässt sich exakt bestimmen. Bei vier, fünf, sieben und acht Stellen erhöht sie die Mindestlänge gegenüber der reinen Bilanz. Die Behauptung, jeder Start falle schon vor der Bilanzgrenze unter seinen Anfangswert, ist falsch. Eine schärfere bedingte Aussage und eine Häufigkeitsgrenze sind beweisbar. Es gibt keinen vollständigen Zyklenausschluss und kein neues ganzzahliges Collatz-Gegenbeispiel.

## 2. Zwei Modelle und die Zähleinheiten

Gezählt werden $k$ Anwendungen von $G$, $A$ Anwendungen von $H$, insgesamt $L=k+A$ Grundoperationen. Wörter liest man von links nach rechts. Das leere Wort wäre die Identität und zählt nicht als Rückkehr.

**Modell I** erlaubt jede Reihenfolge auf positiven rationalen Zahlen. Sind $t_j$ die Anzahlen der vor dem $(j+1)$-ten $G$ ausgeführten Halbierungen, so $0\le t_0\le\cdots\le t_{k-1}\le A$. Das Erhöhen des Nenners bei $H$ und das Verdreifachen des Zählers mit anschließender Addition des aktuellen Nenners bei $G$ geben

$$
F_w(x)=\frac{3^kx+B_{\rm frei}}{2^A},\quad
B_{\rm frei}=\sum_{j<k}3^{k-1-j}2^{t_j},\qquad D=2^A-3^k.
$$

Für $k\ge1$ hat das Wort genau bei $D>0$ einen positiven Fixpunkt $B_{\rm frei}/D$. Reine Halbierung hat keinen positiven Fixpunkt. Weil $(3^k-1)/2\le B_{\rm frei}\le2^A(3^k-1)/2$ und $2^A/D\le1+3^k$, gilt $2N\le3^{2k}-1$ für jeden Fixpunkt. Die Länge ist bei unbeschränkt großen Startwerten unbeschränkt. Für $3\mid N$ gibt es sogar gar keine ganzzahlige Rückkehr, weil $3\nmid B_{\rm frei}$.

Ein ganzzahliger Start kann nach einem ersten echten Bruch mit Zweierpotenznenner nicht mehr ganz werden. Der ungerade Zähler bleibt unter beiden Regeln ungerade. Die Freiheit betrifft bei ganzzahliger Rückkehr also insbesondere $G$ auf geraden Werten. Die kürzeste positive Schleife hat Länge 3, $1\to4\to2\to1$. Eine weitere rationale Schleife liefert $GH^3$ ab $1/5$. Für ein Minimum über 1 braucht es mindestens acht Operationen. Bei $k=1$ ist das Minimum $1/(2^A-3)\le1$. Bei $k=2$ rotiere zur kürzeren Halbierungsgruppe $a\le A/2$. Dann ist der Fixpunkt $(3+2^a)/(2^A-9)\le1$ für $A\ge4$, mit Gleichheit nur bei zwei Zweiergruppen. Bei $k\ge3$ braucht es $A\ge5$. Die Länge 8 gelingt frei durch $4\to13\to40\to20\to10\to5\to16\to8\to4$. Der erste Schritt ist im zweiten Modell verboten.

**Modell II** ist die ursprüngliche Abbildung $C$, bei der $G$ genau für ungerade und $H$ genau für gerade positive ganze Zahlen gilt. Ein gerader Start sinkt sofort. Sein Erreichen einer Schleife bedeutet nur dann eine eigene Rückkehr, wenn er selbst darauf liegt. Das Minimum eines Zyklus ist ungerade. Ab $x_0=N$ ungerade schreibe

$$
a_i=v_2(3x_i+1)\ge1,\quad x_{i+1}=U(x_i)=\frac{3x_i+1}{2^{a_i}},
\quad S_j=\sum_{i<j}a_i,\quad S_0=0,\quad S_k=A.
$$

Die Bewertung zählt die exakten Halbierungen. Der Blockindex $j$ entspricht $j+S_j$ gewöhnlichen Schritten. Jetzt ist $t_j=S_j$, und mit $B_0=0$ gilt

$$
B_{j+1}=3B_j+2^{S_j},\qquad B_k=\sum_{i<k}3^{k-1-i}2^{S_i},\qquad
\Delta_k=2^A(x_k-N)=B_k-DN.
$$

Für ein offenes Wort genügt und erfordert die Zulässigkeit $3^kN+B_k\equiv2^A\pmod{2^{A+1}}$. Denn aus $Z_j=3^jN+B_j$ und $3Z_j=Z_{j+1}-2^{S_j}$ folgen alle Bewertungen rückwärts. Für die Zähler ganzer Rotationen gilt durch Ausklammern $3B^{(i)}+D=2^{a_i}B^{(i+1)}$. Da $\gcd(D,6)=1$, bleibt $g=\gcd(D,B^{(i)})$ konstant. Bei $D>0$ liefern $z_i=B^{(i)}/g$ und $q=D/g$ die Gleichungen $3z_i+q=2^{a_i}z_{i+1}$. Die $z_i$ sind positiv und ungerade. Somit ist $q=1$ hinreichend und notwendig für die echte ganzzahlige Rückkehr. Bei primitiven Wörtern, also ohne Wiederholung eines kürzeren Blocks, sind die Rotationen verschieden und ihre Zähler ebenfalls, da gleiche Werte unter $3z+q$ denselben weiteren Exponentenverlauf erzwingen. Das Minimum ist dann eindeutig.

## 3. Reihenfolge und Asymmetrie

Alle positiven Zerlegungen von $A\ge k$ ergeben die Menge $\mathcal B(k,A)$ mit

$$
\min\mathcal B=3^k-2^k,\quad
\max\mathcal B=3^{k-1}+2^{A-k}(2\cdot3^{k-1}-2^k),\quad
\#\mathcal B=\binom{A-1}{k-1}.
$$

Die Grenzen folgen aus $j\le S_j\le A-k+j$ für $j>0$. Die innere Grenzmenge hat $k-1$ Elemente aus $1,\ldots,A-1$. An der ersten abweichenden Grenze zweier Wörter überlebt die kleinere Zweierpotenz mit ungeradem Koeffizienten in der Differenz. Also gibt es keine Kollisionen. Um $DN$ zu testen, ziehe zunächst $3^{k-1}$ ab. Die Bewertung des Restes gibt $S_1$. Ziehe den zugehörigen Term ab und wiederhole. Strikt steigende innere Exponenten unter $A$ und Schlussrest null sind erforderlich und hinreichend.

Ein Tausch $a_r=u,a_s=v$ bei $r<s$ gibt

$$
B'-B=(2^v-2^u)\sum_{j=r+1}^{s}3^{k-1-j}2^{S_j-u},
$$

denn nur diese Grenzstellen verschieben sich. Bei fester Multimenge mit mindestens zwei verschiedenen Einträgen ist der ggT aller Differenzen zwischen Permutationen $2^m(2^b-1)$ mit $m=\min a_i$ und $b=\gcd_{a_i\ne a_j}|a_i-a_j|$. Alle Nachbartausche sind dadurch teilbar. Am Anfang liefert ein Tausch mit $m$ die genaue Zweierbewertung. Am Ende liefern sämtliche Paare ungerade Teile $2^{|u-v|}-1$, deren ggT durch den euklidischen Algorithmus $2^b-1$ ist. Über alle Zerlegungen bei $k\ge2,A>k$ ist der ggT nur 2. Alle Differenzen sind gerade. Verschieben der letzten inneren Grenze des Minimalworts um 1 ergibt $2^{k-1}$, Verschieben der ersten bei ausreichendem Platz $2\cdot3^{k-2}$.

Bei $k=3,A=5,D=5$ erhält man $\{19,23,29,31,37,49\}$. Keine Ganzzahligkeit. Frei ergibt $(0,3,2)$ den Zähler 20 und den Start 4. Die Hypothese des Autors betrifft $4N-(3N+1)=N-1$. Aus $2^{a_i}(x_{i+1}-1)=3(x_i-1)+4-2^{a_i}$ folgt durch Ausrollen

$$
\Delta_k=\sum_{i<k}3^{k-1-i}2^{S_i}(4-2^{a_i})-D(N-1).
$$

Eine Null bei $D>0,N>1$ braucht im zweiten Modell mindestens eine Eins. Die übrigen Vorzeichen erlauben algebraisch einen Ausgleich. Die lokale Positivität verbietet ihn nicht.

## 4. Was die Zahlengröße beweist

Für eine Rückkehr ab dem Minimum $N$ folgt durch Multiplikation der einzelnen Quotienten
$3^k<2^A=\prod_i(3+1/x_i)\le(3+1/N)^k$. Für eine weitere kleinste Periode ist die obere Schranke strikt. Für die geforderte reine Bilanz sei

$$
\alpha=\log_2 3,\quad n_d=\max(3,10^{d-1}+1),\quad
K_B(n)=\min\{k\ge1:\exists A,\ \alpha<A/k\le\log_2(3+1/n)\},\quad
K_{\rm Bilanz}(d)=K_B(n_d).
$$

Der kleinste ungerade Wert über 1 in der Klasse maximiert die rechte Seite. Das ganzzahlige $A$ wird optimal als $a_*(k)=\lfloor k\alpha\rfloor+1$ gewählt, der Bitlänge von $3^k$. Die exakte Prüfung ist $2^A n^k\le(3n+1)^k$ bei $2^A>3^k$. Die kleinste gewöhnliche Länge ist $k+a_*(k)$ beim ersten Treffer. Spätestens $k=3n$ genügt für ganze $n$ wegen $(1+1/(3n))^{3n}\ge2$.

Es gilt $0<A/k-\alpha<1/(3n\ln2)$ und $(3n+1)D\le k2^A$ durch $D/2^A\le1-(1-1/(3n+1))^k$. Bei $n\ge3$ ist $k\ge2$ und $D\equiv5,7\pmod8$, also $D\ge5$. Daher $k(3^k+5)\ge5(3n+1)$. Die Grenzen sind monoton und unbeschränkt. Für $k<3d$ folgt $6d3^k\ge15\cdot10^{d-1}$, somit generell $k\ge d\ln10/\ln3-O(\log d)$. Sogar $k\ge2d+1$ folgt bis $d=5$ aus der Tabelle unten, bis $d=63$ aus der Zeile $d=6$ und Monotonie. Für $d\ge64$ wäre bei $k\le2d$ die linke Seite höchstens $4d9^d<15\cdot10^{d-1}$, da die Ungleichung bei 64 stimmt und $d(9/10)^d$ abnimmt. Zwei verschiedene zulässige Brüche haben Abstand mindestens $1/(kk')$, also $kk'>3n\ln2>2n$. Dies begrenzt echte Sprünge, ohne striktes Wachstum für jede Klasse zu unterstellen.

## 5. Die schärfere Grenze aus der Reihenfolge

Setze $\rho=A/k>\alpha$ und

$$
F(k,A)=\sum_{j<k}3^{k-1-j}2^{\lfloor j\rho\rfloor},\qquad
X(\rho)=\frac{F(k,A)}{2^A-3^k}.
$$

**Extremalsatz.** Das größte mögliche Minimum aller freien positiven rationalen Rückkehrbahnen mit diesen Anzahlen ist genau $X$. Im freien geschlossenen Wort liegt das Minimum vor einem $G$. Die Abstände $a_i$ können dort auch null sein. Setze $S_{i+k}=S_i+A$ und rotiere an ein Maximum der periodischen Größen $kS_i-iA$. Dann $S_{t+j}-S_t\le\lfloor j\rho\rfloor$. Also ist der kleinste Zähler höchstens $F$. Umgekehrt erreicht das Wort

$$
a_i^*=\lfloor(i+1)\rho\rfloor-\lfloor i\rho\rfloor
$$

diese Grenze, da jede seiner Rotationen alle Präfixsummen mindestens $\lfloor j\rho\rfloor$ hat. Alle Exponenten sind dabei positiv. Gleichheit erfordert in der ersten Rotation Gleichheit an jeder Stelle. Das optimale Wort ist bis auf Rotation eindeutig.

**Ausschluss der Gleichheit in Modell II.** Bei gemeinsamem Teiler von $A,k$ wiederholt sich das Extremalwort. Die affine Blockabbildung ist streng wachsend, also kann schon der kürzere Block nur mit einem Fixpunkt periodisch zurückkehren. Kürze auf teilerfremde Parameter. Bei Grundlänge 1 bleibt nur $a=2,N=1$. Sonst wähle $tA\equiv1\pmod k$. Die Präfixe der Rotation um $t$ sind $\lfloor(jA+1)/k\rfloor$. An genau einem $j$ steigt die Summe um 1, also ist die Zählerdifferenz $3^{k-1-j}2^{\lfloor j\rho\rfloor}$. Jeder gemeinsame Teiler von $D,F$ teilt wegen der Rotationsformel diese Differenz, also ist er 1. Wegen $D\ge5$ keine Ganzzahligkeit.

Bei einer weiteren ganzzahligen Collatz-Periode muss die Rotation ab dem Maximum von $kS_i-iA$ mindestens einmal echt unter der optimalen Grenze liegen. Beim ersten derartigen $j$ muss der Zuwachs der Bodenfolge mindestens 2 sein, da der tatsächliche Exponent mindestens 1 ist. Daher beträgt der Verlust wenigstens $3^{k-1-j}2^{\lfloor j\rho\rfloor-1}\ge3^{k-1-j}2^{\lfloor(j-1)\rho\rfloor+1}>3^{k-2}$. Somit

$$
DN\le F(k,A)-3^{k-2}-1 .
$$

Dies gilt nur in Modell II. Frei liefert $(0,3,2)$ den Wert 20 statt der höchstens erlaubten 19.

**Monotonie und zweite Mindestlänge.** Durch Umkehr der Summationsrichtung und geometrische Entwicklung erhält man

$$
X(\rho)=\frac{\sum_{i=1}^k3^{i-1}2^{-\lceil i\rho\rceil}}{1-3^k/2^A}
=\sum_{i\ge1}3^{i-1}2^{-\lceil i\rho\rceil}.
$$

Die Reihe hängt nur vom Verhältnis ab und fällt streng, da alle Terme nicht zunehmen und für genügend große Indizes streng fallen. Definiere $K_R(n)=\min\{k\ge1:X(a_*(k)/k)\ge n\}$ und $K_{\rm Rhythmus}(d)=K_R(n_d)$. Dies ist eine exakte Mindestlänge in ungeraden Schritten für irgendeine freie rationale Schleife mit Minimum mindestens $n$, und eine notwendige Schranke für Modell II. Bei $A=a_*(k)$ gilt $D<3^k$ und $2^{\lfloor j\rho\rfloor}>3^j/2$, also $X>k/6$. Für ganzes $n$ genügt $k=6n$.

Es gilt sogar $K_B(n)\le K_R(n)\le K_B(\lceil3n/2\rceil)$. Die erste Ungleichung folgt durch das Produkt am rationalen Minimum. Für die zweite wähle $k=K_B(\lceil3n/2\rceil)$ und $A=a_*(k)$. Mit $\lambda=2^\rho/3$, $R=\lambda^k\in(1,2)$ gilt $\lambda-1\le2/(9n)$. Setze $w_i=\lambda^i2^{-\{i\rho\}}$ mit dem Bruchteil im Exponenten. Für $0<i<k$ ist $w_iw_{k-i}\ge R/2$, weil die beiden Bruchteile zusammen 0 oder 1 ergeben. Daher

$$
w_i+w_{k-i}\ge\sqrt{2R}>\tfrac23(1+R)\ge\tfrac23(\lambda^i+\lambda^{k-i}).
$$

Die strikte Ungleichung folgt durch Quadrieren aus $2(2R-1)(2-R)>0$, die letzte durch $(\lambda^i-1)(\lambda^{k-i}-1)\ge0$. Summieren, Halbieren und Hinzunehmen von $w_0=1$ ergibt $F/3^k=\frac13\sum w_i>\frac29\sum\lambda^i\ge n(\lambda-1)\sum\lambda^i=nD/3^k$.

Zur fachlichen Einordnung siehe Halbeisen und Hungerbühler, [*Optimal Bounds for the Length of Rational Collatz Cycles*, Lemma 5 und Korollar 1, PDF-S. 5–6](https://people.math.ethz.ch/~halorenz/publications/pdf/collatz.pdf#page=5). Ihre binäre Länge zählt $A$, denn ein ungerader Schritt bündelt $G$ mit der ersten Halbierung. Unsere gewöhnliche Länge ist $A+k$.

## 6. Exakte Werte und Zertifikate

Für einstellige tatsächliche Kandidaten gilt zusätzlich $N\ge7$. Denn nur $a_0=1$ führt vom Minimum über 1 aufwärts, also $N\equiv3\pmod4$, und kein Bild von $U$ ist durch 3 teilbar. Bei Schwelle 7 liefern beide Tests $(k,A)=(5,8)$. Für die Tabelle gilt die reine Schwelle $n_d$.

Die Spalten $k,A,L$ zählen $G,H$ und ihre Summe. Die Spalte $\lfloor X\rfloor$ bezieht sich jeweils auf das angegebene Paar, auch wenn dieses die Ganzzahligkeit verfehlt.

| Stellen $d$ | $n_d$ | Bilanz $k$ | $A$ | $L$ | $\lfloor X\rfloor$ | Rhythmus $k$ | $A$ | $L$ | $\lfloor X\rfloor$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3 | 3 | 5 | 8 | 4 | 3 | 5 | 8 | 4 |
| 2 | 11 | 5 | 8 | 13 | 24 | 5 | 8 | 13 | 24 |
| 3 | 101 | 17 | 27 | 44 | 108 | 17 | 27 | 44 | 108 |
| 4 | 1001 | 41 | 65 | 106 | 867 | 94 | 149 | 243 | 2419 |
| 5 | 10001 | 200 | 317 | 517 | 9266 | 253 | 401 | 654 | 19584 |
| 6 | 100001 | 971 | 1539 | 2510 | 238670 | 971 | 1539 | 2510 | 238670 |
| 7 | 1000001 | 2966 | 4701 | 7667 | 841477 | 3631 | 5755 | 9386 | 1086054 |
| 8 | 10000001 | 10946 | 17349 | 28295 | 8129266 | 12276 | 19457 | 31733 | 12483181 |

Bei 4, 5, 7 und 8 Stellen ist das erste Bilanzpaar mit **keiner** Reihenfolge am verlangten Minimum vereinbar. In allen acht Zeilen bleibt das optimale rationale Minimum des ersten Rhythmuspaares unter $10^d$. Es liegt somit tatsächlich in der jeweiligen Größenklasse. Für $d\ge2$ bestätigt die Gegenprüfung mit der geraden Untergrenze $10^{d-1}$ dieselben beiden Mindestlängen. Bei einer einzigen Stelle und bloßem rationalem Minimum $>1$ gilt das Ergebnis aus § 2.

### Wie sich jede Zeile unabhängig nachweisen lässt

Die folgenden Paare sind rationale Schranken für $A/k$. Links steht jeweils $p/q<\alpha$, rechts $r/s>\alpha$ außerhalb des zugelassenen Bereiches. Die Buchstaben $p,q,r,s$ sind hier nur Zähler und Nenner.

| $d$ | links Bilanz | rechts Bilanz | links Rhythmus | rechts Rhythmus |
|---:|---:|---:|---:|---:|
| 1 | 3/2 | 2/1 | 3/2 | 2/1 |
| 2 | 3/2 | 5/3 | 3/2 | 5/3 |
| 3 | 19/12 | 8/5 | 19/12 | 8/5 |
| 4 | 19/12 | 46/29 | 84/53 | 65/41 |
| 5 | 84/53 | 233/147 | 84/53 | 317/200 |
| 6 | 1054/665 | 485/306 | 1054/665 | 485/306 |
| 7 | 1054/665 | 3647/2301 | 1054/665 | 4701/2966 |
| 8 | 1054/665 | 16295/10281 | 1054/665 | 18403/11611 |

Prüfe $rq-ps=1$, $2^p<3^q$ und $2^r>3^s$. Für die rechte Schranke prüfe bei Bilanz $2^r n_d^s>(3n_d+1)^s$, bei Rhythmus $F(s,r)<n_d(2^r-3^s)$. Wegen der Monotonie muss jeder zulässige Bruch $A'/k'$ strikt zwischen diesen Schranken liegen. Daher

$$
k'=q(rk'-sA')+s(qA'-pk')\ge q+s.
$$

Beide Klammern sind positive ganze Zahlen. Der Bruch $(p+r)/(q+s)$ erfüllt jeweils die Prüfung der Bilanz bzw. des maximalen rationalen Minimums und erreicht damit das Minimum. Beispiel für vier Stellen und die schärfere Grenze ist $(84+65)/(53+41)=149/94$. Die obere Nachbarin $65/41$ scheitert mit $\lfloor X\rfloor=867$.

**Abgleich mit dem Repository.** Im Ausgangsstand [b3cceaf](https://github.com/Clickybunty/Collatz/tree/b3cceaf2727b5cf5c77e7ad6f9a76a748b9f8d2a) war keine eigene Tabelle für zwei bis acht Stellen auffindbar. Die Werte sind deshalb unabhängig bestimmt. Der [frühere Prüfbericht, § 4](PRUEFBERICHT_PLUS_EINS.md#L119-L154) setzt nach einer endlichen Vorprüfung die besondere Schwelle 50001 ein. Beide hier definierten Tests ergeben dafür $(k,A)=(306,485)$ und $L=791$. Das bestätigt die dortige Bilanzrechnung. Die frühere Aufzählung von Starts wird hier weder wiederholt noch als Voraussetzung der Stellentabelle benutzt. Die in [§ 5 desselben Berichts](PRUEFBERICHT_PLUS_EINS.md#L190-L223) betrachtete Nähe zu $2N$ ist ein anderes Kriterium.

## 7. Tatsächlicher Abstieg und Gegenfälle

Setze $K_{\rm Abstieg}(N)=\min\{j\ge1:U^j(N)<N\}$ und $\tau(N)=\min\{j\ge1:2^{S_j}>3^j\}$ mit leerem Minimum $+\infty$. Gezählt werden ungerade Schritte bis zum ersten kleineren ungeraden Wert. Die erste 1 ist dagegen der erste Index $t\ge0$ mit $C^t(N)=1$, die Rückkehr der erste positive Index mit $C^t(N)=N$. Die Spitze eines auf $T$ Schritte begrenzten Verlaufs ist $\max_{0\le i\le T}C^i(N)$.

**Satz.** Für jedes ungerade $N\ge n>1$ gilt

$$
\tau(N)<K_R(n)\quad\Longrightarrow\quad K_{\rm Abstieg}(N)=\tau(N).
$$

Vor $j=\tau(N)$ liegen alle echten Zwischenwerte unter $U$ über $N$, weil $2^{S_i}<3^i$. Angenommen, auch $x_j\ge N$. Dann ist $Y=B_j/(2^{S_j}-3^j)\ge N$ ein rationaler Fixpunkt des bisher tatsächlich ausgeführten Wortes. Mit derselben Operationsreihenfolge in Modell I hat der Blockendwert an Stelle $i$ die Form $y_i=x_i+(3^i/2^{S_i})(Y-N)\ge N$. Die übrigen Werte sind mindestens so groß wie das Ende des jeweiligen Halbierungsblocks. Eine rationale Schleife mit Minimum mindestens $n$ wäre also schon bei $j<K_R(n)$ möglich. Widerspruch. Das bestätigt den Satz und mit $K_B\le K_R$ die Äquivalenz

$$
K_{\rm Abstieg}(N)<K_B(n)\iff
\exists\,1\le j<K_B(n):2^{S_j}>3^j .
$$

Für eine mögliche Periode am Minimum müssen alle echten Präfixe bis vor $K_R(n)$ unter der reinen Potenzschwelle bleiben. Für $k=K_B(n)$ oder $K_R(n)$, $A=a_*(k)$, ist der Quotient gekürzt. Für $0<j<k$ muss $\lfloor j\alpha\rfloor=\lfloor jA/k\rfloor$ sein, sonst gäbe es einen kleineren zulässigen Nenner. Genau $\binom{A-1}{k-1}/k$ positive Zerlegungen bestehen den Präfixtest. Die Größen $kS_i-iA$ sind modulo $k$ verschieden. Nur die Rotation ab dem Maximum hat alle echten Abweichungen negativ, und jede Rotationsklasse hat wegen der Teilerfremdheit $k$ Elemente. Die tatsächliche Startklasse ist zusätzlich zu prüfen.

**Widerlegt** ist der universelle strikte Vergleich mit der Bilanzfrist. Bereits $31\to47\to71\to107\to161\to121$ bleibt fünf ungerade Schritte über 31. Für 31 selbst gilt $K_B(31)=5$ durch $243(1+1/93)^5>256$ und die Nachbarn $3/2,5/3$. Auch $K_R(31)=17$ durch $X(8/5)=319/13<31$ und die Zertifikate der Zeile für drei Stellen. Die vollständige Gegenrechnung bis zum ersten Abstieg ergibt

| Start | $K_B(n_d)$ | $K_R(n_d)$ | Abstieg unter $U$ | Halbierungen | Endwert | Spitze unter $C$ |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | 3 | 3 | 4 | 7 | 5 | 52 |
| 31 | 5 | 5 | 35 | 56 | 23 | 9232 |
| 703 | 17 | 17 | 51 | 83 | 157 | 250504 |
| 1407 | 41 | 94 | 51 | 84 | 157 | 250504 |
| 2111 | 41 | 94 | 50 | 83 | 157 | 250504 |

Bei jedem Schritt ist $y=3x+1$, $a=v_2(y)$ und $x'=y/2^a$. Abbruch beim ersten $x'<N$. Ein absolut einheitliches endliches Zeitlimit ist schon wegen $N=2^{m+1}-1$ unmöglich. Die ersten $m$ Schritte liefern $3^j2^{m+1-j}-1$ für $1\le j\le m$ und steigen strikt.

**Häufigkeitsgrenze.** Für $d\ge3$ setze $m=\lfloor2d/5\rfloor$, $W=9\cdot10^{d-1}$. Wer die Bilanzfrist verfehlt, hat $2^{S_j}<3^j$ für $1\le j\le5m$, denn $5m<K_B(n_d)$. Verwende $T(x)=x/2$ bei geradem und $T(x)=(3x+1)/2$ bei ungeradem Eingang. Unter den ersten $5m$ Eingaben seien $u$ ungerade. Der nächste ungerade Zeitpunkt ist $S_u\ge5m$. Somit $3^u>2^{S_u}\ge32^m>27^m$, also $u>3m$.

Bei gleichem Paritätswort gilt $2^{5m}(T^{5m}(x)-T^{5m}(x'))=3^u(x-x')$. Folglich gibt es je $32^m$ aufeinanderfolgende ganze Zahlen höchstens einen Start pro Wort. Nach dem binomischen Satz kommen höchstens $(2/3)^{3m}(1+3/2)^{5m}=(3125/108)^m<29^m$ Wörter infrage, indem man jeden Summanden zu $u>3m$ mit $(3/2)^{u-3m}>1$ gewichtet. Über die Stellenklasse sind es weniger als $(W/32^m+1)29^m$ Ausnahmen. Der Anteil unter den $W/2$ ungeraden Starts geht gegen null, da $32^m\le4^d$. Dies beweist keine Leerheit.

Vgl. Rozier und Terracol, [*Paradoxical behavior in Collatz sequences*, Definition 1.2, S. 3](https://arxiv.org/pdf/2502.00948#page=3). Dort werden Zeiten für $T$ betrachtet. Unser bedingter Gleichheitssatz verwendet die Blockindizes von $U$.

## 8. Offene Schritte und konkrete Fragen an GPT-6

**Offen bleibt**, ob ein primitives positives Exponentenwort der Länge mindestens 2 mit $D>0$ und $D\mid B_k$ existiert. Die optimale Anordnung ist ausgeschlossen, die Filter erfassen nicht alle übrigen. Die steigende Mindestlänge widerspricht keiner hier bewiesenen oberen Schranke für sämtliche tatsächlichen Abstiegszeiten. Eine positive ganzzahlige Bahn ohne Wiederholungen wäre unbeschränkt. Auch dieser Fall ist durch die Zyklusrechnung nicht erledigt.

1. Prüfe, ob die Extremalformel auch für führende Halbierungen und Nullabstände zwischen freien $G$ gilt. An welcher Stelle wird die Positivität der Exponenten für die strengere Lücke benötigt?
2. Kontrolliere die Zählerdifferenzen, den ggT bei fester Multimenge und die Eindeutigkeit der Rekonstruktion aus $DN$. Ist ein Primzahlpotenztest für ganze Teilfamilien der verbleibenden Wörter möglich?
3. Rechne die 16 Nachbarzertifikate aus § 6 ohne Logarithmen nach. Vergleiche besonders die achtstelligen Fälle $10946$ und $12276$ und prüfe, ob das rationale Maximum wirklich über der unteren und unter der oberen Klassengrenze liegt.
4. Überprüfe die strikte Monotonie von $X$ und die Paarung bei geradem $k$ in der Schranke mit Faktor $3/2$. Lässt sich für nichtoptimale Wörter eine wirksamere obere Schranke für ihr kleinstes Rotationsminimum finden?
5. Suche nach einer Lücke im Wechsel zum rationalen Fixpunkt in § 7. Vor allem darf keine Zulässigkeit des verschobenen Starts in Modell II vorausgesetzt werden.
6. Kann die Zählung der wenigen möglichen Ausnahmestarts mit den exakten Teilbarkeitsbedingungen der Rotationen verbunden werden? Eine Aussage über Mittelwerte genügt dafür nicht.

## 9. Reproduktion, Dateien und Git

Der Befehl `python pruefe_operations_rhythmus.py` verwendet die Standardbibliothek und beliebig große ganze Zahlen. Direkter Durchlauf über $k=1$ bis zum ersten Rhythmustreffer, höchstens $6n$, bei den angegebenen Tests maximal 12276. Die Vorprüfung $(3n+1)D\le k2^A$ überspringt nur bewiesen unzulässige Paare. Die Quotientenprüfung mit den Nachbarn liefert eine unabhängige Kontrolle. Zusatzschwellen sind 7, 31 und 50001 sowie die geraden Stellenuntergrenzen für $d\ge2$ in der Zertifikatsprüfung.

Neben den fünf tabellierten Starts wurden 6171, 2047, 4095, 8191, 3071, 6143 und $1023+64j$ mit $0\le j\le17$ geprüft, letztere bis zum zweiten Treffer mit mindestens 41 ungeraden Schritten. Die Obergrenze von 200 ungeraden Schritten je Einzelrechnung würde bei Überschreitung einen Fehler auslösen. Keine vollständige Suche über Stellenklassen.

- [BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md](BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md) · neuer Forschungsbericht.
- [FORSCHUNGSSTATUS.md](FORSCHUNGSSTATUS.md) · Ergänzung um Versuch D.
- [pruefe_operations_rhythmus.py](pruefe_operations_rhythmus.py) · reproduzierbare Prüfung mit ganzen Zahlen.
- [UEBERGABE_AN_CHATGPT_COLLATZ_04.md](UEBERGABE_AN_CHATGPT_COLLATZ_04.md) · diese unabhängige Prüfgrundlage.

Branch `main`, Remote `origin`, sauberer Ausgangsstand [b3cceaf2727b5cf5c77e7ad6f9a76a748b9f8d2a](https://github.com/Clickybunty/Collatz/commit/b3cceaf2727b5cf5c77e7ad6f9a76a748b9f8d2a). Die Berichte A bis C, die Hauptartikel und PDFs blieben unverändert.

### Verifizierter Git-Abschluss der Runde 04

- Forschungscommit [`33b05fe98ab860aaad56807bc1b4ac2a70215b2c`](https://github.com/Clickybunty/Collatz/commit/33b05fe98ab860aaad56807bc1b4ac2a70215b2c) · [Änderungen gegenüber Runde 03](https://github.com/Clickybunty/Collatz/compare/b3cceaf2727b5cf5c77e7ad6f9a76a748b9f8d2a...33b05fe98ab860aaad56807bc1b4ac2a70215b2c).
- **Push auf `origin/main` bestätigt.** Unmittelbar nach `git push origin main:main` meldeten `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` dieselbe vollständige ID. Der Arbeitsbaum war sauber. Es gab keinen Force-Push.
- `git diff --cached --check` und `python pruefe_operations_rhythmus.py` liefen erfolgreich. Die 16 Nachbarzertifikate und alle Tabellenwerte für die rationalen Maxima wurden zusätzlich anhand der umgekehrten Summationsformel nachgerechnet. Die fünf tabellierten Abstiege wurden durch einzelne Anwendungen von $C$ kontrolliert.

Der Push-Nachweis wird nach der Verifikation in einem separaten Dokumentationscommit ergänzt. Dessen ID ist am Abschlussstand mit `git log -1 --format=%H -- UEBERGABE_AN_CHATGPT_COLLATZ_04.md` abrufbar. Die Zugehörigkeit des Forschungscommits zur veröffentlichten Historie lässt sich nach `git fetch origin main` durch `git merge-base --is-ancestor 33b05fe98ab860aaad56807bc1b4ac2a70215b2c FETCH_HEAD` bestätigen. Der erwartete Rückgabewert ist 0.
