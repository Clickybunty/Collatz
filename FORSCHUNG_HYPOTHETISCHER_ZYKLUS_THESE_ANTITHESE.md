# Hypothetischer positiver Collatz-Zyklus – These und Antithese

14. Dezember 2026 · [Konstruktionen und Prüfcode](KONSTRUKTIONSVERSUCHE_COLLATZ.md) · [Übergabe](UEBERGABE_AN_CHATGPT_ZYKLUSFORSCHUNG.md)

## Runde 1 – Kann man die gesamte Periode direkt konstruieren?

**Behauptung.** Die Suche nach einem weiteren positiven Zyklus lässt sich für jede Länge ohne Startwertgrenze entscheiden.

**These und Konstruktion.** Für ein nichtleeres Wort $w=(a_0,\ldots,a_{k-1})$ positiver Exponenten setze $S_j=\sum_{i<j}a_i$, $A=S_k$, $D=2^A-3^k$ und $B_0=0$, $B_{j+1}=3B_j+2^{S_j}$. Aus $2^{S_{j+1}}x_{j+1}=3(2^{S_j}x_j)+2^{S_j}$ folgen

$$
B=B_k=\sum_{j<k}3^{k-1-j}2^{S_j},\qquad 2^Ax_k=3^kx_0+B.
$$

Der einzige formale Fixpunkt ist $B/D$, positiv genau für $D>0$. Für ein neues Minimum $N>1$ muss $a_0=1$ gelten, denn $(3N+1)/4<N$. Also $N\equiv3\bmod4$, und kein ungerader Nachfolger ist durch 3 teilbar. Damit $N\equiv7,11\bmod12$. Der letzte Exponent ist mindestens 2, da eine einzige Halbierung das ungerade Glied vergrößert. Die letzte gewöhnliche Operation ist $2N\to N$.

**Antithese und Beweis.** Bei Schluss gilt $2^A=\prod_i(3+1/x_i)$ und somit $3^k<2^A<4^k$. Das lässt je $k$ endlich viele Wörter. Ist $B^{(i)}$ der volle Zähler der bei $i$ beginnenden Rotation, so ergibt das Verschieben der Summe

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)}.
$$

Da $D$ teilerfremd zu 6 ist, bleibt $g=\gcd(D,B^{(i)})$ konstant. Alle Zähler sind ungerade. Auf der rationalen Schleife haben daher alle Zustände denselben gekürzten Nenner $q=D/g$ und die Zweierbewertungen sind exakt. Entweder sind alle ungeraden Zustände ganzzahlig oder keiner. Selbst die geraden Zwischenwerte behalten den ungeraden Nenner. Bei einem primitiven Wort sind alle Rotationswerte verschieden, denn ein gleicher Wert legt über die Bewertung dieselbe Fortsetzung fest. Rotation zum kleinsten Zähler garantiert das strikte Minimum. Somit prüft $q=1$ zusammen mit $k>1$, Primitivität und $D>0$ alle Anforderungen. Die Eins könnte in einem solchen Wort nicht vorkommen, da sie sofort wieder 1 ergibt.

**Gegenprobe.** Der einzige Einzelfixpunkt folgt aus $(2^a-3)N=1$. Potenzen eines kürzeren Wortes liefern keinen neuen Fixpunkt, weil strenge Monotonie eine erste Verschiebung bei Wiederholung in derselben Richtung fortsetzt. Die vollständige Tabelle in der Konstruktionsdatei liefert keinen neuen Treffer für $2\le k\le10$.

**Status – BEWIESEN** für jede vorgegebene endliche Länge als Entscheidungsverfahren und für den geprüften Bereich als Ausschluss. **OFFEN** bleibt die unbeschränkte Länge.

**Austausch und nächster Schritt.** Die Konstruktion erreicht starke Kürzung bei $13/11$ und ein höheres Minimum bei $319/13$. Der Ausschluss verlangt nun eine gemeinsame Grenze für Nähe zur Ganzzahligkeit, Höhe und Wiederholungen im Wort.

## Runde 2 – Wie eng dürfen gleiche Abschnitte gepackt sein?

**These.** Ein sehr gleichmäßig verteiltes Wort kann ein hohes rationales Minimum mit geringer Schwankung erzielen. Für $k,A$ verwende die Bodenfolge $a_i=\lfloor(i+1)A/k\rfloor-\lfloor iA/k\rfloor$. Ihre Rotation ab 0 hat minimale Präfixsummen, denn $\lfloor u+v\rfloor-\lfloor u\rfloor\ge\lfloor v\rfloor$. Sie besitzt daher den kleinsten Rotationszähler. Umgekehrt starte bei einem Maximum von $S_i-iA/k$. Dort sind sämtliche Präfixsummen höchstens $\lfloor jA/k\rfloor$. Damit maximiert die Bodenfolge das rationale Minimum, wie im früheren Bericht zum Operationsrhythmus.

**Antithese – Satz über gleiche Teilwörter.** Betrachte die rationalen Rotationswerte $x_i$ eines primitiven Wortes mit $D>0$, setze $M=\max_i x_i$, $N=\min_i x_i$. Kommt ein zyklisches Teilwort der Länge $l$ und Summe $H$ an $c\ge2$ verschiedenen Stellen vor, dann

$$
\boxed{q(M-N)\ \ge\ 2(c-1)\max(2^H,3^l).}
$$

**Beweis.** Schreibe $z_i=qx_i$, also verschiedene ungerade ganze Zahlen. Zwischen zwei Vorkommen mit Starts $i,j$ ergibt Subtraktion der beiden Blockgleichungen

$$
2^H(z_{i+l}-z_{j+l})=3^l(z_i-z_j).
$$

Die Startdifferenzen sind durch $2^{H+1}$ teilbar, die Enddifferenzen durch $2\cdot3^l$. Beide Gruppen enthalten je $c$ verschiedene Zahlen im selben Intervall der Länge $q(M-N)$. Sortieren und Summieren der Mindestabstände beweist die Behauptung, auch bei überlappenden Teilwörtern. Die Argumentation verwendet den gemeinsamen Nenner nur zum Messen von Abständen, alle dynamischen Gleichungen stammen aus der ursprünglichen Abbildung.

**Vorab prüfbarer Ausschluss.** Sei $\rho=A/k$, $W$ die Spannweite der periodischen Werte $S_i-i\rho$ und $R=2^A/3^k$. Jeder rotierte Präfix der Länge $j$ hat Summe höchstens $j\rho+W$. Daher

$$
M\le\frac{2^W3^{k-1}}D\sum_{j=0}^{k-1}R^{j/k}
<2^W\frac{k2^A}{3D}.
$$

Damit erzwingt $2(c-1)\max(2^H,3^l)\ge2^W k2^A/(3D)$ den Ausschluss eines ganzzahligen Zyklus. Durch Erheben zur $k$-ten Potenz ist der Vergleich rein ganzzahlig. Dieser Test benötigt weder Primfaktorzerlegung noch den Zähler $B$.

**Konstruktion und Gegenprobe.** Die Bodenfolge $(k,A)=(41,65)$ besitzt wiederholte Teilwörter der Länge 39. Trotz hohen Minimums erzwingen deren Abstände einen großen Nenner. Bei $13/11$ ist der Test mit $l=2$ zu schwach. Die echte Teilbarkeit ist dort trotzdem verletzt.

**Status – BEWIESEN.** Die obere Schranke und die Packungsbedingung gelten für beliebige Längen. **OFFEN** ist eine hinreichend starke Wiederholung in jedem Wort.

**Austausch und nächster Schritt.** Die Konstruktion soll nun absichtlich unregelmäßig werden und die langen Übereinstimmungen verkürzen. Der Ausschluss muss auch bei kurzen Treffern ansetzen.

## Runde 3 – Kann eine ungleichmäßige Anordnung die Packung umgehen?

**Behauptung und These.** Wenn ein Muster ausreichend viele verschiedene kurze Teilwörter besitzt, können sämtliche globalen Abstandsprüfungen aus Runde 2 gleichzeitig bestanden werden.

**Konstruktion.** Das Wort $11112222121221222$ in der Ziffernschreibweise der Konstruktionsdatei hat $k=17$, $A=27$. Seine rationale Minimumsrotation beginnt mit vier Anstiegen. Für alle $0<j<17$ gilt $2^{S_j}<3^j$, also liegen alle inneren Zustände sogar für jede echte Realisierung über dem Start. Die Rotationsrechnung ergibt die Spannweite $305145490/1015513$. Die größte erforderliche Packung beträgt 256. Damit ist die Behauptung durch einen exakten Gegenfall zur Vollständigkeit des Tests bewiesen.

**Antithese und Beweis.** Die Periodengleichung teilt sich nur durch 5. Der gekürzte Nenner ist $1015513$. Die vorgegebene Folge ist auf positiven ganzen Zahlen exakt ausführbar, aber nur als offener Abschnitt. Die zugehörige Startklasse modulo $2^{A+1}$ folgt aus der Ungeradheit von $x_k$. Umgekehrt überträgt $3Z_i=Z_{i+1}-2^{S_i}$ für $Z_i=3^ix_0+B_i$ die Bewertung $v_2(Z_{i+1})=S_{i+1}$ rückwärts exakt auf $v_2(Z_i)=S_i$.

**Status – WIDERLEGT** ist die Vollständigkeit der globalen Packung allein. **BEWIESEN** ist eine gemeinsame Realisierung von Primitivität, exakten Bewertungen, striktem innerem Minimum und bestandener globaler Packungsprüfung.

**Austausch und nächster Schritt.** Der Ausschluss erhält statt der gesamten Spannweite die konkreten Startstellen 6 und 11 mit identischem Folgeabschnitt. Die Konstruktion verlangt eine Widerlegung ohne Berechnung des Gesamtzählers.

## Runde 4 – Der Abstand an den tatsächlich passenden Stellen

**Behauptung.** Zwei Stellen mit fast ausgeglichener Verbindungsstrecke können keine beliebig langen übereinstimmenden Umgebungen haben.

**These der Konstruktion.** Die Spannweite aus Runde 3 erlaubt die geforderte Distanz. Bei sehr großem rationalem Minimum könnte die Höhe jede Abstandsforderung erfüllen.

**Antithese und Beweis.** Indizes seien zyklisch. Zwischen $i$ und $i+t$ mit $0<t<k$ habe das Teilwort $h$ Halbierungen und Zähler $b$. Die nächsten $l$ Exponenten stimmen an beiden Stellen überein, mit Summe $H$. Auch die jeweils vorangehenden $u$ Exponenten stimmen in gleicher Reihenfolge überein. Leere Vergleiche sind mit $H=0$ bzw. $u=0$ erlaubt. Dann erzwingt die Differenzrechnung aus Runde 2 gleichzeitig

$$
2^{H+1}3^u\mid q(x_{i+t}-x_i).
$$

Die Ausdrücke $q x_i$ sind ungerade ganze Zahlen. Die zukünftige Übereinstimmung liefert den Zweieranteil, die vergangene den Dreieranteil. Primitivität schließt die Differenz null aus. Der verbindende Abschnitt liefert dagegen

$$
x_{i+t}-x_i=(3^t/2^h-1)x_i+b/2^h.
$$

Mit $U=2^W k2^A/(3D)$ aus Runde 2 und $2^h>3^t$ erhält man

$$
\boxed{2^{H+1}3^u\le q|x_{i+t}-x_i|\le q\max\{(1-3^t/2^h)U,\ b/2^h\}.}
$$

Beide Summanden der Differenz haben verschiedene Vorzeichen. Dies nutzt einen lokalen Abstand statt der Gesamtspanne. Die zugrunde liegende Teilbarkeit am Minimum ist mit Satz C5 im früheren Konstruktionsbericht verwandt.

**Verstärkung ohne Höhe des Fixpunkts.** Gelte sogar $1\le 2^h/3^t\le R$. Jeder Suffix der Verbindungsstrecke mit Länge $r$ hat Summe mindestens $r\rho-W$. Entsprechend ist

$$
b/2^h\le\frac{2^W}{3}\sum_{r=1}^t R^{-r/k}<2^W k/3.
$$

Außerdem ist $(1-3^t/2^h)x_i<(1-1/R)U=2^W k/3$. Die Differenz zweier nichtnegativer Größen unter dieser Grenze liegt im Betrag ebenfalls darunter. Somit ist notwendig

$$
\boxed{2^{H+1}3^u<q\,2^W k/3.}
$$

Der kleine Nenner $R-1$ der Höhenabschätzung ist verschwunden. Diese Prüfung gilt an jeder solchen Stelle, auch wenn sie kein lokales Minimum ist.

**Gegenprobe und Konstruktion.** Im 17er-Wort ist $2^8/3^5>R$. Die stärkere Formel darf dort nicht angewendet werden. Schon die erste Formel ergibt jedoch den Widerspruch aus dem Rechenprotokoll. Umgekehrt garantiert die zweite Formel allein keine Rückkehr, etwa bei leeren Umgebungen und großer Breite.

**Status – BEWIESEN.** Ein lokaler Ausschluss bei beliebiger Periodenlänge. **OFFEN** ist eine hinreichend große Umgebung in allen übrigen Wörtern.

**Austausch und nächster Schritt.** Die Konstruktion kann einzelne exakte Wiederholungen durch verteilte Positionsänderungen aufbrechen. Der Ausschluss soll deshalb die nötige Anzahl solcher Änderungen für ein ganzes Wort bestimmen.

## Runde 5 – Wie viele Präfixpositionen müssen vom Extremum abweichen?

**These und Konstruktion.** Man verteile die Halbierungen möglichst gleichmäßig und ändere nur wenige Stellen der Präfixsummen. So könnte man ein hohes Minimum bewahren und die exakte Symmetrie des Extremalworts brechen.

**Antithese – Satz über die Zahl der Abweichungen.** Sei $k>1$, $3^k<2^A<4^k$ und $w$ primitiv. Rotiere wie in Runde 2 an ein Maximum der Phase $S_i-iA/k$. Für diese Orientierung setze

$$
e_i=\lfloor iA/k\rfloor-S_i\ge0,\quad
d=\#\{0\le i<k:e_i>0\},\quad g=\gcd(k,A).
$$

Die $e_i$ werden periodisch fortgesetzt. Gezählt werden abweichende Präfixpositionen, nicht einzelne Exponenten oder die Summe der Abweichungen. Definiere

* für $g>1$ die Verschiebung $t=k/g$ und $\epsilon=0$,
* für $g=1$ das eindeutige $1\le t<k$ mit $tA\equiv1\bmod k$ und $\epsilon=1$.

Schreibe $h=\lfloor tA/k\rfloor$, $b=2d+\epsilon$. Für $0<b<k$ setze $l=\lfloor(k-1)/b\rfloor-1$. Dann gilt für den **gekürzten Nenner** jeder solchen rationalen Schleife

$$
\boxed{3^{l+1}<q\,2^d k\,C,\qquad
C=\begin{cases}
1 & 2^h\ge3^t,\\
2^A/D & 2^h<3^t.
\end{cases}}
$$

Bei Ganzzahligkeit ist zwingend $q=1$. Für $g>1$ gilt immer der erste Fall. Ein Wert $b\ge k$ bedeutet bereits viele Änderungen. $b=0$ ergäbe ein wiederholtes Grundwort.

**Beweis.**

1. Es gilt $W<d+1$. Die Phase lautet $-e_i-\{iA/k\}$, ihr Maximum ist 0. Weil $1<A/k<2$ und $a_i\ge1$, kann $e_i$ in einem Schritt höchstens um 1 wachsen. Von $e_0=0$ zum größten Wert werden daher mindestens so viele positive Positionen benötigt wie dessen Höhe.
2. Betrachte alle $k$ zyklischen Fenster $H_i=S_{i+t}-S_i$. Für die Bodenfolge haben alle Summe $h$ bis auf genau $\epsilon$ Ausnahmen. Bei $g>1$ ist $tA/k$ ganz. Bei $g=1$ wird der Bruchteil $1/k$ genau einmal über die nächste ganze Zahl getragen. Durch die Abweichungen ändert sich jedes Fenster um $e_i-e_{i+t}$. Höchstens $2d$ Fenster sind davon betroffen.
3. Damit gibt es höchstens $b$ schlechte Fenster mit $H_i\ne h$ und mindestens eines. Sonst ergäbe $H_{i+1}-H_i=a_{i+t}-a_i=0$ eine echte Wiederholung. Bei $b<k$ hat ein zyklischer Lauf guter Fenster Länge mindestens $\lceil(k-b)/b\rceil=\lfloor(k-1)/b\rfloor$. Je zwei aufeinanderfolgende gute Fenster erzwingen gleiche Exponenten an den um $t$ versetzten Stellen. Am letzten guten Fenster des Laufs stimmen somit mindestens $l$ **vorhergehende** Exponenten überein.
4. Die zugehörigen Zustände haben daher nach Runde 2 Abstand mindestens $2\cdot3^l/q$. Wenn $2^h\ge3^t$, ist zugleich $2^h/3^t\le R^{t/k}<R$, und Runde 4 liefert den oberen Abstand $2^W k/3$. Im anderen Fall genügt die globale Höhe $2^W k2^A/(3D)$. Einsetzen von $W<d+1$ beweist beide Fälle.

**Folge für das Minimum.** Setze $F=\sum_{i<k}3^{k-1-i}2^{\lfloor iA/k\rfloor}$. Jeder abweichende Summand verliert mindestens die Hälfte des entsprechenden Bodenwerts, also mehr als $3^{k-1}/4$, denn $2^{\lfloor iA/k\rfloor}>3^i/2$ für $i>0$. Der kleinste Rotationszähler ist höchstens der Zähler der gewählten Orientierung. Für $d>0$ folgt

$$
\boxed{DN<F-d\,3^{k-1}/4.}
$$

Bei $d=0$ ist das Wort extremal. Für $g>1$ ist es nicht primitiv. Für $g=1$ unterscheidet sich die Rotation um $t$ in genau einer inneren Präfixsumme um 1. Somit teilt $\gcd(D,F)$ eine reine Zweier-Dreier-Potenz und ist 1. Das schließt $q=1$ wegen $D>1$ aus. Die ältere Ein-Stellen-Schranke $DN\le F-3^{k-2}-1$ aus D6 bleibt nutzbar. Die neue Summenabschätzung bringt bei vielen erzwungenen Abweichungen eine stärkere Lücke.

**Gegenprobe.** Die Voraussetzung $2^h\ge3^t$ versagt etwa für $(41,65)$ mit $(t,h)=(12,19)$. Der zweite Fall ist dort maßgeblich. Eine Wortfolge mit großem $d$ kann der Schranke entgehen, wie die Konstruktion aus Runde 3 zeigt. Sie wird erst durch den gezielten lokalen Vergleich entschieden.

**Status – BEWIESEN.** Eine von Primfaktorlisten unabhängige Mindestzahl abweichender Präfixe für jede Parameterwahl, bei der die angegebene Ungleichung kleine $d$ ausschließt. Es wird keine historische Priorität beansprucht. **OFFEN** ist eine ergänzende obere Grenze für $d$, die immer unter der notwendigen Untergrenze liegt.

**Austausch und nächster Schritt.** Die Konstruktion darf nun viele Abweichungen zulassen und soll dennoch systematisch kürzbare Nenner erzeugen. Zu prüfen ist, ob der Verlust an Minimum die erreichte Kürzung erzwingend überwiegt.

## Runde 6 – Beliebig hohes Minimum und beliebig starke Kürzung zugleich

**Behauptung.** Lassen sich $N$ und der Kürzungsfaktor $\gcd(D,B)$ gemeinsam unbegrenzt steigern? Wird dabei der verbleibende Nenner klein?

**These und Konstruktion.** Wähle die beiden Wörter $X=(1,2)$ und $Y=(1,1,2)$. Ihre affinen Vorschriften lauten

$$
F_X(x)=(9x+5)/8,\qquad F_Y(x)=(27x+19)/16.
$$

Bilde $X^rY^s$ und erhöhe ausschließlich den allerletzten Exponenten um $b>0$. Das bedeutet innerhalb des letzten tatsächlichen Blocks genau $2+b$ Halbierungen. Die zusätzliche Division des affinen Ausdrucks ist Rechenbuchhaltung. Ob sie auf ganzen Zahlen erlaubt ist, wird durch die exakte Startklasse geprüft. Das Wort hat $k=2r+3s$, $A=3r+4s+b$, $R=2^A/3^k$. Die letzte Änderung lässt $B$ unverändert. Aus den beiden geometrischen Summen folgt

$$
B=5(9^r-8^r)27^s+8^r\,19(27^s-16^s)/11.
$$

**Parameterwahl und Kürzung.** Für jede ganze Zahl $n\ge2$ setze $L=9^n-8^n$. Diese Zahl ist teilerfremd zu 6. Wähle $r$ als Vielfaches von $n$, $s=L\varphi(L)$ und $b$ als Vielfaches von $f=\varphi(L)$, wobei $\varphi$ die eulersche Funktion ist. Dann gelten $9^r\equiv8^r$, $27^s\equiv16^s\equiv1$ und $2^b\equiv1\bmod L$. Also $L\mid D$. Auch $L\mid B$. Denn der zweite geometrische Quotient ist eine Summe von $s$ Produkten. Die Terme $27^{s-1-i}16^i$ wiederholen sich modulo $L$ nach $f$ Stellen und bilden $L$ gleiche Summen. So ist kein Kürzen durch 11 modulo $L$ nötig.

Wir können $r$ beliebig groß, insbesondere $r\ge n$, so wählen, dass

$$
1+\frac1{2n}<R<1+\frac1n.
$$

Tatsächlich ist $\log_2 R=b-r\log_2(9/8)-s\log_2(27/16)$. Für $r=nj$ ist $n\log_2(9/8)/f$ irrational durch eindeutige Primfaktorzerlegung. Die Bruchteile der Vielfachen dieser Zahl plus der festen Verschiebung $s\log_2(27/16)/f$ treffen jedes offene Teilintervall des Einheitsintervalls für unbeschränkt große $j$. Elementarer Beweis: Unter den $m+1$ Bruchteilen zu den Indizes $0,\ldots,m$ liegen zwei im selben von $m$ gleich langen Intervallen. Die positive Indexdifferenz liefert einen Schritt $\pm\eta$ modulo 1 mit $0<\eta<1/m$. Vom beliebig spät gewählten Anfang aus decken die ersten $\lfloor1/\eta\rfloor+1$ Punkte in dieser Schrittrichtung den Kreis mit Lücken höchstens $\eta$ ab. Wähle $m$ groß genug. Aufrunden auf das nächste Vielfache von $f$ für $b$ liefert so den gewünschten Logarithmus zwischen $\log_2(1+1/(2n))$ und $\log_2(1+1/n)$. Die Existenzargumentation verwendet keine statistische Annahme.

**Minimum und Realisierbarkeit.** Jeder echte nichtleere Präfix vor dem Schluss expandiert bereits im homogenen Anteil. Beide ganzen Grundblöcke und ihre nichtleeren echten Präfixe haben Faktor über 1. Somit sind alle inneren Zustände größer als der Start. Der letzte Exponent ist eindeutig, also ist das Wort primitiv. Das rationale Minimum erfüllt

$$
N=B/D\ge1/(3(R-1))>n/3,\qquad q/D=1/\gcd(D,B)\le1/L.
$$

Es gibt beliebig große ganzzahlige Starts mit exakt diesem Wort nach Runde 3. Bei einem solchen Start über $B/D$ ist der Endpunkt wegen $2^A(x_k-x_0)=B-Dx_0$ strikt kleiner als der Start. Für die rationale Schleife sind alle Bewertungen über die Rotationen exakt. Tatsächliche Ganzzahligkeit bleibt zu prüfen.

**Antithese – Satz über expandierende Blöcke.** Für einen expandierenden Block $V$ schreibe $P=2^{A(V)}$, $J=3^{|V|}>P$, $c=B(V)/(J-P)>0$. Dann ist $F_V(x)+c=(J/P)(x+c)$. Sei ein Wort vor Erhöhung des letzten Exponenten aus solchen Blöcken zusammengesetzt, alle mit $c\le C$. Weil $F_V(x)+C\le(J/P)(x+C)$, folgt durch Iteration am Fixpunkt

$$
N+C/2^b\le(N+C)/R,\qquad N<C/(R-1).
$$

Für $X,Y$ ist $C=5$, da $c_X=5$, $c_Y=19/11$. Nach den ersten $r$ Kopien von $X$ gilt exakt

$$
8^r(qx_{2r}+5q)=9^r(qN+5q).
$$

Die Klammern sind positive gerade ganze Zahlen. Damit ist $2\cdot8^r\mid qN+5q$. Kombiniert mit der oberen Schranke ergibt sich

$$
\boxed{q>\frac{2\cdot8^r(R-1)}{5R}>\frac{2\cdot8^r}{5(2n+1)}.}
$$

Schon für $r\ge n\ge2$ liegt diese Grenze über 1 und wächst mit $n$ unbegrenzt. Der Ausschluss benutzt weder die Primfaktoren von $D$ noch die Berechnung des Gesamtzählers. Er gilt in der ersten Ungleichung auch für andere anschließende expandierende Blöcke mit $c\le5$, sofern der letzte erhöhte Exponent außerhalb der ersten $r$ Kopien von $X$ liegt.

**Gegenbeispiel und Status.** **BEWIESEN** ist eine gemeinsame Konstruktion mit $N\to\infty$, $q/D\to0$ und trotzdem $q\to\infty$. **WIDERLEGT** ist die Annahme, starke relative Kürzung bei hohem Minimum müsse zu kleinen absoluten Nennern führen. Ein erneuter Fixpunkt auf ganzen Zahlen entsteht in dieser Familie nie.

**Austausch und nächster Schritt.** Die Konstruktion müsste lange Anfangswiederholungen vermeiden. Für eine allgemeine Richtung bleibt zu klären, wie viele kurze, verschiedene expandierende Blöcke noch dieselbe Zweierbedingung in einer geeigneten verschobenen Koordinate erzwingen. Eine einheitliche Verschiebung für beliebige Blocktypen wird hier nicht behauptet.

## Kritische Zusammenführung der acht Vorarbeiten

Geprüft werden jeweils die für diese Untersuchung benutzten Aussagen. Die Prüfung umfasst keine externe Begutachtung sämtlicher historischen Behauptungen. Drei Vorarbeiten liegen lokal unverfolgt vor. Ihre relevanten Rechnungen sind hier direkt enthalten.

| Vorarbeit | Algebraische Gegenprüfung | Abhängigkeit |
|---|---|---|
| [Bruchrekonstruktion](FORSCHUNG_BRUCHREKONSTRUKTION_COLLATZ.md) | Aus $1-f_i=3x_i/(2^{a_i}x_{i+1})$ folgt das Produkt $3^kN/(2^Ax_k)$. | Gleichwertig zur Endpunktprüfung, keine zweite unabhängige Nullbedingung. |
| [Nichtrekonstruierbarkeit](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md) | $3(N-x_k)/(3N+1)$ ist wegen ungerader Endpunkte ein Vielfaches von $6/(3N+1)$. | Die Null bleibt enthalten. Die Fehlerstufen allein beweisen keinen Ausschluss. |
| [Strukturelle Bruchasymmetrie](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md) | Im Produkt der späteren Komplemente ist die Nennerbewertung $A-a_0$. Im zyklischen Quotienten hebt sie sich bis auf $a_0$ weg. | Die direkte Zusammensetzung und der zyklische Sollwert sind verschiedene Fragen. |
| Geschlossene Komponenten | Eine surjektive Selbstabbildung einer endlichen Menge ist bijektiv. Für einen Zyklus teilt der gemeinsame Teiler $(3x+1)-3x=1$. | Jede Periode hat ggT 1. Dies vergleicht verschiedene Perioden nicht. Hier werden nur die ursprünglichen Regeln benutzt. |
| Die Eins und die Halbierungen | Auf $z=x+1$ wirkt der erste Halbierungsschritt nach $3x+1$ als $3z/2$. Weitere Halbierungen wirken als $(z+1)/2$. Die Gesamttranslation im ungekürzten Zähler ist damit $B+D$, wie Einsetzen von $x=z-1$ zeigt. | Koordinatenwechsel. Die Größenabschätzung mit den geraden Werten mindestens $2N$ benutzt zusätzlich das Minimum. |
| Produkt aus Anstiegen und Abstiegen | Bei einem Anstieg $x\to y$ ist $1+1/(3x)=(x+1)y/[x(y+1)]$. Beim Abstieg ist es $(x-1)y/[x(y-2^{2-a})]$. Der zusätzliche Faktor $(y-1)/(y-2^{2-a})$ ist bei $a>2$ kleiner als 1. | Teleskopieren ist eine Identität. Die Abstände verschiedener lokaler Minima sind eine eigene ganzzahlige Einschränkung. |
| [Erzwungene Bruchrekonstruktion](FORSCHUNG_ERZWUNGENE_BRUCHREKONSTRUKTION.md) | $B_k=3B_{k-1}+2^{S_{k-1}}$. Ein gemeinsamer Teiler größer als 1 von $D$ und $B_{k-1}$ teilt den letzten Summanden nicht. | Echter hinreichender Ausschluss. Dass der benötigte Teiler immer vorhanden sei, folgt nicht. |
| [Wiederherstellbarkeit](FORSCHUNG_WIEDERHERSTELLBARKEIT_TEILBARKEIT.md) | Bei vorherigem Nullrest modulo 65 verlangt ein Zweischrittschluss $2^a\equiv-3$. Modulo 5 ist $a\equiv1\bmod4$, modulo 13 dagegen $a\equiv10\bmod12$. Nach drei Schritten kann $9+8(3+4)=65$ den Rest wiederherstellen. | Widerspruch bei festem Schnitt. Er verschwindet bei geänderter Restlänge. |

**Fehlende Skalierbarkeit.** Für dasselbe formale Wort ist $F_w(mx)-mF_w(x)=(1-m)B/2^A<0$ bei $m>1$. Somit kann keine noch so lange Wiederholung derselben Vorschrift die fehlende Skalensymmetrie kompensieren. Bei einer tatsächlich skalierten Eingabe können zudem die Bewertungen wechseln. Das Argument entscheidet nichts über andere Wörter mit anderem Fixpunkt.

**Endergebnis – OFFEN.** Weder wurde ein zweiter positiver ganzzahliger Zyklus konstruiert noch dessen Existenz allgemein widerlegt. Die stärkste wortübergreifende Einschränkung dieser Untersuchung ist der Präfixsatz aus Runde 5, die stärkste unbeschränkte Gegenkonstruktion steht in Runde 6. Für ein beliebiges verbleibendes Wort fehlt eine Schranke, die entweder $q>1$ oder eine Unvereinbarkeit der erforderlichen lokalen Abstände beweist. Ein Ausschluss positiver Zyklen würde für sich auch keine unbeschränkte Bahn ausschließen.
