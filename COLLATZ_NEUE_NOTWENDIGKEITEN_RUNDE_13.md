# Runde 13 · Neue Notwendigkeiten

**BEWIESEN** unter der Arbeitsannahme Z aus [dem Katalog](COLLATZ_BEDINGUNGSKATALOG.md). Alle Aussagen gelten für beliebiges $N>1$, ohne empirische Grenze. Die IDs bezeichnen Folgerungen, ihre logische Unabhängigkeit wird nicht behauptet. Wir schreiben $r,d$ für die Anzahlen der Anstiege und Abstiege, $s$ für die Zahl der Anstiegsphasen, $E=\sum(a_i-2)_+$, $R=2^A/3^k$, $D=2^A-3^k$. Alle Indizes sind zyklisch.

## Q01 · Paarvielfalt und erzwungene Wiederholung

**Notwendige Bedingung für Z.** Unter den $k$ zeitlich benachbarten geordneten Exponentenpaaren gibt es bei $t$ verschiedenen Typen mindestens
\[
 k-t\ge\max\{1,\lceil(2k-A-2)/2\rceil\}
\]
über die ersten Vorkommen hinausgehende Treffer.

**Beweis aus A02, G01, E04, G02 und G03.** Es gilt $3/2<A/k<5/3$, denn $3^2>2^3$ und $(3+1/7)^3<32$. Die positiven ganzen Zahlen $u=2A-3k$, $v=5k-3A$ erfüllen $k=3u+2v\ge5$. Ein Paar kostet seine Exponentensumme. Unter verschiedenen Paaren beträgt das gesamte Defizit gegenüber Kosten 4 höchstens 4, nämlich 2 bei $(1,1)$ und je 1 bei $(1,2),(2,1)$. Folglich $2A\ge4t-4$. Dies gibt die angegebene zweite Schranke und erzwingt bei $k\ge6$ wegen $A<5k/3$ schon eine Wiederholung.

Angenommen, alle Paare seien verschieden. Dann bleibt $k=5$, $A=8$ und Gleichheit im Defizitargument. Die drei billigeren Paare müssen vorkommen, die übrigen kosten genau 4. In einem zyklischen Wort stimmen Ein- und Ausgangszahlen jedes Symbols überein. Daher muss neben dem höchstens einmal verfügbaren Diagonalpaar der Kosten 4 ein nichtdiagonales Paar und dann auch dessen Gegenrichtung auftreten. Die beiden Plätze verbinden also 1 und 3 in beiden Richtungen. Die beiden von 1 verschiedenen Buchstaben sind isoliert. Rotiert zum einzigen Doppelanstieg lautet das Wort $(1,1,a,1,b)$ mit $a+b=5$, $a,b\ge2$.

Am so gewählten Start ist $D=13$ und nach 00
\[
 B=81+54+36+3\cdot2^{2+a}+2^{3+a}=171+5\cdot2^{a+2}.
\]
Ganzzahligkeit verlangt $2^{a+2}\equiv10=2^{10}\pmod{13}$. Die Ordnung ist 12, weil $2^6\equiv-1$ und $2^4\equiv3$ und jeder echte Teiler von 12 die 6 oder die 4 teilt. Das widerspricht $4\le a+2\le5$.

**Gegenprüfung.** Die Rotation braucht keinen Minimumsstart. Die Kostenschranke allein lässt den Gleichheitsfall offen. Erst die Teilbarkeit schließt ihn aus. Gezählt werden überlappende Fenster, keine disjunkten Blöcke. Der Beweis bestimmt weder den wiederholten Typ noch dessen Lage.

## Q02 · Dieselben Treffer an drei Zeitpunkten

**Universelle Existenz, bedingte Höhe.** Es gibt ein Paar $(a,b)$ mit $c\ge2$ Treffern. Für jedes solche Paar seien $W_0,W_1,W_2$ die Spannweiten der zugehörigen Zustände vor, zwischen und nach den beiden Schritten. Mit $p(c)=3\lfloor(c-1)/2\rfloor+((c-1)\bmod2)$ gilt für dieselbe positive ganze Zahl $n\ge p(c)$
\[
 (W_0,W_1,W_2)=2n(2^{a+b},3\cdot2^b,9).
\]
Insbesondere $M-N\ge2p(c)\max(2^{a+b},3\cdot2^b,9)$.

**Beweis aus Q01, 02, C01, C06 und E07.** Die Startdifferenzen sind Vielfache von $2^{1+a+b}$, weil die Enddifferenzen gerade sind und 9 ungerade ist. Auf diesem Gitter fehlt wegen C01 in jeder Dreiergruppe eine Klasse. Jeder zweite Abstand überspannt daher mindestens drei Gittereinheiten und jeder einzelne mindestens eine. Die äußersten Starts bleiben unter beiden positiven affinen Abbildungen die äußersten Bilder. Division ihrer Startdifferenz durch die Gitterweite liefert $n$, Multiplikation mit $3/2^a$ und dann $3/2^b$ die beiden weiteren Spannen. So werden I01, M02 und N09 am selben Zeugen aktiviert.

**Gegenprüfung.** Bei $a=1,b\ge2$ übertrifft der mittlere Faktor beide äußeren. Bei anderen Typen muss das nicht gelten. Die drei Spannen dürfen sich räumlich überschneiden und werden nicht addiert.

## Q03 · Alle Anstiegsstarts und die gesamte Variation

**Notwendig für Z.** Sei $V(j)=4p(j)$, $P(j)=12p(j)$ wie in K04. Dann
\[
 M\ge(3N+1)/2+6p(r),
\quad r(N+1)+\sum_{j=1}^r V(j)
 \le 2s(M-N)-2\sum_{j=1}^s(P(j)+V(j)).
\]

**Beweis aus A01, B01, C01, D01, G06 und L03.** Die sortierten Anstiegsstarts $z_j$ liegen sämtlich in der Klasse 3 modulo 4 und sind dreierfrei. Das Gitterargument aus Q02 mit Schritt 4 liefert $z_j\ge N+V(j)$. Hier sind $z_1=N$ und $z_r=(2M-1)/3$ exakt, da alle Anstiege dieselbe streng wachsende Vorschrift haben und $M$ durch einen solchen erreicht wird. Das ergibt die erste Schranke. G06 liefert die Gesamtvariation $\sum(z_j+1)$. Jede Lücke der sortierten Zustände wird nach J02 in beiden Richtungen gleich oft passiert. L03 begrenzt die halbe Variation von oben und liefert die zweite Schranke.

**Gegenprüfung.** Auch innere Anstiegsstarts zählen. $P$ gilt nur für Gipfel. Die beiden Gitter werden separat angewandt, es wird keine Disjunktheit ihrer Intervalle unterstellt. Wegen $r=2k-A+E>k/3$ ist der Summenzuschlag echt positiv.

## Q04 · Fehlende Zweien und erzwungene Höhe

**Universelle Alternative.** Schreibe $n_2$ für die Häufigkeit von 2 und $t_3$ für die Zahl der Starts dreier aufeinanderfolgender Einsen. Dann
\[
 t_3\ge k-3d\ge k-\tfrac32(A-k+n_2).
\]
Insbesondere erzwingt $8M<27N+19$ die Ungleichung $n_2\ge 5k/3-A>0$ und den Differenzen-ggT $T=2$ aus P10.

**Beweis aus D02, D03, D05, Q01 und P10.** Eine Anstiegsphase der Länge $l$ hat $(l-2)_+$ solche Starts. Summieren ergibt mindestens $r-2s\ge k-3d$. Ferner $A-k\ge n_2+2(d-n_2)$. Jeder Dreieranstieg erzwingt $8(M+1)\ge27(N+1)$. Fehlt er, folgt die Schranke für $n_2$ durch Umstellen. Da auch Exponent 1 vorkommt, gilt P10. Direkt teilt jeder gemeinsame Differenzenteiler für Zustände mit gemeinsamem Rest $z$ sowohl $2z-3z-1$ als auch $4z-3z-1$, also 2. Gerade Differenzen geben Gleichheit.

**Gegenprüfung.** Die Höhenbedingung ist strikt. Das Auftreten der 2 schließt Dreieranstiege an anderen Stellen durch diese Rechnung nicht aus. $t_3$ zählt auch überlappende Starts.

## Q05 · Logarithmische Belegung der Rangschnitte

**Notwendig für Z.** Für sortierte Zustände $y_h$, Schnittzahlen $c_h$ aus J02 und $C=\max c_h$ gilt
\[
 C\ge\max\left\{
 \frac{r\ln(3/2)}{\ln((M+1)/(N+1))},
 \frac{d\ln(4/3)+E\ln2}{\ln((M-1)/(N-1))}
 \right\},\qquad C\le s.
\]
Die zweite untere Schranke ist bei $E>0$ strikt. Die erste wird genau bei $s=1$ erreicht.

**Beweis aus J02, D01, F08, D04 und L01.** Gewichte die Lücke nach Rang $h$ mit $w_h^\pm=\ln((y_{h+1}\pm1)/(y_h\pm1))>0$. Jede aufsteigende Kante von $x$ nach $y$ hat $(y+1)/(x+1)=3/2$. Jede absteigende Kante hat $3(x-1)=2^a(y-1)+2^a-4$. Teleskopieren über die übersprungenen Lücken und dann Summieren ergibt
\[
 \sum c_hw_h^+=r\ln(3/2),\qquad
 \sum c_hw_h^-=d\ln(4/3)+E\ln2+
 \sum_{a\ge2}\ln\left(1+\frac{2^a-4}{2^a(y-1)}\right),
\]
mit dem jeweiligen Ziel $y$. Jede Phase steigt über denselben Schnitt höchstens einmal. Ersetzen aller $c_h$ durch $C$ liefert die Schranken. Gleichheit links verlangt konstante $c_h$ im Innern. Da $c_1=1$ und die Variation einschließlich der Randnullen $2s$ beträgt, ist dies äquivalent zu $s=1$.

**Gegenprüfung.** Die Identitäten benutzen unterschiedliche Gewichte. Man darf die Verluste der Abstiege nur bei $E=0$ streichen. Anders als bei einer separaten Phasenabschätzung müssen mindestens $C$ Anstiege und $C$ Abstiege eine gemeinsame Schwelle passieren.

## Q06 · Talgewichte und relative Rückkehrbilanz

**Endliche Schranke für Z und Äquivalenz für Familien.** Für die lokalen Täler $v_i$, die folgenden Gipfel $p_i$ und $U=\sum_{i=1}^s1/v_i$ gilt
\[
 \frac U4\le\ln R
 <\sum_i\left(\frac1{v_i}-\frac1{p_i}+
 \frac1{v_i-1}-\frac1{p_i-1}\right)
 <\frac{2N}{N-1}U\le\frac{2s}{N-1}.
\]
Damit gilt entlang jeder hypothetischen Familie $R\to1\iff U\to0$. Insbesondere genügt $s/N\to0$ auch ohne Annahme an $k/N$ oder $M/N$.

**Beweis aus G01, D01, D04 und D05.** Jeder Talbeitrag ist nach $\ln(1+t)\ge t/(1+t)$ mindestens $1/(3v_i+1)\ge1/(4v_i)$. Nach oben genügt $\ln R<\sum_x1/(3x)$. Auf einem Anstieg $x\to y$ ist $1/(3x)<1/x-1/y$, weil $y>3x/2$. Auf einem Abstieg gilt $1/(3x)<1/(3(x-1))\le1/(y-1)-1/(x-1)$ nach D04. Jede Kante wird genau einmal erfasst. Der Abstieg vom Gipfel $p_i$ endet am nächsten Tal $v_{i+1}$. Die zyklische Summation erlaubt die Umindexierung. Weglassen der negativen Terme und $v_i/(v_i-1)\le N/(N-1)$ geben die restlichen Grenzen. Der Faktor ist für $N\ge7$ gleichmäßig beschränkt.

**Gegenprüfung.** Ein einzelnes tiefes Tal liefert nur einen unteren Beitrag. Die Umkehr $U\to0\Rightarrow s/N\to0$ benötigt für diesen Vergleich etwa beschränkte Talhöhen relativ zu $N$. Ohne diese Zusatzannahme folgt hier nur $s/\max v_i\to0$.

## Q07 · Komplementäre Schnitte im ganzen Wort

**Notwendig für Z.** Bei jeder Rotation und jedem Schnitt $w=uv$ in nichtleere Teile gilt
\[
 \gcd(D,B(u))=\gcd(D,B(v)).
\]
An jeder Schnittstelle mit Restlänge eins ist der Wert 1. Bei Restlänge zwei und erstem Restexponenten $a$ ist er $\gcd(D,3+2^a)$. Insbesondere tritt an mindestens $r$ Schnittstellen der Wert $\gcd(D,5)$ auf.

**Beweis aus F03, G02, 04 und A01.** Am jeweiligen Start gilt $D x=B(w)$. Modulo $D$ sind 2 und 3 Einheiten. Daher stimmen die ggT beider Summanden der Verkettungsformel mit $D$ überein, einschließlich voller Primzahlpotenzen. Die Restzähler folgen aus 00. Jede der $r$ Einsen kann den Zweierrest beginnen, denn $k\ge5$ nach Q01.

**Gegenprüfung.** Die erste Aussage ist die gleichzeitige Anwendung von I02 auf alle Teiler in beiden Rotationen. Der quantitative Teil betrifft dieselben zyklischen Schnitte. Übereinstimmende ggT allein beweisen keine Auslöschung der beiden Reste.

## Q08 · Aktivierung der zweiten Höhenannahme

**BEWIESEN für Z unter alleiniger Zusatzannahme $4M<9N+5$.** Dann gelten beide Höhengrenzen aus N04. Die Periode enthält sowohl einfache als auch doppelte Abstiegsphasen und keine längeren. Insbesondere liegen gleichzeitig $s=2k-A$, $C\le s$ mit der Untergrenze Q05 und $T=2$ vor. Für die Häufigkeiten der doppelten und einfachen Abstiegsphasen gelten genau $u=2A-3k$ bzw. $v=5k-3A$ aus Q01.

**Beweis.** K02 gibt $8N+60\le4M<9N+5$, also $N>55$. Daher $13N>283$, äquivalent zu
\[
 (9N+1)/4 < (64/27)(N-1).
\]
Links steht eine strikte obere Schranke für $M-1$. Damit greift D04 gegen drei Abstiege. Zwei Anstiege scheitern schon an D03. Wegen $3M+1<8N$ lässt B03 nur 1 und 2 zu. Somit sind die $s=r=2k-A$ Anstiege isoliert, $d=A-k$ und $d-s=u$, $2s-d=v$. Beide Zahlen sind positiv nach Q01. P10 liefert $T=2$. In jedem Fenster der Länge $n$ liegen folglich zwischen $\lfloor n/3\rfloor$ und $\lceil n/2\rceil$ Einsen. Dies aktiviert N04 auch an den beiden dort bezeichneten Extremwegen. Da $d>s$, treten zwei aufeinanderfolgende Zweien auf. D04 im Gleichheitsfall erzwingt am Start $16\mid x-1$ und am Ziel $9\mid y-1$.

**Gegenprüfung.** Die Reduktion der zweiten Hypothese benutzt K02 für ganze Zyklen. Aus zwei beliebigen positiven Größen mit der ersten Höhengrenze folgt sie ohne Untergrenze für $N$ nicht allgemein. Die erste Höhengrenze bleibt bedingt. Bei Familien mit $M/N\to2$ gilt sie schließlich.

## Q09 · Durch den Differenzenteiler erzwungene Anstiegslänge

**BEWIESEN.** In Z sei $b=\gcd_i(a_i-1)$ wie in P10. Dann
\[
 \frac{M+1}{N+1}\ge (3/2)^{\lfloor3b/2\rfloor}.
\]
Ist $T>2$, gilt dies auch mit $b$ ersetzt durch die multiplikative Ordnung von 2 modulo $T/2$.

**Beweis.** Jeder Abstieg kostet mindestens $b$ Halbierungen über der ersten. Q01 gibt $bd\le A-k<2k/3$. Wegen D05 ist $r/s\ge (k-d)/d>3b/2-1$. Eine Phase erreicht also mindestens $\lfloor3b/2\rfloor$ Anstiege. D03 liefert die Grenze. P10 liefert $T\mid2(2^b-1)$, also teilt bei $T>2$ die angegebene Ordnung $b$.

**Gegenprüfung und Korrektur des Audits zu P10.** Für $T=2$ sind 1 und 2 im Wort hinreichend. Ihre behauptete Notwendigkeit im Wortmodell ist **WIDERLEGT**. Das primitive formale Wort $(1,3,4)$ hat $2^8>3^3$, Minimumsexponent 1 und $b=\gcd(2,3)=1$. Somit teilt $T$ die 2 und die normierten Rotationszähler sind ungerade, also $T=2$. Das Beispiel prüft nur die Umkehrung. Es liefert keinen ganzzahligen Zyklus. Die Originalaussage von P10 bleibt gültig.

## Q10 · Gleichzeitige Belegung eines Rangschnitts

**BEWIESEN für Z.** Setze $g_h=y_{h+1}-y_h$ und $C=\max c_h$ wie in Q05. An jedem inneren Schnitt gilt
\[
 3V(c_h)+2g_h\le y_h+1,\qquad
 y_{h+1}+\tfrac32 V(c_h)\le M.
\]
Insbesondere $M\ge \tfrac92 V(C)+5$ und die rechte Seite darf mit der aufgerundeten unteren Grenze für $C$ aus Q05 berechnet werden.

**Beweis aus J02, C03, D01, Q03 und Q05.** Die $c_h$ aufsteigenden Starts liegen alle zwischen $(2y_{h+1}-1)/3$ und $y_h$. Ihr Abstand vom kleinsten bis zum größten beträgt mindestens $V(c_h)$ nach dem Gitterargument von Q03. Umstellen gibt die erste Grenze. Ihre Ziele liegen oberhalb des Schnitts und ihre Spanne ist exakt das Anderthalbfache der Startspanne. Das gibt die zweite. Am maximal belegten Schnitt folgt $M\ge(9/2)V(C)+3g_h-1$ und $g_h\ge2$.

**Gegenprüfung.** Die untere Startgrenze ist inklusiv, denn das erste Ziel darf genau $y_{h+1}$ sein. Gleiche Anstiegsrichtung allein genügt nicht für die Intervallschranke. Es muss derselbe Schnitt sein. Die kombinierte globale Grenze muss Q03 nicht übertreffen, die Ortsbindung gilt jedoch für jeden einzelnen Rang.
