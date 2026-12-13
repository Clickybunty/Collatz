# Ausschluss unbeschränkter Collatz-Bahnen – zweiter algebraischer Beweisversuch

Stevan Menicanin · Ausgangshypothese zur Asymmetrie des $+1$

GPT-6 · Algebraische Ausarbeitung und Gegenprüfung · 13. Dezember 2026

**Ergebnis.** Ein allgemeiner Ausschluss unbeschränkter Bahnen gelingt hier nicht. Bewiesen wird eine Reduktion der offenen Frage. Sämtliche positiven Bahnen sind genau dann beschränkt, wenn bei **jedem** ungeraden Start irgendwann die *tatsächlich angefallenen* Halbierungen im reinen Potenzvergleich überwiegen, also $2^{S_k}>3^k$. Die Addition verschwindet in diesem Kriterium nur deshalb aus der abschließenden Ungleichung, weil sich ihr gesamter relativer Beitrag auf einer hypothetischen unbeschränkten Bahn kontrollieren lässt. Sie bestimmt weiterhin jeden Exponenten.

Der Bericht beweist die Reduktion ohne den in [Versuch A](BEWEISVERSUCH_NICHT_NULL.md) angestrebten Zyklenausschluss. Er benutzt ganze Zahlen, rationale Ungleichungen, endliche Abzählungen und deren geometrische Summen. Es fließen keine Messwerte, Verteilungsannahmen oder empirischen Suchgrenzen ein.

## 1. Drei verschiedene Aussagen

Auf den positiven ganzen Zahlen gelte $C(n)=n/2$ für gerade $n$ und $C(n)=3n+1$ für ungerade $n$. Bei ungeradem $x_0=N$ schreiben wir

$$
a_i=v_2(3x_i+1),\qquad x_{i+1}=U(x_i)=\frac{3x_i+1}{2^{a_i}},
\qquad S_k=\sum_{i=0}^{k-1}a_i,\quad S_0=0 .
$$

Die Bewertung $v_2$ zählt die exakten Halbierungen bis zur nächsten ungeraden Zahl. Ein gerader Start größer als 1 sinkt sofort. Ausgehend von einem ungeraden Start fällt ein zwischenzeitlich erreichter gerader Wert durch die folgenden Halbierungen weiter. Deshalb reicht für die Frage nach einem Abstieg unter $N$ die Beobachtung der ungeraden Werte. Ihre Beschränktheit ist ebenfalls äquivalent zur Beschränktheit der ganzen Bahn, denn zwischen zwei solchen Werten steigt die Bahn höchstens auf $3x_i+1$.

| Kürzel | Präzise Aussage | Status |
|---|---|---|
| A | Kein positiver Zyklus außer $1\to4\to2\to1$ | Hypothese des ersten Versuchs |
| B | Für jedes $n\ge1$ gibt es ein $H(n)$ mit $C^t(n)\le H(n)$ für alle $t\ge0$ | Ziel des Ausschlusses unbeschränkter Bahnen |
| D | Für jedes $n>1$ gibt es ein $t\ge1$ mit $C^t(n)<n$ | Allgemeiner Abstiegssatz |

**Lemma B1.** Für die Collatz-Vermutung $\mathcal C$ gilt

$$
\boxed{\mathcal C\ \Longleftrightarrow\ \mathrm D\quad
\Longleftrightarrow\ (\mathrm A\land\mathrm B).}
$$

*Beweis.* Erreicht $n>1$ die 1, ist es darunter gefallen. Unter D erreicht jeder Start die 1 durch starke Induktion ab 1, da die Bahn einen kleineren positiven Startwert erreicht, für den die Behauptung schon gilt. Bei $\mathcal C$ ist jede Bahn schließlich im bekannten Zyklus, also beschränkt, und kein anderer Zyklus ist möglich. Unter B muss in jeder Bahn ein Wert mindestens zweimal vorkommen. Wegen der eindeutigen Vorschrift stimmen alle späteren Nachfolger überein. Unter A bleibt nur der bekannte Zyklus. $\square$

Eine unbeschränkte Bahn kann keinen Wert wiederholen. Da jede endliche Menge dann nur endlich oft besucht wird, verlässt sie jede feste Schranke endgültig. Sie strebt gegen $+\infty$, auch wenn sie zwischendurch absteigt. Umgekehrt ist eine Bahn mit paarweise verschiedenen Werten in den positiven ganzen Zahlen unbeschränkt.

**Wichtig für die Widerspruchsannahme.** Unter A würde ein ungerader Start $N>1$, der nie unter sich selbst fällt, zwingend eine unbeschränkte Bahn erzeugen. Ohne A kämen auch ein anderer Zyklus oder ein Zulauf zu einem solchen infrage. Umgekehrt hat jede unbeschränkte Bahn ein kleinstes Element, weil jede nichtleere Teilmenge der positiven ganzen Zahlen ein Minimum besitzt. Es ist ungerade, da ein gerades Minimum halbiert würde. Beginnt man dort neu, liegen alle späteren Werte strikt darüber. Nicht jeder ursprüngliche Start einer solchen Bahn müsste diese Eigenschaft haben.

## 2. Zwei exakte Darstellungen desselben Wachstums

Setze

$$
Q_k=\frac{2^{S_k}}{3^k},\quad
P_k=\prod_{i=0}^{k-1}\left(1+\frac1{3x_i}\right),\quad
B_k=\sum_{i=0}^{k-1}3^{k-1-i}2^{S_i}.
$$

Dabei $P_0=Q_0=1$, $B_0=0$. Der Buchstabe $B_k$ bezeichnet eine Summe, der Buchstabe B ohne Index das Beschränktheitsziel.

**Lemma B2.** Durch Multiplikation der einzelnen Quotienten und Kürzen erhält man

$$
\boxed{\frac{x_k}{N}
=\prod_{i=0}^{k-1}\frac{3+1/x_i}{2^{a_i}}
=\frac{P_k}{Q_k}.} \tag{1}
$$

Andererseits gilt $Q_{i+1}x_{i+1}=Q_i x_i+Q_i/3$. Summieren liefert

$$
\boxed{Q_k x_k=NP_k=N+\frac{B_k}{3^k}
=N+\frac13\sum_{i=0}^{k-1}Q_i.} \tag{2}
$$

Insbesondere ist $Q_kx_k$ streng wachsend. Für die Differenz zum Start ergibt sich

$$
\Delta_k=B_k-(2^{S_k}-3^k)N=2^{S_k}(x_k-N).
$$

Für $k\ge1$ haben die drei Vorzeichen nun eine zweite genaue Lesart.

| Wert | Kriterium | Bedeutung |
|---|---|---|
| $\Delta_k>0$ | $Q_k<P_k$ | über dem Start |
| $\Delta_k=0$ | $Q_k=P_k$ | exakte Rückkehr |
| $\Delta_k<0$ | $Q_k>P_k$ | echter Abstieg |

A soll die mittlere Zeile für $N>1$ ausschließen. D verlangt, dass für jeden solchen Start die letzte Zeile irgendwann eintritt. An einer einzelnen Stelle ist $Q_k>1$ nur die Forderung, dass der reine Multiplikationsfaktor $1/Q_k$ kleiner als 1 ist. Für einen Abstieg ist der Vergleich mit $P_k>1$ nötig. Aus (1) wird hier keine Behauptung über die Gleichheit der ersten Zeitpunkte beider Überschreitungen abgeleitet.

Bei dauerhafter Nicht-Unterschreitung gilt für **alle** $k$ zunächst nur

$$
Q_k\le P_k\le\left(1+\frac1{3N}\right)^k,\qquad
\frac{x_k}{N}\le\left(\frac{3+1/N}{2}\right)^k.
$$

Die erste obere Schranke für $P_k$ wächst selbst exponentiell. Eine kleine Einzelkorrektur kann daher durch diese Abschätzung nicht aus der Rechnung entfernt werden.

## 3. Restklassen und Grenzen endlicher Abschnitte

**Lemma B3.** Für ein vorgeschlagenes endliches Exponentenwort $(a_0,\ldots,a_{k-1})$ mit positiven Einträgen gilt

$$
N\text{ realisiert dieses Wort}
\ \Longleftrightarrow\
3^kN+B_k\equiv2^{S_k}\pmod{2^{S_k+1}}. \tag{3}
$$

*Beweis.* Nach (2) muss der Endquotient ungerade sein. Für die Umkehrung definiere $Z_j=3^jN+B_j$. Aus der Kongruenz folgt $v_2(Z_k)=S_k$. Da $Z_{j+1}=3Z_j+2^{S_j}$ und $S_{j+1}>S_j$, ergibt sich rückwärts $v_2(Z_j)=S_j$. Die positiven ungeraden Quotienten $Z_j/2^{S_j}$ erfüllen die gewünschten Schritte. Weil 3 ungerade ist, ergibt sich genau eine Startklasse modulo $2^{S_k+1}$. $\square$

Für $N>1$ ohne Abstieg ist $a_0=1$ nötig, also $N\equiv3\pmod4$. Sonst wäre $U(N)\le(3N+1)/4<N$. Auch $N\equiv3\pmod{16}$ ist unmöglich, weil dann $16\mid9N+5$ und $x_2\le(9N+5)/16<N$. Für $i\ge1$ ist $3\nmid x_i$, denn $2^{a_{i-1}}x_i\equiv1\pmod3$. Beim ersten Start ist das ohne Vorgänger nicht garantiert. Man kann jedoch auf einer unbeschränkten Bahn ab einem beliebig späten Zeitpunkt erneut das Minimum des verbleibenden Teils wählen. Ein solches Minimum ist $7$ oder $11$ modulo 12. Für offene Abschnitte gibt es keine vorgeschriebene letzte Halbierungszahl zurück zum Start.

**Was eine erste Familie von Gegenversuchen zeigt.** Zu jedem $L\ge1$ setze $N=2^{L+1}-1$. Für $0\le j\le L$ gilt

$$
x_j=3^j2^{L+1-j}-1.
$$

Einsetzen zeigt, dass jeder der ersten $L$ Schritte genau eine Halbierung hat und strikt wächst. Bei einem festen Start mit $L$ solchen Schritten gilt dagegen $x_L+1=3^L(N+1)/2^L$, also $2^{L+1}\mid N+1$. Kein positiver Start kann dieses Muster unendlich fortsetzen. Damit scheitert jede universelle feste Frist für den Abstieg, auch wenn ein von $N$ abhängiger Zeitpunkt existieren könnte.

**Übertragung der Invariante aus Versuch A.** Wiederhole sich auf einer injektiven Bahn ab $x_i$ ein Block der Länge $\ell$ mit Halbierungssumme $H$ und gewichteter Summe $b$ genau $m$ Mal hintereinander. Setze $d=2^H-3^\ell$. Für eine Blockanwendung von $x$ nach $y$ folgt aus $2^Hy=3^\ell x+b$

$$
2^H(dy-b)=3^\ell(dx-b).
$$

Nach $m$ Anwendungen ist $2^{mH}(d x_{i+m\ell}-b)=3^{m\ell}(d x_i-b)$. Beide Klammern sind gerade und ungleich null, denn $d,b$ sind ungerade und $dx=b$ ergäbe eine Rückkehr nach einem Block. Wegen der Teilerfremdheit folgt

$$
2^{mH+1}\mid(d x_i-b),\qquad 2^{mH+1}\le |d x_i-b|. \tag{4}
$$

Damit ist jede schließlich periodische Exponentenfolge auf einer unbeschränkten Bahn ausgeschlossen. Bei wechselnden Blöcken ändert sich jedoch die rechte Seite. Das liefert noch keine Schranke für die gesamte Bahn.

## 4. Eine einheitliche Schranke für die Summe der relativen Beiträge

Der folgende Schritt benutzt die Verschiedenheit der Bahnwerte stärker als die bloße Ungleichung $x_i\ge N$. Er setzt **weder A noch eine zufällige Verteilung der Paritäten** voraus.

Betrachte als Hilfsabbildung

$$
T(n)=
\begin{cases}
n/2 & n\text{ gerade},\\
(3n+1)/2 & n\text{ ungerade}.
\end{cases}
$$

Sie überspringt in der $C$-Bahn nur den geraden Wert unmittelbar nach einem ungeraden Schritt. Ab einem ungeraden Start trifft sie jeden ungeraden Wert, und $T^{S_k}(N)=x_k$. Auf einer unbeschränkten Bahn sind sämtliche Werte dieser Teilfolge verschieden. Insbesondere bildet $T^h$ verschiedene ihrer Werte auf verschiedene Endwerte ab. **Diese Injektivität gilt auf der betrachteten Bahn.** Auf allen positiven Zahlen wäre die Behauptung falsch, etwa $T(1)=T(4)=2$.

### Lemma B4. Zählung in einem endlichen Zahlenbereich

Sei $V$ die Wertemenge einer injektiven $T$-Bahn oder die Menge der verschiedenen Werte einer einzigen $T$-Periode. Auf einer Periode ist $T$ eine Permutation. In beiden Fällen gilt für jedes ganze $m\ge1$

$$
\boxed{\#\{n\in V:1\le n\le32^m\}<3\cdot29^m.} \tag{5}
$$

*Beweis.* Setze $h=5m$, sodass $2^h=32^m$. Schreibe zu jedem betrachteten $n$ die Paritäten der $h$ Eingaben $n,T(n),\ldots,T^{h-1}(n)$ auf. Sei $u$ die Zahl der ungeraden Eingaben, an den Positionen $0\le t_0<\cdots<t_{u-1}<h$. Nach jedem Schritt verdoppelt man den gemeinsamen Nenner, bei einer ungeraden Eingabe verdreifacht man zusätzlich den bisherigen Zähler und addiert $2^{t_j}$. Daher gilt

$$
2^hT^h(n)=3^u n+\sum_{j=0}^{u-1}3^{u-1-j}2^{t_j}. \tag{6}
$$

Zwei Starts mit gleichem Paritätswort hätten eine durch $2^h$ teilbare Differenz, denn nach Subtraktion bleibt rechts $3^u(n-n')$. Im Intervall $1\le n\le2^h$ ist jedes Wort also höchstens einmal vertreten.

**Wenig ungerade Eingaben, $u\le3m$.** Die Endwerte sind klein. Wegen $n\le2^h$ und $2^{t_j}\le2^{h-1}$ gilt

$$
T^h(n)\le3^u+\frac{3^u-1}{4}<2\cdot27^m .
$$

Die Endwerte sind positive ganze Zahlen und für verschiedene Starts in $V$ verschieden. Es gibt damit weniger als $2\cdot27^m$ solcher Starts in $V$.

**Viele ungerade Eingaben, $u>3m$.** Hier genügt die Zahl der möglichen Wörter. Aus dem binomischen Satz mit dem Gewicht $3/2$ folgt

$$
\sum_{u=3m+1}^{5m}\binom{5m}{u}
\le (2/3)^{3m}\sum_{u=0}^{5m}\binom{5m}{u}(3/2)^u
=\left(\frac{3125}{108}\right)^m<29^m.
$$

Addition beider Schranken ergibt (5). Die erste Teilzählung nutzt die Injektivität der Endwerte, die zweite die Eindeutigkeit der Paritätswörter im Intervall. $\square$

### Satz B5. Absolute Kontrolle der Korrekturen

Für jede ganze Zahl $s\ge0$ gilt unter denselben Voraussetzungen

$$
\sum_{\substack{n\in V\\ n\ge32^s}}\frac1n
\le 928\left(\frac{29}{32}\right)^s. \tag{7}
$$

*Beweis.* In $32^{m-1}\le n<32^m$ beträgt jeder Kehrwert höchstens $32^{1-m}$. Nach (5) trägt das Intervall höchstens $96(29/32)^m$ bei. Summation über $m\ge s+1$ liefert (7). Der Wert 928 ist eine bequeme rationale Obergrenze, kein Optimalitätsanspruch. $\square$

Insbesondere ist $\sum_{i\ge0}1/x_i\le928$ auf jeder unbeschränkten Bahn. Die Aussage über einen Zyklus zählt jeden Wert nur **einmal**. Bei unendlicher Wiederholung eines Zyklus würde die Kehrwertsumme divergieren.

Auch für das Produkt genügen endliche rationale Ungleichungen. Für $t_i=1/(3x_i)$ und $z_i=t_i/1024$ ist $\sum z_i\le928/3072<1/2$. Es gilt $1+t_i\le(1+z_i)^{1024}\le(1-z_i)^{-1024}$ und durch Induktion $\prod(1-z_i)\ge1-\sum z_i$. Somit gilt auf jeder unbeschränkten Bahn für $k\ge1$

$$
1<P_k\le\left(1-\sum_{i<k}z_i\right)^{-1024}<2^{1024}. \tag{8}
$$

Der grobe konstante Faktor ist für den Beweis ausreichend. Auf jedem zusammenhängenden Abschnitt mit allen Eingaben $\ge32^s$ gilt sogar $P_{\rm Abschnitt}\le(1-\varepsilon_s)^{-1}$, sobald $\varepsilon_s=(928/3)(29/32)^s<1$. Dazu wende dieselbe Produktungleichung direkt auf die $t_i$ an. Da eine unbeschränkte Bahn jede endliche Menge endgültig verlässt, wird ihr relativer Korrekturfaktor auf späten Abschnitten **gleichmäßig in deren Länge** beliebig nahe an 1 liegen.

## 5. Was sich daraus für unbeschränkte Bahnen zwingend ergibt

**Satz B6 (Dichotomie für einen festen ungeraden Start).** Es gilt

$$
\boxed{
\text{Bahn unbeschränkt}\quad\Longleftrightarrow\quad
\sum_{j=0}^{\infty}\frac{2^{S_j}}{3^j}<\infty
\quad\Longleftrightarrow\quad Q_j\longrightarrow0 .
} \tag{9}
$$

*Beweis.* Auf einer unbeschränkten Bahn begrenzen (2) und (8) sämtliche positiven Partialsummen,

$$
\sum_{j<k}Q_j=3N(P_k-1)<3N(2^{1024}-1).
$$

Die Reihe konvergiert, also gehen die Glieder gegen null. Wenn umgekehrt $Q_k\to0$, folgt $x_k=NP_k/Q_k\ge N/Q_k\to\infty$. $\square$

Auf jeder beschränkten Bahn mit $x_i\le H$ folgt dagegen direkt aus (1)

$$
Q_k=\frac{N}{x_k}P_k\ge\frac NH\left(1+\frac1{3H}\right)^k\longrightarrow\infty .
$$

Es bleibt für **tatsächlich realisierte Bahnen** kein dritter Fall eines dauerhaften Schwankens zwischen diesen beiden Grenzverhalten. Auf der unbeschränkten Seite konvergiert $P_k$ monoton gegen ein endliches $P_\infty>1$. Damit gilt

$$
\frac{x_k}{3^k/2^{S_k}}\longrightarrow NP_\infty
=N+\frac13\sum_{i\ge0}Q_i .
$$

Die gewichteten Additionen bewirken einen endlichen positiven Faktor im Vergleich zum reinen Potenzquotienten. Der additive Anteil $B_k/2^{S_k}$ am tatsächlichen Endwert muss deshalb nicht verschwinden. Er ist $N(P_k-1)/Q_k$ und würde auf einer unbeschränkten Bahn selbst gegen unendlich gehen. Dies trennt den relativen vom absoluten Effekt.

Eine allgemeine obere Schranke für das Wachstum folgt schon aus $U(x)+1\le(3/2)(x+1)$, also $x_k+1\le(3/2)^k(N+1)$. Auf unbeschränkten Bahnen liefert (8) zusätzlich $x_k<2^{1024}N\,3^k/2^{S_k}$. Keine dieser Schranken liefert eine von $k$ unabhängige Obergrenze für $x_k$, solange die Halbierungssummen unkontrolliert bleiben. Aus $Q_k\to0$ folgt insbesondere $3^k/2^{S_k}\to\infty$, aber keine bewiesene feste exponentielle Wachstumsrate.

**Endliche Form für einen einzelnen Start.** Für jedes feste ungerade $N$ folgt sogar

$$
\text{Bahn von }N\text{ beschränkt}\quad\Longleftrightarrow\quad
\exists k\ge1:\ B_k\ge (2^{1024}-1)N\,3^k .
$$

Denn nach (2) bedeutet die Ungleichung $P_k\ge2^{1024}$. Das ist auf unbeschränkten Bahnen nach (8) unmöglich. Auf jeder beschränkten Bahn gilt $P_k\ge(1+1/(3H))^k\ge1+k/(3H)$, womit die Grenze irgendwann überschritten wird. Die Konstante ist sehr grob. Es fehlt ein Nachweis, dass diese ganzzahlige Ungleichung bei jedem Start irgendwann erfüllt ist.

## 6. Der entscheidende Versuch, dauerhafte Nicht-Unterschreitung zu widerlegen

**Satz B7 (reines Potenzkriterium für B).** Ohne Annahme A ist die Beschränktheit aller positiven Bahnen äquivalent zu

$$
\boxed{\text{Für jedes positive ungerade }N\text{ gibt es }k\ge1
\text{ mit }2^{S_k(N)}>3^k.} \tag{K}
$$

*Beweis.* Unter B geht $Q_k$ für jeden Start gegen unendlich. Somit gilt (K).

Gäbe es eine unbeschränkte Bahn, so wähle ihren ersten ungeraden Wert als Start. Nach (9) geht $Q_j$ gegen null, während $Q_0=1$. Es gibt daher einen globalen Maximalindex $p$, denn ab einer endlichen Stelle liegen alle Werte unter 1. Das Maximum ist eindeutig. Aus $Q_i=Q_j$ für $i<j$ würde $2^{S_j-S_i}=3^{j-i}$ folgen. Starte jetzt bei $M=x_p$ neu. Für **jedes** $h\ge1$ gilt

$$
Q_h(M)=\frac{Q_{p+h}(N)}{Q_p(N)}<1,
\qquad 2^{S_h(M)}<3^h. \tag{10}
$$

Dies widerspricht (K). Die Rechnung ist auf jedem späteren Teil der Bahn erneut möglich. Der so gewählte Start liegt wegen (1) strikt unter allen seinen Nachfolgern unter $U$. Umgekehrt verletzt ein Start mit (10) die Beschränktheit, weil auf jeder beschränkten Bahn $Q_h$ gegen unendlich geht. $\square$

**Warum der Wechsel des Startpunkts entscheidend ist.** (K) ist eine Aussage über *alle* Starts. Ein einzelnes $Q_k(N)>1$ an einem einzigen Start beweist für sich genommen keine globale Beschränktheit. Auf der hypothetischen unbeschränkten Bahn wurde die Annahme $x_k\ge N$ erst nach einer geeigneten Neuwahl zu $Q_k<1$ für alle $k$ verschärft. Im Beweis wird niemals $P_k=1$ gesetzt.

**Widerspruchsversuch unter A.** Angenommen, D scheitert. Dann gibt es ein ungerades $N>1$ mit $x_j\ge N$ für alle $j$. Unter A führt Lemma B1 auf eine unbeschränkte Bahn. Satz B7 liefert dann einen möglicherweise anderen Start $M>1$, für den in (10) *jeder* reine Faktor $3^h/2^{S_h(M)}$ größer als 1 ist. An diesem Punkt unterstützt jede positive Addition die Nicht-Unterschreitung. Ein Widerspruch müsste nun aus der **Unmöglichkeit der zugehörigen unendlichen Folge von Restklassen bei einem festen positiven Start** folgen. Genau dies ist noch nicht bewiesen.

### Wie selten die verbleibenden Starts sein müssten

**Folgerung B8.** Für jedes ganze $m\ge1$ gibt es unter $1\le M\le32^m$ weniger als $29^m$ ungerade Starts, die $2^{S_j(M)}<3^j$ für alle $1\le j\le5m$ erfüllen.

*Beweis.* Betrachte die ersten $5m$ Eingaben unter $T$ und zähle ihre ungeraden Werte mit Vielfachheit als $u$. Es ist $1\le u\le5m$. Die ungeraden Eingaben stehen an den Zeitpunkten $S_0,\ldots,S_{u-1}$, der nächste an $S_u\ge5m$. Somit $3^u>2^{S_u}\ge32^m$. Aus $3^{3m}=27^m<32^m$ folgt $u>3m$. Die zweite Teilzählung in Lemma B4 gilt für das ganze Intervall, unabhängig von einer einzelnen Bahn. $\square$

Der Anteil an allen Starts im Intervall ist kleiner als $(29/32)^m$. Auch für beliebige Endpunkte $32^{m-1}\le X\le32^m$ ist die Anzahl der dauerhaften Ausnahmen geteilt durch $X$ höchstens $32(29/32)^m$. Diese Kandidatenmenge hat also natürliche Dichte null. Die Schranke $29^m$ wächst dennoch. Sie schließt weder einen einzelnen Ausnahmefall noch unendlich viele dünn verteilte Ausnahmen aus. Diese Zählung betrifft die Starts aus (10), nicht sämtliche möglichen Zuläufe zu ihnen.

## 7. Präzise offene Aussage in Restklassen

Betrachte ein abstraktes unendliches Wort $a_0,a_1,\ldots$ positiver ganzer Exponenten. Zu jedem Anfangsabschnitt sei $r_k$ der kleinste positive Vertreter der Klasse aus (3) modulo $L_k=2^{S_k+1}$. Setze $r_0=1$, $L_0=2$. Jeder längere Abschnitt erzwingt die vorangehenden Bedingungen. Daher

$$
r_{k+1}=r_k+c_kL_k,\qquad 0\le c_k<2^{a_k},\quad c_k\in\mathbb Z .
$$

**Lemma B9.** Das ganze Wort wird von einer positiven ungeraden Zahl realisiert genau dann, wenn $r_k$ schließlich konstant ist. Denn für einen gemeinsamen Start $M$ gilt $r_k\le M$, und die $r_k$ sind nicht fallende ganze Zahlen. Umgekehrt erfüllt ein stabilisierter Wert alle verschachtelten Bedingungen. Er ist eindeutig, weil $L_k$ über alle Grenzen wächst.

Die nächste Ziffer ist exakt berechenbar. Setze $y_k=(3^kr_k+B_k)/2^{S_k}$. Wegen $L_k=2^{S_k+1}$ liefert der Start $r_k+c_kL_k$ nach $k$ Schritten den Wert $y_k+2\cdot3^kc_k$. Damit gilt

$$
3y_k+1+2\cdot3^{k+1}c_k\equiv2^{a_k}\pmod{2^{a_k+1}} .
$$

Nach Division durch 2 ist der Koeffizient von $c_k$ ungerade. Die Kongruenz bestimmt also genau eine Ziffer im angegebenen Bereich. Insbesondere ist $c_k=0$ genau dann, wenn $a_k=v_2(3y_k+1)$. Dies ist eine lokale Entscheidung und lässt für sich genommen beliebig lange Folgen von Nullziffern zu.

**Offenes Lemma, äquivalent zu B.** Für jedes unendliche Wort mit $2^{S_k}<3^k$ für alle $k\ge1$ müsste $c_k>0$ unendlich oft auftreten. Das würde nach Lemma B9 und Satz B7 genau alle unbeschränkten Bahnen ausschließen. Äquivalent kann man die Wörter mit $\sum_k Q_k<\infty$ betrachten, wie (9) zeigt. Die beiden Beschreibungen sind als globale Ausschlussziele äquivalent. Sie müssen für abstrakte Wörter nicht dieselbe Klasse definieren.

**Unterschied der Wortklassen.** Wähle $S_0=0$ und $2^{S_k}<3^k<2^{S_k+1}$ für jedes $k\ge1$. Das ist wegen der Parität eindeutig möglich. Multiplikation mit 3 zeigt, dass $S_{k+1}-S_k$ stets 1 oder 2 ist. Dann gilt $1/2<Q_k<1$ für alle $k\ge1$, also divergiert die Reihe. Dieses Wort kann wegen B6 bei keinem positiven Start vorkommen, da $Q_k$ weder gegen null noch gegen unendlich geht. Umgekehrt ist beim Wort $(2,1,1,\ldots)$ die Reihe geometrisch ab Index 1 und konvergiert, obwohl $Q_1=4/3$.

**Kontrollfall.** Das Wort aus lauter Einsen hat $Q_k=(2/3)^k$, erfüllt beide Größenbedingungen und besitzt $r_k=2^{k+1}-1$ nach § 3. Es scheitert an der Stabilisierung. Die Abschätzung $Q_k\to0$ und sogar die Summierbarkeit sind also rechnerisch verträglich mit jeder endlichen Restklassenbedingung. Die Verbindung zu *einem* positiven Start ist unverzichtbar.

### Satz B10. Ein Ausschluss für unregelmäßige Wörter

Es gibt auch nicht schließlich periodische Wörter, bei denen man das Wachstum der $r_k$ direkt erzwingen kann. Enthält ein Wort ab Index $i\ge0$ einen Block von $L\ge1$ aufeinanderfolgenden Einsen, so gilt

$$
\boxed{r_{i+L}+1\ \ge\ 2^{L+1}(2/3)^i.} \tag{11}
$$

*Beweis.* Starte am kleinsten positiven Vertreter $r_{i+L}$ für das ganze Präfix. Dieser realisiert nach (3) insbesondere den Block. Nach § 3 gilt $2^{L+1}\mid x_i+1$, also $2^{L+1}\le x_i+1$. Gleichzeitig ist $x_i+1\le(3/2)^i(r_{i+L}+1)$ nach § 5. Umstellen liefert (11). $\square$

Wird die rechte Seite entlang solcher Blöcke unbeschränkt, kann das Wort nach B9 keinen gemeinsamen positiven Start haben. Insbesondere muss bei **jeder** tatsächlichen Bahn für alle hinreichend großen $i$ mindestens ein Exponent unter $a_i,\ldots,a_{2i-1}$ größer als 1 sein. Andernfalls wäre bei beliebig großen $i$ die Zahl $N+1$ mindestens $2(4/3)^i$.

**Beispiel mit striktem Potenzvergleich.** Setze $a_j=2$ genau an den Stellen $j=2^t$ mit ganzem $t\ge1$, sonst $a_j=1$. Zwischen den Zweien liegen immer längere Blöcke von Einsen. Das Wort ist nicht schließlich periodisch. Da nur positive gerade Indizes eine Zwei tragen, gilt $S_k\le3k/2$ und damit

$$
Q_k^2\le(8/9)^k,\qquad Q_k<1\ (k\ge1),\qquad \sum_{k\ge0}Q_k<\infty .
$$

Für $i=2^t+1$ und $L=2^t-1$ liefert (11) jedoch $r_{2^{t+1}}+1\ge(2/3)(4/3)^{2^t}$. Diese Untergrenze geht gegen unendlich. Es gibt keinen gemeinsamen positiven ganzzahligen Start. Das gleiche Argument gilt, wenn an einer beliebigen Teilmenge dieser Stellen die Zwei durch eine Eins ersetzt wird.

**Grenze des Ausschlusses.** Häufigere Unterbrechungen der Einsenblöcke sind mit $2^{S_k}<3^k$ vereinbar, etwa bei einer Zwei an jedem zweiten Index ab Index 1. Für beschränkte Blocklängen kann (11) kein unbegrenztes Wachstum der Vertreter erzwingen. Das periodische Beispiel selbst ist bereits durch (4) in Verbindung mit (9) ausgeschlossen.

## 8. Schlussbewertung und Einordnung

- **Bewiesen** sind die Abhängigkeiten aus Lemma B1, die exakten Identitäten, die Restklassen- und Wiederholungsbedingungen, die Zählung (5), die Schranken (7)–(8), die Äquivalenzen (9) und (K), die Seltenheitsaussage B8, das Stabilisierungskriterium B9 und der Ausschluss B10 für lange Blöcke.
- **Hypothetisch** bleibt der Erfolg von Versuch A. Seine Rotationsargumente behandeln exakte Gleichheit. Für B nutzt (4) die Blockidentität auch ohne Rückkehr. Der erste Versuch liefert kein allgemeines Vorzeichen für offene Abschnitte.
- **Offen** bleiben der universelle Nachweis von (K) und der Zyklenausschluss. Unter A würde (K) die volle Vermutung entscheiden. Ohne A würde (K) allein nur schließliche Periodizität garantieren. Ein universeller Beweis von D würde beide Aufgaben zugleich erledigen.
- **Keine Heuristik als Prämisse.** Die zeitliche Häufigkeit der Halbierungszahlen auf einer einzelnen unbekannten Bahn wird nirgends durch eine Häufigkeit unter verschiedenen Starts ersetzt.

### Verwandte Arbeiten und Varianten

Die Herleitung ist in sich geschlossen. Für das Ergebnis über Kehrwerte und verwandte Ideen wird keine Priorität beansprucht.

- M. V. P. Garcia und F. A. Tal, [*A note on the generalized 3n + 1 problem*](https://matwbn.icm.edu.pl/ksiazki/aa/aa90/aa9033.pdf), *Acta Arithmetica* 90 (1999), 245–250, Gleichung (1), Satz 1, Gleichung (6) und Korollar 1. Ihr Spezialfall $d=2,m=3$ mit Restvertretern $0,-1$ ist das hier benutzte $T$. Ihre allgemeinere Intervallabschätzung ist vom bloßen Schluss auf Banach-Dichte null zu unterscheiden.
- [MathOverflow, Frage 513539 von Pulowski](https://mathoverflow.net/questions/513539/is-it-known-that-a-divergent-collatz-trajectory-must-have-summable-reciprocals) formuliert den Zusammenhang zwischen der Intervallabschätzung, der Kehrwertsumme und dem reinen Potenzverhältnis. Die [Antwort von Heraiwa](https://mathoverflow.net/questions/513539/is-it-known-that-a-divergent-collatz-trajectory-must-have-summable-reciprocals#516809) verwendet ebenfalls zwei Zählungen und die Trennung am Anteil $3/5$. Die Konstanten in § 4 folgen aus der hier angegebenen endlichen Rechnung. Weitergehende numerische Schranken aus der Diskussion werden nicht vorausgesetzt.
- O. Rozier und C. Terracol, [*Paradoxical behavior in Collatz sequences*, Definition 1.2 und anschließende Diskussion, S. 3](https://arxiv.org/pdf/2502.00948#page=3). Dort werden die erste Unterschreitung des Starts und die erste Unterschreitung von 1 durch den linearen Koeffizienten von $T$ getrennt. Bei $T$ sinkt der reine Faktor während der geraden Schritte innerhalb eines Blocks. Daher kann die Existenz eines Faktors unter 1 am Blockende $S_k$ geprüft werden. Der vorliegende Versuch behauptet keine Gleichheit der beiden ersten Zeiten.
