# Fünf vorrangige Lemmakandidaten

|Rang|Kandidat für weitere Prüfung|Schon erreicht|Erste zusätzlich benötigte Aussage|
|---|---|---|---|
|1|M5, gleichzeitiger Schwellenpreis|Konvexes Trennkriterium auf endlichen Zweiglisten|Eine kleine, vorab festgelegte Schwellenwahl trennt eine unendliche Familie echter Halbwege.|
|2|M3, Faktorzahl gegen Höhe|Endlicher Zählsatz und asymptotische Konsequenz|Eine obere Komplexitätsschranke für eine unabhängig definierte Klasse stabilisierter Ausnahmepräfixe.|
|3|M2, quadratische Preiskorrektur|Gleiche Summe und gleiches Produkt liefern schärferen Faktor|Intervallschranken erzwingen ein Vorzeichen des zweiten Momentenfehlers ohne Simulation.|
|4|M4, Momentenwechsel|Gleiche Momente erzwingen Oszillation oder Null|Kombination aus festem Nichtnullschnitt und zu wenigen zulässigen weiteren Wechseln.|
|5|M1, logarithmisch korrigierter Summenpreis|Summenfehler stärker gewichtet|Billige Reststützenhülle aus gemeinsam reservierten Kanten, die einen konkreten Zweig ausschließt.|

[Voraussetzungen, Beweise und Widerlegungsversuche](COLLATZ_M01_VERTIEFTE_VORUNTERSUCHUNGEN.md). Die Ergebnisse sind Anwendungen oder Weiterentwicklungen bekannter Verfahren. Kein internationaler Erstrang wird beansprucht.

## Formale Reichweite

[TransportM.lean](methodM01/TransportM.lean) ist eigenständig, ohne Änderung an CollatzFormal. single und coarea beweisen die Schnittidentität, dual die ganzzahlige Lipschitz-Ungleichung auf einer gegebenen Paarliste, signedBound die rationale algebraische Folgerung zu M1, forcedOne die Mindestbandregel. shortExact und shortClass sind isolierte Übernahmen aus VisitCover. distinctBlocks ist der endliche Schritt zu M3 für beliebige endliche Indexmengen unter Injektivität und Höhenannahme.

In [kernel.json](methodM01/kernel.json) stehen die transitiven Axiome je Satz. Die acht Wurzeln wurden mit Lean 4.36.0 gebaut und mit ihren Abhängigkeiten in Nanoda geprüft. Erlaubt waren propext, Classical.choice, Quot.sound. Der Kontrolllauf ohne propext wurde abgelehnt. Keine zusätzlichen Axiome und keine offenen Platzhalter. Beim ersten Ausbau war die Entscheidbarkeit der Gleichheit von Bitfunktionen in der Aussage nicht aufgelöst. Die misslungene Kompilation wurde verworfen, die klassische Instanz lokal geöffnet und alles erneut geprüft. Kein unabhängiger Kernelbefund wird für Grenzwerte, Integralrechnung, vollständige Transportdualität, Solver oder den allgemeinen Zyklusausschluss behauptet.
