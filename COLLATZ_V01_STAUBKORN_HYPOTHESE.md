# Normierung und erster offener Schluss

Bei aktueller ungerader Quelle x>1 fehlt zur Vervierfachung x−1, im Viertelschritt (x−1)/4, relativ zu 4x (x−1)/(4x), relativ zu 3x (x−1)/(3x). Die Ergänzung gegenüber 3x ist dagegen 1/(3x). Nur an der Minimumstelle darf man x ohne Umrechnung durch N ersetzen. Die R26-Größe 4N−Yⱼ bei Yⱼ=3xⱼ+1 ist 3(N−xⱼ)+N−1 und kann negativ sein. Bei x₀=7, x₁=11 etwa beträgt sie −6. Der ungerade Nachfolger wächst im ersten Schritt trotz des positiven lokalen Fehlbetrags.

Für einen beliebigen Präfix ist zⱼ=2^Sⱼ xⱼ/3^j streng wachsend, denn zⱼ₊₁−zⱼ=2^Sⱼ/3^(j+1). Das zeigt eine positive gewichtete Korrektur Bₖ/3^k. Bei Rückkehr ist aber zₖ=2^A N/3^k>N zulässig. Direkt aus 3x+1=4x−(x−1) folgt durch Iteration

    2^A xₖ = 4^k N − Σ_{i<k} 4^(k−1−i)2^Sᵢ(xᵢ−1).

Für xᵢ>1 ist die Summe positiv, bei Rückkehr muss sie (4^k−2^A)N betragen. Das erzwingt A<2k. Die erste offene Stelle ist der Ausschluss **dieser Gleichheit** für alle zulässigen Wörter. Summenpositivität und Monotonie von z liefern ihn nicht. Die rationale Schleife 19/5,31/5,49/5 schließt trotz positiver Einzelreste. Sie zeigt die Grenze von Argumenten ohne Integrität.

Die Folge endlicher Neunerbrüche ist 1−10^(−j). Jeder Abstand ist positiv und ihr Grenzwert ist null. Eine unendliche Dezimaldarstellung ist durch ihren Grenzwert definiert. Weder Periodizität von Ziffern noch Maschinenrundung entscheidet die ganzzahlige Rückkehrgleichung.
