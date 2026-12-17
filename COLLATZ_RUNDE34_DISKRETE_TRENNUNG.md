# Fall B · Zwei notwendige Zweige

Die Kontrolle (−12,12),(12,−12) hat Mittelwert null. Im [realen Fenster B](COLLATZ_RUNDE34_L4_VORZEICHENTRENNUNG.md) ist der Mittelwert sogar (18,0). Jede Gewichtung mit nichtnegativen Koeffizienten nimmt dort einen nichtnegativen Wert an. Strikte Negativität auf beiden Enden würde sich auf den Mittelwert übertragen. Das widerlegt die Vollständigkeit eines einzelnen Gewichts auch innerhalb des gewählten Wortmodells.

## Vollständige Gitterrechnung

In den fünf Tabellenindizes a,b,c,d,f ergibt die Gleichheit der inneren Fehler $7c=2d+3b+1$. Wegen $0\le d\le3,\ 0\le b\le2$ ist die rechte Seite zwischen 1 und 13. Also $c=1$. Nun ist b gerade. Die einzigen Paare (b,d) sind (0,3) und (2,0). Die äußere Gleichheit ergibt durch Einsetzen im ersten Zweig (a,f)=(0,2), im zweiten (1,1). Alternativ alle zwölf Paare aus $0\le a\le3,\ 0\le f\le2$ testen.

| d modulo 2 | Pfad | e | g | ausschließendes Gewicht |
|---|---|---:|---:|---|
|1|28447,42665,32017,24031,36041|−12|72|(1,0)|
|0|28459,42713,32017,23995,36017|48|−72|(0,1)|

Die Zahl zwei ist minimal unter Überdeckungen mit je einem strikt trennenden Gewicht pro Teilmenge. In der konvexen Hülle ist die diskrete Lücke verschwunden. Das ganzzahlige Mittel der Fehler hat keinen Lift auf einen gemeinsamen Pfad. Die Hülle der Einzelkoordinaten ist noch schwächer. [Lean](formal/lean/CollatzFormal/Signs.lean) prüft die vollständige Projektion auf die zwei Fälle, ihre Zeugen, die fehlende Gewichtung und die Übertragung auf Cycle.

Jede endliche diskret unvereinbare Liste lässt sich nach einer negativen Koordinate aufteilen. Das gibt höchstens so viele Teile wie Komponenten, erfordert aber zunächst den Nachweis der vollständigen Abdeckung. Hier entsteht die Aufteilung bereits aus der Parität einer Zustandskoordinate. Für eine allgemeine Familie ist die Erhaltung dieser Parität eine zusätzliche Beweisaufgabe, die [L5](COLLATZ_RUNDE34_L5_TRANSFER.md) über unveränderte Indizes löst.
