# Runde 15 · Welche Abstände erkennen die ganze Schleife?

[Ausgangssätze R01–R05](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md) · [Synergien und Katalogabdeckung](COLLATZ_SYNERGIEN_RUNDE_15.md)

R sei eine positive rationale affine Schleife eines primitiven Wortes mit $k>1$ und $D>0$. Wie im [Prüfbericht](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md) gelten $x_i=z_i/q=B^{(i)}/D$, $g=\gcd(D,B^{(0)})$, $D=gq$, $B^{(i)}=gz_i$. Die $z_i$ sind ungerade und zu q teilerfremd. Z bedeutet $q=1$. Für Anstiege und Rangargumente setzen wir $N>1$ voraus. Alle Indizes und Vergleiche beziehen sich auf dieselbe Schleife.

## S01 · Gemeinsame Aussagekraft mehrerer Verbindungen

**BEWIESEN in R.** Wähle eine nichtleere Menge von Verbindungen mit Längen $l_j$ und Halbierungssummen $H_j$. Sei e das kgV der gekürzten Abstandnenner und $h=q/e$ der Faktor, der dabei nicht erfasst wird. Für jeden ganzzahligen Linearkombinationsvektor
$$
 (l,H)\in\langle(k,A),(l_1,H_1),(l_2,H_2),\dots\rangle_{\mathbb Z}
$$
gilt $3^l\equiv2^H\bmod h$ mit Inversen für negative Exponenten. Hat die Matrix dieser Ausgangsvektoren Rang zwei und ist m der positive ggT ihrer zweireihigen Minoren, so
$$
 h\mid\gcd(D,2^m-1,3^m-1).
$$
Ist die rechte Seite 1, entscheiden ganzzahlige Abstände der gewählten Verbindungen gemeinsam die Ganzzahligkeit der Schleife. Insbesondere genügen $m=1,2,3$.

**Beweis.** R02 folgt direkt aus $2^{H_j}(z_{i+l_j}-z_i)=(3^{l_j}-2^{H_j})z_i+qB_{\rm Stück}$. Daher $h=\gcd(q,3^{l_1}-2^{H_1},\dots)$, denn für jeden Primteiler von q ist der größte sichtbare Exponent der Gesamtexponent minus der kleinsten Kürzung. Die Periodenzeile erfüllt dieselbe Kongruenz wegen $q\mid D$. Alle Potenzen von 2 und 3 sind Einheiten modulo h. Multiplikation und Inversion geben die Behauptung über Linearkombinationen. Aus zwei Zeilen mit Determinante d entstehen durch ganzzahlige Kombinationen $(d,0)$ und $(0,d)$. Bézout liefert beide Achsenvektoren mit m. Damit folgt die Teilbarkeit. Für m gleich 1, 2 oder 3 sind die betreffenden ggT von $2^m-1,3^m-1$ jeweils 1.

**Primzahlpotenzen und Gegenprobe.** Für jede unerkannte Potenz $p^a\mid h$ müssen beide multiplikativen Ordnungen modulo $p^a$ die Zahl m teilen. Die Umkehrung braucht zusätzlich die ursprünglichen Zeilenkongruenzen. Bei Rang eins gibt es keine positive Determinantengrenze. Auch bei Rang zwei und m größer eins kann die Messung vollständig sein. Der Test ist hinreichend. Ohne Abschätzung von m ist die ggT-Formel selbst nur R02.

## S02 · Benachbarte vollständige Tests sind arithmetisch gekoppelt

**BEWIESEN in R mit $N>1$.** Betrachte die zyklische Liste der Anstiegsstarts. Die Verbindungen zu ihrem jeweils nächsten Eintrag tragen ganze Exponentenblöcke. Markiere die beiden Typen aus R03
$$
 U=(1),\qquad V=(1,2).
$$
Ein markierter Block von x nach y hat $y>x$. Schreibe $d=q(y-x)$ und ordne U das Tripel $(P,T,b)=(3,2,1)$, V das Tripel $(9,8,5)$ zu. Dann
$$
 qx=Td-bq,\qquad qy=Pd-bq,\qquad
 4\mid d,\quad \gcd(d,q)=1.
$$
Für zwei direkt aufeinanderfolgende Markierungen gilt
$$
 T'd'-Pd=(b'-b)q.
$$
Sind die Typen verschieden, so ist $\gcd(d,d')=4$. Bei gleichen Typen folgt $d'/d=P/T$. Für gemischte Nachbarn mit entsprechenden positiven Differenzen $\Delta B,\Delta B'$ der Rotationszähler gilt daher
$$
 \gcd(\Delta B,\Delta B')=4g,\qquad
 q=\frac{4D}{\gcd(\Delta B,\Delta B')}.
$$

**Beweis.** Die beiden Weggleichungen sind $2y=3x+1$ und $8y=9x+5$. In beiden Fällen ist $P-T=1$. Umstellen gibt die Formeln und wegen $\gcd(qx,q)=1$ auch die Teilerfremdheit. Beide Enden sind Anstiegsstarts. Ihr jeweils nächster normierter Zähler ist ungerade, also gilt $3z+q\equiv2\bmod4$ an beiden Stellen. Die Differenz ist durch 4 teilbar. Am gemeinsamen Zustand müssen die Formeln für Ziel und nächsten Start übereinstimmen. Bei verschiedenen Typen teilt der gemeinsame Teiler $4q$ und ist zu q teilerfremd. Die Untergrenze 4 gibt Gleichheit. Für die Zählerdifferenzen multipliziert man beide Werte mit g.

**Folgen.** Der einfachere lokale Ausschluss $\gcd(\Delta B,\Delta B')\ne4D$ gilt nur an einem belegten Typwechsel. Unter Z haben die beiden wirklichen Abstände ggT genau 4. In R gilt dies für die normierten Abstände. Bei einer Kette gleicher Markierung der Länge n erzwingt die Wiederholung $4T^{n-1}\mid d_{\rm erster}$ und $4P^{n-1}\mid d_{\rm letzter}$, da $P,T$ teilerfremd sind und alle d durch 4 teilbar sind. Für den Abstand der äußersten Punkte dieser Kette folgt
$$
 qX\ge4\sum_{j=0}^{n-1} P^j T^{n-1-j}=4(P^n-T^n),\qquad X=M-N.
$$
Der strikte Anstieg macht die Summe zulässig.

**Gegenprüfung.** R03 erzwingt keine gemischten Nachbarn. In der engen Lage R08 gibt es überhaupt kein U. Die ggT-Formel ist ein exakter Test und kein Beweis, dass sein Wert kleiner als $4D$ sein muss.

## S03 · Wie die vollständigen Tests auf die Rangordnung wirken

**BEWIESEN in R mit $N\ge7$.** Seien $r,d_{\rm ab},s$ die Zahlen der Anstiege, Abstiege und Anstiegsphasen und $E=\sum(a_i-2)_+$. Die Anstiegsstartliste enthält $m_1=r-s$ Markierungen U und $m_2$ Markierungen V. Nach R03 gilt $m_2\ge5k-3A-2(r-s)$. Entfernt man alle unmarkierten Kanten, bleiben gerichtete Pfade einschließlich isolierter Knoten. Denn auf markierten Kanten steigen die Werte strikt und ein rein markierter Kreis ist unmöglich. Sind $b=r-m_1-m_2$ Kanten unmarkiert, dann $b\ge1$. Unter den b Pfaden hat mindestens einer mindestens $\lceil(m_1+m_2)/b\rceil$ Kanten.

Für jede markierte Kante e mit wirklichem Abstand $\Delta_e$ gilt
$$
 \Delta_U=(x+1)/2,\qquad \Delta_V=(x+5)/8 .
$$
Die Summe der markierten Anstiege muss durch die b übrigen Kanten ausgeglichen werden. Sämtliche Anstiegsstarts liegen zwischen N und $L=(2M-1)/3$. Daher
$$
 m_1(N+1)/2+m_2(N+5)/8\le b(L-N).
$$
Auch die Produktbilanz liefert
$$
 (3/2)^{m_1}(9/8)^{m_2}<(L/N)^b .
$$
Die Faktoren auf markierten Kanten sind strikt größer als die reinen Multiplikatoren, auf übrigen mindestens $N/L$. Mindestens eine Markierung existiert nach R03.

**Rangschwellen.** Für $y_1<\dots<y_k$ und die Aufwärtsquerungszahl $c_h$ aus J02 seien $b_h$ die V-Verbindungen, deren beide Anstiege die Schwelle nach Rang h überqueren. Dann
$$
 \sum_{h<k} b_h\ln\frac{y_{h+1}-1}{y_h-1}=m_2\ln(4/3),\qquad
 b_h\le c_h-1 .
$$
Denn bei einem V-Weg $x\to p\to y$ mit nachfolgendem Anstieg gilt $x<y<p<U_{\rm Collatz}(y)$, da $y=(9x+5)/8$ und $p=(3x+1)/2$. Die gemeinsamen Schnitte liegen genau zwischen y und p. Wegen $p-1=4(y-1)/3$ ergibt ihr Gewicht exakt $\ln(4/3)$. Die gezählten Verbindungen liegen in einem azyklischen Teilgraphen auf den $c_h$ querenden Anstiegsstarts, was die obere Grenze zeigt. Damit muss eine Schwelle mindestens
$$
 1+\left\lceil m_2\ln(4/3)/\ln((M-1)/(N-1))\right\rceil
$$
Anstiege tragen. Q10 gilt in Z an genau dieser Schwelle. Falls auch der zweite Start mit $(1,2)$ beginnt, greifen zusätzlich Q02 und R05. Mindestens $(m_2-m_1-E)_+$ V-Verbindungen haben diese Eigenschaft, weil jeder zweite Start nur einmal als Ziel vorkommt. Die gewichtete Formel gilt für diese Auswahl mit ihrer wirklichen Anzahl ebenso. Sie erzwingt bei positiver Anzahl eine gemeinsame Schwelle für mindestens die aufgerundete gewichtete Durchschnittszahl dieser ausgewählten Verbindungen.

**Gegenprüfung.** Die Schwelle aus dem Mittelwert muss nicht diejenige mit maximalem $c_h$ sein. Die Gleichung für alle V-Kanten ist eine Teilbilanz der Abstiege aus Q05. Ihre zusätzliche Information ist die Zuordnung zu den benachbarten vollständigen Tests. Für Q02 darf eine beliebige Teilgruppe identischer Paare gewählt werden. Ohne gemeinsame Querung darf man ihre Spannen nicht dem gewählten Schnitt zuordnen.

## S04 · Wiederholungen mit verschiedenen Nachbarschaften

**BEWIESEN in R.** Sei e das kgV der Nenner aller Abstände zwischen Startstellen desselben geordneten Exponentenpaares, über alle Paartypen, mit leerem kgV 1. Setze $h=q/e$. Fixiere einen Exponenten a. Konstruiere einen bipartiten Multigraphen mit links den Vorgängersymbolen b und rechts den Nachfolgersymbolen c maximaler a-Läufe. Jedes zeitliche Vorkommen $b,a^\ell,c$ gibt eine Kante von b nach c mit Länge $\ell$. Für jeden geraden geschlossenen Kantenzug sei j die alternierende Summe seiner Längen. Dann gilt
$$
 h\mid 3^{|j|}-2^{a|j|}.
$$
Bei $|j|=1$ und $a\in\{1,2\}$ erkennen die Paarabstände zusammen den vollen Nenner. Für mehrere Züge darf man den ggT der rechten Seiten mit D bilden.

**Beweis.** Nach Definition von e sind die normierten Zähler an gleichen Paarstarts kongruent modulo h. Die beiden ersten a-Zustände nach demselben b haben daher denselben Rest, denn der gemeinsame Schritt ab dem Paar $(b,a)$ multipliziert den Rest modulo h mit $3/2^b$. Die letzten a-Zustände vor gleichem c tragen denselben Rest wegen des Paares $(a,c)$. Alle Reste sind Einheiten. Auf der Kante vom ersten zum letzten a-Zustand ist der Faktor $(3/2^a)^{\ell-1}$, da die additive Größe nach Nennerbeseitigung q modulo h verschwindet. Im alternierenden Produkt entlang des geschlossenen Zugs kürzen sich alle Knotenreste und die konstanten Einsen im Exponenten. Das ergibt die Behauptung, auch bei parallelen Kanten.

**Gegenprüfung.** Die linke und rechte Kopie desselben Symbols dürfen nicht gleichgesetzt werden. $j=0$ liefert keine Information. Zwei Läufe mit Längenunterschied eins und identischen flankierenden Symbolen genügen für den Spezialfall. Die übrigen Exponenten des Wortes dürfen beliebig groß sein. Anders als in R04 muss ein solcher Zug bei allgemeinem Alphabet nicht durch das bisherige Argument existieren.

## Entscheidungskraft

S01 und S04 begrenzen den bei Messungen verlorenen Faktor. S02 erlaubt bei einem belegten Wechsel die exakte Berechnung von q aus zwei Zählerdifferenzen. S03 bindet zugehörige Zeit- und Rangdaten, ist aber bereits in R gültig. Für eine unabhängige Unmöglichkeit wäre eine Verletzung einer notwendigen Ganzzahligkeitsgrenze für alle verbleibenden Wörter zu beweisen. Keine der Äquivalenzen behauptet das.
