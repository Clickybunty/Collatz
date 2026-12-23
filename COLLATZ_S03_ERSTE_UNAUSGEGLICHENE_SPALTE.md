# S03 · Nichtnullheit und adaptive Bits

Für j<m sei Λⱼ=0. Sei e eine gemeinsame untere Grenze für Sᵣ(m), vorzugsweise das Minimum im nichtleeren Träger. Da alle Zielzähler ungerade sind, ist

    3^m L₀=2^e (Σ_{Sᵣ(m)=e} λᵣ + 2a)

für ein ganzes a. Die Gewichtssumme an den Minimalstellen entscheidet das erste Bit. Bei ungerader Summe ist L₀≠0 mit genau e Zweierfaktoren. Bei gerader Summe gewinnt man mindestens einen weiteren Zweierfaktor, ohne Nichtnullgarantie. Auch mehrere Minimalstellen sind erlaubt. Eine einzige Stelle mit geradem Gewicht genügt nicht. boundaryEq und oddBoundary formalisieren die Zerlegung und die genaue Teilbarkeit.

Für weitere Bits wähle t>0 und verlängere bis zu einem n mit min Sᵣ(n)≥e+t. Die Transportformel liefert

    3^n L₀ ≡ −D Σ_{j<n} 3^(n−1−j) Λⱼ  (mod 2^(e+t)).

Für D ungerade entscheidet bereits die Bewertung der rechten Summe unterhalb der Schwelle, auch ohne Kenntnis der übrigen Bits von D. Frühere Nullspalten werden übersprungen. Einzelne hohe Exponenten können modulo der Schwelle entfallen. Bei Rest null erhöht man t. Ab 2^(e+t)>Σ|λᵣ| max Bᵢ beweist Rest null auch tatsächliche Null. Eine a priori gröbere Schranke ist max Bᵢ≤k3^(k−1)2^A. Somit terminiert die adaptive Prüfung bei endlichen Wörtern, kann aber das ganze Wort benötigen. Sie ist kein Satz über eine konstante Fensterlänge.
