# Die Spur des goldenen Winkels

[Dashboard](research/visualizations/round24/index.html) · [Daten](research/visualizations/round24/geometry.csv) · [Validierung](COLLATZ_MUSTER_VALIDIERUNG_RUNDE_24.md)

Wir verwenden $\varphi=(1+\sqrt5)/2$, $\gamma=1-1/\varphi=\varphi^{-2}$ und für **jede** Zahl $z(n)=\sqrt n\,e^{2\pi i\gamma n}$. Real- und Imaginärteil sind die verlangten kartesischen Koordinaten. Abstände zur positiven horizontalen Achse messen wir in Umläufen als $d(n)=\|\gamma n\|$ mit Abstand zur nächsten ganzen Zahl. Die achsennahe Lage der Fibonacci-Zahlen ist exakt erklärbar.

Für $j\ge2$ gilt
$$
F_j\gamma-F_{j-2}=(-1)^j\varphi^{-j}.
$$
Bei j=2,3 direkt nachrechnen, dann erfüllen beide Seiten dieselbe Rekursion. Die Werte liegen abwechselnd oberhalb und unterhalb der Achse. Auch der Winkelabstand zwischen beliebigem n und $n+F_j$ beträgt genau $\varphi^{-j}$. Der radiale Abstand ist $F_j/(\sqrt{n+F_j}+\sqrt n)$. Das erklärt scheinbare Arme ganzer Restklassen modulo $F_j$ im jeweils passenden Maßstab, etwa mit Schritten 34, 55, 89. Ein dauerhaft fester Strahl einer unendlichen Progression ist wegen der Irrationalität unmöglich.

## Eine verbotene Region aus dem additiven Term

![Achsenabstände](research/visualizations/round24/angles.png)

Für jedes realisierte Wort W der Länge l mit Summe s und Konstante B gilt
$$
3^l d(x)+2^s d(y)\ \ge\ d(B).
$$
Denn $2^sy-3^lx=B$. Multipliziere mit $\gamma$, subtrahiere die entsprechenden Vielfachen der nächsten ganzen Zahlen und verwende die Dreiecksungleichung. Die gerade sichtbaren Linien entstehen durch die verschiedenen ganzzahligen Rundungen und Vorzeichen. Da B positiv ist, ist die rechte Seite strikt positiv. Für 1 gilt $3d(x)+2d(y)\ge\gamma$, für 12 gilt $9d(x)+8d(y)\ge\|5\gamma\|$. Die roten Dreiecke markieren den strikten Ausschluss. Das Bild benutzt alle passenden Starts bis 100 000 einschließlich auswärtiger Ziele.

**Folge für Wachstum.** Bei jeder kritischen Stelle hat mindestens einer der beiden ersten Punkte Achsenabstand mindestens $\gamma/5$. Flucht verlangt unendlich viele solche Paare. Zwei Fibonacci-Zahlen mit Indizes ab 6 können keine Kante der Tiefe 1 bilden, denn $\varphi^{-6}<\gamma/5$. Für jedes feste wiederholte Wort ist eine gleichzeitige Annäherung beider Enden an die Achse ausgeschlossen. Das bleibt eine Konsequenz der affinen Bilanz. Der Betrag der Schranke hängt von der Winkelwahl ab. Sie ist keine unabhängige Fluchtbarriere.

## Was der Graph unabhängig vom Bild zeigt

Für ein ungerades Ziel y sind alle Vorgänger $(2^a y-1)/3$ mit $a\ge1$ und $2^a y\equiv1\bmod3$. Bei $3\mid y$ gibt es keine, bei Rest 1 nur gerade a, bei Rest 2 nur ungerade a. Im Fenster gilt zusätzlich $2^a y\le3N+1$. Der Sprung $a\mapsto a+2$ sendet den Vorgänger x auf $4x+1$. So entsteht echte wiederkehrende Verzweigung mit Grenzfaktor 4, im Goldradius mit Grenzfaktor 2. Die weitere Verzweigung kann wegen der neuen Dreierklasse abweichen.

![U-Rückwärtsbaum](research/visualizations/round24/tree.png)

Gezeigt ist der inverse U-Baum bei 1 ohne Selbstschleife, bis vier Kanten und 1000 je Knoten. Grün zeigt Tiefe 1. Im gewöhnlichen inversen Graphen gibt es dagegen stets den Vorgänger $2y$ und zusätzlich $(y-1)/3$ genau bei $y\equiv4\bmod6$ (jeweils vor Fensterbeschnitt). Knotengrad, Teilbarkeit und Gleichheit markieren dieselben Zahlen in jeder injektiven Umzeichnung, die Kantenwinkel ändern sich.
