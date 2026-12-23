# S03 · Reichweite des lokalen Schnittkriteriums

Die unten formulierte Zwischenfrage wurde für das Alphabet {1,2} in [BLOCKKLASSIFIKATION](COLLATZ_S03_BLOCKKLASSIFIKATION.md) inzwischen vollständig ausgezählt. Bei beliebigen Tiefen löst dort der Graph die Ausschlussfrage für kurze Blöcke. Offen bleibt die Charakterisierung durch die lokale Schnittprüfung bei unbeschränkten Tiefen und Längen.

Für ein festes positives q und eine zyklische Zerlegung in kontrahierende Blöcke liefert deren Fixpunkthülle [l,h] ein Intervall an den Schnitten. Ein vorgeschriebenes Vorwärtswort der Summe S bestimmt aus 3ᵐx+qB≡2^S mod 2^(S+1) genau eine Klasse. Ein Rückwärtswort der Länge p bestimmt aus 2^T x≡qB₋ mod 3ᵖ eine zweite. Der CRT liefert R modulo V=2^(S+1)3ᵖ. Der Schnitt ist leer, wenn

    ceil((ql−R)/V) > floor((qh−R)/V).

Das genügt bei q=1. Für ein beliebiges festes Fenster kann das Intervall jedoch zu breit sein. Gesucht wird als begrenztes nächstes Lemma für **zweierlei** kontrahierende Blöcke mit je höchstens zehn Stellen und mindestens einem Übergang zwischen den Typen eine Klassifikation der ungeordneten Blockpaare, bei denen bereits eines der beiden Übergangsfenster (voriger und nächster ganzer Block, q=1) leer ist. Die Hülle hängt nur von den zwei Typen ab. Die Prüfung umfasst damit alle gemischten zyklischen Verkettungen eines klassifizierten Paares. Direkte Tests an wenigen Wörtern genügen dafür nicht.

Diese begrenzte Klassifikation wäre ein eigenständig entscheidbares Teilproblem. Zur universellen Folgerung fehlen zusätzlich Schnitte mit kontrollierter Hülle über unbeschränkt komplexen Wörtern oder ein anderer Ausschluss für den Rest. Das globale Postulat einer stets erfolgreichen Zerlegung impliziert den Zyklusausschluss und ist nicht nachweislich schwächer. Erzwingt man p=k oder m=k und setzt exakte Höhen ein, droht die ursprüngliche Rückkehrfrage wiederzukehren.
