# Runde 17 · Vergleich der Aussagen und Beweiswege

**Prüfmaßstab.** Ein Lean-Beweis bestätigt seine konkrete Aussage. Wo der Beweisweg abweicht, bleibt die Frage nach jedem einzelnen früheren Zwischenschritt davon getrennt. Es wurde kein Gegenbeispiel zu einem geprüften Satz gefunden. Es gibt keine Änderung eines historischen Katalogtexts. Die Modellgrenzen und die nachfolgend genannten Abweichungen sind für den Vergleich wesentlich.

## Modell und G03

- Offene Präfixe verwenden natürliche Funktionen und die jeweilige Länge. Außerhalb des Präfixes benötigte Fortsetzungen sind beliebig. Der Typ `Word` für geschlossene Untersuchungen ist auf $k>1$ beschränkt. Die Sonderlänge eins wird durch `fixed` separat behandelt.
- Der vollständige Rückkehrteiler `D` lebt in den ganzen Zahlen. Für gcd und Division wird `Word.d` in den natürlichen Zahlen benutzt. Alle Folgerungen zur Kürzung setzen dessen Positivität voraus oder leiten sie aus einer positiven Schleife her. `Word.G03` überprüft den Übergang zwischen den Typen. Die natürliche Subtraktion entscheidet keinen Fall eines negativen D als positive Schließung.
- Die Ganzzahligkeit der Rotationszähler wird mit dem ungeraden Teiler fortgepflanzt. Die Teilerfremdheit der gekürzten Zähler zu q wird vom Ende eines ausreichend langen periodischen Abschnitts rückwärts übertragen. Die Größe des gemeinsamen Nenners wird zusätzlich an `Rat.den` geprüft.
- Der Start eines Wortes ist frei. Die Existenz eines Minimums bedeutet keine Rückkehr an einer vorgeschriebenen Minimumsrotation. `wordRealization` prüft alle Bewertungsstellen am tatsächlichen Orbit. Die Bestimmung von $M,N$ verwendet ausschließlich ungerade Zustände.
- [G03](COLLATZ_BEDINGUNGSKATALOG.md) braucht die dort genannten Einschränkungen. Bei einem wiederholten Wort beschreibt eine Rückkehr noch keine erste Rückkehr. Bei Länge eins ist der bekannte Fixpunkt möglich. Es sind keine weiteren Zusatzannahmen nötig.
- Der Schritt von $U$ zu $C$ wird für jeden Block und für die Rückkehr nach $k+A$ bewiesen. Eine gesonderte Klassifikation beliebiger gewöhnlicher Perioden als Zeitfolgen und ein Minimalperiodensatz für $C$ sind keine ausgewiesenen Prüfergebnisse.

## J06

Der [Originalbeweis aus Runde 12](FALSIFIKATION_EXTREMWERTSATZ_RUNDE_12.md) nummeriert alle Ränge und vergleicht Rotationen über ausgeglichene Fenster. Der Lean-Beweis verifiziert denselben Satz auf einer lokalen Variante. Er führt keine allgemeine Rangnummerierung ein. V5 und V6 sind deshalb nicht als umfassend formalisiert zu lesen.

Unter $M<2N$ sind alle Exponenten 1 oder 2. Die Bilder von M und N sind in aufsteigender Reihenfolge benachbart. Mit $d=2N-M$ ist ihre Differenz $(3d+1)/4$. Die Verfügbarkeit eines internen Vorgängers für jeden Zustand erlaubt es, bei erhaltener Reihenfolge die Nachbarschaft weiterzutragen. Beim ersten Reihenwechsel müssen die Ziele die beiden Extrema sein. Dieser Wechsel tritt spätestens bei der Rückkehr ein. Die lokale Induktion in `Cycle.J06` ergibt daher
$$
 2^s d=3^{n+1}(3d+1),\qquad s\ge3.
$$
Der private Hilfssatz `impossible` zeigt durch beidseitige Teilbarkeit $d=3^{n+1}$. Die verbleibende Potenzgleichung scheitert modulo 8. Gleichheit $M=2N$ scheitert an der Parität. Bei $M=2N+1$ kann der erzwungene Abstieg nicht stattfinden. Die Schlussform $2N+3\le M$ ist unverändert. Diese lokale Beweisvariante wird als Hilfsargument geführt, ohne neue Katalog-ID.

## R06 und T01

Der [R06-Beweis](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md) zählt vergangene Fenster. In Lean werden deren Starts gewählt. Ein gleicher Abschnitt transportiert die Differenz zu zwei Endstellen. Die Induktion über die tatsächlichen Kanten gilt auch über mehrere Umläufe. Verschiedene Startzustände folgen aus Primitivität und Determinismus der normierten Kanten. Die tatsächliche endliche Buchstabenmenge wird durch die Gesamtsumme des betreffenden Wortes abgedeckt. Es gibt keine absolute Exponentengrenze. Das Gewicht wird direkt bei $t=(\rho-1)/\rho$ eingesetzt. Eine Optimierung über alle Parameter ist für den Satz entbehrlich.

Bei [T01](COLLATZ_SYNERGIEN_RUNDE_16.md) wird $H$ durch die Differenz der Logarithmen dargestellt. Der ganzzahlige Logarithmus der abgerundeten halben Zählerbreite liefert dieselbe Länge, weil die Zählerdifferenz positiv und gerade ist. Der Fehlerterm ist gegenüber der auf das Minimum zentrierten Fassung um eine Konstante verschoben. Die Breite bleibt unverändert. Für $g=\gcd(A,k)$, $p=A/g$, $t=k/g$ kodiert `grid` einen Start über $(ip-tn_i,\lfloor i/t\rfloor)$. Die erste Koordinate liegt in einem abgeschlossenen ganzzahligen Intervall, die zweite hat g Möglichkeiten. Die Teilerfremdheit beweist die Injektivität. Das vermeidet einen gesonderten Grenzfall am Rand des Kreisbogens. In `groupCount` wird je Gruppe eine injektive Abbildung in Boolesche Funktionen auf den Doppelwahlpositionen konstruiert. Die Summe der inversen Zweierpotenzen ist höchstens J. Die Exponentialtangente in `meanBound` ersetzt den informellen Konkavitätsverweis. Keine gruppenweise Durchschnittsannahme wird eingeführt.

## Matveev, T02 und T03

Die [reelle Produktfassung](https://github.com/jcobosmeta/lean-matveev-theorem/blob/4ecdc9f1dc6bac40a7f61ca41f620b176704e550/Matveev/Statement.lean) ist als externer Lean-Beweis verfügbar. Es bleibt keine unbewiesene Matveev-Annahme. Die Längenabschätzung benutzt $E\le1$ und die Logarithmusform. `Cycle.near` leitet die Kleinheit im benötigten Bereich selbst her. Die schärfere vollständige Zeile N03 und der gesamte asymptotische Satz R07 wurden dabei nicht vorausgesetzt oder als geprüft gezählt.

Für T02 genügt die gleichzeitige endliche Aussage aus `Cycle.near`. Für jedes feste $2<y<2\cdot3^{1/K}$ wählt Lean j mit
$$
 a=K(\ln y-\ln 2+4\ln 2/j)<\ln3.
$$
Dann ist $y<3$. Unter $M/N\le y$ liefern T01 und die Längenschranke für hinreichend großes N gemeinsam
$$
 (1-a/\ln3)\ln N < \kappa(1+\ln2)+K\ln j+2a.
$$
Das scheitert schließlich für jedes solche feste y. Bei $y\le2$ genügt J06. Die Wahl von j erfolgt vor dem Grenzübergang. `Sample.minGrows` gewinnt aus wachsendem k das Wachstum von N durch Determinismus und erste Rückkehr. Das ersetzt den Teilfolgenweg aus Runde 16. Der Limes inferior in `EReal` gestattet den Wert $+\infty$.

T03 verwendet dieselbe endliche Abschätzung mit $J=\lceil16K\rceil$. Die Hypothese $H\le1+1/J$ ergibt $M\le3N$ und die nötige Intervallbreite. `crush` widerspricht in Logarithmen der letzten Komponente der expliziten Schwelle. Für den kleinen Bereich genügt J06. Unter Zusammenfassung der Maxima ist die Konstante genau die aus [Runde 16](COLLATZ_SYNERGIEN_RUNDE_16.md). Weder die Folge T02 noch eine empirische Untergrenze geht ein.

## Grenzen

Die formale Aussagegleichheit mit deutscher Prosa bleibt eine menschliche Prüfung. Die Korrektheit von Lean, seiner Axiombasis und der lokalen Build-Umgebung ist der übliche Vertrauensrahmen. Ein zweiter sauberer Checkout auf anderer Hardware wurde nicht separat gebaut. Das Projekt verwendet vorgebaute Mathlib-Artefakte. Die Wiederholungsanleitung und die Ausgabe aller Axiomabfragen liegen bei. Keine Schlussfolgerung zur Existenz zusätzlicher Zyklen, zu divergenten Bahnen oder zur historischen Priorität folgt aus dieser Prüfung.
