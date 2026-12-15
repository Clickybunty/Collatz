# Übergabe · Runde 24 · Winkel, Masken und Blockverkettung

**Eine gemeinsame arithmetische Struktur ist nachweisbar. Ein Ausschluss aller Fluchtbahnen bleibt offen.** Am stärksten greifen die zusätzlichen Filter bei vorgegebenen Zahlenfamilien. Für freie endliche Verkettungen gibt es immer positive Vertreter.

[Dashboard](research/visualizations/round24/index.html) · [Blockkatalog](research/visualizations/round24/blocks.csv) · [Quellcode und Prüflauf](research/visualizations/round24/verify.py)

## Antworten auf die 18 Abschlussfragen

1. **Ähnlichkeiten.** Wiederkehrende Winkelschritte bilden Arme, Multiplikation erzeugt lokale Skalierung. Bei Fibonacci-Werten konvergiert der Goldwinkel gegen die Achse, die Primzahlen insgesamt zeigen in den Messfenstern eine wesentlich geringere Konzentration. [Geometrie](COLLATZ_GEOMETRISCHE_STRUKTUREN_RUNDE_24.md)
2. **Bildartefakte.** Dichte Kantenmitten, Kreuzungen, Windungszahl und die optische Nähe von Viertelbögen zur logarithmischen Spirale hängen von der Zeichnung ab. [Spiralen](COLLATZ_SPIRALEN_VERGLEICH_RUNDE_24.md)
3. **Gemeinsame Arithmetik.** Die Fibonacci-Näherung an den Goldwinkel und die affine Collatz-Bilanz liefern eine verbotene Winkelregion. An inneren kritischen Fibonacci-Knoten erzwingt gerade Eingangstiefe das Präfix 112, ungerade das Präfix 111. [Indexbeweis](COLLATZ_FIBONACCI_VERGLEICH_RUNDE_24.md)
4. **Fibonacci-Primzahlen.** Keine kann kritischer ungerader Zustand sein. Der Wert 3 scheitert nach zwei Schritten, die größeren bereits nach einem. [Beweis](COLLATZ_FIBONACCI_PRIMZAHLEN_RUNDE_24.md)
5. **Halbierungstiefen.** Für feste r haben ungerade Primzahlen und ungerade zusammengesetzte Zahlen denselben Grenzanteil $2^{-r}$. Dasselbe gilt für feste Wörter mit Anteil $2^{-S}$. Keine Aussage über die Zeitverteilung. [Primzahlen](COLLATZ_PRIMZAHL_VERGLEICH_RUNDE_24.md)
6. **Maximale Höhe.** Bis 100 000 erreichen ungerade Primstarts in C höchstens 593 279 152 und ungerade zusammengesetzte Starts 1 570 824 736. Bei U sind es 197 759 717 und 523 608 245. Das sind endliche Rekorde.
7. **Schritte bis 1.** In derselben Reihenfolge liegen die mittleren C-Zeiten bei 111,468 und 114,077, die längsten bei 337 und 350. Die längsten U-Zeiten betragen 124 und 129. Der Stichprobenabgleich ändert die Rangfolge der längsten Zeiten. [Kontrollen](COLLATZ_MUSTER_VALIDIERUNG_RUNDE_24.md)
8. **Arme.** Im Goldbild erzeugen Restklassen mit Fibonacci-Schritt kleine Winkeldifferenzen. Bei Ulam entstehen quadratische Diagonalen mit modularen Lücken, bei Sacks sind Quadrate achsengleich.
9. **Invarianten.** Identitäten der Zahlen, Graphgrade, Tiefenwörter und Wertverhältnisse bleiben erhalten. Abstände und Winkel im Allgemeinen nicht. [Registrierung](COLLATZ_GEOMETRISCHE_UEBERLAGERUNGEN_RUNDE_24.md)
10. **Signaturen.** 27→41→31→47 ergibt 121 und 27 modulo 32. 71→107→161→121→91 ergibt 1122 und 71 modulo 128. Die Markierungen sind endlich, bis Schritt 32. [Wippe](COLLATZ_WACHSTUMSSPIRALE_RUNDE_24.md)
11. **Längen.** Genau $\{l\log_2 3\}>\log_2 3-1$ schließt die lokale Blockform aus. Bis 12 entfallen 3, 5, 8 und 10. Die übrigen Längen ergeben 3331 Wörter. [Klassifikation](COLLATZ_KRITISCHE_BLOECKE_RUNDE_24.md)
12. **Verkettungen.** Keine freie endliche Paarung zulässiger Blöcke scheitert. 12|12 verlangt mindestens 123. 12|112122 kann keine reine Primkette sein. Schließlich periodische unendliche Blockfolgen scheiden für positive Starts aus. [Realisierung](COLLATZ_BLOCKVERKETTUNG_RUNDE_24.md)
13. **Wachstumsbedingungen.** Mindestens die Hälfte der Anzahl kritischer Starts liefert verschiedene achsenferne Punkte bis einschließlich des letzten Folgezustands. Zusätzlich muss die nach inneren Präfixhöhen gewichtete Blockreihe konvergieren. Für feste positive Realisierung müssen die korrigierten Dreierreste schließlich denselben positiven Wert liefern.
14. **Bewiesen.** Die Längenklassifikation, Restkopplung, Winkelungleichung und Familienfilter sind mathematische Folgerungen. Der Reihentest setzt den Besuchssatz der Runde 23 voraus. Er verwirft sogar manche lokal zulässigen Wörter mit divergentem Hauptgewinn. [Beweis und Beispiel](COLLATZ_SYNERGIEN_RUNDE_24.md)
15. **Lean.** 15 neue Deklarationen einschließlich Hebungszwang, ausgewählter Fibonacci-Klassen und der Überdeckung modulo 5. [Voraussetzungen und Grenzen](COLLATZ_LEAN_PRUEFUNG_RUNDE_24.md)
16. **Experimentell.** Unterschiede bei Rekordhöhen, Laufzeiten, lokalen Punktdichten und Übergangsanteilen bleiben Stichprobenbefunde. Eine gemeinsame selbstähnliche Wachstumsdynamik ist nicht belegt.
17. **Ansatz.** Die Verbindung von gewichteten Blockhöhen mit den kleinsten ungeraden Dreierresten erlaubt zwei komplementäre Prüfungen. Es fehlt ein Nachweis, dass jede verbleibende Folge unendlich oft eine Hebung benötigt.
18. **Runde 25.** Untersuche das Alphabet aus 1 und 12. Beweise oder widerlege, dass für jedes feste K nur endlich viele korrigierte Dreierreste $D_j$ zwischen 1 und K liegen. Beide Blöcke besitzen gleichmäßig positiven Gewinn. Damit trennt der Modellfall die Hebungsfrage von zu langsamem Wachstum.

## Git-Nachweis

Der [Forschungscommit ea995d425cf8072ccda60433537c68770f94ddba](https://github.com/Clickybunty/Collatz/commit/ea995d425cf8072ccda60433537c68770f94ddba) umfasst 73 Dateien. Der Gesamtbuild, alle acht Audits, der doppelte Reproduktionslauf und beide Diff-Prüfungen waren erfolgreich. Nach dem Push auf origin/main ergaben git rev-parse HEAD und git ls-remote origin refs/heads/main denselben vollständigen Hash. Die drei historischen unversionierten Forschungsdateien blieben unverändert. Dieser Nachweis und die Korrektur einer überzähligen führenden Null beim Ausgangshash im Lean-Bericht folgen als Dokumentationscommit.
