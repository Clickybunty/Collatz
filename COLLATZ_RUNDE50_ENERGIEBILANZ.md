# A–G · Exakte Bilanz und ihre Grenzen

**Mathematisch hergeleitet, keine neue Lean-Prüfung.** Alle Logarithmen hier zur Basis zwei, außer ln. Schreibe $\alpha=\log_2(3/2)$ und $\gamma=1+\alpha$. Für $V(n)=\log_2(n+1)$ gilt bei ungeradem n exakt $T(n)+1=3(n+1)/2$. Bei geradem n gilt $T(n)+1=(n+2)/2$. Damit
$$\Delta V_{\rm ungerade}=\alpha,\quad \Delta V_{\rm gerade}=-L(n),\qquad L(n)=\log_2\frac{2(n+1)}{n+2}.$$
Die Verschiebung ist innerhalb $\log_2(n+c)$ eindeutig für einen konstanten ungeraden Zuwachs. Vergleich der linearen Koeffizienten in $3n+1+2c=2b(n+c)$ gibt $b=3/2,c=1$. Für die veränderte Regel $3n+d$ ist die zugehörige Verschiebung d. Dies erklärt die Verbindung zur Skalierung. Bei fester Eins bleibt der [Skalierungsfehler aus R49](COLLATZ_RUNDE49_SKALIERUNGSDEFEKT.md) bestehen.

## Einzelasymmetrie und Summen

Für reelles $x>0$ gilt
$$L'(x)=\frac{1}{\ln2\,(x+1)(x+2)},\qquad L''(x)=-\frac{2x+3}{\ln2\,(x+1)^2(x+2)^2}.$$
L ist streng steigend, streng konkav und nähert sich eins von unten. Für die Monotonie genügt in Lean Kreuzmultiplikation und strenge Monotonie des Logarithmus. $L(2)=\alpha$ und
$$D(y)=L(y)-\alpha=\log_2\frac{4(y+1)}{3(y+2)}=\log_2\left(1+\frac{y-2}{3(y+2)}\right).$$
D ist positiv oberhalb zwei, kleiner als $1-\alpha$ und wächst gegen diese Grenze. Als Darstellung des Staubkorns misst D die Mehrkosten gegenüber der kleinsten Halbierung. Der bei hohen Werten verschwindende Anteil ist dagegen $C(y)=1-L(y)$, mit $1/((y+2)\ln2)<C(y)<1/((y+1)\ln2)$.

Für h positive Verluste mit Eingängen in $[a,b]$, $a<b$, liegt der Mittelverlust mindestens auf der Sekante $L(a)+(\bar y-a)(L(b)-L(a))/(b-a)$ und höchstens bei $L(\bar y)$. Jensen in umgekehrter Richtung wäre falsch. Bei h=0 verwendet man die leere Summe.

## Endliche Wege und Produkt

Für k ungerade und h gerade Eingänge mit geraden Quellen $y_j$ gilt
$$V(n_{\rm Ende})-V(n)=k\alpha-\sum_j L(y_j)=(k-h)\alpha-\sum_jD(y_j).$$
Null bedeutet exakte Rückkehr, negatives Vorzeichen Abstieg. Beim ersten Fall unter den Start sind alle vorangehenden Präfixbilanzen nichtnegativ und die letzte Kante ist gerade. Beim Kurzzyklus 1,2 heben sich die Zuwächse auf. Dies ist eine teleskopische Potentialbilanz. Eine unabhängige Dissipationsungleichung fehlt.

In einem Zusatzzyklus mit ungeradem Minimum N ist jede gerade Quelle mindestens 2N. Es gibt mindestens eine, weil ein reiner Anstieg nicht schließt. Mit $A=k+h$ gilt
$$0<H=k-h=2k-A=\#\{a_i=1\}-\sum_{a_i\ge3}(a_i-2),\quad H\alpha=\sum_jD(y_j).$$
Außerdem $5H=2k+m+E$ mit m echten Niedrigbandbesuchen aus R47. Die strikte obere Grenze $H<(1-\alpha)k$ folgt aus $L<1$. Aus R49 und der Mindesthöhe folgt zusätzlich $H\ge k\log_2(4N/(3N+1))$. Die ganze Zahl H zählt den Saldo der Kurzschritte, die Größe h ist hier keine dyadische Höhenstufe.

Exponentiation liefert genau das angefragte Produkt. Für jede Primzahl p gilt
$$H(v_p(3)-v_p(2))=h(v_p(4)-v_p(3))+\sum_j[v_p(y_j+1)-v_p(y_j+2)].$$
Für zwei ergibt sich $\sum v_2(y_j+2)=2h+H=A$, da $y_j+1$ ungerade ist. Für drei ergibt sich $\sum(v_3(y_j+1)-v_3(y_j+2))=k$. Andere Primzahlen haben Differenzsumme null. Die benachbarten Zahlen $y+1,y+2$ sind teilerfremd. Bei einer Kette von s Halbierungen ab Y mit ungeradem Ziel z ist $\prod 2(y+1)/(y+2)=(Y+1)/(z+1)$. Genau ein Eingang, $2z$, hat $v_2(y+2)>1$, sein Mehrbetrag ist $v_2(z+1)$. Die anderen haben Bewertung eins. Die Ketten verbinden so die Bewertung am nächsten Anstieg mit der Verlustliste. Auf einer echten Periode sind alle Produktbewertungen erzwungen und kein weiterer unabhängiger Test. Auf losen Listen sind sie nützlich.

## Randterm statt zweiter Energiequelle

Setze $f(n)=\log_2(1+1/n)$. Vergleich mit dem unverschobenen Logarithmus auf beliebigen T-Wegen ergibt
$$\sum_{\rm gerade} C(y)=\sum_{\rm ungerade}\log_2(1+1/(3x))+f(n_{\rm Ende})-f(n).$$
Damit ist die linke Seite auf einer Periode genau $K/\ln2$ für $K=A\ln2-k\ln3$. Die beiden Korrektursummen zu addieren wäre Doppelzählung. Bei einem U-Schritt mit Ziel z und Tiefe a liefert die gerade Kette exakt $f(z)-f(2^{a-1}z)$, auch für a=1. Das zeigt, an welcher Position die kleine Zusatzwirkung verbucht wird.

## Der rationale Korridor

Genau wie vorgeschlagen gilt
$$\alpha<h/k\le\alpha/L(2N),\qquad \text{Breite}=\alpha\,C(2N)/(1-C(2N))\sim\alpha/(2N\ln2).$$
Zulässig sind zunächst ganze h von $\lfloor k\alpha\rfloor+1$ bis $\lfloor k\alpha/L(2N)\rfloor$. Mit $A=k+h$ sind dies obere Approximationen an $\log_2 3$. Keine Behauptung, jeder zulässige Bruch sei ein Kettenbruchkonvergent. Der erste Nenner lässt sich durch Farey-Nachbarn einschließen. Für $N\ge3$ und h=1 wäre $1\le k<1/\alpha<2$, aber $L(2N)>\alpha$. Somit h mindestens zwei und in einer primitiven Periode ist die obere Grenze strikt.

|eingesetztes N als Untergrenze|kleinstes k im einfachen Korridor|h|linker und rechter äußerer Nachbar|
|---:|---:|---:|---|
|7|5|3|1/2 und 2/3|
|4000000|7621|4458|389/665 und 4069/6956|
|$2^{39}$|190537|111457|65049/111202 und 46408/79335|

**Exakt kontrolliert.** Die Nachbarn haben Determinante eins und der mittlere Bruch ist ihr Mediant. Der linke p/q erfüllt $2^{p+q}<3^q$, der rechte erfüllt $(2N+1)^p2^q>(N+1)^p3^q$. Der Mediant erfüllt beide umgekehrten strikten Vergleiche. Damit liegt jeder zugelassene Bruch zwischen den Nachbarn und sein Nenner ist mindestens ihre Nennersumme. Die letzte Zeile ist insbesondere unter der [endlichen R49-Prüfung für r=0](COLLATZ_RUNDE49_POSITIVES_R.md) anwendbar, sofern deren Voraussetzungen vorliegen. Das ist keine neue globale Periodenuntergrenze.

**Unabhängige Belegung.** Ordne die geraden Eingänge aufsteigend. Sie sind verschieden und dreierfrei, denn T erhält Dreierfreiheit und jede Periode enthält einen ungeraden Schritt. Sei $b_j$ die j-te gerade dreierfreie Zahl ab 2N, beginnend bei j=1. Dann $k\alpha\ge\sum_{j=1}^h L(b_j)$ und $K/\ln2\le\sum C(b_j)$. Für Endziele z der geraden Ketten sind zusätzlich die Plätze $2z,4z,\ldots,2^s z$ gemeinsam zu reservieren. R49 gibt am selben K die Schranke $3NK<kD_0-Q_{\min}$, die asymptotisch mit $D_0\le480/665$ bereits den einfachen Korridor verbessert, da $D_0/3<\alpha/2$. Man schneidet die oberen Grenzen. Ein zusätzlicher Nutzen des geraden Rasters muss gegen die stärkste verfügbare ungerade Belegung nachgewiesen werden.
