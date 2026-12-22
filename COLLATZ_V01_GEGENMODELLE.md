# Kontrollen der Reichweite

Die Einträge in v01/test.json lauten W, Summe Quelle minus Bild, Quadratsummendifferenz. W ist die unnormierte sortierte Transportarbeit. Alle vier Mengen haben gleiches Produkt wie ihre echten Bilder, alle scheitern modulo fünf und am zweiten Moment.

|Modell|W|Δ₁|Δ₂|widerlegt|
|---|---:|---:|---:|---|
|X17|1092|652|1631232|Produkt erzwinge Summe|
|X10|420|0|150912|Produkt, Summe und Reste mod 8 genügten|
|X5a|1576|0|−1695744|sogar mod 24 genüge|
|X5b|560|0|−380736|Eindeutigkeit des Fünfers|

**Minimalität nach Kardinalität.** Für verschiedene positive ungerade Quellen >1 mit Produkt- und Summengleichheit ist 3 als Teiler unmöglich. Daher kleinste Quelle mindestens fünf. Für jedes k sind nur 3^k<2^A<4^k zu testen. Das Restprodukt p/q beginnt bei 2^A/3^k. Bei r verbleibenden Stellen muss p>q gelten und q(3x+1)^r≥p(3x)^r, weil der nächste Faktor der größte ist. Diese Schranke endet endlich. Die nächsten r kleinsten zulässigen Ränge liefern eine engere Obergrenze. Nach x ist das neue Paar (3xp,(3x+1)q), zuletzt x=q/[3(p−q)]. Die Bewertung der Produktgleichung sichert A. Erst die Prüfung der echten Summen beendet die Suche. Der erneute Lauf von tools51/small.py betrifft k≤9. Minimale Länge fünf bezieht sich auf diese Klasse, keine Minimalität von W oder Höhe. Die Zehner- und Siebzehnerliste sind hiermit keine Minimalbeispiele.

**Andere Räume.** Die rationale Periode mit Zählern 19,31,49 und Nenner fünf erfüllt bei Tiefen 1,1,3 alle drei Kantengleichungen, scheitert an Ganzzahligkeit. Als reelles Modell ebenso gültig. R47 models.py verwendet k=47468,A=75235 mit drei Änderungen der Präfixsummen (siehe RUNDE47_GEGENMODELLE). Die Böden sind 1044289613,1044278632,808216230. Alle drei haben E=227 und r=0, die letzte Variante u=19462. Sie widerlegen den Schluss von hohen Quellen auf fehlende virtuelle Besucher ohne Ganzzahligkeit. Die Gitterprüfung gleicher Endwörter greift dort gerade wegen rationaler Werte nicht. Keine Minimalitätsaussage.

R42–45 liefern für jede feste Zeitgrenze Starts mit überlebender Maske. Zusätzlich trägt 2^(r+1)−1 genau r einfache Anfangstiefen, denn x+1 wird pro Schritt mit 3/2 multipliziert. Diese Familie testet Präfixlänge, nicht Geschlossenheit. Eine einzelne offene Kante 3→5 realisiert W=2. W=0 bei {1} kontrolliert den Fixpunkt. Weitere historische Einzelmodelle sind im Fundstellenindex zu prüfen.
