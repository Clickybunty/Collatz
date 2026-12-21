# Forschungsrunde 44 · Wissenschaftliches Gesamtaudit

**Projektleitung Stevan Menicanin · 21. Dezember 2026 · Gegenstand bis einschließlich Runde 43**

Die Collatz-Vermutung bleibt offen. Der Bestand enthält eine überprüfbare Formalisierung vieler Teilresultate und präzise Grenzen für Beweisversuche. Am aussichtsreichsten für einen Fachartikel erscheint die Frage, wie lange zwei Bahnen suchen müssen, bevor ein kleinerer Start in dieselbe Bahn einmündet. Eine internationale Erstveröffentlichung dieses Satzes ist nicht belegt.

## Vier wesentliche Ergebnisse

1. **Formal.** Ein Neuaufbau aus [44b2d4f](https://github.com/Clickybunty/Collatz/tree/44b2d4fecf9d3252e38db08b1e66d7e7acf49837) bestätigt 784 Sätze in 79 Modulen. Alle 784 Axiomausgaben sind abgeglichen. Der reduzierte Graph mit 829 Kanten rekonstruiert 4 409 Abhängigkeiten. Zwei Typdubletten sind direkte Wiederholungen. Die zwei separat geprüften Zusatzlemmas gehören zu Runde 44.
2. **Mathematisch.** Für jeden festen Suchhorizont bleiben beliebig große Kandidaten. Das verträgt sich mit der Möglichkeit, dass jeder feste Start irgendwann ausscheidet. Der adaptive Papierbeweis hält sogar die beiden vorgegebenen Bewertungen fest. Die Strecke zwischen diesen Quantoren ist die offene Aufgabe.
3. **Literatur.** [Garcia und Tal](https://matwbn.icm.edu.pl/ksiazki/aa/aa90/aa9033.pdf#page=5) liefern über ihre Intervallschranke bereits qualitative Summierbarkeit. [Rozier und Terracol](https://arxiv.org/pdf/2502.00948#page=4) decken für echte paradoxe Abschnitte einen wesentlich größeren numerischen Startbereich ab. Der Wert der expliziten Projektgrenzen liegt vor allem in ihrer formalen und modellbezogenen Reichweite.
4. **Neue Nachprüfung.** Bei J=50 verbessert eine geänderte Aufteilung die geometrische Schranke für die Kehrwertmasse von über 2,15 auf unter 1,661. Das ist eine Papierverbesserung einer konkreten Formel. Die exakten Vergleichsrechnungen und die neue unabhängige Prüfung der Familien stehen in [checks.py](audit_44/checks.py).

## Lesepfade

| Anliegen | Bericht |
|---|---|
| P1–2. Was liegt vor und wie wurde gezählt? | [Bestandsaufnahme](COLLATZ_RUNDE44_BESTANDSAUFNAHME.md) · [Klassifikation](COLLATZ_RUNDE44_KLASSIFIZIERUNG.md) · [Satzindex](COLLATZ_RUNDE44_SATZINDEX.md) |
| P3. Welche Bedingungen wirken gemeinsam? | [Abhängigkeiten](COLLATZ_RUNDE44_UNABHAENGIGKEIT.md) · [Graph](audit_44/data/graph.json) |
| P4–5. Was bleibt nach dem Literaturvergleich? | [Literatur](COLLATZ_RUNDE44_LITERATURVERGLEICH.md) · [Neuheitsprüfung](COLLATZ_RUNDE44_NEUHEITSPRUEFUNG.md) · [BibTeX](COLLATZ_RUNDE44_LITERATUR.bib) |
| P6–8. Was ist formal und rechnerisch abgesichert? | [Lean](COLLATZ_RUNDE44_LEAN_GESAMTAUDIT.md) · [Widerlegungsprüfung](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) · [Reproduktion](COLLATZ_RUNDE44_REPRODUZIERBARKEIT.md) |
| P9. Welche Aussagen tragen? | [Hauptsätze mit Beweisen](COLLATZ_RUNDE44_HAUPTSAETZE.md) · [Forschungslücken](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) |
| P10–12. Wie lässt sich die Arbeit verantworten? | [Beiträge und KI-Einsatz](COLLATZ_RUNDE44_AUTORENBEITRAEGE.md) · [Publikationsstrategie](COLLATZ_RUNDE44_PUBLIKATIONSSTRATEGIE.md) · [14 Leitfragen](COLLATZ_RUNDE44_WISSENSCHAFTLICHE_BEWERTUNG.md) |
| P13–14. Wie lässt sich der Bestand übergeben? | [Gesamtkatalog](audit_44/data/gesamt.json) · [Prüfroutine](audit_44/run.py) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_44.md) · [ZIP](COLLATZ_RUNDE44_DOKUMENTATION.zip) |

**Prüfgrenze.** Der Datei- und Beweisbestand ist systematisch inventarisiert. Eine globale semantische Deduplizierung aller Prosatexte, ein vollständiger unabhängiger Nachbeweis jedes Papierlemmas und die weltweite Neuheit jedes Resultats sind nicht abgesichert. Historische und lokal ergänzte Dateien besitzen unterschiedliche Belegstärke. Die Bearbeitung erfolgte mit Codex. Eine externe Begutachtung, Einreichung oder DOI-Veröffentlichung fand nicht statt.
