# Runde 47 · Entscheidungsmatrix

Projektleitung Stevan Menicanin. **Der allgemeine Zyklusausschluss bleibt offen.** Die gemeinsame Höhenrechnung schließt das Vergleichspaar für alle Minima aus. Sie zeigt zugleich, warum die Verteilung der Höhen auf die Wörter für eine weitere Verschärfung wesentlich ist.

## Struktur und Fenster

1. **E=c+r** ist für jede primitive positive Zusatzperiode mit Minimum am Index null bewiesen und in Lean geprüft. [Zerlegung](COLLATZ_RUNDE47_ZERLEGUNG.md)
2. **12/19, 17/27, 29/46** sind die vollständigen normierten ersten Paare. Die eingeschränkten Anschlussfolgen sind notwendige Bedingungen. [Strukturen](COLLATZ_RUNDE47_12_17_29_STRUKTUREN.md)
3. **r=0** bleibt bei ganzen Zusatzzyklen offen. Ein positives c reicht bereits für den bisherigen Überschuss.
4. **Fensterverschärfung** ist korrekt. Exakte gleiche Wörter erzwingen Endabstand ≥2·3^b.
5. **19** genügt für beide Testhöhen mit der vorgeschlagenen Summenschranke.
6. **18** genügt über fünf Suffixe, sogar 17. Der direkte Zahlenvergleich für 18 scheitert. [Beweis](COLLATZ_RUNDE47_FENSTERVERSCHAERFUNG.md)
7. **Stärkste hier erreichte allgemeine Fensterregel** ist das Maximum von null und ⌈(k−P_b)/(b+1)⌉ über b mit den bewiesenen Obergrenzen für gute Starts oder ihrer exakten Intervallzahl. Bei b=11 ergeben sich 3791 aus der Formel und 3792 durch beidseitige Einzelzählung. [Höhenbedarf](COLLATZ_RUNDE47_HOEHENBEDARF.md)
8. **Höhere Stufen** verstärken den Abzug. Ihre geordnete Zählung verlangt getrennte Stufenfolgen. Für 4N und 8N wurde im Test kein positiver Zwang gewonnen.

## Reichweite

9. **Regionen** im Vergleich zur 480/665-Grenze für das Testpaar erweitert ab 1006345722 statt 1044943567. Mit separatem Abstiegstest scheidet das ganze Paar aus. Bei beliebigen Perioden folgt in der kombinierten Beweiskette k≥79335, E≥358. Keine Behauptung eines erstmals international ausgeschlossenen Bereichs. [Parameter](COLLATZ_RUNDE47_PARAMETERBEREICHE.md)
10. **Beide rationalen Modelle** scheitern als natürliche Belegungen an Höhe und Endabstand.
11. **Preis** ist die notwendige Ausweichhöhe aufgrund des Gitters. Q≥5u/16 und Q≥U_b/3−1/12 liefern zwei gemeinsame Abschätzungen. [Kapazität](COLLATZ_RUNDE47_KOMPENSATIONSKAPAZITAET.md)
12. **Universelle Unvereinbarkeit** wurde nicht bewiesen. Kleine Potenzlücken lassen zu viel Spielraum.
13. **Asymmetrie** bestimmt eine Richtung in der Normierung. Ein offener Abschnitt mit ausgeschöpftem Budget erzwingt Δ≥2^(A+1). Die lokale Richtung allein genügt nicht.
14. **Erweiterung** folgt für bestimmte unterversorgte Belegungen. Ein erzwungener neuer Zustand für jede endliche Menge wurde nicht bewiesen.

## Prüfung und Ausblick

15. **Lean** beweist E≥35 ohne Zusatzschranke. E≥141 ist formal unter N≥206178386 und k>20000 bewiesen. Die vollständige interne Entladung dieser Zusatzannahmen fehlt.
16. **Lean-Ergebnisse** umfassen Normalisierung, Ersttypen, Zerlegung, Phasenanzahl, Fensterordnung, Endrang, zyklische Zählung mit Bandzeiten, Mindesthöhe vier Millionen, relative Schranke und die neue Intervallalternative. [Vertrauensgrenzen](COLLATZ_RUNDE47_LEAN_PRUEFUNG.md)
17. **Nanoda** prüfte alle 105 neuen Theoreme einschließlich der 64 endlichen Zertifikate, jeweils mit ihren tatsächlichen Voraussetzungen.
18. **Zusätzlicher Ausschlussgewinn** besteht gegenüber dem eigenen Phasentest, in den Anschlussfolgen und im Verwerfen rational möglicher Belegungen. Der absolute Kleinbereich ist aus der Literatur bekannt.
19. **Publikationskandidaten** sind Endrang und gemeinsame Höhenbelastung mit formalem Kern, vorbehaltlich externer Prüfung und [Prioritätsklärung](COLLATZ_RUNDE47_NEUHEITSPRUEFUNG.md).
20. **Eigene Ansätze** umfassen die fünf Endschranken, disjunkte Worthüllen, die Paarung kritischer Höhen, den Preis je Hochlauf, die Intervallalternative sowie das dritte rationale Modell.
21. **Verworfen** wurden der direkte 18er-Zahlenvergleich, die ungegliederte Mehrstufenordnung und die Suffizienz einer bloßen Hochpunktzahl im rationalen Modell.
22. **Allgemeiner Ausschluss** ist nicht gelungen. Unbeschränkte Bahnen sind eine weitere eigenständige Frage.
23. **Fehlend** ist etwa das [präzise hinreichende Belegungslemma](COLLATZ_RUNDE47_FEHLENDES_LEMMA.md), das ohne exakte Schließungsannahme Q≥480k/665−3NK erzwingen würde.
24. **Priorität** hat die simultane Verteilung der Endgitter bei überlappenden Wörtern mit unabhängigen Höhenintervallen. Zuerst muss die Lockerung gegen Scheinbelegungen getestet werden. Ein allgemeiner Erfolg lässt sich daraus noch nicht prognostizieren.
