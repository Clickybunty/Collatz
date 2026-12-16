# Runde 30 · Begründete Rückprüfungen

| Ausgang und Ziel | Auslöser | Ergebnis und Grenze | Status |
|---|---|---|---|
| P1 → P4 → P1 | In der homogenen Matrix könnte ungerade Belegbarkeit schon modular scheitern. | [Zählerlösung](COLLATZ_RUNDE30_P4_TEILBARKEIT.md) existiert immer. Breite und gegebenenfalls Anker werden entscheidend. | WIDERLEGT für den unbeschränkten homogenen Ausschluss |
| P1 → P2 → P1 | Die Vorzeichen bestimmen, welche Läufe die Last einer Zeile tragen können. | Zweischritt- und Dreischrittsummen erzwingen die Zeichen. [Zehnerwort](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md) trennt gemeinsame und einzelne Belegung. | MATHEMATISCH BEWIESEN |
| P2 → P1 | Auf einer gerichteten Teilkette addieren sich Mindestbeträge. | [intervalCap](formal/lean/CollatzFormal/ShiftRuns.lean) prüft die Teilwegsumme. Bei der Familie reicht sogar die volle Nullsumme. | LEAN-VERIFIZIERT für die Teilwegungleichung |
| P1 → P4 | Der isolierte Matrixbedarf ist mindestens 88. | [Nennervergleich](COLLATZ_RUNDE30_P4_TEILBARKEIT.md) erzwingt q über eins, die Verbindungsfaktoren liefern im Zehnerwort keine weitere Verschärfung. | MATHEMATISCH BEWIESEN |
| P1 → P5 → P1 | Disjunkte Wiederholungen von 2 könnten die Beispiele bereits dem Blocksatz unterstellen. | [Alle sechs Restprüfungen](COLLATZ_RUNDE30_P5_SCHNITTGRAPH.md) liefern eine expandierende Lücke. Die neue Reichweite gegenüber diesem Test bleibt bestehen. | MATHEMATISCH BEWIESEN |
| P1 → ältere Tests | Unbeschränkt viele Treffer bei wenigen Abstiegen. | [Familie](COLLATZ_RUNDE30_FAMILIE.md) besteht paarweise Tests und M02. D03 erkennt den langen Anstieg ebenfalls. Kein Vorrang gegenüber allen Projektmethoden. | MATHEMATISCH BEWIESEN |
| P3 → Stand 29 | Dichte und Produkt liefern die Voraussetzung der engen Restklasse. | [cycleThree](COLLATZ_RUNDE30_P3_LEAN_ABSCHLUSS.md) schließt h=2 ohne Python und ohne zusätzliche Hypothesen aus. Kein mathematischer Fehler im Endergebnis festgestellt. | LEAN-VERIFIZIERT |

Die Rückprüfungen enden jeweils an der angegebenen Grenze. Insbesondere wäre die Wiederholung der Primfaktorsuche bei unveränderter Matrix unbegründet. Die Teilweggrenze und das Ergebnis für h werden nicht als allgemeiner Zykluswiderspruch verwendet.
