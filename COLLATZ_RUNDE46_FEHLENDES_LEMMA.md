# Die offene Stelle · Eine Teilbarkeitsfrage ohne angenommene Rückkehr

Sei w ein beliebiges endliches primitives Wort positiver Tiefen, k≥31202, A ihre Summe, D=2^A−3^k>0. Berechne B aus dem Wort. Rotiere so, dass B unter allen zyklischen Verschiebungen minimal ist. Setze n=floor(B/D) und verlange n>206178386. Behalte nur Wörter, deren tatsächliche ersten k Tiefen ab ungeradem n passen, mit paarweise verschiedenen dreierfreien Quellen ≥n und erster Quelle n. Verlange für die ersten k Quellen die bewiesenen Belegungsgrenzen, m≤47k/665 und 8k−5A−m≥141. Die Prüfung umfasst keine Endgleichheit.

**Fehlendes Lemma.** Für jedes solche Wort ist D kein Teiler von B.

Bei einem realen Zyklus ist der Offset jeder Rotation D mal die zugehörige Quelle. Das minimale B liegt daher bei N, und sämtliche Voraussetzungen gelten. Umgekehrt liefert Teilbarkeit sofort das exakte Ende n. Die Formulierung ist damit äquivalent, noch kein vereinfachter Beweis. Primitivität des Wortes folgt aus der des Umlaufs, denn gleiche unendliche Tiefenfolgen erzwingen für jeden Präfix dieselbe Startklasse modulo 2^(S+1) und damit gleiche natürliche Werte.

## Ein möglicher unabhängiger Zwischenschritt

Für den Kandidaten gilt 0≤B−Dn<D und bei exaktem Wort 2^A∣B−Dn. Wegen D<2^A wäre der Rest bereits null. Damit ist sogar die Maskenübereinstimmung bei diesem speziellen abgerundeten Start so schwierig wie die Schließung. Dies zeigt, warum ein letzter exakter Schnitt keinen freien zusätzlichen Test liefert.

Um die Zirkularität bei der Suche zu vermeiden, lasse die Startmaske weg. Setze für jede Rotation r das rationale Zentrum zᵣ=Bᵣ/D. Für ein Ausschlusszertifikat genügt, unabhängig von einer bereits geprüften Ganzzahligkeit eine Rotation und einen Primfaktor p von D zu erzwingen mit vₚ(Bᵣ)<vₚ(D). Bei D=1 ist gesondert die Unmöglichkeit der Parameter zu zeigen. Da 2^a Bᵣ₊₁=3Bᵣ+D und ggT(D,6)=1, wandert der gekürzte Nenner unverändert mit. Rotationen allein schaffen keinen neuen Primfaktor. Als nächster Test bieten sich gemeinsame Zeit- und Höhenbelegungen für die rationalen Zentren an, bei denen eine lange Lücke keine frei wählbare neue Phase erhält. Ein uniformer Beweis dieser Trennung fehlt.
