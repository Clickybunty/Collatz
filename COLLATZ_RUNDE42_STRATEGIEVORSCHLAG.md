# Strategie zur Abstimmung · Runde 42

**Status** · Beratung auf Basis von [Runde 41](COLLATZ_RUNDE41_ABSCHLUSS.md). Keine Durchführung der Forschungsrunde. [Bewertung, Quellen und Antworten A bis N](FORSCHUNGSBERATUNG_RUNDE_42.md). Die unten hergeleiteten Abschätzungen sind Vorrechnungen zur Auswahl der Beweisziele. Es wird keine wissenschaftliche Neuheit beansprucht.

## 1 · Aufgaben und Prioritäten

|Rang|Arbeitspaket|Prüfbares Ziel|
|---|---|---|
|0|Begriffe und Zielformen|R, F, E, Komponente, Zyklus und die drei Schrittzähler in Lean trennen.|
|1|Injektive Bilder und Kompensation|Eine explizite, von der Länge unabhängige Hülle für echte injektive Wege mit Minimum N beweisen.|
|2|Zwei Ränder am selben Schnitt|Die Defektfenster aus Runde 41 mit einem gemeinsamen Höhenintervall und wirklichen Vorgängern verschärfen.|
|3|Kleinerer seitlicher Start|Beim Komponentenminimum einen Anschluss unter dessen Mindesthöhe suchen. Die Aussage betrifft auch unbeschränkte Bahnen.|
|4|Kontrollen und Gesamtauswertung|Gewinn gegenüber direkter Iteration, früheren Hüllen und bereits bekannten Sätzen ausweisen.|

Rang 1 bietet einen klaren Satz, selbst wenn kein Widerspruch folgt. Rang 3 ist der direkte Angriff auf die volle Vermutung und benötigt eine eigenständige Idee. Eine universelle Trennung oder ein echter Gegenzeuge hat jederzeit Vorrang.

## 2 · Vorprüfung der Fasern

Bei festem y bilden $p,4p+1,16p+5,\ldots$ dieselbe U-Faser, sofern p ungerade positiv ist und $U(p)=y$. Ein U-Zyklus kann höchstens einen dieser Werte enthalten. Dasselbe gilt für eine Liste mit paarweise verschiedenen Nachfolgern. Die Aussage gilt nicht für die gesamte Komponente.

**Kandidat für eine exakte Rangverbesserung.** Zähle für $N\le z\le X$ nur ungerade dreierfreie z. Behalte je Faser den kleinsten erlaubten Vertreter im Intervall. Wegen der Verschiebung der Dreierklasse um eins ist der nächste größere dreierfreie Vertreter nach einem dreierfreien p genau

* $4p+1$ für $p\equiv1\bmod6$,
* $16p+5$ für $p\equiv5\bmod6$.

Folglich ist die Zahl belegbarer Fasern gleich der Zahl erlaubter Werte im Intervall abzüglich
$$\#\{p\ge N:p\equiv1\bmod6,\ 4p+1\le X\}
+\#\{p\ge N:p\equiv5\bmod6,\ 16p+5\le X\}.$$
Jeder gestrichene Wert hat genau einen unmittelbar vorhergehenden erlaubten Vertreter. Ketten der Länge drei kosten zwei Streichungen. Echte Reservierungen in den Listen sind vor dem Zählen zu berücksichtigen. Für festes N ist der lineare Koeffizient $1/3-1/24-1/96=9/32$. Über partielle Summation ergibt sich für die erste ℓ-Faserauswahl ein oberer Logarithmus des Korrekturprodukts von $(3/32)\ln\ell+O_N(1)$ anstelle von $(1/9)\ln\ell+O_N(1)$. Denn die j-te kleinste Faserwurzel hat Größe $32j/9+O_N(1)$. Die exakte Zählformel ist für variables N maßgeblich. Bei $X<4N+1$ gibt es hier überhaupt keinen Gewinn.

Diese Lockerung ist ein guter Test für die Implementierung. Für den wichtigeren nächsten Schritt ersetze eine Kante durch eine wachsende Anzahl von Kurzschritten.

## 3 · Erstes Lemma für die Freigabe

### 3.1 Zahl verschiedener Bilder pro Höhenbereich

S bezeichne den Kurzschritt. Sei P eine Menge verschiedener positiver Punkte, auf der $S^{5t}$ injektiv ist. Im Bereich $32^t\le x<32^{t+1}$ setze $m=5t$ und s gleich der Anzahl ungerader Quellen in den m Schritten ab x. Die folgende elementare Fassung ist bewusst grob. Sie lehnt sich an [Paritätskodierung und die Diskussion über Kehrwertsummen](https://mathoverflow.net/questions/513539/is-it-known-that-a-divergent-collatz-trajectory-must-have-summable-reciprocals) an. Der Beweis benötigt keine numerische Behauptung aus der Diskussion.

**Kleine s.** Für $s\le3t$ gilt
$$S^m x=\frac{3^s}{2^m}x+e,\qquad 0\le e\le(3/2)^m-1.$$
Der Offset wächst pro Schritt höchstens nach $e\mapsto(3e+1)/2$ ausgehend von null. Damit liegen alle zugehörigen Bilder unter $32\cdot27^t+(3/2)^{5t}$. Dieselbe Schranke gilt wegen Injektivität für ihre Anzahl.

**Große s.** Jedes Paritätswort der Länge m bestimmt höchstens eine Klasse modulo $2^m$. Bei gleichen Wörtern ist die Enddifferenz $3^s(x-x')/2^m$ ganzzahlig. Im Höhenbereich der Länge $31\cdot2^m$ befinden sich pro Klasse höchstens 31 Starts. Durch Gewichtung mit $(3/2)^s$ ergibt sich
$$\#\{x:s>3t\}\le31\sum_{s>3t}\binom{5t}s
\le31(5/2)^{5t}(2/3)^{3t}.$$

**Vorgeschlagenes Lean-Lemma.** Zusammen und durch $32^t$ geteilt ergibt das für die Anzahl $n_t$ der belegten Werte
$$n_t/32^t\le32(27/32)^t+(243/1024)^t+31(3125/3456)^t=:g_t.$$
Alle drei Basen sind echt kleiner als eins. Der Fall t=0 braucht kein leeres Paritätswort im Programm, falls er direkt über die Intervallgröße behandelt wird. Zum Test der Konstanten ist die ungerundete ganzzahlige Fassung durch Multiplikation mit gemeinsamen Nennern vorzuziehen.

### 3.2 Welche Wege dürfen eingesetzt werden?

Auf einem primitiven Zyklus ist S eine Permutation der Kurzzykluspunkte, also sind alle seine Potenzen injektiv, auch auf der Teilmenge ungerader Punkte. Eine unbeschränkte Vorwärtsbahn hat keine Wiederholung. Für ein beliebiges endliches Stück mit verschiedenen ungeraden Quellen darf die Zukunft zusammenlaufen. Streiche bei m Kurzschritten vorsichtshalber die letzten m **ungeraden Quellen**. Die verbliebenen m-Schritt-Bilder liegen im einfachen Teil des Kurzwegs. Eine Wiederholung an geraden Punkten dort würde durch fortgesetztes Halbieren einen wiederholten ungeraden Punkt bis spätestens zur letzten Quelle erzeugen. Das kostet höchstens $5t$ Punkte pro Schale. Bei kürzeren Listen ist die Abschätzung trivial. Diese Randbehandlung in Lean separat beweisen.

Die Bedingung darf auf keinen Fall auf R, F, eine ganze Komponente oder den vollen Vorgängerbaum übertragen werden. Schon $U(3)=U(13)=5$. Bei S ist $S(3)=S(10)=5$.

### 3.3 Konsequenz für die Kompensation

Setze $J=\lfloor\log_{32}N\rfloor$. Für verschiedene ungerade Quellen einer Bahn oberhalb oder auf N ergibt sich als Ziel
$$\sum_i1/x_i\le H(J):=\sum_{t\ge J}(g_t+5t/32^t).$$
Für einen Zyklus und einen injektiven unendlichen Weg entfällt der letzte Term. Verwende für jede Basis q die exakten Summen $q^J/(1-q)$ sowie $q^J(J/(1-q)+q/(1-q)^2)$ für die mit t gewichtete Reihe. In Lean genügt vorerst eine endliche geometrische Majorante. Die Schätzung ist bei kleinen J sehr groß. Sie liefert $H(J)\to0$ gleichmäßig in der Zahl der betrachteten Quellen. Eine wirksame praktische Verbesserung ist getrennt von dieser asymptotischen Aussage zu messen.

Am ersten Schnitt aus [Runde 41](COLLATZ_RUNDE41_KOMPENSATION.md) mit Start N gilt exakt
$$1+c/N=\prod_{i<\ell}(1+1/(3x_i))\le\exp(H(J)/3).$$
Dies folgt durch Multiplikation der U-Gleichungen. Für jedes ℓ trage außerdem die alte Schranke
$$1+c/N\le\left(1+\frac{6\lceil\ell/2\rceil}{N-3}\right)^{1/9}$$
ein, falls $N>3$ und sämtliche Quellen verschieden, ungerade und dreierfrei sind. Bei einem durch drei teilbaren Komponentenminimum die erste Quelle separat bewerten. Der weitere Weg ist dreierfrei. Beide Obergrenzen gelten mit ihren jeweiligen Voraussetzungen, daher darf das Minimum verwendet werden. Die freie Drittelhülle und der Fensterverlust aus Runde 41 bleiben zusätzliche Grenzen.

* Bei festem N begrenzt die neue Hülle c unabhängig von ℓ.
* Bei zugleich wachsendem N und ℓ begrenzt sie $c/N$ gleichmäßig durch eine gegen null fallende Funktion von N. Daraus folgt kein Verschwinden von c.
* Mit $1+d=2^{A_\ell}/3^\ell$ erfordert ein innerer Schnitt $(1+d)(1+2/N)\le\exp(H(J)/3)$, der abschließende Schnitt nur $1+d\le\exp(H(J)/3)$. Für rationale Zertifikate kann man bei $H(J)<3$ die gröbere obere Schranke $1/(1-H(J)/3)$ einsetzen.
* Bei Vollrückkehr folgt $0<A-k\log_2 3\le H(J)/(3\ln2)$. Das beschränkt die ganze Korrektur sogar bei beliebig großen k. Einseitig beliebig gute rationale Approximationen lassen für die reine Exponentenrechnung weiterhin Kandidaten. Das erzwingt ohne zusätzliche Information keine Unmöglichkeit.

**Optimierungsfrage.** In jedem Höhenintervall tatsächliche Länge m und Trennindex s variieren. Die exakte Kombination aus Anzahl Paritätswörter, Höhe der erreichbaren Enden, Dreierfreiheit und reservierten Werten gegen das einfache Minimum der Schranken testen. Die obere Grenze nur dann als Verbesserung für eine bestimmte Familie werten, wenn sie dort wirklich kleiner ist.

**Rückkopplung für unbeschränkte Bahnen.** Auf einer solchen Bahn konvergiert nach obiger Abschätzung das Korrekturprodukt. Aus $2^{A_j}/3^j=(N+c_j)/x_j$ folgt wegen $x_j\to\infty$ dann $A_j-j\log_2 3\to-\infty$. Das ist eine notwendige Bedingung. Die Folgerung liefert keine Existenz eines ersten kontrahierenden Schnittes.

## 4 · Beidseitige Rekonstruktion und Defektfenster

Für unbekannte Parameter arbeite mit einem gemeinsamen Datensatz $(N,k,A,i)$ und gegebenenfalls einem konkreten Wortteil. V enthalte Tupel $(N,k,A,i,x,u)$ mit $|u|=i$ und echtem Präfix von N nach x. W enthalte $(N,k,A,i,x,w)$ mit $|w|=k-i$ und echtem Weg von x nach N. Verknüpfe an allen fünf gemeinsamen Koordinaten und fordere $A(u)+A(w)=A$. Die Schnittmenge projizierter x-Werte allein wäre eine Lockerung. Bei festem N und i hat V höchstens einen Wert. Eine exakte Verkettung liefert bereits eine Periode, deren Primitivität, Minimum und sämtliche Überschneidungen noch zu prüfen sind.

### 4.1 Echte Kopplung am Fenster

Bei festem vorherigem Wort u der Länge b und nachfolgendem Wort v der Länge f gelten am gemeinsamen ungeraden x
$$2^{A(u)}x\equiv B(u)\pmod{3^b},\qquad
3^f x+B(v)\equiv2^{A(v)}\pmod{2^{A(v)+1}}.$$
Somit gibt es genau eine Klasse modulo $M=3^b2^{A(v)+1}$. Positivität, ganze Randwerte und Innenhöhen müssen weiter kontrolliert werden. Bei $L\le x\le H$ und Vertreter r ist die Klasse leer, wenn $L+((r-L)\bmod M)>H$. Sie enthält höchstens einen Vertreter bei $H-L<M$. Ein längeres rückwärtiges Fenster kann den fehlenden Teil der binären Auflösung ersetzen.

**Kritische Gegenprüfung.** Bei zwei Wiederholungen derselben vergangenen und zukünftigen Wörter kennt man auch ein längeres Gesamtwort. Der neue Test ist mit dem alten binären Test am Anfang dieses Worts und den dort transportierten Höhen zu vergleichen. Bei exakt affin transportiertem Intervall kann die Modulverbesserung vollständig durch die Skalierung erklärt sein. Ein echter Zusatzgewinn braucht unabhängige Höhen an der Mitte, gemeinsam reservierte Vertreter oder eine billigere Gruppenprüfung.

### 4.2 Verbindung zur offenen Frage aus Runde 41

Vor dem ersten Schnitt setze $t_j=\lfloor j\alpha\rfloor-A_j$, $\alpha=\log_2 3$, $e_j=2^{\lfloor j\alpha\rfloor}/3^j$. Dann
$$r_j=e_j2^{-t_j},\qquad x_j=2^{t_j}(N+c_j)/e_j,\qquad
t_{j+1}-t_j=\lfloor(j+1)\alpha\rfloor-\lfloor j\alpha\rfloor-a_j.$$
Ein Anstieg der Defekthöhe pro Schritt ist höchstens eins. Ein großer Abstieg kostet eine große tatsächliche Tiefe. Alle zugehörigen Binär- und Dreierbedingungen betreffen dieselben x. Für $t_j\le T_0$ folgt die Höhe $x_j<2^{T_0+1}N\exp(H(J)/3)$ bei gültiger Schalenabschätzung ab N. Diese Form vermeidet den in Runde 41 enthaltenen Faktor $\ell/3$ im Höhenargument.

Für einen festen Defektvektor über b+f Übergänge bleiben höchstens $b+f+1$ Tiefenwörter durch die Abrundungsschwellen der Anfangsphase. Überschreitet der zugehörige Modul jeweils die Intervallbreite der Mitte, kann jedes Wort unter Injektivität höchstens einmal belegt sein. Zähle die wirklich erlaubten Vektoren vor Anwendung dieses Arguments. Unbeschränkt viele freie Vektoren können jede Ersparnis aufheben. [Ausgangslemma](COLLATZ_RUNDE41_FEHLENDES_LEMMA.md).

### 4.3 Rückwärtige Untergrenze

Sei $x_\ell=y$ und w der festgelegte Schlussblock des **betrachteten Präfixes**, Länge b, Tiefe S, Offset B. Er liefert $x_{\ell-b}=(2^S y-B)/3^b$. Aus $x_{\ell-b}\ge L$ folgt $y\ge(3^bL+B)/2^S$. Runde auf den kleinsten Vertreter der wirklich zulässigen Zielklasse auf, einschließlich ungerader Parität. Mit diesem Wert Y gilt
$$c\ge(1+d)Y-N.$$
Ist $Y>N$ bei gefordertem $y=N$, fällt die Familie weg. Für den inneren Schnitt muss Y die bisherige Schwelle $N+2$ übersteigen, um diese zu verbessern. Bei $\ell<k$ liegt das Ende w des Präfixes im Allgemeinen **nicht** am Periodenende. Der rückwärts aus N rekonstruierte Rest bis y muss mit dem Präfixende zusammenpassen.

Alternativ liefern verschiedene tatsächlich erzwungene Quellen mit Obergrenzen $x_i\le H_i$ eine untere Produktschranke $\prod_i(1+1/(3H_i))$. Nur zugehörige Bahnstellen zählen. Bei einer festen Rückkehr ist dieselbe Rechnung in umgekehrter Reihenfolge algebraisch redundant. Unabhängigkeit erfordert Höhen oder Mindestbesuche, die schon vor der Rückkehrgleichung begründet sind. Untere und obere Grenzen niemals über verschiedene Startwerte als gemeinsame Lösung lesen.

## 5 · Eigenständiger Weg zur Überdeckung

**Exaktes Ziel der kleineren Einmündung.** Für jedes ungerade $n>1$ existieren $i,b\ge0$ und ein positives ungerades $z<n$ mit $U^b z=U^i n$. Vollständige Rückkehr folgt durch starke Induktion über n und Entfernung gerader Vorläufe. Bei universeller Rückkehr wähle z=1. Das Lemma selbst ist damit so schwer wie das Gesamtziel. Direkter Abstieg entspricht b=0.

**Unabhängig prüfbare Teilaufgabe.** Sei y ein echter späterer Wert von n. Ein inverses Wort w mit Länge b und Tiefe S liefert einen kleineren Start genau bei
$$2^S y\equiv B_w\pmod{3^b},\qquad 0<2^S y-B_w<3^b n.$$
Bei ungeradem y sind Parität und tatsächliche Tiefen durch maskIff abgesichert. Auch durch drei teilbare z dürfen die Suche erfolgreich beenden. Ist y durch drei teilbar, endet die U-Rückwärtssuche dort. Für $y<n$ ist b=0 ausreichend.

**Erstes Familienlemma.** Für einen festgelegten Vorwärtsblock u und alternativen Rückweg w mit $i=|u|$ setze
$$P=2^{A(w)}3^i,\quad Q=3^b2^{A(u)},\quad
E=2^{A(w)}B_u-2^{A(u)}B_w.$$
Dann ist $Qz=Pn+E$. Bei $P<Q$ und $n>E/(Q-P)$ gilt $z<n$, sofern der gemeinsame Resttest und Positivität greifen. Bei $P=Q$ entscheidet $E<0$, bei $P>Q$ bleibt nur ein nach oben begrenztes Intervall für $z<n$. Bei $u=w$ ergibt sich die identische Rückrechnung. Die verschiedenen Wege dürfen verschiedene Längen besitzen. Suche Klassen mit $P<Q$, die vor dem ersten direkten Abstieg greifen, und prüfe sie gegen die bereits in [Runde 22](COLLATZ_PRAEFIXSCHWELLEN_RUNDE_22.md) ausgeschlossenen Präfixe.

**Elementare Startproben.** Bei $n\equiv2\bmod3$ genügt $i=0$ und rückwärts Tiefe eins. Bei $n\equiv4\bmod9$ genügen rückwärts zwei und eins, also w=12 in Vorwärtsordnung. Bei n=31 liefert dies z=27, obwohl $U(31)=47>31$. Mögliche weitere Klassen als Vereinigungen auf demselben Modul auswerten. Ein Beweis für alle n verlangt eine vollständige Überdeckung oder eine begründete Induktion der Restfälle. Immer feinere Klassen können eine zweieradische Grenze ohne positiven natürlichen Vertreter haben. Umgekehrt lässt Dichte null der Restfälle einzelne natürliche Ausnahmen zu.

**Alternative über hinreichende Mengen.** Nach Monks genügt es, eine ganze Progression zu erledigen. Eine Klasse ist erst erledigt, wenn jeder ihrer Vertreter nach 1 läuft oder die angegebene Induktion tatsächlich schließt. Ein kleinerer z außerhalb der Klasse darf nur bei globaler Induktion oder schon bewiesener Rückkehr benutzt werden. Ein abstrakter Schnitt mit R ohne explizites kleineres Zeugnis setzt leicht die Behauptung voraus.

## 6 · Obligatorische Gegenproben

|Probe|Was das Verfahren erkennen muss|
|---|---|
|1, Tiefe zwei und Wort 22|Fixpunkt und Wiederholung zulassen, Primitivität getrennt prüfen.|
|7 mit 9,37,149,597,2389|Nur 9 und 597 sind unter diesen fünf U-Blätter. Gleicher Nachfolger erzwingt keine Gleichheit der Quellen.|
|27→41→31|Ein kleinerer seitlicher Start zählt auch ohne direkten Abstieg. 27 ist durch drei teilbar.|
|113 am rationalen Start 19/5|Gerichtete Verluste und genaue Rückkehr koexistieren ohne ganzen Start.|
|Ganzzahlige Variante $3x+5$|Ungerade Beschleunigung hat $1\to1$ und $19\to31\to49\to19$, außerdem $11\to19$. Das Komponentenminimum liegt unter dem Zyklusminimum. Die Rekursion der Vorgänger lautet hier $4p+5$, die feste Eins fehlt.|
|7279 und das 306-Wort|Identische äußere Randvertreter ersetzen keine Verkettung. Die binäre Mitte scheitert an der achten Tiefe.|
|1008932249296231|559 U-Schritte bis zum ersten Abstieg widerlegen die alte 501-Grenze. Keine feste Präfixlänge aus der Mindestperiode folgern.|
|2267,3455,755 und die freien Kanten aus [Runde 39](COLLATZ_RUNDE39_EIGENE_ANSATZE.md)|Getrennte Restzeugen und wenige unbeschränkte Fehlkanten sind unzureichend.|
|Einzelbahn gegen vollständigen Baum|Das Schalenargument muss die Mehrfachbelegung in der ganzen Komponente ausdrücklich ablehnen.|

## 7 · Lean-Reihenfolge und wissenschaftliche Abnahme

1. **Definitionen.** An [BalanceTest](formal/lean/CollatzFormal/BalanceTest.lean), [Lifts](formal/lean/CollatzFormal/Lifts.lean) und [Bridge39](formal/lean/CollatzFormal/Bridge39.lean) anschließen. Stufenäquivalenz, Sättigung, Komponentenschnitt, Minimumseigenschaften, zwei konkrete Rückwärtsklassen. Quantoren über positive natürliche Zahlen, keine stillen Aussagen über null.
2. **Lokale Arithmetik.** Fasern, ternäre Klassen und Wiederholungssatz mit [maskIff](formal/lean/CollatzFormal/Mask.lean). Getrennte S- und U-Indizes. Vorzeichentests mit ganzen Zahlen oder Kreuzprodukten.
3. **Hauptzertifikat.** Paritätsinjektion, Endpunkthöhe und endliche Schalenungleichung über rationale Zahlen. Danach Übertragung auf Cycle und endliche Wege mit Randverlust. Für den Anfang reichen endliche geometrische Summen mit expliziter Restmajorante. Reelle Exponentialschranken separat behandeln.
4. **Fenster.** Den Papierbeweis der [Defektzählung](COLLATZ_RUNDE41_KOMPENSATION.md) nachholen. Dann Vergleich des gemeinsamen Moduls mit der transportierten alten Grenze. Erst nach geprüfter Definition als Fortschritt ausweisen.
5. **Kontrolle.** Projektbuild, transitive Axiome einschließlich privater Sätze und #print axioms aller tragenden Übergänge. Keine Platzhalter. Externe Sätze als Quellen, Hypothesen oder vollständig geprüfte Importe unterscheiden. Für einen Durchbruch das jeweilige Ziel explizit anschließen, R39.target für Zyklusfreiheit und universelles reachesOne für vollständige Überdeckung.

### Grenzen und Rückkopplung

* Ein **erster Vergleich** kann mit $0\le i,b\le6$ und Tiefen 1 bis 6 beginnen. Das ist ein Vorschlag für die Kostenkontrolle. Höhere Tiefen als offene Restfälle ausweisen. Unter den analytischen Familienbeweisen gibt es keine solche Begrenzung.
* Pro Filter dieselben Eingaben vor und nach dem Test zählen. Ein gültiger Gewinn ist eine zuvor offene unbeschränkte Familie, ein formal gesicherter Satz oder ein sauberer Redundanznachweis. Ein bloßer Zuwachs an Einträgen genügt nicht.
* Wird das Bildprodukt unabhängig von ℓ begrenzt, sofort die Defekthöhen aktualisieren und die kleinsten verbleibenden d bestimmen. Liefert eine Klasse einen günstigeren Vorfahren, im Komponentenstrang entfernen. Im Zyklusstrang nur nach zusätzlichem Beweis entfernen.
* Liefert die Rückwärtsrechnung lediglich den schon feststehenden Offset, den Zweig abschließen. Zeigt ein Gegenmodell einen fehlenden Anschluss, den ersten Informationsverlust dokumentieren. Eine geschlossene gelockerte Liste verlangt tatsächliche Rückhebung.
* Nach Schalenbeweis oder präzisem Hindernis, Fenstervergleich und einem begrenzten Einmündungsvergleich eine Gesamtauswertung vorlegen. Keine endlose Vergrößerung von Tabellen. Vollständigen Ausschluss, bedingte Sätze, endliche Zertifikate und offene Hypothesen getrennt bewerten.

## 8 · Empfohlener Freigabetext

> Untersuche die kleinste mögliche Einmündung in die Bahn eines hypothetischen Komponentenminimums und unabhängig davon die begrenzte Belegung gemeinsamer Bildfasern auf primitiven Zyklen. Priorisiere die längenunabhängige Kompensationshülle, ihren Anschluss an die Exponentendefekte und die beidseitige Höhenrekonstruktion am selben Wert. Prüfe jede Wirkung auf den inneren und den abschließenden Koeffizientenschnitt getrennt. Beweise oder widerlege die vorgeschlagenen Familienlemmata, kontrolliere die nötigen Quantoren in Lean und schließe mit einem Vergleich gegen direkte Iteration und den bisherigen Forschungsstand. Halte die vollständige Vermutung und den Zyklusausschluss als getrennte Ziele sichtbar.

Diese Freigabe ist ein Vorschlag zur gemeinsamen Auswertung.
