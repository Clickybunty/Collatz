# Welche Schlussfolgerungen halten stand?

A bedeutet algebraisch bewiesen, B modular bewiesen, C zusätzlich in Lean verifiziert, D endliche Beobachtung, E offen, F widerlegt. Der [Lean-Bericht](COLLATZ_LEAN_PRUEFUNG_RUNDE_26.md) grenzt die formalen Teilaussagen ab.

| These | Status | Prüfung |
|---|---|---|
| Die Anfangslücke bleibt als gewichteter Beitrag erhalten. | A | Der erste Term der Verlustsumme ist $4^k(N-1)$. |
| Alle positiven lokalen Verluste erzwingen einen positiven Gesamtfehler. | F | Bei 7 sind die ersten Zustände größer als 1 und $D_2=-24$. |
| Die Gesamtzahl der Halbierungen bestimmt den Offset. | F | 12 und 21 haben gleiche Summe, aber Offset 5 und 7. |
| Der direkte Abstand wächst mit der Zahl der Multiplikationen. | F | Bei 7 fällt der Betrag von 24 auf 12. Ab k=5 bleibt er 24. |
| Eine positive Lücke gilt auch für N=1. | F | Der Fixpunkt erzeugt stets 4. |
| Die direkte Erzeugung ist jede Rückkehr zum Minimum. | E als Behauptung über alle zusätzlichen Zyklen | Eine letzte Tiefe ab 3 würde die Gleichsetzung widerlegen. Lokal führt $13\to40\to20\to10\to5$ über die Marke 20. Das ist kein Zyklusbeispiel. |
| Eine freie feste positive Untergrenze für alle N>1 und k existiert. | E | Wegen Parität ist dies äquivalent zum Ausschluss jedes zusätzlichen Zyklus mit mindestens einer Tiefe 2, durch Rotation an deren Ziel. |
| Alle Nahwerte im engen Zyklus außer dem Treffer sind ausgeschlossen. | A,B,C | Nur im [bewiesenen Intervall](COLLATZ_ZYKLENFILTER_RUNDE_26.md) und unter der dortigen Höhenannahme. |
| Gitterkorrektur erhöht die Zahl positiver Garantien im Scan. | D | 59 912 statt 59 612. |

## Anschluss an Hebungen und Fenster

Für ein festes Wort mit Summe S liegen die Vertreter bei $m+2^{S+1}t$. Beim Wechsel von m zu diesem Vertreter verschiebt sich $x_k$ um $2\cdot3^kt$ und damit der Fehler zur eigenen Marke $2^aN$ um
$$
2(2^{S+a}-3^{k+1})t.
$$
Der Koeffizient ist nie null. Also kann höchstens ein Vertreter treffen. Für einen kleinsten Vertreter m muss der Quotient $-D_{k,a}(m)/(2(2^{S+a}-3^{k+1}))$ eine nichtnegative ganze Zahl sein. Dies ist ein exakter Hebungstest [A,B]. Er ist für das feste Wort äquivalent zur Schließung. Der [80-Prozent-Test aus Runde 25](COLLATZ_PLUS_EINS_STRUKTUR_RUNDE_25.md) betrifft dagegen den relativen Offset an wechselnden Präfixlängen und gilt unter dessen Leichtigkeitsvoraussetzung.

Auf einer unbeschränkten positiven Bahn sind alle Zustände verschieden, da Wiederholung Periodizität erzwingen würde. Daher $x_i\to\infty$ und für feste Referenz $D_i\to-\infty$. Die [Fensterzählung](COLLATZ_STRUKTURELLE_KOMPENSATION_RUNDE_25.md) verlangt weiterhin $\liminf p(l)/l\ge1/(\log_2 3-1)$. Die [beidseitige Abstandsregel](COLLATZ_MODULARE_RUECKKEHRMARKEN_RUNDE_26.md) lokalisiert diesen Packungsgedanken in einem Höhenband und berücksichtigt auch die Vorgeschichte. Sie erzwingt keinen häufigen Besuch des Bandes. Eine solche zusätzliche Aussage oder eine Kontrolle mitlaufender Referenzen über unbeschränkt lange Fenster fehlt [E].
