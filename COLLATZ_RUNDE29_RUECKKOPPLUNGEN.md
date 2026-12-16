# Runde 29 · Prüfprotokoll der Rückkopplungen

| Wechsel | Anlass und erneute Prüfung | Ergebnis | Status |
|---|---|---|---|
| P1 → P2 → P1 | Produktvergleich begrenzt r, (2) verschärft r und damit $2^{d_j}\le r^2\rho$. | Beide Treffer haben in den verbleibenden Bereichen Wert 2. Halbes Gewicht und der Verlust bei 0 drücken z auf höchstens 3. Zweiter Bruch und kurze Tabelle schließen [h=2](COLLATZ_RUNDE29_P2_HOEHEN.md) aus. | MATHEMATISCH BEWIESEN |
| P2 → P1 | Niedrige Trefferwerte haben vier Einheiten Abstand und getrennte Zeiten. | [Zeitgewicht](COLLATZ_RUNDE29_P2_HOEHEN.md) senkt w strikt. Für den Widerspruch genügt bereits 1. | BEDINGT BEWIESEN unter den Höhenbedingungen |
| P3 → P1 | Die längste Lücke erzwingt ein gemeinsames Wort. An jedem inneren Schnitt ist zugleich ein Zweier- und ein Dreierfaktor verfügbar. | [Zwischenmaximum](COLLATZ_RUNDE29_P3_BLOCKMUSTER.md) verbessert die Breitenprüfung, aber nicht für jede Reihenfolge. | MATHEMATISCH BEWIESEN |
| P3 → Blocksatz aus Runde 28 | Disjunkte Teilstücke fixieren zwei Kanten. | [Restlücken](COLLATZ_RUNDE29_P3_BLOCKMUSTER.md) entscheiden die kontrahierende Ergänzbarkeit bei variablen Summen. Automatische Ergänzbarkeit scheitert an 2123. | WIDERLEGT für die automatische Ergänzung |
| P4 → P3 → P1 | Der Verbindungsfaktor F teilt die Startdifferenz zusätzlich. | [Nennergrenze](COLLATZ_RUNDE29_P4_TEILBARKEIT.md) greift bei 1123. Für ganzzahlige Läufe bleibt exakt der Zwischenabstand, auch im langen Zweitrefferzweig. | MATHEMATISCH BEWIESEN |
| Trefferzahl → P1 und P3 | density und zyklisches Produkt erzwingen Wachstum, der umgekehrte Vergleich liefert eine Obergrenze. | [Beide Grenzen](COLLATZ_RUNDE29_TREFFERZAHL.md) lassen viele Treffer zu. Die untere Schranke für die längste Lücke nimmt bei wachsendem h ab. | OFFEN für den allgemeinen Widerspruch |

Die Rechnungen enden jeweils bei einem Ausschluss, einer konkreten Beschränkung oder einem Gegenbeispiel. Aus einem bereits ausgeschlossenen Zweig wird keine Aussage über alle anderen Profile abgeleitet.
