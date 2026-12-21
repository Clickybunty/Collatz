# Was der Induktion fehlt

Sei m(y) das Minimum aller positiven ungeraden Vorfahren von y, einschließlich y. Diese Menge ist nie leer. Dann ist vollständige inverse Überdeckung äquivalent zu

    ∀ ungerade n>1 ∃ i, m(U^i(n))<n.

Die Hinrichtung liest den kleineren Partner ab, rückwärts nimmt man den Minimierer. Starke Induktion liefert bei einem gemeinsamen Bild Konvergenz, weil auch ein nach Erreichen der Eins liegender Schnitt wieder die Eins ist. Umgekehrt genügt bei Konvergenz z=1. Das kleinste Gegenbeispiel hätte keinen kleineren Partner. Ein Minimum einer schwach verbundenen Komponente ist durch die deterministische Fortsetzung charakterisiert, denn Bahnschnitt ist transitiv. Das Minimum eines Zyklus kann dagegen größere oder kleinere Vorfahren außerhalb des Zyklus haben. Ein Vielfaches von drei besitzt keine positive U-Rückkante. Nach dem ersten Schritt tritt es als Wert nie wieder auf, da 2^a U(x)≡1 mod 3. Dies sperrt i=0, lässt spätere Schnitte zu.

## Positiver Ansatz über die Tiefe der Minimierer

Setze m_d(y) entsprechend mit höchstens d Kanten. Für jedes einzelne y stabilisiert sich diese fallende Folge positiver Zahlen nach endlich vielen strikten Änderungen. Gleiche Nachbarwerte zertifizieren keine dauerhafte Stabilität. Konkret m₀(13)=m₁(13)=13 wäre falsch, falls ein kleinerer Vorgänger existierte. Die kleinste zulässige Tiefe ist zwei und der Vorgänger 17, also gilt tatsächlich Gleichheit. Nach zwei Schritten erreicht 11 die 13. Lange Plateaus müssen daher durch ein zusätzliches Argument überwunden werden.

Setze A_i=m(U^i(n)). Dann A_{i+1}≤A_i durch Anhängen einer Kante. Die Folge stabilisiert sich beim Komponentenminimum, denn der Minimierer der Komponente schneidet die Bahn irgendwann. Der erste strikte Verlust genügt bei A₀=n. Für ein ungerades Ziel y und B≥1 genügt bei der Berechnung von m_d(y) unterhalb B der endliche Bereich x+1≤(3/2)^d(B+1) für Zwischenwerte. Dies folgt iterativ aus U(x)+1≤3(x+1)/2. So lässt sich ein echter Minimierungsvergleich durchführen, ohne Tiefen willkürlich zu kappen.

Die Asymmetriehypothese der Projektleitung erhält eine präzise Rolle. Im Wort 2^A y=3^i n+C summieren sich die positiven Einsen im Offset C. Für die Konkurrenz mit Summe S und Offset B gilt 2^A3^b z=2^S3^i n+2^S C−2^A B. Der Exponentendefekt entscheidet die Steigung. Die Differenz der Offsets kann beide Vorzeichen haben. Ein Kandidat muss am selben y ganzzahlig, positiv und kleiner sein. Längenunabhängige Kompensationsschranken für geschlossene Perioden kontrollieren Rückkehrprodukte, liefern aber keinen kleineren Vorfahren auf einer offenen Bahn.

**Nächster Versuch.** Für den festen Start n die exakten Rekorde m_d(U^i(n)) bei wachsendem d,i verfolgen. Prüfe, ob ein langes Plateau bei fehlendem Abstieg eine Folge kompatibler binärer und ternärer Bedingungen mit wachsendem kleinstem natürlichem Vertreter erzwingt. Dazu müsste man alle möglichen Präfixe behandeln. Dass einzelne CRT-Familien keinen gemeinsamen natürlichen Punkt besitzen, reicht nicht. R44.escapeIff macht die fehlende Uniformität über jede endliche Anfangsmenge explizit. Ein allgemeines Wachstumslemma wäre bereits von der Stärke der offenen Vermutung. Kein vollständiger Beweisweg ist derzeit abgesichert.
