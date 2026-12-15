# Abstand, Seitenwechsel und wiederholte Annäherung

## A, B, C · Vorzeichen und Mindestabstand

Für ein festes Tiefenwort mit Summe A setze $D=2^A-3^k$ und $F=B-Dn$. Dann
$$
F=2^A(x_k-n)\in 2^{A+1}\mathbb Z,\qquad
\varepsilon=F/(2^An).
$$
Bei $k>0,D<0$ ist der Fehler positiv. Bei $D>0$ fällt Q mit n auf derselben Maske strikt. Für $n<B/D$, $n=B/D$, $n>B/D$ ergeben sich der Reihe nach Überschreitung, Gleichheit und Unterschreitung. Bei Erhöhung um $2^{A+1}$ sinkt der ganzzahlige Halbfehler $(x_k-n)/2$ exakt um D. Die Formeln für A und B gelten für die gewählte Maske. Eine beliebige Änderung der Tiefe am festen n wäre unzulässig.

Bei Ungleichheit ist $|\varepsilon|\ge2/n$, scharf bei 3→5. Für $n>2$ liegen die logarithmischen Fehler oberhalb von oder gleich $\log_2(1+2/n)$ bzw. unterhalb von oder gleich $\log_2(1-2/n)$. Bei festem n erzwingt eine Teilfolge mit $Q\to1$ schließlich exakte Treffer entlang dieser Teilfolge. Bei Injektivität enthält das geschlossene Band $|\varepsilon|\le d$ höchstens $1+2\lfloor nd/2\rfloor$ Zustände einschließlich des Starts. Bei gemeinsamer Zukunftsmaske der Summe S ist die Schrittweite mindestens $2^{S+1}$. Bei zusätzlich gleicher Vergangenheit von m Schritten multipliziert sie sich mit $3^m$ gemäß [Runde 23](COLLATZ_WACHSTUM_UND_RESTKLASSEN_RUNDE_23.md).

Ein strikter Seitenwechsel am Schritt i bedeutet $(x_i-n)(3x_i+1-2^{a_i}n)<0$. Aufwärts ist nur Tiefe 1 möglich, abwärts nur Tiefe mindestens 2. Die Verbindungslinie kann die Marke zwischen diskreten Punkten schneiden, ohne dass ein Zustand den Referenzwert annimmt.

## D · Zwei Bahnen, zwei Skalen

![Normierte Werte](research/visualizations/round25/relative.png)

![Logarithmische Werte](research/visualizations/round25/log.png)

Die obere Bahn wurde gezielt aus ungeraden Starts von 3 bis 99 999 mit Maximum unter dem Fünffachen des Starts gewählt. Sortierkriterien sind der Reihe nach möglichst viele Seitenwechsel, möglichst viele spätere Treffer im geschlossenen Band 90–110 %, möglichst kleines relatives Maximum und größerer Start. 60 221 liefert 18 strikte Wechsel und acht erneute Bandtreffer. Bei Schritt 12 liegt 61 049 nur $828/60221$ über der Marke. Bei Schritt 41 liegt 59 549 um $672/60221$ darunter. Beide Punkte sind von einer Rückkehr verschieden.

Unten wird die [Wachstumsspirale aus Runde 24](research/visualizations/round24/growth.png) zeitlich aufgetragen. Die blauen Kreise sind strikt kleinste g-Werte bis zum ausgewählten Horizont 32, einschließlich des Schlusswertes. Sie markieren mögliche Blockgrenzen im Fenster. Die Fortsetzung bis 1 zeigt ihre begrenzte Gültigkeit. Tiefe 4 bei 3077 führt nach 577. Abwärts bezogen auf 3077 bleibt das Ergebnis weit oberhalb der ursprünglichen 27. In beiden Diagrammen sind die U-Schritte diskret.

[Exakte Brüche, Tiefen und kleinste Vertreter](research/visualizations/round25/orbits.csv) · [Erzeugung und Gegenprüfung](research/visualizations/round25/study.py)
