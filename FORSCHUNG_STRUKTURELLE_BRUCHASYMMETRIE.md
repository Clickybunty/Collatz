# Strukturelle Bruchasymmetrie bei Collatz

14. Dezember 2026 · [Bruchrekonstruktion](FORSCHUNG_BRUCHREKONSTRUKTION_COLLATZ.md) · [Nichtgleichheit und Fehlerkongruenzen](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md)

**BEWIESEN.** Die direkte Verknüpfung der späteren Beiträge kann bei einem strikten Minimum den Anfangsbruch nie ergeben (§ 2). Für die eigentliche zyklische Sollrekonstruktion gilt ein anderer Test. Bei gemischten Exponenten kann bereits die Anzahl bestimmter Blockpaare die Rückkehr ausschließen (§ 4).

**WIDERLEGT.** Die Vermutung, eine vorab festgelegte endliche Menge von Primzahlen reiche für den Teilbarkeitstest am Rückkehrnenner aus, scheitert selbst bei Prüfung der jeweils vollen Primzahlpotenzen und beliebig großen rationalen Minima (§ 5).

**OFFEN.** Der allgemeine Ausschluss einer primitiven ganzzahligen Periode mit Minimum über 1. Die ausgeschlossenen Familien sind echte Teilresultate.

## 1. BEWIESEN – Aus der relativen Verschiebung wird eine Multiplikation

Für $x_i$ positiv ungerade sei $a_i=v_2(3x_i+1)$, $x_{i+1}=(3x_i+1)/2^{a_i}$ und

$$
f_i=\frac1{2^{a_i}x_{i+1}},\qquad 1-f_i=\frac{3x_i}{2^{a_i}x_{i+1}}.
$$

Der erste Bruch misst den Anteil der neuen Einheit. Der zweite misst, welcher Anteil des neuen Werts vom alten stammt. Halbieren skaliert beide gleich. Von einem alten Anteil $u$ bleibt nach einem neuen Beitrag $v$ der Anteil $u(1-v)$. Insgesamt ergibt sich $u\oplus v=u+v-uv$.

Die Abbildung $u\mapsto1-u$ überführt $\oplus$ bijektiv in Multiplikation. Damit ist die Operation assoziativ und kommutativ, 0 ist das einzige neutrale Element, 1 absorbiert alles. Auf den rationalen Zahlen außer 1 hat $u$ das Inverse $-u/(1-u)$. Auf $[0,1)$ bleibt nur 0 innerhalb dieses Bereichs invertierbar. Die geometrische Deutung ist eine wiederholte Skalierung des verbleibenden Anteils.

**Erreichbarkeit nach Eingabemenge.**

* Bei freien rationalen Eingaben in $[0,1)$ ist genau dieser rationale Bereich erreichbar, schon durch einen Term. Mit ausschließlich positiven Eingaben entfällt 0 für nichtleere Folgen.
* Mit freien Einheitsbrüchen beliebiger Nenner ab 2 ist jedes rationale $0<a/b<1$ erreichbar, denn $\prod_{d=b-a+1}^b(1-1/d)=(b-a)/b$.
* Bei ausschließlich geraden Nennern $d_i$ hat $1-\prod_i(d_i-1)/d_i$ in gekürzter Form ungeraden Zähler und Nennerbewertung $\sum_i v_2(d_i)$. Vor dem Kürzen ist der Zähler gerade minus ungerade. Kein Zweierfaktor kürzt sich. So ist $3/10$ unmöglich, da Bewertung 1 einen einzigen Term erzwingt. Die Parität allein charakterisiert die erreichbaren Werte also nicht.
* Für diesen freien geraden Fall gibt es ein endliches exaktes Verfahren. Bei Ziel $z>0$ mit Nennerbewertung $s$ sind höchstens $s$ Terme möglich. Ordne die Nenner aufsteigend. Wegen $1/d_1\le z\le s/d_1$ kommen nur gerade $d_1$ zwischen $1/z$ und $s/z$ infrage. Löse für den Rest $(z-1/d_1)/(1-1/d_1)$ rekursiv mit nicht kleineren Nennern und um $v_2(d_1)$ reduziertem Budget. Bei Rest 0 ist das Ziel erreicht. Die obere Schranke folgt aus $u\oplus v\le u+v$.
* Bei echten Collatz-Brüchen muss für die geordneten Nenner zusätzlich $d_0=3N+1$ mit positivem ungeradem $N$ und $d_{i+1}=3d_i/2^{v_2(d_i)}+1$ gelten. Dies ist notwendig und hinreichend. Für ein gegebenes positives rationales Ziel kann man daher im freien Verfahren alle Zerlegungen bestimmen und ihre Anordnungen auf die Nachfolgerregel prüfen. Bei festem Start genügt die eindeutige Iteration bis zum Bewertungsbudget. Jeder nichtleere weitere Beitrag vergrößert den Gesamtanteil strikt.

## 2. BEWIESEN – Zwei verschiedene Rekonstruktionsfragen

Es sei $x_0=N$, $x_i>N$ für $0<i<k$, $S_j=\sum_{i<j}a_i$, $A=S_k$, $Q=\prod_{i=1}^{k-1}(1-f_i)$.

**Direkte Summe unter $\oplus$.** Für $N>1$ und $k>1$ muss $a_0=1$ sein, sonst wäre $x_1\le(3N+1)/4<N$. Somit hat $f_0$ Nennerbewertung 1. Der spätere Gesamtbeitrag $1-Q$ hat Nennerbewertung $A-a_0$. Bei mindestens zwei späteren Termen ist sie schon größer als 1. Bei genau einem Term ist $f_1<f_0$, bei keinem ist der Beitrag 0. Daher

$$
\boxed{1-Q\ne f_0.}
$$

Dieser Nichtgleichheitssatz beantwortet ausschließlich die direkte Zusammensetzung.

**Zyklischer Sollwert.** Die Gesamtbilanz verlangt $f_0\oplus(1-Q)=1-3^k/2^A$, also

$$
\widehat f_0=1-\frac{3^k}{2^A Q}.
$$

Hier hat $Q$ Zweierbewertung $-(A-a_0)$. Daher hat $3^k/(2^A Q)$ Bewertung $-a_0$ und $\widehat f_0$ ebenfalls. Die zuvor trennende Bewertung stimmt jetzt zwingend mit der des Originals überein. Schon bei 1 gilt $1-Q=0$, aber $\widehat f_0=1/4$. Dies widerlegt die Gleichsetzung der beiden Prüfungen.

Für jeden ungeraden Primteiler $p$ folgt aus den Komplementäranteilen durch Teleskopieren

$$
v_p(Q)=(k-1)v_p(3)+v_p(x_1)-v_p(x_k).
$$

Die inneren ungeraden Faktoren verschwinden. Der gekürzte Sollnenner ist $(3N+1)/\gcd(x_1,x_k)$ nach dem Vorbericht. Bei Schluss ist $\gcd(x_1,N)=1$. Ein bleibender Widerspruch aus den isolierten Nennern fehlt.

## 3. BEWIESEN – Der geordnete Transport als affine Abbildung

Setze $B_0=0$, $B_{i+1}=3B_i+2^{S_i}$. Die Vorschrift transportiert jede hinzugefügte Einheit bis zum Ende. Für das Exponentenwort $w$ gilt

$$
B(w)=\sum_{j<k}3^{k-1-j}2^{S_j},\qquad
F_w(x)=\frac{3^kx+B(w)}{2^A},\qquad D=2^A-3^k.
$$

Für echte Abschnitte verwenden wir die bereits bewiesene Äquivalenz $\widehat f_0=f_0\iff F_w(N)=N\iff DN=B(w)$. Bei abstrakten Wörtern ist $F_w$ zunächst nur die rechte affine Vorschrift. Ein positives ganzzahliges Ergebnis $B(w)/D$ bei $D>0$ garantiert auch die exakten Bewertungen. Denn für die zyklischen Rotationen gilt durch Verschieben der Summe

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)}.
$$

Alle Zähler sind ungerade. Da $\gcd(D,6)=1$, teilt $D$ entweder alle oder nicht alle, und bereits eine Teilbarkeit genügt für alle. Die Quotienten erzwingen dann die vorgeschriebenen Schritte. Auch $\gcd(D,B^{(i)})$ ist rotationsunabhängig.

Die Verknüpfung $\oplus$ vergisst die Reihenfolge fertiger Faktoren. Dagegen verknüpfen sich zwei aufeinanderfolgende Blöcke mit affinen Daten $(\lambda,b)$ und $(\mu,c)$ zu $(\mu\lambda,\mu b+c)$. Diese zweite Operation bewahrt die zeitliche Ordnung. Daraus folgen die nächsten beiden Tests.

## 4. BEWIESEN – Ein Ausschluss über die Anzahl geordneter Blockpaare

Seien $U,V$ zwei Blöcke mit gleicher Länge und gleicher Exponentensumme. Schreibe $F_U(x)=\lambda x+u$, $F_V(x)=\lambda x+v$. Alle Nenner sind Zweierpotenzen und damit modulo einer ungeraden Primzahlpotenz invertierbar. Sei $p>3$ prim und $\lambda=1+p c$ mit $p\nmid c$ im Sinn modularer Bruchrechnung. Ein Wort bestehe aus $n$ Blöcken, darunter $t$ vom Typ $V$. Es gelte $p\mid n$. Definiere

$$
I=\#\{(i,j):i<j,\ w_i=V,\ w_j=U\}.
$$

**Satz.** Ist

$$
\boxed{nu+(v-u)t+pc(v-u)\left(I+\binom t2\right)\not\equiv0\pmod{p^2},}
$$

so ist die zyklische Rekonstruktion für jeden ganzzahligen Start ausgeschlossen.

**Beweis durch Widerspruch.** Angenommen, eine solche Periode schließe. Dann muss die Translation der gesamten affinen Abbildung modulo $p^2$ verschwinden, da $\lambda^n\equiv1+npc\equiv1\bmod p^2$. Jeder Block an Position $i$ ab 0 liefert seine Translation mal $\lambda^{n-1-i}\equiv1+pc(n-1-i)$. Der Anteil des gemeinsamen Terms $u$ ist $nu+pcu\binom n2\equiv nu$. Die Summe der Anzahlen nachfolgender Blöcke über alle $V$ zählt genau $I+\binom t2$. Damit ist die Translation gleich der eingerahmten Restklasse, im Widerspruch zur Annahme. Der Test verwendet nur die Blockzahlen und ihre Reihenfolge. Er ist eine auswertbare Folgerung der Teilbarkeit, keine unabhängige zweite Rückkehrgleichung.

**Konkrete gemischte Familie.** Schreibe $1^r$ für $r$ aufeinanderfolgende Exponenten 1. Wähle

$$
U=(1^{16},11),\qquad V=(1^{15},2,10).
$$

Beide Blöcke haben 17 ungerade Schritte und 27 Halbierungen. Aus $B(U)=3^{17}-2^{17}$ und $B(V)-B(U)=2^{16}$ erhält man modulo 25

$$
\lambda=3^{17}/2^{27}\equiv21,\qquad u\equiv22,\qquad v\equiv9.
$$

Für $n=10m$, $t=5m$ mit $m\ge1$ ist die Translation modulo 25 gleich $5m+15I$. Denn $5\mid\binom{5m}2$. Somit gilt

$$
\boxed{I\not\equiv3m\bmod5\quad\Longrightarrow\quad\widehat f_0\ne f_0}
$$

auf jeder echten Realisierung. Bei zyklischer Verschiebung um einen Block ändert sich $I$ um $\pm5m$, die Bedingung ist unabhängig vom gewählten Blockanfang. Da der Exponent 2 vorkommt, ist $\gcd_i(a_i-1)=1$. Der [frühere Test aus § 6](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md) verlangte dagegen eine gemeinsame Exponentenkongruenz.

Für $m=1$ liefern $U^5V^5$ und $U^2VU^3V^4$ die Paarzahlen 0 und 3. Der erste Fall ist ausgeschlossen. Im zweiten verschwindet die Restklasse, was keine Rückkehr beweist. Beide haben $k=170,A=270$ und dieselbe Exponentenmultimenge. Das erste Wort ist primitiv, da die Exponenten 11 und 10 die Blockenden markieren und die zyklische Blockfolge nur einen Übergang von $U$ zu $V$ hat. Dasselbe Argument liefert für $U^{5m}V^{5m}$ bei $5\nmid m$ unendlich viele primitive Ausschlüsse.

## 5. BEWIESEN – Eine Grenze für jede vorab gewählte endliche Primzahlmenge

**Satz.** Zu jeder endlichen Menge $\mathcal P$ von Primzahlen größer als 3 und jeder ganzen Schranke $H\ge1$ gibt es ein primitives Wort mit $\gcd_i(a_i-1)=1$ und folgenden Eigenschaften.

1. $D>0$ und sämtliche rationalen Rotationswerte $B^{(i)}/D$ liegen über $H$.
2. Jedes $p\in\mathcal P$ teilt $D$, und sogar $p^{v_p(D)}\mid B^{(i)}$ für alle Rotationen.
3. Trotzdem gilt $D\nmid B^{(i)}$. Ein expliziter Teiler von $D$ verhindert die Auslöschung.
4. Das Wort kommt auf echten ganzzahligen Abschnitten mit beliebig großem Start vor. Alle inneren ungeraden Werte liegen strikt über dem Start. Der letzte Schritt ist bei hinreichend großen Starts der erste Abstieg.

Damit ist die Behauptung widerlegt, eine feste endliche Liste von Primzahlen könne durch die Tests in Punkt 2 jede falsche Rekonstruktion erkennen. Andere Arten modularer Beweise werden dadurch nicht ausgeschlossen.

### 5.1 Wahl der Parameter

Bei leerer Menge füge 5 hinzu. Wähle $m$ als gemeinsames Vielfaches der $p-1$ für $p\in\mathcal P$. Setze

$$
e_p=v_p(2^m-1)\ge1,\qquad
h=\operatorname{kgV}_{p\in\mathcal P}\big(p^{e_p}(p-1)\big).
$$

Die erste Ungleichung folgt aus Fermats kleinem Satz. Nach dem Satz von Euler sind $2^h$ und $3^h$ jeweils 1 modulo $p^{e_p+1}$. Wähle beliebig große $n\equiv0\bmod h$ und $a\equiv1\bmod h$ mit

$$
P=2^a,\quad J=3^n,\qquad 1<(P/J)^m<1+\frac1{3H}.
$$

**Existenzbeweis.** Setze $\alpha=\log_2 3$, irrational durch eindeutige Primfaktorzerlegung. Für beliebig große $q$ nähert sich der Bruchteil von $q\alpha$ der Zahl $1/h$ strikt von unten. Zur Begründung liefern zwei der $L+1$ Bruchteile von $j\alpha$, $0\le j\le L$, im selben von $L$ gleich langen Intervallen eine positive Indexdifferenz mit Bruchteil $\delta$ oder $1-\delta$, $0<\delta<1/L$. Im zweiten Fall liefert das $\lfloor1/\delta\rfloor$-Fache einen positiven Bruchteil kleiner als $\delta$. Für einen so gewonnenen kleinen Bruchteil $\eta<1/h$ trifft das $(\lceil1/(h\eta)\rceil-1)$-Fache das Intervall $[1/h-\eta,1/h)$. Die Indizes können nicht beschränkt bleiben. Nun sind $n=hq$ und $a=1+h\lfloor q\alpha\rfloor$ geeignet, weil $a-n\alpha\to0^+$. Dies konstruiert die exakte Potenzungleichung ohne empirische Annahme.

Für $D=P^m-J^m$ gilt nun $D\equiv2^m-1\bmod p^{e_p+1}$, also $v_p(D)=e_p$. Zudem ist $P-J\equiv1\bmod p$.

### 5.2 Ein Eingriff an den Blockgrenzen

Nimm $n\ge5$ so groß, dass $b=a-n>h+2$. Der Grundblock $W=(1^{n-2},2,b)$ hat Summe $a$. Beginne mit $W^m$. Ersetze an jeder der $m-1$ inneren Blockgrenzen

$$
(b,1)\longmapsto(b-h,1+h).
$$

Die Grenze vom letzten zum ersten Block bleibt unverändert. Im entstandenen Wort $w$ kommt $b$ genau einmal vor. Es ist daher primitiv. Der Exponent 2 bleibt erhalten und erzwingt $\gcd_i(a_i-1)=1$.

Setze $T=(P^m-J^m)/(P-J)$. Die geometrische Summe ergibt $B(W^m)=T B(W)$. Jede Änderung senkt genau eine Präfixsumme $S_{in}$ von $ia$ auf $ia-h$. Im Term mit Index $in$ stehen noch $mn-1-in$ Verdreifachungen. Deshalb gilt exakt

$$
3\cdot2^h\big(B(w)-T B(W)\big)
=-(2^h-1)\sum_{i=1}^{m-1}P^iJ^{m-i}
=-(2^h-1)(PT-P^m).
$$

Da $T\mid D$ zu 6 teilerfremd ist, folgt

$$
\boxed{\gcd(T,B(w))=\gcd(T,2^h-1).}
$$

Dies ist das entscheidende Ausschlusskriterium. Wegen $T\ge P^{m-1}>2^h-1$ kann $T$ den Zähler nicht teilen. Für jedes ausgewählte $p$ gilt dagegen $v_p(T)=v_p(D)=e_p$ und $p^{e_p}\mid2^h-1$. Damit bestehen alle verlangten lokalen Tests. Der Faktor $T/\gcd(T,2^h-1)>1$ teilt den gekürzten rationalen Nenner und enthält keine ausgewählte Primzahl. Die Rotationsgleichung aus § 3 überträgt den Befund auf jede Rotation.

### 5.3 Minimum und echte Operationen

Für jede Rotation ist $B^{(i)}\ge3^{mn-1}$. Also

$$
\frac{B^{(i)}}D\ge\frac1{3((P/J)^m-1)}>H.
$$

Die Rotationswerte haben ungerade Zähler und Nenner und erfüllen die exakten Zweierbewertungen nach § 3. Sie sind verschieden, da ein gleicher rationaler Zustand über die Zweierbewertung dieselben nachfolgenden Exponenten erzwingen würde, im Widerspruch zur Primitivität.

Für den angegebenen Anfang des Wortes gilt sogar $2^{S_j}<3^j$ für jeden echten inneren Index. Schreibe $j=in+r$ mit $0\le r<n$. Für $r=0$ und $0<i<m$ ist der Quotient $2^{S_j}/3^j=(P/J)^i2^{-h}<1$. Für $1\le r\le n-2$ ist er $(P/J)^i(2/3)^r<1$, weil $(P/J)^m<4/3$. Für $r=n-1$ ist er $(P/J)^i\,2(2/3)^{n-1}<1$ wegen $n\ge5$. Somit ist der Start auch das strikte rationale Minimum.

Um das Wort ganzzahlig zu realisieren, wähle $N$ in der eindeutigen Restklasse

$$
3^{mn}N+B(w)\equiv2^{ma}\pmod{2^{ma+1}}.
$$

Diese Klasse ist ungerade. Aus $Z_j=3^jN+B_j$ und $3Z_j=Z_{j+1}-2^{S_j}$ folgen rückwärts die exakten Bewertungen $v_2(Z_j)=S_j$. Es gibt beliebig große solche Starts, auch mit $3\nmid N$. Wegen der strikten Präfixungleichungen gilt $x_j>N$ für $0<j<mn$. Bei $N>B(w)/D$ gilt am Schluss $x_{mn}<N$. Dieser Endwert markiert den Abbruch des Minimumsversuchs. Kein abgesunkener Wert wird als Glied einer hypothetischen Periode verwendet. Die Nichtteilbarkeit aus § 5.2 gilt unabhängig von der Wahl großer Starts.

**Exakte Einzelkontrolle.** Für $\mathcal P=\{5\}$ genügt auch die direkte Parameterwahl $n=41,a=65,m=4,h=4$. Hier werden die benötigten Teilbarkeiten direkt geprüft, ohne die hinreichende Parameterregel aus § 5.1. Es gelten $D\equiv20\bmod25$, $5\nmid P-J$, $5\mid2^4-1$, $3P^4<4J^4$ und $P>J$. Für die 164 Exponenten mit Summe 260 ergaben sich $\gcd(T,B)=5$ und $48B\equiv15P^4\bmod T$. Mit dem kleinsten positiven Vertreter der Startklasse plus $2^{261}$ waren alle Bewertungen exakt, alle 163 inneren Werte größer als der Start und der Endwert kleiner, aber kongruent zum Start modulo 5. Dieser Kontrollfall ersetzt keinen Teil des Beweises.

## 6. BEWIESEN – Rückkehr über das Doppelte und die Sonderrolle der Eins

Der letzte gewöhnliche Schritt zu einem ungeraden $N$ ist zwingend $2N\to N$. Ist $b$ der letzte Exponent, so gilt für den ungeraden Vorgänger $y$

$$
y=\frac{2^bN-1}{3},\qquad f(y)=\frac1{2^bN}.
$$

Für eine neue Periode fordert $y>N$ die Bedingung $b\ge2$. Kein ungerader Zykluswert ist durch 3 teilbar, denn $2^{a_i}x_{i+1}\equiv1\bmod3$. Also gilt $2^bN\equiv1\bmod3$ und $2^bN\not\equiv1\bmod9$. Für $N\equiv1\bmod3$ ist $b$ gerade, für $N\equiv2\bmod3$ ungerade. Da 2 modulo 9 die Ordnung 6 hat und alle sechs Einheiten durchläuft, bleiben von drei Klassen dieser Parität genau zwei modulo 6. Diese Bedingungen sind für einen ungeraden ganzzahligen Vorgänger über $N$ ohne Faktor 3 auch hinreichend. Sie garantieren keine ganze Periode.

Bei $N=7$ muss $b\equiv0,4\bmod6$ sein. So ist $b=2$ wegen $y=9$ unzulässig, $b=4$ liefert lokal $37\to112\to56\to28\to14\to7$. Ab 7 selbst endet der Versuch schon bei $7\to11\to17\to13\to5$ in beschleunigter Schreibweise. Die Endstruktur ist lokal verträglich. Bei Schluss sind die ungeraden Nennerteile $x_1$ und $N$ teilerfremd, weil $2x_1=3N+1$. Der letzte Komplementärfaktor führt gerade den Nennerteil $N$ ein, der sich mit dem ersten Zähler $3N$ kürzt. Die lokale Vorgängerprüfung liefert keine zusätzliche globale Gleichung.

Für einen einzelnen Block verlangt der Fixpunkt $(2^a-3)N=1$. Eindeutig gilt $N=1,a=2$, also $1\to4\to2\to1$, $Q=1$ und $\widehat f_0=1-3/4=1/4$. Auch jede Folge ausschließlich gleicher Exponenten kann nur diesen positiven ganzzahligen Fixpunkt wiederholen. Die zugehörige streng wachsende affine Abbildung würde bei der ersten echten Änderung in allen weiteren Iterationen dieselbe Richtung beibehalten. Bei gemischten Exponenten gilt diese Monotonie der Bahn nicht. Die Eindeutigkeit des Einzelfixpunkts entscheidet daher keine gemischte Periode.

## 7. OFFEN – Was über die beiden Ausschlüsse hinaus fehlt

Für ein primitives Wort mit $D>0$ sei $B_*=\min_i B^{(i)}$. Eine weitere ganzzahlige Periode existiert genau dann, wenn für ein solches Wort $B_*>D$ und $D\mid B_*$ gelten. Die Hinrichtung folgt aus der Rückkehrbilanz, die Rückrichtung einschließlich Minimalität und Bewertungen aus § 3 und der Eindeutigkeit der Fortsetzung. Bei Länge mindestens 2 und $D>0$ ist $A\ge4$, also $D\equiv5$ oder $7\bmod8$ und $D>1$.

Es fehlt für jedes verbleibende Wort mit $B_*>D$ ein Nachweis, dass wenigstens eine Primzahl $p\mid D$ die Ungleichung $v_p(B_*)<v_p(D)$ erfüllt. § 4 findet diesen Zeugen bei 5 für eine gemischte Familie. § 5 weist für eine andere Familie einen nicht wegkürzbaren Faktor nach, ohne ihn zu faktorisieren. Er zeigt zugleich, warum die Suche nach Zeugen aus einer festen endlichen Primzahlmenge die allgemeine Frage nicht lösen kann. Eine universelle Regel zur Auswahl eines geeigneten Teilers aus dem jeweiligen Wort fehlt.
