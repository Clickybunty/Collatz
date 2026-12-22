# A1–A5 · Was wird transportiert?

Seien X,Y zwei gleich große endliche Multimengen positiver Zahlen mit Einheitsmassen. Sortiere sie zu $x_i,y_i$. Definiere $D=C_X-C_Y$. Die normierte Wahrscheinlichkeitsdistanz ist $(\sum|x_i-y_i|^p/k)^{1/p}$ für $p\ge1$. M01 nennt W die **unnormierte** Summe bei p=1. Für p=2 wird die Summe der Quadrate ausgewiesen, nicht ihre Wurzel.

## Drei unabhängige Rechenwege

Jede Paarung überquert eine Schwelle mindestens $|D(t)|$-mal, weil die Differenz der Richtungen fest ist. Bei monotoner Zuordnung können beide Richtungen nie zugleich vorkommen. Integration der Indikatoren der halboffenen Strecken gibt
$$W=\sum|x_i-y_i|=\int_1^\infty |D(t)|dt$$
für Stützstellen ab eins. Bei Werten unter eins die Untergrenze anpassen. Dasselbe Argument liefert die untere Schranke für jeden gebrochenen Transportplan mit den gegebenen Zeilen- und Spaltensummen. Für konvexe Kosten $|x-y|^p$ ist Entkreuzen günstig, weil $|x-b|^p-|x-a|^p$ für a≤b mit x nicht wächst. Somit ist die sortierte Paarung auch dort optimal.

Jede 1-Lipschitz-Funktion liefert durch Paarung $|\sum_X\phi-\sum_Y\phi|\le W$. Wähle auf den Zwischenräumen $\phi'=-\operatorname{sgn}D$, Anfangswert null und konstante Fortsetzung. Dann liefert partielle Summation exakt W. Die Rechnung ist gleichzeitig ein elementarer Beweis der hier benötigten Kantorovich-Rubinstein-Dualität. Bei ganzzahligen Stellen genügt eine ganzzahlige Wertetabelle. MethodM.dual prüft die Ungleichung für beliebige vorgelegte Paarungen und ganzzahlige Tests. Die Existenz des Optimierers ist Papierbeweis. Literatur V, PC im [Verzeichnis](COLLATZ_M01_INTERNATIONALE_LITERATUR.md).

Für positive Gewichte w auf Intervallen ersetzt die Koordinate $s(x)=\int_1^x w$ die Länge. Sie liefert $\int w|D|$ bei unveränderten Punktmassen. Dazu gehört w=1/t für logarithmischen Transport. Verschiedene Punktmassen verlangen dagegen Quantilkopplung mit Aufspaltung und gleiche Gesamtmasse. Für $1\le a\le t\le b$ im Träger des Defekts liegt die logarithmische Distanz zwischen W/b und W/a. Eine verschwindende Gewichtung kann Abweichungen verbergen.

## A9 und A13 · Nullfrage

W=0 ist genau Multimengengleichheit. Ist $Y=U(X)$ mit X eine Menge, wird U auf X zur Permutation. Jede nichtleere solche Menge enthält einen Zyklus, und jede Periode gibt eine solche Menge. Die verlangte universelle Positivität für X oberhalb eins ist deshalb äquivalent zum Zusatzzyklusausschluss. Auf einem zusammenhängenden offenen Weg kürzen sich alle inneren Punkte, also $W=|x_k-N|=|\Delta|/2^A$. Die Staubkorngröße wird hier lediglich umskaliert.

Für ungerade ganzzahlige Stützen ist $W\ge2d$ mit d der nach Kürzung verbleibenden Masse je Seite. Denn in jeder Paarung müssen mindestens d Einheiten ihren Ort wechseln. Dies ist scharf. Bei X={7,11,13,17} bleiben 7 und 5 mit Abstand zwei. Die unbekannte Aussage ist d>0. Auf einer wirklichen hypothetischen Zusatzperiode liefert jede Distanz gegen das eigene Bild genau null. Eine positive Schranke muss aus unabhängigen Vorbedingungen an offene Kandidaten kommen.
