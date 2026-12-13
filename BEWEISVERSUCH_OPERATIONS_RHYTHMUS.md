# Variable Operationsmuster und theoretische Rückkehrlängen

**Forschungsversuch D · Runde 04 · 13. Dezember 2026**

**Ausgangshypothese** · Stevan Menicanin

**Forschungskoordination und Gegenprüfung** · GPT-6

**Ausarbeitung** · Codex

**Ergebnis.** Die Größenordnung begrenzt die Länge einer möglichen Rückkehr vom Zyklusminimum aus. Die Reihenfolge verschärft diese Grenze. Für ein vierstelliges Minimum lässt die reine Größenbilanz erstmals 41 ungerade Schritte zu. Bei diesem Paar von Schrittzahlen kann aber selbst die günstigste Reihenfolge nur ein Minimum unter 868 erreichen. Erst bei 94 ungeraden Schritten gibt es eine geschlossene rationale Bahn mit vierstelligem Minimum. Eine positive ganzzahlige Collatz-Periode ist damit noch nicht konstruiert.

**Die vorgeschlagene allgemeine Abstiegsfrist ist falsch.** Bei 31 sinkt die ungerade Bahn erst im 35. Schritt unter den Start. Die zweistellige Bilanzgrenze liegt bei 5. Für alle Stellenklassen lässt sich jedoch ein exakter Zusammenhang zwischen einer frühen Überschreitung im Potenzvergleich und dem ersten Abstieg beweisen. Außerdem geht der Anteil der Starts, die die Frist verfehlen, mit wachsender Stellenzahl gegen null. Eine einzelne Ausnahme könnte für die Zyklusfrage entscheidend sein.

## 1. Welche Länge wird gezählt?

Es seien $G(x)=3x+1$, $H(x)=x/2$. Wörter werden von links nach rechts ausgeführt. Ein Wort mit $k$ Anwendungen von $G$ und $A$ Anwendungen von $H$ hat **gewöhnliche Länge** $L=k+A$. Das leere Wort wäre die Identität und wird für Rückkehrzeiten ausgeschlossen.

**Modell I** erlaubt jede Reihenfolge auf positiven rationalen Zahlen. Ein Fixpunkt ist eine Lösung von $F_w(N)=N$. Die kürzeste Rückkehr eines vorgegebenen $N$ ist das Minimum der Längen aller solchen nichtleeren Wörter, mit Wert $+\infty$ bei leerer Lösungsmenge.

**Modell II** ist die deterministische Abbildung $C$ auf positiven ganzen Zahlen. Bei ungeradem Eingang ist nur $G$, bei geradem nur $H$ erlaubt. Ab einem ungeraden $x_0=N$ bezeichnet

$$
a_i=v_2(3x_i+1),\qquad x_{i+1}=U(x_i)=\frac{3x_i+1}{2^{a_i}}
$$

einen ungeraden Schritt samt allen folgenden Halbierungen. Die Bewertung $v_2$ zählt die Zweierfaktoren des vollständigen Ergebnisses. Mit $S_j=\sum_{i<j}a_i$, $S_0=0$ gilt $x_j=C^{j+S_j}(N)$. Für eine Periode unter $U$ sind $k$ und $A=S_k$ die Anzahlen der beiden Grundoperationen unter $C$.

Ein gerader Start sinkt sofort. Sein Erreichen einer Schleife ist von seiner eigenen Wiederkehr zu unterscheiden. Zur Prüfung einer Rückkehr kann man einen geraden Start bis zum ersten ungeraden Wert halbieren. Eine geschlossene Bahn dieses ungeraden Werts muss den gegebenen geraden Start beim Wiedereinfügen der Halbierungen tatsächlich enthalten. In Modell II ist das Zyklusminimum immer ungerade. Die Stellenzahl des **Minimums** ist höchstens so groß wie die jedes anderen Punktes derselben Periode und kann kleiner sein.

## 2. Modell I · Alle freien Wörter

### Satz D1. Affine Formel und positive Fixpunkte

Für $k\ge1$ sei $t_j$ die Zahl der vor dem $(j+1)$-ten $G$ ausgeführten Halbierungen. Alle Wörter werden eindeutig durch $A$ und

$$
0\le t_0\le t_1\le\cdots\le t_{k-1}\le A
$$

beschrieben. Führende und abschließende Halbierungen sind eingeschlossen. Beim Mitführen des Nenners $2^h$ erhöht $H$ den Exponenten $h$ um 1, während $G$ den bisherigen Zähler verdreifacht und $2^h$ addiert. Folglich

$$
B_{\rm frei}(w)=\sum_{j=0}^{k-1}3^{k-1-j}2^{t_j},\qquad
F_w(x)=\frac{3^k x+B_{\rm frei}(w)}{2^A},\qquad
\beta(w)=2^{-A}B_{\rm frei}(w).
$$

Für $D=2^A-3^k>0$ ist $N_w=B_{\rm frei}(w)/D$ der einzige positive Fixpunkt. Bei $D<0$ gibt es keinen positiven Fixpunkt. $D=0$ ist bei $k\ge1$ unmöglich. Reine Halbierungswörter positiver Länge haben ebenfalls keinen positiven Fixpunkt. Damit ist die Prüfung für jedes konkrete $N$ und jede vorgegebene Länge endlich. Ohne Längengrenze folgt daraus kein Abbruch im Nichtexistenzfall.

Aus $1\le2^{t_j}\le2^A$ erhält man die scharfen Grenzen

$$
\frac{3^k-1}{2}\le B_{\rm frei}\le 2^A\frac{3^k-1}{2}.
$$

Sie werden durch alle $G$ vor bzw. nach allen $H$ erreicht. Bei jedem positiven Fixpunkt, auch fern des Minimums, folgt wegen $2^A/D=1+3^k/D\le1+3^k$

$$
2N_w\le 3^{2k}-1,\qquad
k\ge\left\lceil\tfrac12\log_3(2N_w+1)\right\rceil,\qquad
A\ge\lfloor k\log_2 3\rfloor+1.
$$

Feste Längen können also keine beliebig großen positiven Fixpunkte erzeugen. Aber auch unbeschränkte Länge garantiert für ein vorgeschriebenes $N$ keine Lösung. Da $B_{\rm frei}\equiv2^{t_{k-1}}\not\equiv0\pmod3$ und $\gcd(D,6)=1$, kann insbesondere kein positives ganzzahliges Vielfaches von 3 zurückkehren.

### Was die Freiheit der Halbierungen tatsächlich erlaubt

Ein ganzzahliger Start, der im freien Modell ganzzahlig zurückkehrt, hat ausschließlich ganzzahlige Zwischenwerte. Nach der ersten Halbierung einer ungeraden Zahl entstünde ein gekürzter Nenner $2^s$ mit $s\ge1$. Auf $p/2^s$ mit ungeradem $p$ liefert $G$ den ungeraden Zähler $3p+2^s$ und $H$ vergrößert den Nenner. Der Nenner könnte nie wieder verschwinden. Die verbleibende Freiheit besteht bei ganzzahligen Rückkehrbahnen also in der Anwendung von $G$ auch bei geradem Eingang.

**Verschiedene universelle Minima.**

- Die kürzeste positive Rückkehr hat Länge 3. Denn $k\ge1$ verlangt $A\ge2$ und $GHH$ schließt bei 1. Die Rotationen beginnen bei 4 und 2.
- Für einen anderen positiven rationalen Zyklus genügen vier Schritte. $GH^3$ liefert $1/5\to8/5\to4/5\to2/5\to1/5$. Bei Länge 3 war nur der bekannte Zyklus möglich.
- Schon ein freier positiver Zyklus mit **Minimum größer als 1** braucht mindestens acht Schritte. Bei $k=1$ liegt das Minimum, als Eingang von $G$ gewählt, bei $1/(2^A-3)\le1$. Bei $k=2$ rotiere zu $GH^aGH^b$ mit $a\le b$, $a+b=A\ge4$. Sein Start ist $(3+2^a)/(2^A-9)\le1$, weil $3+2^{\lfloor A/2\rfloor}\le2^A-9$ ab $A=4$ gilt. Bei 4 gilt Gleichheit, danach wächst die rechte Seite in jedem Schritt stärker. Bei $k\ge3$ ist $A\ge5$ nötig.
- Die Länge 8 wird sogar ganzzahlig erreicht,

$$
4\xrightarrow{G}13\xrightarrow{G}40\xrightarrow{H}20
\xrightarrow{H}10\xrightarrow{H}5\xrightarrow{G}16
\xrightarrow{H}8\xrightarrow{H}4 .
$$

Dies ist **nur Modell I**. Schon die erste Operation verletzt bei 4 die Paritätsregel. Auch eine kürzere neue ganzzahlige Schleife mit Minimum 1 gibt es nicht. Bei $k=1$ erzwingt die Ganzzahligkeit des Minimums $A=2$. Bei $k=2$ ist Gleichheit im vorigen Vergleich nur bei $a=b=2$ möglich. Es gibt also universelle Mindestlängen, aber keine gemeinsame endliche Rückkehrlänge aller Starts.

## 3. Modell II · Von der Bilanz zur tatsächlichen Periode

Setze $k\ge1$, $a_i\ge1$, $A=S_k$. Im Unterschied zu den freien Wörtern gilt hier bei ungeradem Start und ungeradem Ende $t_j=S_j$, insbesondere $t_0=0$. Das Wort lautet $GH^{a_0}\cdots GH^{a_{k-1}}$. Mit

$$
B_j=\sum_{i<j}3^{j-1-i}2^{S_i},\qquad
B_0=0,\qquad B_{j+1}=3B_j+2^{S_j}
$$

ergibt Induktion über die Blöcke

$$
2^{S_j}x_j=3^jN+B_j,\qquad
\Delta_k=2^A(x_k-N)=B_k-DN,\qquad D=2^A-3^k. \tag{1}
$$

Für offene Abschnitte ist dies zunächst die formale Verkettung. Die tatsächliche Ausführung ab einem gegebenen ungeraden $N$ ist genau äquivalent zu

$$
3^kN+B_k\equiv2^A\pmod{2^{A+1}}. \tag{2}
$$

Der ungerade Endquotient macht die Bedingung notwendig. Rückwärts folgt für $Z_j=3^jN+B_j$ aus $3Z_j=Z_{j+1}-2^{S_j}$ und $v_2(Z_{j+1})=S_{j+1}>S_j$ genau $v_2(Z_j)=S_j$. Damit stimmen alle Bewertungen. Jedes Wort besitzt genau eine Startklasse modulo $2^{A+1}$, da $3^k$ ungerade ist. Wie in [Versuch A, Lemma 4](BEWEISVERSUCH_NICHT_NULL.md#L121-L145) folgt daraus keine freie Wahl des Wortes an einem festen Start.

**Geschlossene Wörter.** Schreibe $B^{(i)}$ für die ganze Summe nach zyklischer Verschiebung um $i$ Stellen. Verdreifachen, Ersetzen des ersten Terms $3^k$ durch $2^A$ und Ausklammern liefert

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)},\qquad
g=\gcd(D,B^{(i)})=\gcd(D,B_k).
$$

Für diesen Absatz gelte $D>0$. Die Invarianz folgt aus $\gcd(D,6)=1$. Alle Zähler sind positiv und ungerade. Daher schließen die Zahlen $z_i=B^{(i)}/g$ mit der Addition $q=D/g$ exakt unter $3z_i+q=2^{a_i}z_{i+1}$. Die Lösung für $+1$ lautet $z_i/q$. **Genau $q=1$** garantiert die positive ganzzahlige Rückkehr einschließlich aller exakten Halbierungen. Dies ist der Übergang aus [Versuch A, § 6](BEWEISVERSUCH_NICHT_NULL.md#L214-L250) und [Versuch C, C1–C2](BEWEISVERSUCH_NULL_KONSTRUKTION.md#L32-L87).

Ein primitives Wort ist keine mehrfache Kopie eines kürzeren Wortes. Gleiche Rotationszähler würden gleiche $z_i$ und bei festem $q$ durch Determinismus gleiche künftige Exponenten erzeugen. Für primitive Wörter sind die Rotationen daher verschieden. Am kleinsten Zähler liegt das eindeutige Minimum. Bei $q=1,k\ge2$ und primitivem Wort wäre es größer als 1, denn $U(1)=1$.

Eine geschlossene Bahn mit $k$ ungeraden Schritten und Minimum $N$ erfüllt durch Kürzen der Quotienten

$$
3^k<2^A=\prod_{i<k}(3+1/x_i)\le(3+1/N)^k. \tag{3}
$$

Bei einer kleinsten weiteren Periode ist die obere Ungleichung strikt. Für die reine Bilanz belassen wir das geforderte schwache Zeichen. Für einen beliebigen Start darf $N$ auf der rechten Seite nur als untere Schranke aller $G$-Eingaben benutzt werden. Formel (3) gilt in diesem Sinn auch bei freien zyklischen Wörtern.

## 4. Die Menge aller Reihenfolgen

### Satz D2. Extremwerte, Anzahl und Teilbarkeit in Modell II

Ist $A<k$, ist $\mathcal B(k,A)$ leer. Für $A\ge k$ sei die Menge aller **formalen** Zähler bei positiven Exponenten und Summe $A$

$$
\mathcal B(k,A)=
\left\{\sum_{j<k}3^{k-1-j}2^{S_j}:
0=S_0<S_1<\cdots<S_{k-1}<S_k=A\right\}.
$$

Wegen $j\le S_j\le A-k+j$ und des festen $S_0=0$ gilt exakt

$$
\begin{aligned}
\min\mathcal B &= 3^k-2^k,\\
\max\mathcal B &= 3^{k-1}+2^{A-k}(2\cdot3^{k-1}-2^k),\\
\#\mathcal B &= \binom{A-1}{k-1}.
\end{aligned} \tag{4}
$$

*Beweis.* Alle unteren Grenzen werden gleichzeitig erreicht, wenn die $A-k$ zusätzlichen Halbierungen im letzten Block stehen. Für das Maximum stehen alle im ersten. Auswertung der geometrischen Summen gibt (4). Für die Anzahl wählt man die $k-1$ inneren Grenzstellen aus $1,\ldots,A-1$. Verschiedene Auswahlen liefern verschiedene Zähler. An der ersten abweichenden Stelle $j$ kommt die kleinere der beiden Zweierpotenzen nach Abzug des gemeinsamen Anfangs genau einmal mit ungeradem Koeffizienten vor. Alle übrigen Terme sind durch die nächsthöhere Zweierpotenz teilbar. Also ist die Zweierbewertung der Differenz genau $\min(S_j,S'_j)$. $\square$

Für ein gegebenes positives ungerades $N$ und $D>0$ ist $DN\in\mathcal B(k,A)$ somit ein exaktes Rückkehrkriterium. Es gibt höchstens ein passendes Wort. Die Zugehörigkeit kann man ohne Permutationssuche rückwärts aus der Summe lesen. Nach Entfernen von $3^{k-1}$ ist die Zweierbewertung des Restes gerade $S_1$. Subtrahiere $3^{k-2}2^{S_1}$ und fahre entsprechend fort. Jeder vorzeitig nichtpositive Rest, jede Verletzung der strikten Ordnung oder ein von null verschiedener Schlussrest verwirft den Kandidaten. Für $k=1$ ist nur die Summe 1 zulässig. Die Striktheit der Präfixsummen ist für dieses Verfahren wesentlich. In Modell I können gleiche Grenzstellen auftreten.

Alle $B_k$ sind ungerade und $B_k\equiv2^{S_{k-1}}\not\equiv0\pmod3$. Bei $D>0$ ist $B_k/D>1$ genau für $B_k>D$. Ganzzahligkeit ist für jede Primzahlpotenz $p^e$ in $D$ einzeln zu prüfen. Da $p\ge5$, gilt

$$
p^e\mid B_k\iff\sum_{j<k}2^{S_j}3^{-j}\equiv0\pmod{p^e}.
$$

Ein Vergleich mit den Extremwerten entscheidet die dazwischenliegenden Lücken der Menge nicht.

### Satz D3. Was Vertauschungen verändern

Vertausche $a_r=u$ und $a_s=v$ mit $r<s$. Nur $S_j$ für $r<j\le s$ verschieben sich um $v-u$. Daher

$$
B'-B=(2^v-2^u)\sum_{j=r+1}^{s}3^{k-1-j}2^{S_j-u}. \tag{5}
$$

Nach vorn verlegte größere Exponenten erhöhen den Zähler strikt. Für eine feste Multimenge ist die aufsteigende Anordnung minimal und die absteigende maximal. Bei Nachbarn vereinfacht sich (5) zu $3^{k-2-r}2^{S_r}(2^v-2^u)$. Für denselben positiven Nenner $D$ ändert sich der formale Fixpunkt um $(B'-B)/D$. Bei zyklischer Rotation bleibt dagegen der gekürzte Nenner erhalten.

**Gemeinsamer Teiler der Unterschiede.** Bei mindestens zwei verschiedenen Exponenten einer festen Multimenge sei $m=\min a_i$ und $b$ der ggT aller von null verschiedenen Abstände $|a_i-a_j|$. Dann ist der ggT aller Zählerdifferenzen über sämtliche Permutationen exakt

$$
2^m(2^b-1). \tag{6}
$$

Jede Nachbarvertauschung ist nach (5) durch diese Zahl teilbar und Nachbarvertauschungen erzeugen jede Permutation. Vertauscht man am Anfang $m$ mit einem größeren Exponenten, hat die Differenz genau die Zweierbewertung $m$. Vertauscht man an den letzten beiden Stellen beliebige verschiedene Werte $u,v$, hat die Differenz den ungeraden Anteil $2^{|u-v|}-1$. Der ggT dieser ungeraden Teile ist $2^b-1$. Dies folgt aus dem euklidischen Algorithmus durch $2^r-1-2^{r-s}(2^s-1)=2^{r-s}-1$ für $r\ge s$. Damit ist auch die umgekehrte Teilbarkeit gezeigt.

Über die **gesamte** Menge $\mathcal B(k,A)$ für $k\ge2,A>k$ ist der ggT aller Differenzen dagegen genau 2. Alle Differenzen sind gerade. Vom minimalen Wort aus kann man die letzte innere Grenze um 1 erhöhen, was die Differenz $2^{k-1}$ ergibt. Außerdem lassen sich zwei Wörter mit identischen späteren Grenzen und $S_1=1$ bzw. 2 wählen, etwa $S_j=j+1$ für $2\le j<k$. Ihre Differenz ist $2\cdot3^{k-2}$. Der ggT beider ist 2. Kein ungerader Teiler $>1$ liefert daher für diese ganze Menge einen einzigen gemeinsamen Zählerrest. Das beweist keineswegs, dass der Rest 0 vorkommt.

**Kontrolle.** Für $(k,A)=(3,5)$ gilt $D=5$ und die vollständige Menge lautet $\{19,23,29,31,37,49\}$. Die Wörter $(1,1,3)$ und $(1,2,2)$ haben mit $19/5$ bzw. $23/5$ verschiedene rationale Minima. Kein Zähler der Menge ist durch 5 teilbar. Die freie ganzzahlige Schleife aus § 2 benutzt bei denselben Anzahlen das Wort $(0,3,2)$ mit Zähler 20. Die fehlende Halbierung nach dem ersten $G$ macht den Unterschied.

## 5. Die reine Bilanz nach Stellenzahl

Setze $\alpha=\log_2 3$. Diese Zahl ist irrational, da positive Zweier- und Dreierpotenzen nicht gleich sein können. Für eine beliebige reelle Mindestschwelle $n>1$ sei

$$
\beta_n=\log_2(3+1/n),\qquad
K_B(n)=\min\{k\ge1:\exists A\in\mathbb Z,\ \alpha<A/k\le\beta_n\}.
$$

Für die vom Auftrag verlangte **reine** Bilanz zählen nur die Stellenzahl, Ungeradheit und $N>1$. Da $3+1/N$ mit $N$ fällt, genügt der kleinste zulässige Klassenwert

$$
n_d=\max(3,10^{d-1}+1),\qquad K_{\rm Bilanz}(d)=K_B(n_d),\qquad d\ge1. \tag{7}
$$

Eine weitere Einschränkung auf tatsächliche Zyklusminima würde die gesuchte Existenz bereits voraussetzen. Zusätzliche bewiesene Restklassenfilter sind getrennt möglich. So gilt für ein anderes Minimum $N\equiv3\pmod4$ wegen $U(N)>N$ und $3\nmid N$ wegen des Vorgängers, also $N\ge7$. Verwendet man bereits $n_1=7$, erhält man 5 statt 3. Die Definition (7) verwendet bewusst nur die angegebenen Bilanzbedingungen.

### Satz D4. Existenz, Wachstum und ganzzahlige Grenzen

Für festes $k$ genügt $a_*(k)=\lfloor k\alpha\rfloor+1$, genau die Bitlänge von $3^k$. Dieser kleinste mögliche Exponent minimiert zugleich die linke Seite der zweiten Prüfung

$$
3^k<2^{a_*},\qquad 2^{a_*}n^k\le(3n+1)^k. \tag{8}
$$

Weil $a_*(k)$ streng mit $k$ wächst, ist $K_B(n)+a_*(K_B(n))$ auch das Minimum der gewöhnlichen Operationszahl innerhalb dieser Bilanz. Für den einzelnen Kandidaten ist die zulässige Schwelle $n\le1/(2^{A/k}-3)$.

Für ganzes $n>1$ gilt $K_B(n)\le3n$. Denn $(1+1/(3n))^{3n}\ge2$ nach der binomischen Formel und $2^{a_*(k)}<2\cdot3^k$. Notwendig für jedes passende Paar sind

$$
0<\frac Ak-\alpha\le\log_2(1+1/(3n))<\frac1{3n\ln2},
\qquad (3n+1)D\le k\,2^A. \tag{9}
$$

Die erste Abschätzung folgt aus $\ln(1+t)<t$ für $t>0$. Für die zweite gilt $D/2^A\le1-(1-1/(3n+1))^k\le k/(3n+1)$ nach Bernoulli. Das ist der rein ganzzahlige Vorfilter des Programms.

Bei $n\ge3$ ist $k=1$ unmöglich. Für $k\ge2$ gilt $A\ge4$ und deshalb $D\equiv5$ oder $7\pmod8$, also $D\ge5$. Division von (9) durch $D$ ergibt

$$
k(3^k+5)\ \ge\ 5(3n+1). \tag{10}
$$

Insbesondere ist $K_{\rm Bilanz}(d)$ monoton nicht fallend und unbeschränkt. Monotonie folgt aus den verschachtelten Intervallen. Bei jedem festen $k$ ist nach (10) nur eine beschränkte Zahl von Stellen möglich. Sogar $K_{\rm Bilanz}(d)\ge(\ln10/\ln3)d-O(\log d)$ folgt direkt. Für $k\ge3d$ ist dies klar, sonst ist $3^k+5\le2\cdot3^k$ und $6d\,3^k\ge15\cdot10^{d-1}$.

**Explizite lineare Schranke.** Für alle $d\ge1$ gilt $K_{\rm Bilanz}(d)\ge2d+1$. Für $d=1,\ldots,5$ folgt dies aus den Zertifikaten in § 7, für $6\le d\le63$ schon aus $K_B(100001)=971$ und Monotonie. Wäre $d\ge64$ und $k\le2d$, dann

$$
k(3^k+5)\le4d\,9^d<15\cdot10^{d-1}.
$$

Die letzte Ungleichung gilt bei 64 durch $4\cdot64\cdot9^{64}<15\cdot10^{63}$ und bleibt erhalten, weil $d(9/10)^d$ ab dann abnimmt. Das widerspricht (10).

**Sprünge.** Verschiedene Brüche $A/k,A'/k'$ im selben Intervall haben Abstand mindestens $1/(kk')$. Nach (9) gilt also $kk'>3n\ln2>2n$, wobei $\ln2>2/3$ etwa aus der strikten Konvexität von $1/x$ auf $[1,2]$ und der Tangente bei $3/2$ folgt. Bei einem echten Sprung von $d$ auf $d+1$ liegen beide minimalen Quotienten im alten Intervall und sind verschieden. Daher übersteigt der neue Nenner $\sqrt{2n_d}$. Das ist eine Aussage über Sprünge. Striktes Wachstum bei jedem Übergang wird hier nicht vorausgesetzt.

## 6. Die günstigste Reihenfolge bei festem Verhältnis

### Satz D5. Das größte erreichbare rationale Minimum

Sei $2^A>3^k$ und $\rho=A/k$. Definiere

$$
F(k,A)=\sum_{j=0}^{k-1}3^{k-1-j}2^{\lfloor jA/k\rfloor},
\qquad X(\rho)=\frac{F(k,A)}{2^A-3^k}.
$$

Dann ist $X(\rho)$ das **größte Zyklusminimum**, das bei diesen Anzahlen in Modell I möglich ist. Es wird sogar mit lauter positiven Exponenten erreicht. Für Modell II ist es eine obere Schranke für das Minimum.

*Beweis.* In einem freien geschlossenen Wort liegt das Minimum bei einer Eingabe von $G$, da $H$ stets verkleinert. Schreibe zyklisch $GH^{a_i}$, jetzt auch mit $a_i=0$. Das Minimum ist $\min_i B^{(i)}/D$. Die Zwischenschritte der Halbierungsblöcke sind mindestens so groß wie das Blockende. Setze $S_{i+k}=S_i+A$. Die Zahlen $kS_i-iA$ sind periodisch. Beginne an einer Stelle $t$, an der sie maximal sind. Für jedes $j$ gilt dann

$$
S_{t+j}-S_t\le\lfloor jA/k\rfloor.
$$

Also ist mindestens ein Rotationszähler höchstens $F(k,A)$. Umgekehrt wähle

$$
a_i^*=\lfloor(i+1)\rho\rfloor-\lfloor i\rho\rfloor . \tag{11}
$$

Wegen $\rho>\alpha>1$ sind alle Einträge positiv. Jede Rotation hat Anfangssummen $\lfloor(t+j)\rho\rfloor-\lfloor t\rho\rfloor\ge\lfloor j\rho\rfloor$. Die Rotation ab 0 erreicht Gleichheit für alle $j$. Damit ist ihr kleinster Zähler genau $F$. Bei Gleichheit im ersten Teil muss jede einzelne Präfixschranke der gewählten Rotation scharf sein, da die Gewichte strikt positiv sind. Das extremale Wort ist also bis auf Rotation eindeutig. $\square$

**Einordnung.** Die Optimierung für positive Exponenten entspricht Halbeisen und Hungerbühler, [*Optimal Bounds for the Length of Rational Collatz Cycles*, § 2, Gl. (5), § 3, Lemma 5 und Korollar 1, PDF-S. 3–6](https://people.math.ethz.ch/~halorenz/publications/pdf/collatz.pdf#page=5). Dort bündelt ein ungerader Schritt $G$ mit der ersten Halbierung. Ihre binäre Wortlänge ist hier $A$, ihre Zahl der Einsen ist $k$, die Zahl unserer Grundoperationen ist $A+k$. Die obige Herleitung umfasst direkt auch freie Nullabstände zwischen zwei Anwendungen von $G$. Die Optimierung ist kein Prioritätsanspruch.

### Satz D6. Der Abstand zur ganzzahligen Lösung

Kein Extremalwort (11) mit einer anderen positiven ganzzahligen Periode ist möglich. Bei $g_0=\gcd(A,k)>1$ wiederholt es das Wort mit Parametern $A/g_0,k/g_0$. Die affine Abbildung dieses Grundwortes ist streng wachsend und kann nur bei einem eigenen Fixpunkt nach mehreren Anwendungen zurückkehren. Es genügt also der teilerfremde Fall. Bei Grundlänge 1 verlangt Ganzzahligkeit den Exponenten 2.

Bei $k\ge2$ und $\gcd(A,k)=1$ wähle $tA\equiv1\pmod k$. Die Präfixsummen der Rotation um $t$ sind $\lfloor(jA+1)/k\rfloor$. Unter $1\le j<k$ erhöht sich genau eine Summe um 1, denn die Reste $jA$ durchlaufen alle Nichtnullklassen. Die Differenz der Zähler ist $3^{k-1-j}2^{\lfloor jA/k\rfloor}$. Jeder gemeinsame Teiler von $D$ und $F$ müsste nach § 3 diesen Unterschied teilen, also ist er 1. Wegen $D\ge5$ ergibt sich keine Ganzzahligkeit. Das ist der hier benötigte Fall von [Versuch C, Satz C6](BEWEISVERSUCH_NULL_KONSTRUKTION.md#L235-L257).

**Quantitative Lücke für Modell II.** Bei jeder weiteren ganzzahligen Collatz-Periode muss in der Rotation aus dem ersten Teil von D5 mindestens ein echter Präfixwert unter der Schranke liegen. Sei $j$ die erste solche Stelle. Weil die Exponenten positiv sind, ist der $j$-te Zuwachs der Bodenfolge mindestens 2. Der Verlust in diesem Summanden beträgt mindestens

$$
3^{k-1-j}2^{\lfloor j\rho\rfloor-1}
\ \ge\ 3^{k-1-j}2^{\lfloor(j-1)\rho\rfloor+1}
\ >\ 3^{k-2}.
$$

Die letzte Ungleichung benutzt $2^{\lfloor(j-1)\rho\rfloor+1}>3^{j-1}$. Die Rotation mit kleinstem Zähler kann nur noch kleiner sein. Somit gilt am Minimum $N$ einer weiteren positiven Periode in Modell II

$$
\boxed{DN\le F(k,A)-3^{k-2}-1.} \tag{12}
$$

Ob ein kleinerer Zähler durch $D$ teilbar ist, entscheidet (12) im Allgemeinen nicht. Die Forderung $a_i\ge1$ ist wesentlich. In Modell I hat die freie Schleife $(0,3,2)$ aus § 2 den Wert $DN=20$, während (12) höchstens $23-3-1=19$ erlauben würde. Ohne die positiven Mindestabstände bleibt für ein vom Extremalwort verschiedenes Muster bis auf Rotation zumindest der Verlust $3^{k-1-j}2^{\lfloor j\rho\rfloor-1}>3^{k-1}/4$ an einer abweichenden Stelle. Der größere Verlust in (12) nutzt die Paritätsregel.

### Satz D7. Eine schärfere Längenfunktion

Die Schreibweise $X(\rho)$ ist wohldefiniert. Aus Umkehr der Summationsrichtung und anschließender geometrischer Entwicklung folgt

$$
X(\rho)=
\frac{\sum_{i=1}^{k}3^{i-1}2^{-\lceil i\rho\rceil}}{1-3^k/2^A}
=\sum_{i=1}^{\infty}3^{i-1}2^{-\lceil i\rho\rceil}. \tag{13}
$$

Tatsächlich ist $\lceil(i+k)\rho\rceil=\lceil i\rho\rceil+A$. Die Reihe konvergiert für $\rho>\alpha$ und sinkt streng mit $\rho$, weil jeder Summand nicht zunimmt und für genügend große $i$ eine strikte Abnahme eintritt. Folglich ist bei festem $k$ wieder $A=a_*(k)$ optimal.

Definiere für $n>1$

$$
K_R(n)=\min\{k\ge1: X(a_*(k)/k)\ge n\},\qquad
K_{\rm Rhythmus}(d)=K_R(n_d). \tag{14}
$$

Dies ist die exakte Mindestzahl von $G$ für **irgendeine freie rationale Schleife mit Minimum mindestens $n$**. Die gewöhnliche Mindestlänge ist $K_R(n)+a_*(K_R(n))$. Ein Anfang exakt bei $n$ wird nicht verlangt. Die Grenze ist auch notwendig für jede ganzzahlige Collatz-Periode mit Minimum mindestens $n$.

**Existenz.** Bei $A=a_*(k)$ hat man $D<3^k$ und $2^{\lfloor j\rho\rfloor}>3^j/2$. Es folgt $X(\rho)>k/6$. Also genügt für ganzes $n$ spätestens $k=6n$. Wegen (3) gilt $K_B(n)\le K_R(n)$.

**Vergleich beider Grenzen.** Sogar

$$
K_B(n)\le K_R(n)\le K_B(\lceil3n/2\rceil). \tag{15}
$$

Zum Beweis setze $k=K_B(\lceil3n/2\rceil)$, $A=a_*(k)$, $\lambda=2^{A/k}/3$, $R=\lambda^k\in(1,2)$. Es gilt $\lambda-1\le2/(9n)$. Schreibe $w_i=\lambda^i2^{-\{iA/k\}}$, wobei die Klammern den Bruchteil bezeichnen. Dann ist $F/3^k=\frac13\sum_{i<k}w_i$. Für $0<i<k$ addieren sich die Bruchteile bei $i,k-i$ zu 0 oder 1. Damit $w_iw_{k-i}\ge R/2$ und

$$
w_i+w_{k-i}\ge\sqrt{2R}>
\frac23(1+R)\ge\frac23(\lambda^i+\lambda^{k-i}).
$$

Die mittlere Ungleichung folgt aus $18R-4(1+R)^2=2(2R-1)(2-R)>0$, die letzte aus $(\lambda^i-1)(\lambda^{k-i}-1)\ge0$. Summiere über $1\le i<k$ und halbiere, sodass auch bei geradem $k$ der mittlere Index richtig zählt. Mit $w_0=1$ folgt

$$
\frac F{3^k}>\frac29\sum_{i<k}\lambda^i
\ge n(\lambda-1)\sum_{i<k}\lambda^i
=n(R-1)=\frac{nD}{3^k}.
$$

Dies beweist (15). Beide Grenzen steigen im Sinn nicht fallender, unbeschränkter Funktionen. Ihre Abweichung ist durch Bilanzrechnungen bei zwei verschiedenen Mindestwerten kontrollierbar.

## 7. Exakte Werte und Zertifikate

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

Beide Klammern sind positive ganze Zahlen. Der Bruch $(p+r)/(q+s)$ erfüllt jeweils die Prüfung (8) bzw. (14) und erreicht damit das Minimum. Beispiel für vier Stellen und die schärfere Grenze ist $(84+65)/(53+41)=149/94$. Die obere Nachbarin $65/41$ scheitert mit $\lfloor X\rfloor=867$.

**Abgleich mit dem Repository.** Im Ausgangsstand [b3cceaf](https://github.com/Clickybunty/Collatz/tree/b3cceaf2727b5cf5c77e7ad6f9a76a748b9f8d2a) war keine eigene Tabelle für zwei bis acht Stellen auffindbar. Die Werte sind deshalb unabhängig bestimmt. Der [frühere Prüfbericht, § 4](PRUEFBERICHT_PLUS_EINS.md#L119-L154) setzt nach einer endlichen Vorprüfung die besondere Schwelle 50001 ein. Beide hier definierten Tests ergeben dafür $(k,A)=(306,485)$ und $L=791$. Das bestätigt die dortige Bilanzrechnung. Die frühere Aufzählung von Starts wird hier weder wiederholt noch als Voraussetzung der Stellentabelle benutzt. Die in [§ 5 desselben Berichts](PRUEFBERICHT_PLUS_EINS.md#L190-L223) betrachtete Nähe zu $2N$ ist ein anderes Kriterium.

## 8. Tatsächlicher Abstieg und theoretische Rückkehr

### Vier verschiedene Größen in Modell II

Für ungerades $N>1$ definiere mit $\min\varnothing=+\infty$

$$
\begin{aligned}
K_{\rm Abstieg}(N)&=\min\{j\ge1:U^j(N)<N\},\\
T_1(N)&=\min\{t\ge0:C^t(N)=1\},\\
T_{\rm zurück}(N)&=\min\{t\ge1:C^t(N)=N\},\\
M_T(N)&=\max_{0\le t\le T}C^t(N)\quad(T\text{ endlich}).
\end{aligned}
$$

Der erste Abstieg zählt die Zahl der ungeraden Schritte. Eine Unterschreitung während des letzten Halbierungsblocks liegt spätestens an dessen ungeradem Ende vor. Die gewöhnliche Zeit der allerersten Unterschreitung kann kürzer als die Zeit bis zum Blockende sein. Für einen geraden Start über 1 genügt eine Halbierung, also null Anwendungen von $G$. Die anderen drei Größen sind auch für gerade Starts definiert. Ein Start am Minimum eines Zyklus hätte $K_{\rm Abstieg}=+\infty$ und endliche Rückkehrzeit.

### Satz D8. Wann der erste reine Potenzvergleich entscheidet

Definiere $\tau(N)=\min\{j\ge1:2^{S_j}>3^j\}$ entlang der **tatsächlichen** Bahn. Nach (1) ist $\tau(N)\le K_{\rm Abstieg}(N)$. Für jedes $N\ge n>1$ mit $N$ ungerade gilt stärker

$$
\boxed{\tau(N)<K_R(n)\quad\Longrightarrow\quad
K_{\rm Abstieg}(N)=\tau(N).} \tag{16}
$$

*Beweis.* Sei $j=\tau(N)<K_R(n)$. Für $0<i<j$ ist $x_i>N$, da der reine Faktor dort größer als 1 ist. Angenommen, auch $x_j\ge N$. Das tatsächlich durchlaufene Wort hat $D_j=2^{S_j}-3^j>0$. Es besitzt den rationalen Fixpunkt $Y=B_j/D_j\ge N$ nach (1). Führe dieselbe Operationsfolge jetzt **in Modell I** ab $Y$ aus. An jeder Zwischenposition $i$ unter den ungeraden Blöcken ist der formale Wert

$$
y_i=x_i+\frac{3^i}{2^{S_i}}(Y-N)\ge N.
$$

Auch die übrigen Zwischenwerte liegen mindestens bei $N$, weil sie durch Halbieren bis zum Blockende fallen. Damit gäbe es eine rationale geschlossene Bahn mit Minimum mindestens $n$ und nur $j$ Anwendungen von $G$. Das widerspricht (14). Also $x_j<N$. $\square$

Wegen (15) folgt für alle ungeraden Starts der Stellenklasse $d$ die **Äquivalenz**

$$
K_{\rm Abstieg}(N)<K_{\rm Bilanz}(d)
\quad\Longleftrightarrow\quad
\exists\,1\le j<K_{\rm Bilanz}(d):\ 2^{S_j}>3^j. \tag{17}
$$

Auch mit $K_{\rm Rhythmus}(d)$ an beiden Stellen gilt diese Äquivalenz. Ein hypothetisches Zyklusminimum müsste daher für **jede** Länge $1\le j<K_R(n_d)$ die Bedingung $S_j\le\lfloor j\alpha\rfloor$ erfüllen. Diese anfängliche Einschränkung folgt ohne Annahme eines festen Rhythmus.

Die Unterscheidung zwischen erster Unterschreitung und erstem reinen Koeffizienten unter 1 findet sich für die Abbildung mit zusammengefasstem ersten Halbierungsschritt bei Rozier und Terracol, [*Paradoxical behavior in Collatz sequences*, Definition 1.2, S. 3](https://arxiv.org/pdf/2502.00948#page=3). Dort wird die Zeit in Einzelschritten dieser Variante gezählt. Hier vergleichen wir **Blockindizes** bis zu einer ausdrücklich begrenzten Schwelle. Wir behaupten keine unbedingte Gleichheit aller Abstiegszeiten.

**Wie viele Anordnungen bestehen diesen Präfixtest?** Setze $k=K_B(n)$ oder $k=K_R(n)$ und $A=a_*(k)$. In beiden Fällen ist $\gcd(k,A)=1$, da sonst Kürzen einen kleineren zulässigen Nenner liefert. Für $0<j<k$ gilt $\lfloor j\alpha\rfloor=\lfloor jA/k\rfloor$. Sonst läge ein Bruch mit Nenner $j$ zwischen $\alpha$ und $A/k$ und wäre nach der jeweiligen Monotonie ebenfalls zulässig.

Folglich bestehen **genau** $\binom{A-1}{k-1}/k$ positive Exponentenwörter dieser Summen den Test $2^{S_j}<3^j$ für alle $0<j<k$. Denn die $k$ Zahlen $kS_i-iA$ für $0\le i<k$ sind schon modulo $k$ verschieden. Genau die Rotation ab ihrem eindeutigen Maximum hat alle echten Präfixabweichungen negativ. Wegen Teilerfremdheit hat jede Rotationsklasse genau $k$ Elemente. Die Zählung betrifft formale Anordnungen. Am vorgegebenen ganzzahligen Start greift weiterhin (2), und für die Rückkehr fehlt noch (1) mit $\Delta_k=0$.

### Gegenfälle zur vorgeschlagenen Frist

Die Tabelle zählt bis zum ersten ungeraden Endwert unter dem Start. Die Spitze enthält auch die geraden Werte.

| $N$ | $K_{\rm Bilanz}(d)$ | $K_{\rm Rhythmus}(d)$ | $K_{\rm Abstieg}$ | Halbierungen | Endwert | Spitze unter $C$ |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | 3 | 3 | 4 | 7 | 5 | 52 |
| 31 | 5 | 5 | 35 | 56 | 23 | 9232 |
| 703 | 17 | 17 | 51 | 83 | 157 | 250504 |
| 1407 | 41 | 94 | 51 | 84 | 157 | 250504 |
| 2111 | 41 | 94 | 50 | 83 | 157 | 250504 |

Bei 31 genügt bereits die direkte Gegenrechnung $31\to47\to71\to107\to161\to121$ mit Exponenten $1,1,1,1,2$. Die ersten fünf Schritte bleiben über 31. Auch für die **individuelle** Schwelle 31 ist $K_B(31)=5$. Der Bruch $8/5$ genügt, denn $3^5(1+1/93)^5>243+1215/93>256$ und die Nachbarn $3/2,5/3$ schließen kleinere Nenner aus. Dagegen ist $K_R(31)=17$ durch $X(8/5)=319/13<31$, die Nachbarn $19/12,8/5$ und $\lfloor X(27/17)\rfloor=108$. Die tatsächlichen 35 Schritte widerlegen auch diese schärfere Frist. Die Gegenfälle haben eine echte Unterschreitung. Sie widerlegen keinen Zyklenausschluss und keine Collatz-Vermutung.

**Warum ein fester Anfangsrhythmus keine obere Schranke liefert.** Für jedes $m\ge1$ hat $N=2^{m+1}-1$ die ersten $m$ ungeraden Werte nach dem Start $x_j=3^j2^{m+1-j}-1$, $1\le j\le m$. Einsetzen ergibt jeweils genau eine Halbierung und einen strikten Anstieg. Es gibt keine startunabhängige endliche Abstiegsfrist. Dieses Beispiel allein sagt nichts über eine mit $d$ wachsende Frist aus.

### Satz D9. Wie groß der Anteil der Ausnahmen sein kann

Eine allgemeine Alternative zur widerlegten Aussage ist eine **bewiesene Häufigkeitsgrenze**. Für $d\ge3$ setze $m=\lfloor2d/5\rfloor$, $I_d=[10^{d-1},10^d)$ und $W_d=9\cdot10^{d-1}$. Die Anzahl ungerader Starts aus $I_d$ mit $K_{\rm Abstieg}(N)\ge K_{\rm Bilanz}(d)$ ist kleiner als

$$
\left(\frac{W_d}{32^m}+1\right)29^m . \tag{18}
$$

*Beweis.* Aus $5m\le2d<K_{\rm Bilanz}(d)$ und (17) folgt für jeden solchen Start $2^{S_j}<3^j$ für $1\le j\le5m$. Verwende $T(x)=H(x)$ für gerade und $T(x)=H(G(x))$ für ungerade Eingaben. Die ungeraden Eingaben von $T$ stehen an den Zeitpunkten $S_i$. Sind unter den ersten $5m$ Eingaben genau $u$ ungerade, so ist $1\le u\le5m$ und der nächste ungerade Zeitpunkt $S_u\ge5m$. Daher

$$
3^u>2^{S_u}\ge32^m>27^m,\qquad u>3m .
$$

Bei gleichem Paritätswort der $5m$ Eingaben haben zwei Starts $x,x'$ die Differenzgleichung $2^{5m}(T^{5m}(x)-T^{5m}(x'))=3^u(x-x')$, da sich die additiven Terme aufheben. Somit kommt jedes Paritätswort in jedem Abschnitt von $32^m$ aufeinanderfolgenden ganzen Zahlen höchstens einmal vor. Die Anzahl der in Frage kommenden Wörter ist nach dem binomischen Satz höchstens

$$
\sum_{u>3m}^{5m}\binom{5m}{u}
\le(2/3)^{3m}(1+3/2)^{5m}
=(3125/108)^m<29^m.
$$

Decke $I_d$ durch höchstens $W_d/32^m+1$ solche Abschnitte ab. Das ergibt (18). $\square$

Unter den $W_d/2$ ungeraden Starts ist der Anteil somit kleiner als $2(29/32)^m+2\cdot29^m/W_d$. Beide Summanden gehen gegen null, da $32^m\le4^d$. Dies überträgt das Argument von [Versuch B, Folgerung B8](BEWEISVERSUCH_UNBESCHRAENKT.md#L272-L277) auf die Stellenklassen und die hier definierte Frist. Es wird keine mittlere Sprungrate vorausgesetzt. Auch ein verschwindender Anteil lässt einzelne außergewöhnliche Bahnen zu.

## 9. Die additive Asymmetrie und die offene Frage

**Bewiesen.** Nur bei $x=1$ ist $4x-(3x+1)=x-1$ gleich null. Die absolute Addition bleibt 1. Im Zähler von Modell II ist ihr Gewicht an Stelle $i$ genau $3^{k-1-i}2^{S_i}$. Ohne die Addition gäbe es bei nichtleerem Wort keine positive Rückkehr, weil $2^A\ne3^k$. Die Addition ermöglicht gerade den positiven rationalen Fixpunkt bei $D>0$.

Für $h_i=x_i-1$ ergibt $2^{a_i}h_{i+1}=3h_i+4-2^{a_i}$ die zusätzliche Form aus [Versuch C, § 4](BEWEISVERSUCH_NULL_KONSTRUKTION.md#L143-L174),

$$
\Delta_k=
\sum_{i<k}3^{k-1-i}2^{S_i}(4-2^{a_i})-D(N-1).
$$

In Modell II erfordert eine Null bei $N>1,D>0$ mindestens eine Eins unter den Exponenten. Die gemischten Vorzeichen erlauben algebraisch einen Ausgleich. D3 beschreibt die Änderung seiner Gewichtung durch die Reihenfolge. D6 schließt speziell die günstigste Verteilung ganzzahlig aus.

**Widerlegt.** Die Bilanz allein garantiert weder eine geeignete Reihenfolge (§ 7, vier Stellen) noch eine ganzzahlige Rückkehr (§ 4, $k=3,A=5$). Die Behauptung, alle ungeraden Starts unterschritten sich vor der jeweiligen Bilanzgrenze, scheitert in § 8. Ein arithmetisch gültiges freies Wort ist keine automatische Collatz-Bahn (§ 2).

**Offen.** Gibt es ein primitives Wort mit $k\ge2$, positiven Exponenten, $D>0$ und $D\mid B_k$? Nach Rotation müsste sein Minimum $N$ die Schranken (3), (12) und alle Präfixbedingungen aus (16) erfüllen. Zum Ausschluss müsste für jede verbleibende Reihenfolge eine dieser Bedingungen oder die Teilbarkeit selbst scheitern. Die gewachsenen Mindestlängen kollidieren mit keiner hier bewiesenen universellen oberen Schranke für den ersten Abstieg. Die seltenen Ausnahmen aus (18) sind gerade der Bereich, den eine solche Folgerung beherrschen müsste. Selbst ein allgemeiner Zyklenausschluss ließe noch die Beschränktheitsfrage aus Versuch B.

## 10. Reproduktion und Reichweite

Im Projektstamm mit Python 3.13 und Standardbibliothek ausführen. Die Prüfungen benötigen aktivierte Assertions.

```sh
python pruefe_operations_rhythmus.py
```

- [Prüfprogramm](pruefe_operations_rhythmus.py) · Für $d=1,\ldots,8$ sowie die Zusatzschwellen 7, 31 und 50001 prüft es $k$ aufsteigend ab 1 bis zum ersten Rhythmustreffer, mit der bewiesenen Obergrenze $6n$. Es setzt $A$ auf die Bitlänge von $3^k$, verwendet (9) als sicheren Vorfilter und entscheidet durch (8) und die Rekursion für $F$. Alle Rechnungen verwenden ganze Zahlen beliebiger Länge. Der größte tatsächlich erreichte Index ist 12276. Die unabhängigen Nachbarzertifikate prüfen auch die Schwellen $n_d-1$ für $2\le d\le8$.
- Die fünf Beispielstarts in § 8 werden bis zum ersten kleineren ungeraden Wert verfolgt. Eine zusätzliche Gegenfallsuche betrachtet $1023+64j$ mit $0\le j\le17$ bis zum zweiten Start mit mindestens 41 ungeraden Schritten. Die Treffer sind 1407 und 2111. Bei der Auswahl wurden zusätzlich 6171, 2047, 4095, 8191, 3071 und 6143 einzeln auf die gleiche Unterschreitung geprüft. Alle diese Prüfungen enden spätestens nach 200 ungeraden Schritten oder melden einen Fehler. Eine endliche Schranke im Programm bildet keine Beweisprämisse.
- Es wurden keine Stellenklassen von Bahnen vollständig durchsucht. D1–D9 beruhen auf den angegebenen Herleitungen, die wenigen endlichen Zahlenprüfungen sind nachvollziehbar eingegrenzt. Der universelle Satz in § 5 benutzt ausdrücklich die dort genannten endlichen Zertifikate für kleine Stellenzahlen.
