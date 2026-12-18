# Gesamtaudit · Runde 39

Ausgangspunkt ist main bei 7df5caca93bb84d18531a6000acf60d2d559a7ef. Die unversionierte Runde 38 und die bereits fehlende Datei COLLATZ_ABHAENGIGKEITSGRAPH.md wurden nicht in den Commit übernommen. Der neue [Graph](COLLATZ_RUNDE39_ABHAENGIGKEITSGRAPH.md) ergänzt den historischen Stand separat. [audit39.py](audit39.py) liest die tatsächlichen Quellen, Umgebungsdeklarationen und Katalogdaten.

## Was gezählt wurde

|Bestand|Anzahl|Kontrolle|
|---|---:|---|
|Benannte eigene Lean-Theoreme und Lemmata im versionierten Build|629|568 vorher und 61 neue, davon 33 konkrete Tabellenwerte|
|Zusätzlich lokal geprüfte Theoreme der Runde 38|28|16 Pair38, 4 Reserve38, 8 Semantic38, [Hashes und Axiome](research/round39/local38.txt)|
|Lokaler Gesamtbestand|657|65 versionierte und drei lokale Bibliotheksmodule, ohne Mathlib und Matveev|
|Katalogdatensätze|312|156 legacy, 28 core, 16 survey, danach 19, 23, 24, 24 und 22|
|Verschiedene Kennungen ohne Herkunft|310|G02 und G03 kommen je in legacy und core vor|
|Erreichbare geordnete Theorempaare|3469|Über lokal importierte Typen, Definitionen und Beweisterme|
|Größte Menge ohne gegenseitigen Verwendungspfad|376|Antikette und Kettenüberdeckung im [Zertifikat](research/round39/dependencies.json)|

Die Primärklassen des historischen Katalogs ergeben A 100, B 122, C 10, D 64, E 16. Diese Klassen bezeichnen notwendige Bedingungen, bedingte Sätze und Verfahren, Modellvergleiche, Definitionen und Identitäten sowie offene oder widerlegte Aussagen. Die [22 neuen Datensätze](research/round39/catalog.json) enthalten auch die erneut überprüften Ergebnisse aus Runde 38. Für 38 lag kein eigener versionierter Katalog vor. In Zitaten legacy/G02 und core/G02 sowie legacy/G03 und core/G03 unterscheiden. Die 16 historischen Übersichtszeilen sind Sammelposten.

**Logische Unabhängigkeit ist nicht gezählt.** Eine Zahl dafür erfordert ein festes Hintergrundsystem und für jede behauptete Unabhängigkeit einen Trennungsbeweis. Wer alle Lean-Beweise samt Grundlagen als Hintergrund zulässt, kann bereits jeden bewiesenen Satz ohne die übrigen benannten Sätze durch Einsetzen seiner Beweise ableiten. Die 376 messen ausschließlich Abhängigkeiten der vorhandenen Implementierung.

## Inhaltliche Prüfung nach Arbeitssträngen

* **Frühe Runden bis 16.** Die [Originalzeilen mit Ableitungsreferenzen](research/round33/legacy.json) und der [Audit 12](COLLATZ_KATALOG_AUDIT_RUNDE_12.md) unterscheiden offene Strecke, Wort und echten Umlauf. Beim Übergang zur Schließung muss der affine Überschuss mit demselben N verschwinden. D-Teilbarkeit und Ganzzahligkeit des rationalen Fixpunkts beschreiben dieselbe Hürde.
* **Runden 17–31.** [Definitions](formal/lean/CollatzFormal/Definitions.lean), [ModelCheck](formal/lean/CollatzFormal/ModelCheck.lean), [Budget](formal/lean/CollatzFormal/Budget.lean), [Near](formal/lean/CollatzFormal/Near.lean) und [Three](formal/lean/CollatzFormal/Three.lean) wurden an den Beweisübergängen geprüft. Matveev und die Näherungsbrüche erlauben die neue Länge-gegen-Minimum-Schranke. Die alten Extrem- und Häufigkeitsaussagen allein liefern noch keine Entleerung. Bahnwachstum hat eigene Quantoren, siehe [EscapeTest](formal/lean/CollatzFormal/EscapeTest.lean).
* **32–35.** [Recovery](formal/lean/CollatzFormal/Recovery.lean) behandelt Primzahlpotenzen am Start, [die Modellzerlegung](research/round33/core.json) trennt gemeinsame und kopierte Variablen. Rang- und Vorzeichenargumente für lokale Fehler erfordern die konkreten Hüllen. [V2](COLLATZ_RUNDE35_V2_VERANKERUNG.md) und die [Gegenfamilien](COLLATZ_RUNDE35_STREIFENTRANSFER.md) verwenden unterschiedliche Stärken der Anker.
* **36–38.** Geprüft wurden [Cover36](formal/lean/CollatzFormal/Cover36.lean), die [H-Quantoren](COLLATZ_RUNDE36_HYPOTHESE_H.md), [H2](COLLATZ_RUNDE38_STRATEGIEVORSCHLAG.md), die Gitterformeln und die Programme pilot37, rest37, verify37 sowie die lokalen Prüfer von 38. Cover und JointCover quantifizieren über gültige Obermengen. Der Nachweis für eine bestimmte Listenimplementierung bleibt eine eigene Verpflichtung. Beide Gegenbeispiele zu M bleiben erhalten. Die 17 Primkonflikte wurden aus Runde 37 neu erzeugt.
* **39.** Der [formale Bericht](COLLATZ_RUNDE39_LEAN_PRUEFUNG.md) und die [numerische Prüfung](COLLATZ_RUNDE39_NUMERISCHE_PRUEFUNG.md) grenzen die reproduzierten Aussagen ab. Es gab keinen vollständigen manuellen Neubeweis jeder historischen Notiz und keine Wiederholung aller alten Suchläufe. Der transitive Axiomaudit umfasst alle benannten Bibliothekssätze.

## Wissenschaftlicher Status in dieser Runde

A bedeutet mathematisch und formal bewiesen, B mathematisch bewiesen, C bedingt unter genannten Voraussetzungen, D endlich reproduziert, E offen, F konstruktiv widerlegt und G äquivalent oder redundant. Bei einem formal geprüften bedingten Satz beschreibt A die Implikation. Die offene Prämisse bleibt E.
