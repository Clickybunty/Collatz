# Runde 13 · Aktivierungen und Abhängigkeiten

[Beweise Q01–Q10](COLLATZ_NEUE_NOTWENDIGKEITEN_RUNDE_13.md) · [Einzelregister](COLLATZ_REANALYSE_121_BEDINGUNGEN_RUNDE_13.md) · [Modellprüfung](COLLATZ_GESAMTVERTRAEGLICHKEIT_RUNDE_13.md)

## Was aus den 26 bedingten Einträgen folgt

**BEWIESEN.** Z bedeutet stets eine einzige zusätzliche primitive ganzzahlige Periode. Eine Anwendung an mindestens einer Stelle ist schwächer als eine Anwendung an jeder Stelle. Ein Ausschlusstest wirkt in Z durch seine Kontraposition.

| ID | Unter Z sicher verfügbar | Verbleibende Voraussetzung oder Grenze |
|---|---|---|
| A07 | Am Minimum beginnt nach A01 und D05 eine maximale Anstiegsphase positiver Länge. D03 bestimmt sie. | Endlauf von Zweien nur bei passendem letzten Eingang, in Q08 mindestens eine Zwei. |
| D04 | Jede der s Abstiegsphasen existiert und erfüllt die Grenze. | Gleichheit auf allen Phasen genau bei E=0, auch unter Q08. |
| E07 | Q01 und Q02 liefern zwei verschiedene Zentren mit mindestens je einem gemeinsamen Eingang und Ausgang. | Längere vorgeschriebene Kontexte offen. |
| F06 | D02 garantiert beide Richtungen. Die Periode liefert die Folgeschritte auch über den Indexrand. | Keine Rückrichtung zur Rekonstruktion F05. |
| H01 | Endliche Grenze stets aus G01. | Grenzwert bei wachsendem Minimum. |
| H02 | Endliche Schranken stets. | Paarweise verschiedene Perioden für beide Divergenzen. |
| H03 | Q05 gilt endlich. | Beschränktes Höhenverhältnis für lineare Belegung in einer Familie. |
| H04 | Q06 genügt mit verschwindender Talmasse. | Kein solcher Grenzwert für eine isolierte Periode. |
| H05 | Endliche Schranke B03. | Divergierende Maximalbewertung für die Höhenflucht. O02 betrifft R. |
| I01 | Q01 erzwingt Wiederholung der Länge zwei, Q02 alle drei Bildspannen. | Kein bestimmter Paartyp erzwungen. |
| I02 | $D>1$, denn $A\ge3$ und modulo 8 ist $2^A-3^k$ gleich 5 oder 7. Q07 schließt alle Teilerkonflikte im Zyklus aus. | Der verbotene Konflikt selbst wird gerade nicht aktiviert. |
| I05 | Q02 liefert die untere Grenze am belegten Kontext. | Die obere verlangt Resonanz des Verbindungswegs. |
| J07 | In Q08 oder bei $E=0$ greift V5 mit E08. | Im allgemeinen Zweig fehlt die Binärannahme. |
| L05 | N und M liegen wegen $N,M>1$ strikt in ihren jeweiligen Zonen. | Weitere Ränge brauchen die jeweilige Lage. |
| M02 | Q02 aktiviert die Packung am Zwischenzustand mit einem Vorgänger und einem Nachfolger. | Mehr als zwei Treffer nicht allgemein vorausgesetzt. |
| M05 | Im engen Fall greift jetzt unmittelbar auch der zweite Teil über Q08. | $4M<9N+5$ bleibt Zusatzannahme. |
| N01 | Q08 genügt wegen $0<\delta<(N+5)/4<N/2$. | Auch im größeren Bereich $0<\delta<N/2$ gültig. |
| N02 | Wie N01 für die endliche Folgerung. | Für die Bewertungsgrenzwerte zusätzlich $M/N\to2$. |
| N04 | Q08 beseitigt die gesonderte zweite Höhenprüfung. | Erste Höhenprüfung bleibt. |
| N09 | Q02 liefert die gemeinsamen Bilder. | Gemeinsames Überschreiten einer bestimmten Schwelle verlangt deren Lage. |
| P01 | Q08 aktiviert über M04 und N01 die zeitlichen Mindestabstände. | Breiter Zweig bleibt getrennt. |
| P02 | Im Bereich P01 sind beide Tiefen durch die jeweiligen Bewertungen bestimmt. | Keine direkte Formel für die gesamte Periode. |
| P03 | Unter P01 ist die Schnittgröße bestimmt. | Gleichungen für Treffer setzen nichtleeren Schnitt voraus. |
| P04 | Unter P01 gilt die endliche Grenze. | Familienzweig benötigt das Wachstum aus dem Audit, etwa $k/\log N\to\infty$. |
| P05 | In Q08 ist die enge Ausgangslage gegeben. | Die zusätzliche Größenprüfung in P05 und gegebenenfalls die Produktbedingung bleiben gesondert. |
| P10 | E03 und G01 aktivieren die allgemeine Teilergrenze an jedem Z. Q04 genügt für $T=2$ im dortigen Höhenbereich. | Die behauptete Notwendigkeit beider Buchstaben im Audit ist durch Q09 widerlegt. |

## Weiterverwendung der Ergebnisse

**BEWIESEN · Zeit und Rang.** Aus Q01 folgt Q02. Für die erreichten $c$ Zentren betrachte zu den Zeiten $i=0,1,2$ die jeweiligen äußersten Ränge $l_i,h_i$. C06 erhält die zeitliche Zuordnung. C03 und N09 geben
\[
 c-1\le h_i-l_i\le\lfloor(W_i+1)/3\rfloor.
\]
Denn $m$ Rangschritte benötigen mindestens $3m-1$ Abstand. Die drei Obergrenzen hängen an demselben $n$ aus Q02. I05 darf hier nur mit seiner Zusatzprüfung nach oben begrenzen. Aus bloßen Rangbreiten gewinnt man keine exakten Ausgangsbewertungen.

**BEWIESEN · Phasen, Schwellen und zweites Moment.** Sei $C_0$ die Aufrundung der größeren Quote aus Q05. Dann gilt $s\ge C\ge C_0$, und mit $g_h=y_{h+1}-y_h$ an einer maximal belegten Schwelle $h_*$ folgt aus L04
\[
 P_1-\sum_j(2^{\beta_j}-3)y_j^2
 \ge3\sum_h g_h^2+3(C_0-1)g_{h_*}^2
 \ge3\sum_h g_h^2+12(C_0-1).
\]
Hier ist $\beta_j$ der Eingang. J02 liefert die Grundbelegung eins, C03 die Lücke mindestens zwei. Q10 begrenzt am selben $h_*$ die Lage und die Lücke. Die Ausgangswerte für die Querungen tragen dagegen Exponent 1. Es ist unzulässig, diese Einsen an den Eingängen derselben Starts einzusetzen.

**BEWIESEN · Verschiebungen.** P07 mit beiden Schwellen gleich $h_*$ gibt für die übrigen Verschiebungen $2,\ldots,k-1$ zusammen höchstens $h_*(k-h_*)-C_0$ Querungen in einer Richtung. Der Schritt eins beansprucht bereits mindestens $C_0$. An einer beliebigen vorgewählten Schwelle darf man nur deren tatsächliches $c_h$ abziehen.

**BEWIESEN · Gewöhnliche Periode und additive Eins.** Nach G05 und N08 gehören zum ungeraden Kern $y$ mit Eingang $\beta$ genau $2^j y$ für $0\le j\le\beta$. Für die Summe $H$ der Kehrwerte aller gewöhnlichen Zustände folgt
\[
 H=\sum_y(2-2^{-\beta})/y,\qquad
 \tfrac32\sum_y1/y\le H<2\sum_y1/y.
\]
G01 und die beiden Logarithmusgrenzen aus Q06 geben $3\ln R<\sum_y1/y\le4\ln R$. Damit ist in jeder Familie $H\to0$ äquivalent zu $U\to0$ aus Q06. Dies ist eine Folgerung aus der Schichtstruktur und der festen Eins, keine zusätzliche Rückkehrgleichung.

**BEWIESEN · Schmale Höhe.** K02 plus erste Schwelle von M05 ergeben Q08. Dann sind alle Eingänge durch C01 bestimmt, denn unter 1 und 2 entscheidet die Parität eindeutig. C04 liefert daher den internen Vorgänger ohne weitere Auswahl. Vorwärts entscheidet die Restklasse modulo 4 über 1 oder 2. Die Schlussphase hat eine oder zwei Zweien. D04 gibt $3\mid N-1$ und bei zweien $9\mid N-1$. Am Anfang gilt nach D03 $v_2(N+1)=2$. Zusammengenommen folgt $N\equiv19\bmod24$. Das ist die in M05 verwendete Talstruktur. Die zusätzliche Aktivierung betrifft die zweite Höhengrenze und beide tatsächlich vorkommenden Phasentypen.

## Familien und Grenzen

**BEWIESEN.** Bei $N\to\infty$ gilt H01. Für $k\to\infty$ ist auch $N\to\infty$ nötig, denn endlich viele mögliche Minima erzeugen nur endlich viele tatsächliche Perioden. Bei $M/N\le L$ mit festem $L>2$ liefert Q05
\[
 C>k\ln(3/2)/(3\ln L).
\]
Also müssen linear viele Phasen einen einzigen gemeinsamen Schnitt kreuzen. Bei $s/k\to0$ folgt umgekehrt aus Q05 $\ln((M+1)/(N+1))\ge r\ln(3/2)/s\to\infty$. Bei $M/N\to\infty$ entscheidet die obere Schranke für $C$ allein keine Phasendichte. Q09 zeigt, dass unbegrenzte Exponententeiler $b$ entlang einer Teilfolge mit $b\to\infty$ dort Höhenflucht erzwingen. In jeder Familie mit $s/N\to0$ gilt nach Q06 $A-k\log_2 3\to0^+$. Wegen der Ganzzahligkeit ist dann schließlich $A=\lceil k\log_2 3\rceil$. Diese Schlüsse verwenden N03 und externe Potenzabstände nicht.

**Keine zusätzliche Einschränkung.** F05, G02 und der Produktschluss auf einer echten Strecke liefern dieselbe Rückkehr. Q07 ohne die Bindung an konkrete Schnitte wiederholt I02. Die Summation beider Richtungen von J02 lässt die lokalen Ränge verschwinden. F07 ändert die Wortdaten. T3 liefert keinen universellen Weg.

**OFFEN.** Muss eines der wiederholten Paare einen resonanten Verbindungsweg im Sinn von I05 besitzen? Wie stark begrenzen Q02 und Q10 gemeinsam die Lage von $h_*$, wenn noch keine der beiden Kanten des wiederholten Paars als Querung identifiziert wurde? Die Gebiete N01–P05 werden durch Q08 nicht außerhalb ihrer jeweiligen Hypothesen bewiesen.
