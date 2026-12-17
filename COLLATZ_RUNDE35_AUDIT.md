# Bestandsprüfung vor und nach Runde 35

Ausgang auf main und origin/main war f8ef9311132a58c6b5e507f93a5d9e4985afc8f4. Die [Beratung](FORSCHUNGSBERATUNG_RUNDE_35.md), der [Strategievorschlag](COLLATZ_RUNDE35_STRATEGIEVORSCHLAG.md) und die [Übergabe 34](UEBERGABE_AN_CHATGPT_RUNDE_34.md) beschreiben den Ausgangspunkt. Die damaligen Zahlen stimmen. [Katalog 34](COLLATZ_RUNDE34_BEDINGUNGSKATALOG.md) und [neue Zeilen](research/round35/catalog.json) ergeben 219 + 23 Aussagefassungen. Der [Audit](audit_runde35.py) findet 488 + 29 eigene benannte Theoreme. Verfahren, Widerlegungen und Identitäten zählen separat. Man kann daraus keine Anzahl logisch unabhängiger Bedingungen ablesen.

## Beweisabhängigkeiten

[Direkte Referenzen](formal/lean/GRAPH35.tsv) erfassen Typ und Beweisterm. Die ältere Wahl des verfügbaren Werts mit Rückfall auf den Typ reicht für opake Theoreme nicht immer. Jetzt wird für thmInfo ausdrücklich der Beweis gelesen. Kontrolle am Beispiel cycleB mit windowB. Die ersten vier Spalten wurden gegen den getrennten Inventarlauf geprüft. Die [transitive Projektion](research/round35/dependencies.json) enthält für jedes benannte Theorem die erreichbaren anderen benannten Theoreme, auch durch Hilfsdeklarationen hindurch. Ergebnis 6 327 direkte projektinterne Kanten und 3 113 geordnete transitive Theorempaare. 103 der früheren und 107 der jetzigen Theoreme erreichen die Definition Collatz.Cycle. Keine alte Aussage hängt von einer neuen ab. Eine Referenz auf Cycle kann auch nur im Typ vorkommen.

## Prüfung auf einen versteckten Schluss

| Gruppe | Rolle | Noch benötigter Übergang |
|---|---|---|
| G02/G03 und vollständige affine Rückkehr | Schließung und Ganzzahligkeit bei festem Wort | Nenner eins für sämtliche Zusatzwörter ausschließen |
| G04, zyklische Masse, normierter Abfall | Summation oder gewichtete Identität | unabhängige Schranke für das tatsächlich erreichbare Bild |
| Mindesthöhe, Klassen, Verschiedenheit, Packung | notwendige Daten mit verschiedenen Informationsverlusten | gleichzeitige Realisierbarkeit an identischen Positionen |
| Extremes.impossible, OffsetMass.noSingle, RelativeGap.crush | formale bedingte Widersprüche | spezielle Gleichung und Parameterbereich, Fallzerlegung mit Schranken bzw. kleine Höhe und großes Minimum absichern |
| Schnitt 40, cycleB, Wort 200 | konkrete Anker oder lokale Voraussetzungen | keine allgemeine Existenz dieser Muster abgeleitet |
| L4, V2, V5 | bedingte Ausschlüsse | erzwungene Lage eines trennenden Fensters |
| V7 und Transfer | geprüfte Daten bzw. mathematische Konstruktion | Existenz von ausgeschlossenen Wörtern liefert keine Überdeckung |

Der Kontrollfall mit 47 zeigt, dass eine verschwindende Summe lokale Fehler verbergen kann. Die rationale Schleife trennt Positivität von Ganzzahligkeit. Die drei neuen Kapazitätswörter bestehen sogar Summen- und Vorzeichentests mit verschiedenen Außenbelegungen. Das lokalisiert fehlende Implikationen. Es sind keine Modelle sämtlicher Zyklusaxiome. Insbesondere wäre es zirkulär, die Nichtnullheit eines Fehlers aus dem gewünschten Scheitern des exakten Umlaufs abzuleiten oder aus einem negativen Suchresultat die Unbeweisbarkeit zu folgern.

Neu kombiniert wurden beidseitige Höhen mit Transport, Preiszertifikate mit Injektivität und die diskrete gemeinsame Teilbilanz mit einem global positiven Vergleichsweg. Offen bleibt die gemeinsame Nutzung konkurrierender Fenster mit logarithmischen Rangbudgets. [Graph und Einordnung](COLLATZ_ABHAENGIGKEITSGRAPH.md) und [formale Reichweite](COLLATZ_RUNDE35_LEAN_PRUEFUNG.md).
