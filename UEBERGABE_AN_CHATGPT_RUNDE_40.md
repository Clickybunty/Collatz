# Übergabe an Stevan Menicanin und ChatGPT · Runde 40

**Der entscheidende offene Punkt ist die exakte Gleichheit zweier positiver Beträge.** Das neue Ergebnis zu H3 präzisiert, wie viel Information eine gemeinsame Restprüfung enthält. Die starke Aufenthaltszeitschranke ist durch einen Lean-geprüften Start widerlegt.

1. **Spirale.** Ja, als [logarithmische Koordinate](COLLATZ_RUNDE40_LOGARITHMISCHE_SPIRALE.md) mit expliziter Radiuswahl. Die verbindenden Bögen sind Interpolation.
2. **Gerichtete Verschiebungen.** Lean beweist Zunahme von F und T sowie Abnahme von Q bei jedem ungeraden Schritt über eins und die unteren Summengrenzen vor einem Abstieg.
3. **Halbierungen.** Jede subtrahiert genau einen Umlauf. Die Phase bleibt, die nächste Höhe ändert sich.
4. **Drittel.** $1-Q_j=\sum_{i<j}Q_i·3D_3(x_i)/4$. Die additive Summe kontrolliert über eine [Varianzgrenze](COLLATZ_RUNDE40_DRITTEL_AKKUMULATION.md) den Logarithmus.
5. **Vorzeichen.** Ja, alle Gewichte sind positiv. Ein Beitrag bei 1 ist null.
6. **Geschlossene Formel.** $4^jN-2^{A_j}x_j=\sum_{i<j}4^{j-1-i}2^{A_i}(x_i-1)$. [Herleitung und alternative Gewichtung](COLLATZ_RUNDE40_FEHLERFORTPFLANZUNG.md).
7. **Äquivalenzen.** Rückkehr, 100 %, dyadisches Q und ganzzahlige Drehung sind bei echten ungeraden Enden dieselbe Bedingung.
8. **Neue Ausschlüsse.** Intervalltests mit Streuung, Gitterpreis des ersten Wechsels sowie [Rekonstruktion aus Restträgern](COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md). Bei Häufigkeiten genügt ein kleinerer Modulbereich nach Streichung der Ränder.
9. **Abstand.** Bei ungleichen ungeraden Enden mindestens zwei absolut und $2/x_j$ reziprok. Zwischen geraden Nachbarmarken gibt es eine positive unabhängige Winkelgrenze. Eine universelle Nichtnullheit ist offen. [Echte Präfixe mit wechselnden Starts](COLLATZ_RUNDE40_WINKELABSTAND.md) nähern sich beliebig genau an.
10. **Primfaktoren.** Auf Wegen bleiben nur Endbewertungen. Auf freien Listen erzwingt die simultane Abdeckung mit den Höhengrenzen mindestens einen echten Umlauf.
11. **Aufenthaltszeit.** F. Für 1008932249296231 gilt S=559 und K=501, auch nach Dreierfilter. Der Abstieg beweist zugleich, dass dieser Start kein Zyklusminimum ist.
12. **H3.** Die universelle Aussage ist äquivalent zu ClassicalGoal. Die konkrete Listenanbindung ist B, der abstrakte Rekonstruktionsschluss A. Die Rückrichtung für H und H2 bleibt ungeklärt.
13. **Tragfähige Ausgangsidee.** Der Verlust ist streng gerichtet und exakt fortpflanzbar. Seine Summe gehört zum Vergleich mit dem fortgesetzten Ideal.
14. **Verworfen.** Automatischer Ausschluss nur aus dem Vorzeichen, monotone absolute Abweichung und die starke Zeitschranke. Die [rationale Schleife](COLLATZ_RUNDE40_GEGENMODELLE.md) erfüllt die gerichteten Gleichungen.
15. **Lean.** [Prüfbericht](COLLATZ_RUNDE40_LEAN_PRUEFUNG.md) mit 8215 erfolgreichen Build-Jobs einschließlich Cache, 653 öffentlichen Abfragen, 20 privaten Sätzen und nur propext, Classical.choice, Quot.sound.
16. **Bestand.** 629+28+16=673 eigene Sätze. 312+20=332 Datensätze, 330 verschiedene Kennungen ohne Herkunft.
17. **Gesamtziel.** Offen für zusätzliche positive Zyklen beliebiger Länge. Unbeschränkte Bahnen sind eine eigene offene Frage.
18. **Lücke.** [Für jede gemeinsame Wahl muss mindestens ein Bild einen fehlenden Primzahlpotenzrest haben](COLLATZ_RUNDE40_FEHLENDES_LEMMA.md). Äquivalent bleibt $D\nmid B$ für alle primitiven positiven Wörter der Länge größer eins mit D>0.
19. **Runde 41.** Erzwungene Bildpaare entfernen und die möglichen Permutationen der verbleibenden Ziele untersuchen. Bei kürzestem hypothetischem Umlauf kann eine Vertauschung zweier offener Ziele keine zwei kleineren Umläufe liefern. Gesucht ist ein Beweis, der die freie Mitte hinreichend verkleinert.

[Abschluss](COLLATZ_RUNDE40_ABSCHLUSS.md) · [Abhängigkeiten](COLLATZ_RUNDE40_ABHAENGIGKEITSGRAPH.md) · [Daten](research/round40/checks.json)
