# Die noch fehlenden Beweisschritte

## Volle Vermutung

Für jedes ungerade n>1 fehlt die Existenz eines i≥0 und eines positiven Tiefenworts der Länge b≥0, dessen Summe S und Offset B für y=U^i(n) erfüllen

    0 < 2^S y − B < 3^b n    und    3^b teilt 2^S y − B.

Dabei hat das leere Wort S=B=0. Der Quotient ist positiv ungerade und nach der exakten Wortmaske ein kleinerer Vorfahr von y. Umgekehrt erzeugt jeder Zeuge genau solche Daten. Dieses Ziel ist äquivalent zur Rückkehr. Es jetzt „Lemma“ zu nennen verkleinert die Aufgabe nicht.

Die [neuen Lean-Sätze](audit_44/Escape44.lean) zeigen gleichzeitig, dass für jedes feste j die Kandidaten K(j,n) unbeschränkt sind und dass ihr Entweichen über jede feste Schranke genau die volle Vermutung ist. Eine unabhängige Abschätzung für die kleinsten Kandidaten fehlt. Endliche Tabellen reichen auch dann nicht, wenn der offene Anteil sinkt.

## Separates Zyklusziel

Mit den [Definitionen des Hauptsatzes II](COLLATZ_RUNDE44_HAUPTSAETZE.md) ist am ersten Schnitt d=Dℓ/3^ℓ>0 und c=Bℓ/3^ℓ. Es gibt zwei zu trennende Fälle.

* Innen muss c≥dN+2(1+d) gelten. Eine gemeinsame obere Schranke darunter oder ein Beweis, dass jeder verbleibende Präfix keine kompatible erste Periode zulässt, würde diesen Fall schließen.
* Am Ende ist c=dN. Ein Argument, das nur positive Überschüsse unter zwei Einheiten ausschließt, verfehlt gerade die Gleichheit. Benötigt wird eine strikte Trennung oder ein arithmetischer Ausschluss der Teilbarkeit bei derselben Maske.

Die Schalenrechnung kontrolliert die Korrektur, die Zahlentheorie den Potenzabstand. Bei wachsender Länge darf der zweite Wert sehr klein werden. Die [weite und enge Schnittforderung](COLLATZ_RUNDE41_FEHLENDES_LEMMA.md) unterscheiden sich durch die erlaubte Ergänzbarkeit. Das engere Modell muss alle echten Umläufe enthalten. Die [universelle Überdeckung](COLLATZ_RUNDE39_UEBERDECKUNG.md) und das Extremverhältnis einer hypothetischen unendlichen Zyklusfamilie sind nicht entschieden. Eine Beweisführung über H3 würde das klassische Zyklusziel in anderer Form lösen.

## Separates Fluchtziel

Eine unbeschränkte Bahn ist injektiv und verlässt jede endliche Menge. Die summierbare Korrektur begrenzt nur die Abweichung vom linearen logarithmischen Hauptterm. Sie verhindert kein langfristig positives Wachstum dieses Hauptterms. Im formalen Modell fehlt für **jeden** Light-Plan der Nachweis beliebig später strikter Hebungen der kleinsten positiven Repräsentanten. [jumps](formal/lean/CollatzFormal/Shell42.lean) und [inverseSplit](formal/lean/CollatzFormal/Synthesis42.lean) identifizieren die logische Rolle dieser Behauptung.

## Nächste überprüfbare Frage

Die adaptive Sperre arbeitet mit genau einer Tiefe zwei in einer Folge von Einsen. Für zwei solche Sonderstellen versagt die bisher verwendete Untergrenze der affinen Auswertung an 1 möglicherweise. Als nächsten Schritt empfiehlt sich eine exakte Klassifikation der Muster, bei denen die rückwärts kopierte Quelle positiv bleibt. Für jede vorgeschlagene Erweiterung zunächst kleine Gegenbeispiele suchen, dann den bisherigen Ein-Sonderstellen-Fall in Lean mit beliebiger Rücktiefe beweisen. Bei Erfolg lässt sich fragen, welche weiteren örtlichen Parameter eine einheitliche Zeitgrenze ausschließen. Diese Richtung liefert methodische Grenzen. Eine positive Konvergenzstrategie benötigt darüber hinaus ein Argument, das für jeden festen Start irgendwann einen kleineren Partner erzwingt.
