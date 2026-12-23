# Vergleichsmodelle und ihre Reichweite

## Beliebig kleine relative Reste im Zielbereich

Setze w=(1,2,…,2) mit n Zweien. Es gilt D=2·4^n−3·3^n und B=2·4^n−3^n. Daher B−D=2·3^n. Für n≥5 ist D>2·3^n, denn (4/3)^5>4 und die Potenzen wachsen. Also σ=2·3^n, während σ/D=2/(2(4/3)^n−3) gegen null geht. Beide relativen Maße haben Infimum null, sogar unter primitiven Wörtern mit B>D. Die eindeutige Eins sichert Primitivität. Die Kante mit Tiefe eins erhöht den Start, alle folgenden Viertelschritte erhalten Werte über eins. Die absolute Restgröße wächst. Insbesondere wäre die Entscheidung σ≥1 nicht durch eine universelle positive relative Schranke zu ersetzen.

## Einzelbeispiele

(1,1,2,2,1,1,3,3) ergibt D=9823, B=11609, g=893 und q=11. Die reduzierten Zähler sind 13,25,43,35,29,49,79,31. Alle Werte sind größer eins, der Quotient von Maximum und Minimum übersteigt zwei, sämtliche Tiefen stimmen. Keine Teilbarkeit durch D. Gleiche Reste an unterschiedlichen Stellen zeigen, dass Restverschiedenheit kein notwendiges Primitivitätskriterium ist.

Für beliebig großes g schon bei primitiven Wörtern nehme k≥2, H=4^k−3^k und w aus k−1 Zweien und einem letzten Exponenten 2+t mit 2^t≡1 modulo H. Ein solches t>0 existiert durch die endliche Einheitengruppe. Dann B=H und H∣D. Hier B<D. Auch bei B>D ist g auf primitiven Wörtern unbeschränkt. Starte mit (1,3)^m, m≥3. Hier sind B=5F und D=7F mit F=(16^m−9^m)/7. Erhöhe nur die letzte Drei um eine positive Ordnung t von zwei modulo F. Dann bleibt B gleich und D wächst um 16^m(2^t−1), ein Vielfaches von F. Also g≥F. Nach m−1 unveränderten Blöcken liegt der Zustand über (5/7)(1−(9/16)^(m−1))>1/3, wie Iteration von (9x+5)/16 zeigt. Die nächste Tiefe eins führt über eins. Rotiere an diese Stelle. Nun gilt Bᵢ>D und g≥F. Der einzige erhöhte Buchstabe erzwingt Primitivität. Die ursprüngliche Stelle unter eins widerlegt die Ganzzahligkeit.

## Projektkontrollen

Die drei 47468er R47/48-Modelle werden in KONTROLLRECHNUNGEN mit ihren exakten g-Werten behandelt. Die beiden Fünferlisten, X10 und X17 in sets.json liefern echte Einzelkanten. Das Produkt bleibt immer erhalten. Bei X17 ist die Bildsumme um 652 kleiner, bei den anderen drei bleibt sie gleich. Keine Bildmultimenge ist identisch. Eine Reihenfolge der Quellen kann daher keine einzige geschlossene U-Bahn auf ihnen herstellen. Die Auswertung ihrer Tiefen in willkürlicher Reihenfolge wäre ein anderes Modell. Diese Trennung verhindert eine vermeintliche Widerlegung von T1.
