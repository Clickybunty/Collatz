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
