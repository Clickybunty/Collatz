# T2 · Die genaue Reichweite

Für jedes Wort mit D>0 ist σ die eindeutige ganze Zahl zwischen 0 und D−1 mit B≡σ modulo D. Dann gilt

    kein positiver Zusatzzyklus
    ⇔ für alle Wörter mit D>0 und B>D gilt σ≥1
    ⇔ für alle Wörter mit D>0 und B>D gilt q≥5
    ⇔ für alle Wörter mit D>0 und D∣B gilt B=D
    ⇔ für alle Wörter mit D>0 und D∣B sind sämtliche Tiefen zwei.

Der erste Schritt ist T1 mit Negation, der zweite benutzt L6. Bei Teilbarkeit folgt B≥D aus Positivität. Der letzte Schritt ist L7. Es gibt keine implizite Beschränkung auf eine feste Wortlänge.

## Die lokale Größe und die modulare Größe

Bei x>1 gilt δ=x−1, relativ zu 4x also (x−1)/(4x), relativ zu 3x dagegen 1/3−1/(3x). Die additive Korrektur gegenüber 3x ist 1/(3x). Für jede echte Bahn liefert Teleskopieren

    L = Σ 4^(k−1−i) 2^Sᵢ (xᵢ−1)
      = 4^k x₀−2^A xₖ = (4^k−3^k)x₀−B.

Für ganzzahliges x₀ folgt σ≡(4^k−2^A)x₀−L modulo D. Positives L sagt nichts über das Verschwinden dieser Differenz. Bei Rückkehr ist sogar L=(4^k−2^A)x₀. Der fehlende Schluss wäre eine strikte Trennung, die mit allen realisierten Tiefen vereinbar sein muss. Weder ein Vorzeichen noch das Umbenennen von σ in Staubkorn liefert sie. Selbst ein allgemeiner Zyklusausschluss ließe injektive unbeschränkte Bahnen offen.
