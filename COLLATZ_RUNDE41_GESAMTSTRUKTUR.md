# L0 · Eine gemeinsame Belegung

**A/G.** [Cut41](formal/lean/CollatzFormal/Cut41.lean) beweist in den Sätzen finiteIff, permIff und targets über [Bridge39](formal/lean/CollatzFormal/Bridge39.lean)

$$\mathrm{ClassicalGoal}\iff\mathrm{OddGoal}\iff\mathrm{noClosed}\iff\mathrm{noPerm}\iff\mathrm{WordGoal}.$$

ClassicalGoal quantifiziert über jedes positive n und jede positive klassische Schrittzahl m. Aus $C^m(n)=n$ soll $n\in\{1,2,4\}$ folgen. OddGoal verbietet jede positive U-Periode an ungeraden n über eins. WordGoal verbietet Primitive w zusammen mit Cycle w. Alle Aussagen sind Ausschlussziele. Bewiesen sind die Übergänge.

Eine nichtleere endliche vorwärts abgeschlossene Menge ungerader Werte über eins liefert durch Wiederholung einen periodischen Punkt. Seine Orbitmenge hat exakt sich selbst als Bild. Umgekehrt genügt Mengengleichheit für Abschluss. Die Zeugen können sich ändern. Allgemein kann etwa eine Abbildung $a\mapsto b\mapsto b$ einen Vorlauf besitzen. Bei Gleichheit auf einer endlichen Menge ist die Einschränkung bijektiv, mehrere Komponenten bleiben möglich. Der einzige positive ungerade Fixpunkt ergibt sich aus $(2^a-3)x=1$. Das behandelt nur Periode eins.

## Drei Ebenen

1. Im Wertegraph hat jede Quelle ein Bild. Endliche Zirkulation mit positiver Gesamtmasse enthält einen Kreis, denn an jedem erreichten Knoten mit Zufluss gibt es Ausfluss. Auf einem endlichen induzierten Graphen ist Kreisfreiheit gleichbedeutend mit Nilpotenz der Adjazenzmatrix durch Wegzählung. Keine einheitliche Höhenschranke folgt.
2. In geordneten Schichten bleiben Index, Wert und Tiefe gekoppelt. Übergang $2^{a_i}x_{i+1}=3x_i+1$ mit ungeradem Ziel legt Tiefe und Bild fest. Eine zusammenhängende Wahl schließt exakt. Unterschiedliche Zeugen je Filter liefern keine solche Wahl.
3. Bei Kompression müssen alle Summen, Reservierungen und Restträger dieselbe Werteliste benutzen. [Bildpaare](COLLATZ_RUNDE41_BILDPAARE.md) geben einen Fall mit bewiesener Rückhebung auf irgendeinen Kreis. [Momente](COLLATZ_RUNDE41_BLOCKMOMENTE.md) zeigen die Grenze bei gelöschter Ordnung.

Die Wahl kleinster Länge unter einer Gegenannahme verbietet nur **echte kürzere Kreise**. Eine kleinere Höhe, ein zweites Wort gleicher Länge oder eine kürzere abstrakte Teiltour genügt nicht. Keine Aussage über unbeschränkte Bahnen ist erforderlich.
