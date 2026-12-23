# S03 · Drei vollständige Einzelwortprüfungen

Für jedes Wort wurden 46 665 Paare, 14 186 160 Dreierformen und der Suchraum von 1 074 601 620 disjunkten Viererformen erfasst. P hat Gewichte (1,−1), T (1,1,−2), Q (1,1,−1,−1). Vertauschungen gleicher Gewichte und globales Vorzeichen zählen einmal. Die Zellen geben Treffer / verschiedene Kerne / synchrone Komponenten an. Die rechte Spalte zählt zusätzliche Indexzeugen.

Wort | Test | H<D | H<5D, H≠D | Gewinn
---|---|---:|---:|---:
combined306 | P |0|27/3/3|27
 | T |0|32/3/7|32
 | Q |44/12/14|166/47/54|122
valley306 | P |4/1/1|13/2/2|9
 | T |0|25/3/5|25
 | Q |49/20/24|199/94/111|150
candidate | P |0|0|0
 | T |0|0|0
 | Q |15/11/13|63/41/45|48

Im ersten Modell reicht der Dreier (4,5,6), siehe bigExclusion und bigCycle. Sein Ausschluss und die strukturelle Viererbewertung 28 betreffen verschiedene Formen. Die alten 44 Indexmengen wurden mit beratung03/model.json abgeglichen. Die Synchronisationskanten sind gemeinsame Verschiebungen bei gleicher aktueller Tiefe. Jeder Knoten hat höchstens einen Vorgänger und Nachfolger. Ein geschlossener Weg würde dauerhaft gleiche Tiefen verschiedener Stellen und damit eine echte Periode erzwingen. Folglich ist die Zahl der Wege Knoten minus Kanten. Kernidentität kann auch verschiedene Wege verbinden.

In s03/*Hits.json steht unter group pro Schranke die Folge Anzahl, Kernzahl, kleinstes H, größtes H, Komponentenzahl. Null Treffer haben leere Extrema (null). records enthält bis zur strikten 11D-Grenze die Indizes, H, e, p und Vorzeichen, einschließlich eventueller innerer Grenzwerte. Zur Rekonstruktion genügen die jeweiligen Zähler und v₂,v₃ der Form. Die Suche selbst verwendet alle Zähler. Die Extremwerte auch erfolgloser P,T-Minima liegen in independent.json. Die drei Modelle bleiben unter der alten wie der neuen Vereinigung ohne Rest. Neue Zeugen sind hier keine zusätzlichen ausgeschlossenen Wörter.

## Vollständigkeit des Viererverfahrens

Sortiere die Summen. Für jedes b ab null gruppiere nach Rest modulo 3ᵇ. Innerhalb jeder Gruppe verzweige binär von U=3ᵇ auf 2U nach Rest. Vergleiche alle Abstände unter 11UD im Knoten, beschränke auf disjunkte Paare und prüfe den Kern exakt. Kleine Knoten werden vollständig verglichen. Ein positiver Treffer mit Bewertungen (a,b) liegt spätestens im Knoten U=2ᵃ3ᵇ im Suchfenster. Bis dahin kann das Paar nur durch vollständige direkte Prüfung aus dem Baum gefallen sein. Deduplizierung erfolgt nach Indizes. Alle Summen dieser drei Wörter sind nach unabhängiger Kontrolle verschieden, daher endet die Verfeinerung. Bei anderen Eingaben wären dauerhafte Gleichstände gesondert abzutrennen.

independent.py tauscht die Primreihenfolge, verwendet direkte Präfixsummen für jede Rotation und vergleicht die vollständigen Treffermengen. audit.py kontrolliert jede signierte Zerlegung.
