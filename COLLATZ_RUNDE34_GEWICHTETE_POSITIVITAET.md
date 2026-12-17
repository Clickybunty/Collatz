# Fall A · Ein gemeinsames Gewicht

Für eine endliche nichtleere Fehlerliste S ist die Existenz eines rationalen $\lambda\ge0$ mit $\lambda^\top e<0$ auf S äquivalent zur Unvereinbarkeit ihrer konvexen Hülle mit dem abgeschlossenen positiven Orthanten. Die kompakte Hülle und der abgeschlossene konvexe Orthant lassen sich bei leerem Schnitt strikt trennen. Der Normalenvektor muss nach Orientierung nichtnegativ sein, sonst wäre das Infimum auf dem Orthanten unbeschränkt. Es ist daher null. Striktheit und Endlichkeit erlauben rationale Approximation und Skalierung auf $\lambda^\top e\le-1$. Umgekehrt genügt Linearität.

Das rationale Machbarkeitsproblem hat je Tupel eine Zeile. Die Farkas-Alternative liefert bei Unlösbarkeit nichtnegative Multiplikatoren mit positiver Summe und nichtnegativer gewichteter Tupelsumme. Normierung ergibt einen konvexen Zeugen. Bei zwei Komponenten und positiven Einzelzeugen kann man $\lambda=(t,1)$ ansetzen. Jede Zeile (x,y) mit x positiv fordert $t<-y/x$, jede mit x negativ $t>-y/x$, x=0 fordert y negativ. Die Schnittgrenzen sind rational, Gleichheit genügt nicht. Das ist der Kreuzprodukttest in der Suche, ohne Fließkomma. Die Kontrolle (−24,12),(12,−24) hat bei t=1 Maximum −12.

## Ein kurzer ganzzahliger Beweis für A

Schreibe die fünf Zustände mit den [tabellierten Startwerten und Weiten](COLLATZ_RUNDE34_L4_VORZEICHENTRENNUNG.md) als Funktionen der nullbasierten Indizes a,b,c,d,f. Fehlergleichheit liefert
$$8(d-b)=3(c-a),\qquad 4f-2c=1+3(d-b).$$
Damit ist $d-b$ ungerade und durch 3 teilbar. Zwischen −5 und 2 bleibt nur −3. Folglich $c=a-8=2f+4$. Aus $a\le14$ folgt $f\le1$. Für $f=0,1$ und $d=0,1,2$ liegen alle übrigen Indizes in ihren Boxen. Einsetzen ergibt
$$e=-144-72f+96d,\quad g=192f-144d,\quad e+g=-144+120f-48d\le-24.$$
Damit ist (1,1) ein scharfes Zertifikat. Beide Koeffizienten sind wegen der positiven Einzelzeugen erforderlich. Die Abrundung auf das verbleibende Restgitter ist wesentlich. Ein Farkas-Beweis für eine kontinuierliche äußere Box folgt daraus nicht. Allgemein darf man nach nichtnegativer Kombination $v^\top A x\le v^\top b$ rechts abrunden, falls die linke Seite auf allen zugelassenen x ganzzahlig ist. Diese Gültigkeitsprüfung verhindert Rundungen auf frei reellen Koordinaten.

[Lean](formal/lean/CollatzFormal/Signs.lean) prüft die gewichtete Implikation für beliebige endliche Indexmengen und die konkrete Obergrenze. Der allgemeine konvexe Trennungssatz wird mathematisch verwendet.
