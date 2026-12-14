# Vertiefungen zum Bedingungskatalog

[Definitionen und IDs](COLLATZ_BEDINGUNGSKATALOG.md) · [Abhängigkeiten](COLLATZ_ABHAENGIGKEITSGRAPH.md)

Die folgenden Beweise ergänzen den Katalog. „Neu“ bezeichnet die Ausarbeitung in dieser Zusammenstellung. Eine historische Erstveröffentlichung wird nicht beansprucht. Zuerst werden die notwendigen Relationen ermittelt, danach wird ihre gemeinsame Wirkung geprüft. Es werden weder Bahnen simuliert noch Wörter aufgezählt.

## V1 – Rotation, Nenner und räumliche Nähe

**BEWIESEN (G03).** Für ein positives Exponentenwort bezeichne $B^{(i)}$ den Zähler der bei Stelle $i$ beginnenden Rotation. Bei einem positiven Schluss gilt $D>0$, weil $B>0$. Umgekehrt sei zunächst nur $D>0$. Durch Herausziehen des ersten Summanden und Anhängen der entsprechenden letzten Stelle folgt

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)}.
$$

Alle Zähler sind ungerade, da allein der erste Summand ungerade ist. $D$ ist teilerfremd zu 6. Daher ist $g=\gcd(D,B^{(i)})$ rotationsunabhängig. Die rationalen Zustände $B^{(i)}/D$ haben alle denselben gekürzten Nenner $q=D/g$. Bei $q=1$ sind alle positiv ganz und ungerade. Die Rotationsgleichung garantiert dann die **exakte** Bewertung. Bei $q>1$ ist kein einziger Zustand ganz. Die Zweierbewertung eines rationalen Werts ist hier lediglich die Bewertung des Zählers abzüglich der des Nenners.

Ein wiederholter Zustand hätte dieselben nächsten Bewertungen und damit identische Rotationen. Bei primitivem Wort ist das unmöglich. Die Rotation zum Minimum liefert alle strikten inneren Ungleichungen. Für $k>1$ kann der Zyklus die Eins wegen F02 nicht enthalten. Umgekehrt folgt die Wortprimitivität aus E03. Damit ist die Wortentscheidung für jedes gegebene Wort vollständig.

**BEWIESEN (B07, I05).** Setze $R=2^A/3^k$ und verwende die Phasenbreite $W$ aus E06. Für jede Rotation gilt $S_j\le jA/k+W$. Daher

$$
M\le \frac{2^W3^{k-1}}D \sum_{j=0}^{k-1}R^{j/k}
<\frac{2^W k 2^A}{3D}=:U_*.
$$

Seien zwei verschiedene Stellen über $t$ Schritte mit Exponentensumme $h$ und Zähler $b$ verbunden, $0<t<k$. Dann gilt

$$
x_{i+t}-x_i=b/2^h-(1-3^t/2^h)x_i.
$$

Bei $1\le 2^h/3^t\le R$ liegt der abzuziehende Term zwischen 0 und $(1-1/R)U_*=2^W k/3$, mit strikter oberer Grenze. Für die Summe $L_j$ der letzten $j$ Exponenten des Abschnitts gilt $L_j\ge jA/k-W$. Also

$$
0<b/2^h=\sum_{j=1}^t3^{j-1}2^{-L_j}
\le\frac{2^W}3\sum_{j=1}^t R^{-j/k}<2^W k/3.
$$

Der Abstand ist kleiner als dieselbe Grenze. Der Vergleich mit E07 ist nur bei erfüllter Bedingung an die Verbindung zulässig.

## V2 – Gleichzeitige Abstände auf jeder Teilmenge

**BEWIESEN (J08).** Wähle $m\ge2$ Zustände und sortiere sie als $z_1<\cdots<z_m$, mit $T=z_m-z_1$. Für jedes Paar bestimme die maximale gemeinsame Zukunft von $l$ Exponenten mit Summe $H$ und die maximale gemeinsame Vergangenheit von $u$ Exponenten unmittelbar vor den beiden Stellen. Beide Längen sind wegen E03 endlich. Seien $a,a'$ die ersten ungleichen Exponenten nach der gemeinsamen Zukunft. Dann gilt paarweise

$$
v_2(z_j-z_i)=e_{ij}=H+\min(a,a'),\qquad v_3(z_j-z_i)\ge u_{ij}=u.
$$

Durch Subtraktion entlang der gleichen Zukunft wird die Differenz mit $3^l/2^H$ multipliziert. Am ersten abweichenden Schritt ist das Dreifache der dann vorliegenden Differenz die Differenz zweier ungerader Zahlen mal verschiedenen Zweierpotenzen. Das gibt die exakte Zweierbewertung. Subtraktion entlang der Vergangenheit liefert die Dreierpotenz, da die Halbierungen zu 3 teilerfremd sind.

Schreibe $K=\binom m2$, $F=\prod_{r=1}^{m-1}r!$, $V=\prod_{i<j}(z_j-z_i)$ und

$$
L=F\,2^{\max(0,\sum e_{ij}-v_2(F))}
3^{\max(0,\sum u_{ij}-v_3(F))}.
$$

Dann gilt $L\mid V$ und

$$
L\le V\le T^K\prod_{r=1}^{m-1}
\min\left(1,\frac r{m-r}\right)^{m-r}.
$$

Für jede Primzahlpotenz $p^b$ zählt man die Paare gleicher Restklasse. Die Summe der Binomialkoeffizienten $\binom{n_j}2$ der Klassenbesetzungen ist minimal, wenn sich die Besetzungen um höchstens eins unterscheiden. Umschichten von einer um mindestens zwei größeren in eine kleinere Klasse vermindert die Summe. Aufeinanderfolgende ganze Zahlen erreichen dieses Minimum gleichzeitig für jede Potenz und haben Differenzenprodukt $F$. Summieren über $b$ ergibt $F\mid V$. Die beiden zusätzlichen Bewertungen werden durch Maxima mit diesem Grundbedarf kombiniert. Für die obere Schranke summiere die $m-r$ Abstände der Rangweite $r$. Jede benachbarte Lücke kommt höchstens $r$ Mal vor. Die Summe ist somit höchstens $rT$. Das geometrische Mittel liegt unter oder beim arithmetischen und jeder Abstand ist höchstens $T$. Multiplikation liefert die Behauptung.

Die zugrunde liegende Produktmethode steht bereits in [Runde 7](FORSCHUNG_GLOBALE_ZYKLUSDIFFERENZEN.md). Die Teilmengenform erlaubt die Wahl eines engen Rangintervalls. Ein stets überfülltes Intervall ist **OFFEN**.

## V3 – Gewöhnliche Periode und quadratische Änderungen

**BEWIESEN (G05, J05).** Zu jedem ungeraden Ziel $y=x_{i+1}$ gehören genau die geraden Werte $2^h y$ mit $1\le h\le a_i$. Verschiedene Ziele haben verschiedene ungerade Anteile. Zusammen mit $y$ ist ihre Summe $(2^{a_i+1}-1)y=6x_i+2-y$, ihr Produkt $2^{a_i(a_i+1)/2}y^{a_i+1}$. Das gibt G05.

Multipliziere $(2^{a_i}-3)y-1=3(x_i-y)$ mit $y$ und summiere. Wegen $\sum x_i^2=\sum y^2$ erhält man

$$
P_1-\sum_i(2^{a_i}-3)x_{i+1}^2
=\frac32\sum_i(x_{i+1}-x_i)^2
\ge\frac{6(M-N)^2}{k}>0.
$$

Die Abschätzung folgt aus Cauchy und G06. Für G06 benötigt der Weg vom Minimum zum Maximum mindestens den Zuwachs $M-N$. Jede der $s$ Anstiegsphasen gewinnt höchstens $M-N$. Die Gesamtvariation ist das Doppelte aller Gewinne.

## V4 – Schnitte durch die sortierte Zustandsmenge

**BEWIESEN (J01–J04).** Bei gegebenen vollständigen Werten bestimmt 01 die Nachfolger. Sind diese eine einzige zyklische Permutation der Menge, folgt bereits die Periode. Die zeitliche Ordnung ist dann bis auf Rotation bestimmt. Aus bloßen Rangdaten folgt die Zugehörigkeit zur Menge noch nicht.

Bezeichne den internen Vorgänger des sortierten Werts $y_j$ mit $p_j$ und seinen **eingehenden** Exponenten mit $\beta_j$, also $2^{\beta_j}y_j=3p_j+1$. Für $1\le h<k$ seien $c_h$ der ersten $h$ Vorgänger oberhalb $y_h$. Genau so viele der unteren Werte fehlen in dieser Vorgängermenge. Es gilt $1\le c_h\le\min(h,k-h)$, denn ohne Austausch wäre die untere Menge ein abgeschlossener echter Teil der Bahn.

Für jede streng wachsende Funktion $f$ gilt

$$
\sum_{j=1}^h(f(p_j)-f(y_j))
\ge \sum_{j=h+1}^{h+c_h}f(y_j)
-\sum_{j=h-c_h+1}^{h}f(y_j)>0.
$$

Rechts stehen die kleinsten möglichen Zugänge und die größten möglichen Abgänge. Diese Schranke ist für freien Mengenaustausch scharf. Erreichbarkeit durch Collatz wird damit nicht behauptet. Für $f(y)=y$ beträgt jede der $c_h$ gepaarten Differenzen mindestens $2c_h$. Somit

$$
\sum_{j\le h}((2^{\beta_j}-3)y_j-1)\ge6c_h^2.
$$

Für $f(y)=\log(3y+1)$ folgt

$$
(\log 2)\sum_{j\le h}\beta_j
=\sum_{j\le h}\log(3+1/y_j)+\sum_{j\le h}(f(p_j)-f(y_j)).
$$

Der erste Summand hat pro Glied einen strikt höheren Mittelwert als über alle Ränge, weil seine Terme streng fallen. Der zweite ist positiv und verschwindet über alle Ränge. Also

$$
\sum_{j\le h}\beta_j\ge\lfloor hA/k\rfloor+1.
$$

Jedes obere Reststück hat folglich einen kleineren Durchschnitt als $A/k$. Mit $Q_h=\sum_{j\le h}(\beta_j-A/k)>0$ und $Q_k=0$ liefert partielle Summation

$$
\sum_j(\beta_j-A/k)f(y_j)
=-\sum_{h<k}Q_h(f(y_{h+1})-f(y_h))<0
$$

für jede streng wachsende Funktion. Das erzwingt keine paarweise Monotonie allein aus den Präfixsummen. Schon die abstrakte Liste $(3,1,2,1)$ erfüllt die strikten Mittelbedingungen trotz eines inneren Anstiegs. Das Beispiel prüft nur die logische Folgerung für Listen.

## V5 – Gemeinsame Wirkung von Rangordnung und Bewertung

**BEWIESEN (J07).** Angenommen, alle Exponenten liegen in $\{1,2\}$. Prüfe zwei Trennungen gleichzeitig.

1. Alle $r$ Anstiegsstarts liegen unter allen $d$ Abstiegsstarts.
2. Alle Anstiegsziele liegen über allen Abstiegszielen.

Innerhalb jeder Gruppe bleibt die Ordnung nach C06 erhalten. Bei Rängen $j=0,\ldots,k-1$ bildet daher die erste Gruppe auf $d,\ldots,k-1$ und die zweite auf $0,\ldots,d-1$ ab. Die Rangabbildung ist Addition von $d$ modulo $k$. Der Exponent beträgt genau eins plus den Übertrag. Nach $l$ Schritten ist die Exponentensumme folglich

$$
l+\left\lfloor\frac{j+ld}{k}\right\rfloor.
$$

Die Summen gleicher Länge unterscheiden sich höchstens um eins. V6 schließt dies ganzzahlig aus. Mindestens eine der beiden Trennungen muss also scheitern.

**BEWIESEN (J06).** Wäre $M\le2N$, so wäre $2^{a_i}\le6+1/N<8$ nach B03. Gäbe es einen Abstiegsstart $x$ unter einem Anstiegsstart $y$, so wäre $U(y)/U(x)=2(3y+1)/(3x+1)>2$. Das widerspricht der Spannweite. Auch die zweite Trennung gilt, denn

$$
\frac{3N+1}{2}>\frac{3M+1}{4}.
$$

Damit greift J07. Also $M>2N$. Wegen $M\equiv1\bmod4$ und $2N\equiv2\bmod4$ folgt

$$
\boxed{M\ge2N+3}.
$$

**Gegenprüfung. WIDERLEGT** ist die Übertragung auf rationale Schleifen. Das Wort $(1,2,2)$ hat $D=5$ und die zyklischen Zähler $23,37,29$. Tatsächlich gilt $3\cdot23+5=2\cdot37$, $3\cdot37+5=4\cdot29$, $3\cdot29+5=4\cdot23$ nach Multiplikation der affinen Gleichungen mit dem gemeinsamen Nenner 5. Alle Zustände sind größer als 1 und $37/23<2$. Die Ganzzahligkeit wird im nächsten Beweis benötigt.

## V6 – Warum vollständig ausgeglichene Fenster ausscheiden

**BEWIESEN (E08, I04).** Angenommen, für jede Länge zwischen 1 und $k-1$ schwanken die zyklischen Fenstersummen um höchstens eins. Falls $g=\gcd(A,k)>1$, ist der Mittelwert für Länge $k/g$ ganzzahlig. Dann sind alle Summen dieser Länge gleich. E04 widerspricht E03.

Bei $\gcd(A,k)=1$ wähle $1\le t<k$ mit $tA=mk+1$. Unter den Summen $H_i$ der Länge $t$ liegt genau eine bei $m+1$, der Rest bei $m$. Rotiere so, dass $H_0=m$. Die um $t$ verschobenen Präfixsummen erfüllen

$$
S'_j-S_j=H_j-H_0.
$$

Das folgt durch Subtraktion mit zyklisch fortgesetzten Exponenten. Unter $0\le j<k$ gibt es genau einen positiven Unterschied, nämlich 1 bei einem Index $j_*$. Also

$$
B'-B=3^{k-1-j_*}2^{S_{j_*}}.
$$

Nach V1 müsste $D$ diese Differenz teilen. Aber $D$ ist zu 6 teilerfremd und größer als 1, denn $A\ge4$ nach G01 und $D\equiv5$ oder $7\bmod8$. Das ist unmöglich.

Die obere Grenze in I04 folgt am Maximum der Phase aus E06. Gleichheit verlangte dort $S_j=\lfloor jA/k\rfloor$ für jedes $j$, weil alle Gewichte positiv sind. Differenzen dieser Bodenfunktion schwanken für feste Länge um höchstens eins, auch über den Periodenrand. Damit gilt I04 sogar **strikt**. Da beide Seiten ganze Zahlen sind, beträgt der Verlust mindestens eins.

## V7 – Wenige Phasen und große Höhen

**BEWIESEN (H03).** Setze $L=M/N$, $c=1/\log(3/2)+1/\log(4/3)$ und $b=\log(7/6)/\log(4/3)$. Nach D06 gilt

$$
k/s\le\frac{\log((M+1)/(N+1))}{\log(3/2)}
+\frac{\log((M-1)/(N-1))}{\log(4/3)}
\le c\log L+b.
$$

Denn der erste Quotient der Zustandsgrößen ist höchstens $L$, der zweite höchstens $LN/(N-1)\le7L/6$. Folglich $L\ge\exp((k/s-b)/c)$. Wenn $s=o(k)$, muss $L$ mindestens exponentiell in $k/s$ wachsen. Bei begrenztem $L$ sind die einzelnen Phasen nach D03 und D04 begrenzt, und $s\ge k/(c\log L+b)$. Die Argumente brauchen keine Gleichverteilung der Phasen.

## V8 – Gegenprobe bei beschränkten Exponenten

**WIDERLEGT (O02) im rationalen Modell.** Nehme für jedes $m\ge1$ einen Block aus $m$ Einsen und danach $2m$ Zweien. Das Wort ist primitiv, da der zyklische Wechsel von 2 zu 1 genau einmal vorkommt. $R=(32/27)^m>1$. Die affine Gesamtvorschrift hat Steigung $1/R<1$ und bildet 1 auf einen größeren Wert ab, da die Zweierblöcke 1 fixieren und die Einserblöcke sie anheben. Ihr Fixpunkt $N$ liegt also über 1. Jeder Zustand bleibt über 1. Der Anstieg endet beim Maximum $M$ und der Abstieg beim Minimum $N$. Es gilt

$$
M+1=(3/2)^m(N+1),\qquad 4^{2m}(N-1)=3^{2m}(M-1).
$$

Somit $M/N>(3/2)^m$. Wären die Werte ganzzahlig, so wäre $N\ge1+3^{2m}$ nach der zweiten Gleichung. G09 verlangte zugleich $N\le m/(R-1)\le27/5$, da $(1+5/27)^m\ge1+5m/27$. Das schließt diese Familie ganzzahlig aus. Die Rechnung verwendet G09 erst unter der Ganzzahligkeitsannahme.

**OFFEN.** Die Schranke J06 und der Phasentest V7 lassen viel größere Verhältnisse zu. V8 zeigt die Grenze einer Argumentation allein mit dem Exponentenmaximum. Weder die Existenz einer echten weiteren Periode noch eine universelle Unvereinbarkeit der Bedingungen ist hier bewiesen.
