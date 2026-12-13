# Erster algebraischer Nicht-Null-Beweisversuch

**Ausgangshypothese** · Stevan Menicanin

**Mathematische Formalisierung und erster Beweisversuch** · GPT-6

**Forschungsbericht vom 13. Dezember 2026** · Ergänzung zu *Das Paradoxon der Eins*, Version 1.1

**Status: nicht abgeschlossener allgemeiner Beweisversuch mit bewiesenen Teilsätzen.** Die feste Addition und die Wahl des Minimums liefern konkrete Ausschlüsse. Ein allgemeiner Widerspruch zur exakten Rückkehr ist nicht hergeleitet.

Menicanin vermutet, dass die bei jeder Anwendung von $3x+1$ fortbestehende Asymmetrie jeden weiteren positiven ganzzahligen Zyklus verhindert. Der Versuch prüft, ob die positive Differenz $4x-(3x+1)=x-1$ bei $x>1$ einen von null verschiedenen Rückkehrrest erzwingt. Die entscheidende Schwierigkeit liegt darin, dass sich bei jedem ungeraden Schritt zugleich die Anzahl der Halbierungen ändern kann.

**Ergebnisse in Kürze**

- Die Minimalität erzwingt strikte Bedingungen für sämtliche echten Anfangsabschnitte. Sie liefert außerdem die ganzzahlige Schranke $(N-2)(2^{9A}-3^{9k})<3k\,3^{9k}$ für eine kleinste weitere Periode (§§ 2–5).
- Die zyklisch verschobenen Summen der Additionen liefern eine Invariante. Sie entscheidet exakt, wann der ganzzahlige Start und alle vorgeschriebenen Halbierungen zusammenpassen (§ 6).
- Für Wiederholungsmuster mit einem veränderten Abschnitt lässt sich die Null für unbeschränkt viele Längen ausschließen (§ 7). Für eine Folge von Anstiegen mit nur einem abschließenden Abstieg folgen zusätzliche Teilbarkeitshürden (§ 8).
- Für beliebige Muster bleibt eine klar abgegrenzte Teilbarkeitsaussage zu zeigen (§ 9). Alle folgenden Beweise sind symbolisch. Die einzelnen Zahlenbeispiele veranschaulichen die Rechnungen.

## 1. Definitionsbereich und Ziel

Es gilt $C(n)=n/2$ für gerade positive ganze $n$ und $C(n)=3n+1$ für ungerade positive ganze $n$. Für $x_0=N$ positiv und ungerade sei

$$
a_i=v_2(3x_i+1),\qquad x_{i+1}=U(x_i)=\frac{3x_i+1}{2^{a_i}} .
$$

Die Bewertung $v_2$ zählt die Zweierfaktoren des vollständigen Ergebnisses $3x_i+1$. Damit ist $a_i\ge1$ festgelegt und der nächste Wert wieder ungerade. Wir sprechen von einem **Wort** $w=(a_0,\ldots,a_{k-1})$, um eine endliche Liste von Halbierungszahlen zu bezeichnen. Ein Wort als Rechenvorgabe ist von einem tatsächlich bei $N$ durchlaufenen Wort zu unterscheiden.

**Lemma 1 (Minimum und erste Rückkehr).** Ein Zyklus ist endlich und nichtleer, besitzt also ein Minimum. Wäre dieses gerade, so wäre sein nächster Wert halb so groß und läge im selben Zyklus. Somit ist das Minimum ungerade. Jede positive Periode enthält ungerade Werte und lässt sich durch Weglassen und Wiedereinfügen der geraden Zwischenwerte zwischen $C$ und $U$ übersetzen.

Für $N=1$ ist $U(1)=1$. Umgekehrt verlangt ein Fixpunkt $(2^a-3)N=1$, also $N=1$ und $a=2$. In jedem anderen Zyklus ist daher $N>1$ und die kleinste positive Periode unter $U$ hat Länge $k\ge2$. Ihre ersten $k$ Werte sind paarweise verschieden. Wäre $x_i=x_j$ mit $0\le i<j<k$, so ergäben weitere $k-j$ Schritte die frühere Rückkehr $x_{i+k-j}=x_k=N$. Es folgt

$$
x_0=N,\qquad x_j>N\quad(1\le j<k),\qquad x_k=N. \tag{1}
$$

Das präzise Beweisziel kommt ohne den Ausdruck „als Minimum infrage kommen“ aus. Für alle ungeraden $N>1$ und alle $k\ge1$ ist zu zeigen

$$
\left(\forall\,j\in\{1,\ldots,k-1\}:\ U^j(N)>N\right)
\quad\Longrightarrow\quad U^k(N)\ne N. \tag{Z}
$$

Jede Verletzung erzeugt einen Zyklus, dessen erste Rückkehr bei $k$ liegt. Die geraden Zwischenwerte sind größer als die nächste ungerade Zahl, also ist $N$ auch das gewöhnliche Minimum. Umgekehrt verletzt jeder andere Zyklus (Z) an seinem Minimum. Damit ist (Z) äquivalent zur Nichtexistenz weiterer positiver Zyklen. Auch die unbedingte Aussage $U^k(N)\ne N$ für **alle** ungeraden $N>1$ und $k\ge1$ ist global äquivalent dazu, denn jede Rückkehr wäre periodisch. Die Einschränkung auf (1) erleichtert die Analyse einzelner Fälle.

## 2. Iterationsformel und Rückkehrrest

Setze $S_0=0$, $S_j=\sum_{i=0}^{j-1}a_i$ und $A=S_k$. Für jeden Anfangsabschnitt der Länge $j$ schreiben wir

$$
B_j=\sum_{i=0}^{j-1}3^{j-1-i}2^{S_i},\qquad D_j=2^{S_j}-3^j,\qquad
B=B_k,\quad D=D_k .
$$

**Lemma 2 (gewichtete Summe).** Für $Y_j=2^{S_j}x_j$ ist $Y_0=N$ und

$$
Y_{j+1}=2^{S_j}(3x_j+1)=3Y_j+2^{S_j}.
$$

Damit gelten $B_0=0$ und $B_{j+1}=3B_j+2^{S_j}$. Induktion liefert $Y_j=3^jN+B_j$. Die Addition an Stelle $i$ wird nach der Multiplikation mit $2^{S_i}$ noch $j-1-i$ Mal verdreifacht. Die erste und letzte Gewichtung im Zähler sind somit $3^{j-1}$ und $2^{S_{j-1}}$. Insbesondere

$$
U^k(N)=\frac{3^kN+B}{2^A},\qquad
R_k(N)=U^k(N)-N,\qquad
\boxed{\Delta_k(N)=B-DN=2^A R_k(N)}. \tag{2}
$$

Für jedes $j\ge1$ ist $\Delta_j=2^{S_j}(x_j-N)$ sogar durch $2^{S_j+1}$ teilbar, denn beide Werte sind ungerade. Bei (1) gilt also die **strikte Präfixbedingung**

$$
B_j-D_jN\ge2^{S_j+1}\qquad(1\le j<k). \tag{3}
$$

Für $D_j>0$ folgt $N\le (B_j-2^{S_j+1})/D_j$. Bei $D_j<0$ ist $x_j>N$ bereits aus (2) klar. $D_j=0$ scheidet für $j\ge1$ wegen der Parität aus.

### Drei Vorzeichenfälle

| Fall | Exakte Aussage | Reichweite |
|---|---|---|
| $\Delta_k>0$ | $x_k\ge N+2$ | Keine Rückkehr nach genau $k$ Schritten. Eine spätere Rückkehr bleibt zu prüfen. |
| $\Delta_k<0$ | $x_k\le N-2$ | Der durchlaufene Abschnitt widerspricht der Annahme, $N$ sei Minimum einer ihn enthaltenden Periode. Er schließt keinen Zyklus mit kleinerem Minimum aus. |
| $\Delta_k=0$ | $x_k=N$, also $D>0$ und $DN=B$ | Unter (3) ist dies genau die gesuchte erste Rückkehr. Ohne (3) könnte es sich etwa um mehrere Umläufe handeln. |

Insbesondere erzwingt $2^A<3^k$ wegen $B>0$ stets einen positiven Rest. Für $D>0$ entscheidet stattdessen der Vergleich von $B$ mit $DN$. Beide sind positiv.

## 3. Was von der lokalen Asymmetrie erhalten bleibt

Für $x\ge1$ gilt $4x-(3x+1)=x-1$. Die absoluten Additionen sind alle 1, und die Anteile $1/(3x+1)$ und $1/(3x)$ fallen als Funktionen von $x$ streng gegen null. Auf der positiven ganzzahligen Bahn bleibt jeder einzelne Anteil positiv.

**Lemma 3 (zwei konkurrierende Differenzen).** Aus $Y_{i+1}=4Y_i-2^{S_i}(x_i-1)$ und derselben Induktion wie zuvor ergibt sich *ohne* Rückkehrannahme

$$
\boxed{\Delta_k(N)=(4^k-2^A)N-
\sum_{i=0}^{k-1}4^{k-1-i}2^{S_i}(x_i-1).} \tag{4}
$$

Bei $N>1$ ist die Summe strikt positiv, schon wegen ihres ersten Terms. Für $A\ge2k$ ist deswegen $\Delta_k<0$. Für $A<2k$ steht vor der Summe eine positive Größe. Ein Nullrest verlangt die Gleichheit dieser beiden positiven Größen. Hier liegt der **erste fehlende Übergang**. Die Positivität von $N-1$ beweist das Vorzeichen der Summe, aber weder ein festes Vorzeichen noch die Nichtnullheit ihrer Differenz mit $(4^k-2^A)N$.

Dasselbe Problem sieht man an der Rekursion mit $\Delta_0=0$,

$$
\Delta_{j+1}=3\Delta_j+
2^{S_j}\bigl(1-(2^{a_j}-3)N\bigr).
$$

Der Klammerterm ist bei $a_j=1$ gleich $N+1$, bei $a_j=2$ gleich $1-N$ und bei $a_j>2$ noch kleiner. Selbst ein positiver bisheriger Rest liefert keine Induktion auf ein unverändertes Vorzeichen.

**Exakte Gegenrechnung.** Bei $N=7$ entsteht $7\to11\to17\to13\to5$ unter $U$, denn $22=2\cdot11$, $34=2\cdot17$, $52=4\cdot13$ und $40=8\cdot5$.

| $j$ | $S_j$ | $B_j$ | $D_j$ | $\Delta_j(7)$ |
|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | $-1$ | 8 |
| 2 | 2 | 5 | $-5$ | 40 |
| 3 | 4 | 19 | $-11$ | 96 |
| 4 | 7 | 73 | 47 | $-256$ |

Alle echten Zwischenwerte des Viererschritts sind größer als 7. Trotzdem wechselt das Vorzeichen. In (4) stehen am Ende $128\cdot7=896$ und $64\cdot6+16\cdot2\cdot10+4\cdot4\cdot16+16\cdot12=1152$ einander gegenüber. Widerlegt ist die Übertragung eines positiven Vorzeichens. Die Nicht-Null-Hypothese selbst wird durch diesen Verlauf weder bewiesen noch widerlegt.

## 4. Zulässige Halbierungszahlen und Restklassen des Minimums

**Lemma 4 (vollständige Bedingung für ein endliches Wort).** Für einen einzelnen Schritt gilt

$$
a(x)=a\quad\Longleftrightarrow\quad 3x+1\equiv2^a\pmod{2^{a+1}}.
$$

Für ein ganzes Wort $w$ positiver Exponenten gilt entsprechend

$$
\boxed{N\text{ durchläuft }w\quad\Longleftrightarrow\quad
3^kN+B\equiv2^A\pmod{2^{A+1}}.} \tag{5}
$$

Die Notwendigkeit folgt aus (2) und der Ungeradheit von $x_k$. Umgekehrt setze $Z_j=3^jN+B_j$. Aus (5) hat $Z_k$ genau $A$ Zweierfaktoren. Gilt $v_2(Z_{j+1})=S_{j+1}>S_j$, so hat $3Z_j=Z_{j+1}-2^{S_j}$ genau $S_j$ Zweierfaktoren. Rückwärts folgt $v_2(Z_j)=S_j$ für alle $j$. Damit sind $Z_j/2^{S_j}$ positive ungerade ganze Zahlen, die wegen der Rekursion die vorgegebenen Schritte mit exakter Bewertung ausführen.

Da $3^k$ ungerade ist, wählt (5) genau eine Restklasse modulo $2^{A+1}$ aus. Jedes endliche Wort ist für unendlich viele Starts realisierbar. Für einen **festen** Start bleibt jeder Exponent eindeutig bestimmt. Die Lösbarkeit von (5) sagt noch nichts über die Rückkehr aus.

**Lemma 5 (Anfang und Ende einer kleinsten anderen Periode).**

1. Wegen $x_1>N>1$ gilt $a_0=1$, also $N\equiv3\pmod4$. Bei mindestens zwei Halbierungen wäre $x_1\le(3N+1)/4<N$.
2. Jedes Bild erfüllt $2^{a_i}x_{i+1}\equiv1\pmod3$. Im Zyklus ist daher kein Wert durch 3 teilbar. Genauer gilt $x_{i+1}\equiv(-1)^{a_i}\pmod3$. Folglich $N\equiv7$ oder $11\pmod{12}$ und $N\ge7$.
3. Am Ende gilt $a_{k-1}\ge2$, weil eine einzige Halbierung vom größeren Vorgänger aus nochmals aufwärts führen würde. Für $a=a_{k-1}$ muss $x_{k-1}=(2^aN-1)/3$ gelten. Somit ist $a$ gerade für $N\equiv1\pmod3$ und ungerade für $N\equiv2\pmod3$. Zusätzlich gilt $2^aN\not\equiv1\pmod9$, sonst wäre der Vorgänger durch 3 teilbar.
4. Eine weitere notwendige Bedingung ist $N\not\equiv3\pmod{16}$. Andernfalls wäre $9N+5\equiv0\pmod{16}$ und wegen $a_0=1$ folgte $x_2\le(9N+5)/16<N$. Dies widerspricht auch bei $k=2$ der verlangten Rückkehr. Damit bleiben modulo 16 nur $7,11,15$.

Jeder echte Anfangsabschnitt muss überdies (3) erfüllen. Für $1\le j<k$ folgt durch Multiplikation der Schrittquotienten

$$
2^{S_j}<2^{S_j}\frac{x_j}{N}=
\prod_{i=0}^{j-1}(3+1/x_i)\le(3+1/N)^j .
$$

Bei der Vollperiode ergibt sich $3^k<2^A\le(22/7)^k$. Wegen $22^3<32\cdot7^3$ folgt $3A<5k$. Schreibt man $u$ für die Anzahl der Einsen unter den Exponenten, so erhält man

$$
u-\sum_{a_i\ge3}(a_i-2)=2k-A>k/3 .
$$

Eine andere Periode benötigte demnach mehr als ein Drittel Aufwärtsschritte unter $U$, mit entsprechend mehr Aufwärtsschritten für jede zusätzliche Halbierung oberhalb von zwei.

## 5. Eine schärfere Schranke aus der Minimalität

**Satz 1.** Für eine kleinste weitere positive Periode mit Minimum $N$ gilt

$$
\boxed{(N-2)(2^{9A}-3^{9k})<3k\,3^{9k}.} \tag{6}
$$

**Beweis.** Ordne die $k$ verschiedenen ungeraden Werte aufsteigend als $N=y_0<\cdots<y_{k-1}$. Die Produktgleichung ist von der Reihenfolge unabhängig. Aus $2^{a_i}x_{i+1}/x_i=3+1/x_i$ folgt

$$
\frac{2^A}{3^k}=\prod_{j=0}^{k-1}\left(1+\frac1{3y_j}\right).
$$

In sechs aufeinanderfolgenden ganzen Zahlen liegen nur zwei ungerade Zahlen, die nicht durch 3 teilbar sind. Für jedes vorhandene Paar gilt deshalb mit $M=N+6s$

$$
y_{2s}\ge M,\qquad y_{2s+1}\ge M+2.
$$

Die erste Schranke folgt durch Abzählen der $s$ Sechsergruppen ab $N$, die zweite aus dem geraden Abstand. Für $0<t<1/4$ liefert die binomische Formel

$$
(1+t)^9-1<\frac{9t}{1-4t}.
$$

Denn nach Multiplikation mit $1-4t$ bleibt der lineare Term $9t$, der quadratische Term verschwindet und alle Koeffizienten ab Grad drei sind negativ, da $\binom9j<4\binom9{j-1}$ für $3\le j\le9$ und der letzte Koeffizient $-4$ ist. Mit $t=1/(3y)$ ist also

$$
(1+1/(3y))^9<\frac{3y+5}{3y-4}.
$$

Dieser letzte Ausdruck nimmt mit $y$ ab. Die beiden Faktoren eines Paares, jeweils zur neunten Potenz, haben zusammen eine obere Schranke

$$
\frac{(3M+5)(3M+11)}{(3M-4)(3M+2)}
<\frac{M+4}{M-2}.
$$

Alle Nenner sind positiv. Beim Kreuzmultiplizieren übersteigt die rechte Seite die linke um $9M+78$ in den Kreuzprodukten. Bleibt ein einzelner letzter Wert übrig, gilt entsprechend $(3M+5)/(3M-4)<(M+1)/(M-2)$ mit Kreuzproduktdifferenz 6.

Von einem Paar zum nächsten steigt $M$ um 6. Der Zähler $M+4$ kürzt sich mit dem nächsten Nenner. Bei ungeradem $k$ schließt die Einzelschranke die Rechnung ab. In beiden Fällen folgt

$$
\left(\frac{2^A}{3^k}\right)^9<
\frac{N+3k-2}{N-2}=1+\frac{3k}{N-2}.
$$

Das ist (6). Der Beweis verwendet nur rationale Ungleichungen und ganze Potenzen. $\square$

**Reichweite.** Für jedes Paar $(k,A)$ mit $2^A>3^k$ gilt also $N<2+3k\,3^{9k}/(2^{9A}-3^{9k})$. Liegt die rechte Seite höchstens bei 7, scheidet das Paar wegen Lemma 5 aus. Bei sehr nahen Potenzen kann die Schranke groß werden. Sie begrenzt das Minimum, ohne den Nullrest für alle Längen auszuschließen.

## 6. Die exakte Teilbarkeitsbedingung und eine Invariante

Die bisherigen $B_j$ gehören zu **Anfangsabschnitten**. Jetzt bezeichne $B^{(i)}$ die Summe über das **ganze**, bei $a_i$ beginnende zyklisch verschobene Wort, mit $B^{(0)}=B^{(k)}=B$. Der Wert $D=2^A-3^k$ bleibt bei diesen Verschiebungen gleich.

**Lemma 6 (Verschiebung).** Für $0\le i<k$ gilt

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)}. \tag{7}
$$

Beim Verdreifachen hat der erste Term den Wert $3^k$, der durch den negativen Teil von $D$ wegfällt. Aus allen verbleibenden Summanden und $2^A$ kann man $2^{a_i}$ ausklammern. Übrig bleibt genau die verschobene Summe.

Für $D>0$ ist $D$ teilerfremd zu 6, denn $D$ ist ungerade und $D\equiv2^A\not\equiv0\pmod3$. Folglich ist

$$
\gcd(D,B^{(i)})=\gcd(D,B^{(i+1)})
$$

eine Invariante des Wortes unter Rotation. Jeder Zähler $B^{(i)}$ ist ungerade, weil genau sein erster Summand ungerade ist. Daher liefert $D\mid B$ durch (7) an jeder Stelle einen positiven ungeraden ganzzahligen Wert $x_i=B^{(i)}/D$ mit **exakt** $v_2(3x_i+1)=a_i$. Umgekehrt erfordert jede ganzzahlige Rückkehr $DN=B$. Somit ist $D>0$ zusammen mit $D\mid B$ notwendig und hinreichend für eine positive ganzzahlige Rückkehr mit diesem Wort. Die kleinste Periode muss dabei noch nicht $k$ sein.

**Lemma 7 (Invariante entlang eines tatsächlichen Abschnitts).** Auch ohne vorausgesetzte Rückkehr setze $E_i=Dx_i-B^{(i)}$. Subtraktion von (7) von der mit $D$ multiplizierten Schrittgleichung ergibt

$$
2^{a_i}E_{i+1}=3E_i,\qquad
\boxed{2^{S_j}E_j=3^j E_0=-3^j\Delta_k(N)}. \tag{8}
$$

Das Vorzeichen der $E_j$ ist über den ganzen Abschnitt konstant, ebenso der Wert $2^{S_j}E_j/3^j$. Das widerspricht dem Vorzeichenwechsel in § 3 nicht. Dort wechselt mit $j$ die betrachtete Wortlänge. Hier bleibt $k$ fest. Im Nullfall verschwinden sämtliche $E_j$ gleichzeitig. Die Invariante ist mit genau dem Zustand verträglich, den sie ausschließen sollte.

**Exakte Form der Minimalität.** Bei der ersten Rückkehr vom strikten Minimum gemäß (1) gilt für $0<j<k$

$$
B^{(j)}-B=D(x_j-N)\ge2D.
$$

Der Nullrest allein genügt dafür nicht. Bei $(2,2)$ ab 1 stimmen beide Rotationssummen überein. Umgekehrt genügen bei $D>0$ und $D\mid B$ bereits $B>D$ und $B^{(j)}>B$ für alle echten Verschiebungen, um (1) mit $N>1$ zu erzeugen. Die Wahl der Startposition allein liefert keinen Widerspruch. Bei paarweise verschiedenen Rotationssummen gibt es immer eine kleinste. Die Frage bleibt, ob die zugehörigen Zahlen alle ganz sein können.

## 7. Ein Nicht-Null-Satz für veränderte Wiederholungsmuster

Dieser Abschnitt nutzt die Teilbarkeit, ohne $N$ zu erraten. Für ein Wort $u$ seien $|u|$ seine Länge, $H(u)$ die Summe seiner Exponenten und $B(u)$ die zugehörige gewichtete Summe. Für das leere Wort seien alle drei Größen null. Die Schreibweise $uv$ bedeutet Aneinanderfügen, $w^m$ die $m$-fache Wiederholung.

**Lemma 8 (Verkettung und Eindeutigkeit).** Durch Trennen der Summe an der Blockgrenze gilt

$$
B(uv)=3^{|v|}B(u)+2^{H(u)}B(v). \tag{9}
$$

Für verschiedene Wörter $u,v$ mit derselben Länge $c$ und derselben Summe $h$ gilt $B(u)\ne B(v)$. Denn es muss eine erste verschiedene echte Präfixsumme geben. Nach Wegfall des identischen Anfangs tritt die kleinere der beiden dortigen Zweierpotenzen mit ungeradem Koeffizienten genau einmal auf. Sämtliche späteren Terme sind durch die nächsthöhere Zweierpotenz teilbar. Die Differenz kann also nicht null sein.

Außerdem gilt für jedes nichtleere solche Wort wegen $S_j\le h-c+j$

$$
0<B(u)\le 2^{h-c}\sum_{j=0}^{c-1}3^{c-1-j}2^j
=2^{h-c}(3^c-2^c).
$$

**Satz 2 (Ausschluss durch einen erhaltenen Teiler).** Sei $w$ ein nichtleerer Block der Länge $\ell$ mit Summe $H$ und $P=2^H>Q=3^\ell$. Für $m\ge2$ betrachte $W=w^m$ und setze

$$
T=\sum_{i=0}^{m-1}P^iQ^{m-1-i}.
$$

Ersetze in $W=sut$ einen zusammenhängenden Abschnitt $u$ der Länge $c$ und Summe $h$ durch einen anderen Abschnitt $v$ gleicher Länge und Summe. Dann kann das geänderte Wort $W'=svt$ unter der Bedingung

$$
\boxed{2^{h-c}(3^c-2^c)\le T} \tag{10}
$$

bei **keinem** positiven ungeraden Start einen Nullrest erzeugen. Das gilt auch für alle zyklischen Verschiebungen des geänderten Wortes.

**Beweis.** Der Gesamtwert $D=P^m-Q^m=(P-Q)T$ bleibt beim Austausch erhalten. Nach (9) ist $B(W)=T B(w)$. Folglich teilt $T$ zunächst beide Größen. Zweimaliges Anwenden von (9) gibt

$$
B(W')-B(W)=3^{|t|}2^{H(s)}\bigl(B(v)-B(u)\bigr).
$$

Da $T\mid D$, ist $T$ teilerfremd zu 6. Der Klammerterm ist nach Lemma 8 ungleich null und hat wegen der Positivität beider Summen Betrag **strikt kleiner** als die linke Seite von (10). Damit teilt $T$ die Änderung nicht. Es folgt $T\nmid B(W')$, also $D\nmid B(W')$. Sogar $\Delta_k(N)\not\equiv0\pmod T$ für jeden ganzzahligen Start mit diesem Wort. Lemma 6 überträgt den Ausschluss auf sämtliche Rotationen. $\square$

**Folgerung 2a (mehrere ganze Blöcke).** Beim Austausch eines Abschnitts aus $r\ge1$ aufeinanderfolgenden Kopien von $w$ reicht bereits

$$
11r\le8(m-1).
$$

Tatsächlich ist $c=r\ell$, $h=rH$. Wegen $3^5<2^8$ gilt $(3/2)^8<3^3$. Daher

$$
\bigl(2^{h-c}3^c\bigr)^8
=P^{8r}(3/2)^{8r\ell}
<P^{8r}Q^{3r}<P^{11r}\le P^{8(m-1)}<T^8.
$$

Insbesondere kann bei $m\ge3$ **eine beliebige einzelne Kopie** durch jeden anderen Block gleicher Länge und Summe ersetzt werden, ohne dass das geänderte Muster eine Rückkehr zulässt. Ein identischer Austausch ist ausdrücklich ausgeschlossen.

**Folgerung 2b (eine verschobene Grenze).** Auch bei nur zwei Kopien lässt sich eine einzelne Änderung $S_j\mapsto S_j+d$ mit $d\ne0$ ausschließen, sofern die Präfixsummen streng geordnet bleiben und $0<j<k$. Nur ein Summand ändert sich. Der Betrag der Änderung ist

$$
3^{k-1-j}2^{\min(S_j,S_j+d)}(2^{|d|}-1).
$$

Da nur zwei benachbarte Exponenten umverteilt werden, ist $|d|$ kleiner als der ursprünglich verkürzte Exponent und damit kleiner als $H$. Somit $0<2^{|d|}-1<P<T$. Derselbe Teiler $T$ verhindert die Null.

**Beispiel mit denselben Schrittzahlen.** Wähle $w=(1,1,2,2,2)$, $v=(1,2,1,2,2)$, $m=3$. Es gilt $P=256$, $Q=243$, $T=256^2+256\cdot243+243^2=186793$. Beim Übergang von $w$ zu $v$ ändert sich nur $S_2$ von 2 auf 3. Deshalb $B(v)-B(w)=3^2(8-4)=36$. Für das Wort $wwv$ ist die Änderung $2^{16}\cdot36$. Kein Faktor davon kann den zu 6 teilerfremden Teiler $T>1$ liefern. Die Rückkehr ist ausgeschlossen, obwohl weder die Zahl der ungeraden Schritte noch die Gesamtzahl der Halbierungen geändert wurde.

**Grenze des Satzes.** Er verlangt ein Vergleichswort mit Wiederholungsstruktur und eine kontrollierte Änderung. Für beliebige $k,A$ mit $\gcd(k,A)=1$ kann es schon aus arithmetischen Gründen kein $m\ge2$ geben, das beide Gesamtsummen eines solchen Vergleichsworts teilt. Auch bei gemeinsamem Teiler ist (10) nicht automatisch erfüllt.

## 8. Ein Anstiegsblock und genau ein Abstieg

Für ein weiteres Teilergebnis wähle den Start am Minimum. Bei nur einem Abstieg besteht das Wort aus $k-1$ Einsen und dem letzten Exponenten $b+1$, wobei $b=A-k\ge1$ und $k\ge2$. Dann $S_j=j$ für $0\le j<k$, also

$$
B=3^k-2^k,\qquad D+B=2^k(2^b-1).
$$

**Satz 3.** Eine positive ganzzahlige Rückkehr dieses Typs würde alle folgenden Bedingungen erfordern

$$
D\mid(2^b-1),\qquad \gcd(A,k)=1,\qquad A\ \text{ungerade},
\qquad 0<1-\frac{3^k}{2^A}<2^{-k}.
$$

**Beweis.** Weil $D$ ungerade ist, ist $D\mid B$ äquivalent zu $D\mid(2^b-1)$. Also $0<D\le2^b-1$, woraus durch Division durch $2^A$ die letzte strikte Schranke folgt.

Wäre $g=\gcd(A,k)\ge2$, setze $u=2^{A/g}>v=3^{k/g}$. Aus der Faktorisierung von $u^g-v^g$ und $u-v\ge1$ folgt $D>u^{g-1}\ge2^{A/2}$. Wegen $A<2k$ ist aber $b=A-k<A/2$. Dies widerspricht $D<2^b$.

Wäre $A$ gerade, so wären wegen der Teilerfremdheit $k$ und damit $b$ ungerade. Für jeden Primteiler $p$ von $D$ wäre $2^b\equiv1\pmod p$, also $2\equiv(2^{(b+1)/2})^2\pmod p$. Hieraus folgt $p\equiv1$ oder $7\pmod8$, wie die folgende kurze Rechnung zeigt.

Setze $s=(p-1)/2$. Die Zahlen $2,4,\ldots,2s$ haben modulo $p$ nach Wahl der Vertreter zwischen $-s$ und $s$ paarweise verschiedene Absolutbeträge. Denn $2i\equiv\pm2j$ für $1\le i,j\le s$ lässt nur $i=j$ zu. Ihre Absolutbeträge sind somit $1,\ldots,s$. Genau $s-\lfloor p/4\rfloor$ Vertreter sind negativ. Multiplikation und Kürzung von $s!$ ergibt

$$
2^s\equiv(-1)^{s-\lfloor p/4\rfloor}\pmod p.
$$

Da 2 ein Quadrat modulo $p$ ist, gilt $2^s\equiv1$ nach dem kleinen Satz von Fermat (Multiplikation mit einer von null verschiedenen Restklasse permutiert die $p-1$ Nichtnullklassen). Der Exponent rechts ist für $p\equiv1,3,5,7\pmod8$ der Reihe nach gerade, ungerade, ungerade, gerade. Damit sind alle Primteiler von $D$ gleich $\pm1$ modulo 8, also auch $D$ selbst. Doch $A\ge3$ und ungerades $k$ ergeben $D\equiv-3^k\equiv5\pmod8$. Widerspruch. $\square$

Dieser Beweis schließt in der Familie insbesondere gerade $A$ und alle nicht teilerfremden Paare aus. Die Rechnung entscheidet den verbleibenden Fall mit ungeradem $A$ und teilerfremden Parametern nicht allgemein. Sie trifft keine Aussage darüber, welche weitergehenden Ausschlüsse mit anderen Methoden bekannt sind.

## 9. Schlussbewertung und nächste Beweisverpflichtung

**Stärkster hier bewiesener Ausschluss.** Satz 2 verbietet einen Nullrest unabhängig vom Start für alle dort beschriebenen Änderungen beliebig langer Wiederholungsmuster. Satz 3 erfasst ergänzend einen Teil der Muster mit genau einem Abstieg. Satz 1 gilt für jede kleinste hypothetische weitere Periode und schränkt ihr Minimum ein.

**Was der allgemeine Versuch noch leisten müsste.** Schreibe $B_{\min}=\min_i B^{(i)}$. Nach zyklischer Wahl des kleinsten Zählers bliebe folgender Satz zu beweisen. Wenn der kleinste Zähler eindeutig ist und den positiven Nenner übersteigt, müsste er bei jeder Länge ab zwei einen von null verschiedenen Rest modulo $D$ haben. Das ergibt die Implikation

$$
\bigl(k\ge2,\ D>0,\ B^{(0)}>D,\quad B^{(0)}<B^{(i)}\ \text{für }1\le i<k\bigr)
\ \Longrightarrow\ D\nmid B^{(0)}. \tag{11}
$$

Im Widerspruchsfall liefert § 6 sofort die ganze positive Periode mit minimalem Start. Im umgekehrten Fall verletzt jeder weitere Zyklus in seiner kleinsten Periode (11). Die Äquivalenz macht deutlich, dass das Ausformulieren dieses Lemmas den eigentlichen Beweis noch nicht ersetzt.

Ein konkreter nächster Versuch wäre, für die nach §§ 4–5 verbleibenden Wörter einen Teiler $T>1$ von $D$ zu finden, für den sich $B_{\min}\not\equiv0\pmod T$ aus den Präfixsummen ergibt. § 7 gewinnt einen solchen Teiler aus der Wiederholung eines kürzeren Wortes. Für teilerfremde $A,k$ braucht dieser Weg eine andere Quelle für $T$. Bei primem $D$ ist sogar nur $T=D$ verfügbar. Ein Argument, das jede zulässige Anordnung erreicht, fehlt.

**Urteil.** Die Nicht-Null-Behauptung ist als allgemeiner Satz über weitere positive ganzzahlige Zyklen noch offen. Das erste Hindernis ist die Gleichheit zweier positiver Größen in (4), das präzise arithmetische Hindernis ist (11). Die Invariante (8) bewahrt auch die Null und kann sie allein daher nicht verbieten.

**Getrennte Frage der unbeschränkten Bahnen.** Ein endlicher Zyklus ist beschränkt. Eine beschränkte positive ganzzahlige Bahn muss einen Wert wiederholen und ist wegen des Determinismus schließlich periodisch. Eine unbeschränkte Bahn kann keinen Wert wiederholen. Selbst ein Beweis von (Z) würde für die vollständige Collatz-Vermutung noch die Beschränktheit jeder Bahn oder einen gleichwertigen Abstiegssatz erfordern.

## 10. Projektbezug und Nachprüfbarkeit

- [Prüfbericht zum +1, §§ 2–4](PRUEFBERICHT_PLUS_EINS.md#L35-L155) enthält die frühere Fixpunkt-, Produkt- und Rotationsrechnung. Die dortige Mindestlänge aus einer endlichen Prüfung wird hier an keiner Stelle vorausgesetzt.
- [*Das Paradoxon der Eins*, Version 1.0, Kapitel 9](https://github.com/Clickybunty/Collatz/blob/13e08af10156535be0ec1572f0071da0a1f2e32e/DAS_PARADOXON_DER_EINS.md#L237-L311) formuliert bereits die gewichtete Differenz für eine geschlossene Periode. Gleichung (4) verfolgt sie auch für offene Abschnitte. Neu im vorliegenden Versuch sind insbesondere die Prüfung der Vorzeichen am Minimum, die paarweise Produktabschätzung und das Argument für veränderte Wiederholungsmuster. Damit wird kein historischer Prioritätsanspruch erhoben.
- Die Kurzfassung steht in Kapitel 9 der [deutschen](Das_Paradoxon_der_Eins_DE.pdf) und der [englischen Ausgabe](The_Paradox_of_One_EN.pdf) von Version 1.1. Die vollständigen Herleitungen stehen hier. Keine der Aussagen stützt sich auf eine Suche über Startwerte, Gleitkommarechnungen oder einen empirischen Grenzwert.

## 11. Nachtrag zum zweiten Versuch – was ohne Rückkehr gilt

Die §§ 1–10 dokumentieren den ersten Versuch. Der [zweite Beweisversuch](BEWEISVERSUCH_UNBESCHRAENKT.md) prüft nun, welche Argumente auch für eine unbeschränkte Bahn gelten würden. Der Zyklenausschluss (Z) wird dabei nur dort als Hypothese verwendet, wo aus dauerhafter Nicht-Unterschreitung auf Unbeschränktheit geschlossen wird.

**Übertragbare Aussagen.** Die Herleitungen von (2), (4), (5) und (8) setzen keine Schließung voraus. Für einen Block mit Summe $H$, Länge $\ell$, Zähler $b$ und $d=2^H-3^\ell$ ergibt sich durch Einsetzen von $2^Hy=3^\ell x+b$ die Gleichung $2^H(dy-b)=3^\ell(dx-b)$. Wiederholt sich dieser Block ab $x$ unmittelbar $m$ Mal, folgt $2^{mH+1}\mid(dx-b)$, da auch der letzte Ausdruck in Klammern gerade ist. Auf einer unbeschränkten Bahn ist $dx-b\ne0$, sonst käme $x$ nach einem Block zurück. Dies begrenzt die Wiederholungszahl für einen festen Block an einer festen Stelle. Ein schließlich periodisches Exponentenwort ist damit ausgeschlossen.

Auch die Paarabschätzung in § 5 benutzt bis zum Einsetzen der Rückkehr nur verschiedene ungerade Werte, die nicht durch 3 teilbar sind. Für $k\ge1$ aufeinanderfolgende ungerade Eingaben einer unbeschränkten Bahn ab Index $i\ge1$ mit Minimum $M>2$ auf diesem Abschnitt ergibt sie

$$
\left(\prod_{j=i}^{i+k-1}\left(1+\frac1{3x_j}\right)\right)^9
<1+\frac{3k}{M-2}.
$$

Den linken Ausdruck durch eine reine Potenz ersetzen darf man hier erst nach Berücksichtigung des Faktors $(x_{i+k}/x_i)^9$. Die Gleichheit der Endpunkte ist gerade die zusätzliche Voraussetzung in § 5.

**Rückwirkung auf Versuch A.** Eine kleinste Periode liefert durch Zusammenfassen von $3x+1$ mit der ersten Halbierung eine Periode der Abbildung $T$ aus § 4 des zweiten Berichts. Sie enthält alle $k$ ungeraden Werte genau einmal. Satz B5 gilt für diese endliche Wertemenge, denn auf ihr sind die Nachfolger eine Permutation. Setze für ganze $s\ge0$

$$
\varepsilon_s=\frac{928}{3}\left(\frac{29}{32}\right)^s.
$$

Bei $N\ge32^s$ gilt daher $\sum_{i<k}1/(3x_i)\le\varepsilon_s$. Aus $\prod_i(1-t_i)\ge1-\sum_i t_i$ und $1+t_i\le1/(1-t_i)$ für $t_i=1/(3x_i)$ folgt für $\varepsilon_s<1$ die von der Periodenlänge unabhängige Bedingung

$$
1<\frac{2^A}{3^k}\le\frac1{1-\varepsilon_s},
\qquad 0<\frac{2^A-3^k}{2^A}\le\varepsilon_s .
$$

Die Abschätzung zählt nur **einen** Umlauf. Auch eine enge obere Schranke für diese relative Potenzdifferenz liefert keine allgemeine Nichtteilbarkeit in (11).

**Logische Grenze.** Setze $Q_j=2^{S_j}/3^j$ und $P_j=\prod_{i<j}(1+1/(3x_i))$. Für jeden tatsächlichen Abschnitt gilt $x_j/N=P_j/Q_j$. Versuch A behandelt die Gleichheit $Q_j=P_j$ bei $N>1$. Der allgemeine Abstieg verlangt für jeden solchen Start irgendwann $Q_j>P_j$. Selbst unter (Z) bleibt zu zeigen, dass der Fall $Q_j<P_j$ für alle $j\ge1$ unmöglich ist. Satz B7 des zweiten Berichts reduziert die zusätzliche Beschränktheitsfrage auf ein Kriterium, das über **alle** ungeraden Starts quantifiziert. Die offenen Schritte sind im [Forschungsstatus](FORSCHUNGSSTATUS.md) zusammengefasst.
