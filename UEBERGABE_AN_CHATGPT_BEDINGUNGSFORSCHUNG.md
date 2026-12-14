# Übergabe zur Bedingungsforschung

## Forschungsstand

Arbeitsannahme ist ein zusätzlicher primitiver positiver Collatz-Zyklus. Zunächst wurden notwendige Bedingungen unter dieser Annahme gesammelt und nach ihrer logischen Art getrennt. Danach wurden sie kombiniert und gegen schwächere Modelle geprüft. Keine Simulation, Enumeration, Kandidatensuche oder empirische Grenze wurde verwendet.

- Der [Katalog](COLLATZ_BEDINGUNGSKATALOG.md) enthält die Grunddaten 00–04, zehn Bereiche A–J und die gesonderten Fragen O01–O04. Die IDs sind dauerhaft angelegt.
- Der [Graph](COLLATZ_ABHAENGIGKEITSGRAPH.md) trennt Beweiswege, äquivalente Aussagen und Gegenbeispiele und gibt den Abdeckungsgrad jedes Bereichs an.
- Die [Vertiefungen](COLLATZ_NEUE_HYPOTHETISCHE_BEDINGUNGEN.md) enthalten die Beweise V1–V8 und die Gegenprüfung. Die Ergebnisse sind als Ausarbeitung gegenüber der Projektgrundlage zu lesen, ohne Prioritätsanspruch.

## Was weiterverwendet werden kann

**BEWIESEN.** G03 entscheidet ein gegebenes primitives Wort der Länge größer eins vollständig. Ein positiver Rückkehrteiler, der den Zähler teilt, sichert über die Rotationen auch die exakten Bewertungen. Der Bruchfehler, die Endwertgleichung und das Produkt auf einer echten Strecke liefern dieselbe Schlussbedingung. Die Wiederholungsabstände aus Runde 7 fließen in E07 und J08 ein.

**BEWIESEN.** J02–J04 und J09 verknüpfen die Zeitordnung mit jeder unteren Ranggruppe. Die dort eingehenden Exponenten haben im Mittel strikt mehr Halbierungen als der Gesamtdurchschnitt. Das gilt für jede echte nichtleere Anfangsgruppe der sortierten Werte. Eingehende und ausgehende Exponenten dürfen beim Sortieren nicht vertauscht werden.

**BEWIESEN.** J06 ergibt für das ungerade Maximum $M\ge2N+3$. Bei $M\le2N$ wären die Ränge zyklisch verschoben, alle Fenstersummen gleicher Länge bis auf eins gleich und zwei Rotationszähler im teilerfremden Fall um ein reines Produkt von Zweier- und Dreierpotenzen verschieden. V6 behandelt auch den Fall eines gemeinsamen Teilers von Länge und Exponentensumme. J05 bindet die quadratischen Änderungen an ein gemischtes Moment. V7 quantifiziert den Höhenbedarf bei wenigen Phasen.

**WIDERLEGT.** Der Mittelwert allein beschränkt den größten Exponenten nicht uniform. Eine Übertragung der Höhenschranke J06 auf rationale Schleifen scheitert an V5. V8 zeigt außerdem, dass ein beschränktes Exponentenalphabet dort unbeschränkte Höhenverhältnisse zulässt.

**OFFEN.** Ein allgemeiner Widerspruch folgt bisher nicht. Die Existenzfrage für zusätzliche positive Zyklen bleibt offen. Der Katalog ist weder nachweislich vollständig noch eine bewiesene unabhängige Basis. Die Unabhängigkeitsaussagen im Graphen beziehen sich nur auf die ausdrücklich genannten Vergleichsklassen.

## Nächste Fragen

1. Welche Profile der Schnittzahlen aus J09 vertragen sich gleichzeitig mit den quantitativen Austauschgrenzen in V4 und den von den Werten festgelegten ausgehenden Exponenten?
2. Kann man aus dem Scheitern mindestens einer Rangtrennung in J07 die Zahl oder Größe der nötigen Rangwechsel nach unten abschätzen?
3. Wann erzwingen die Rückwärtsklassen aus C04 und die gemeinsamen Fenster aus E07 eine engere Teilmengenpackung in V2?
4. Welche der Grenzlagen H01–H06 sind zusammen mit I04 und den Phasenlängen erreichbar?

## Git-Protokoll

Ausgangspunkt auf `main` war `0351c8ae8b631810c4f0d5e68e3a5e389c314cd4` im Repository Clickybunty/Collatz. Zum Umfang gehören ausschließlich die vier hier verlinkten bzw. vorliegenden Markdown-Dokumente. Bereits vor Beginn waren folgende Dateien unversioniert und blieben unverändert außerhalb des Commits.

- `FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md`
- `FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md`
- `FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md`

**Verifiziert.** Der [Forschungscommit dc90676918355f51f836327c7fd9982dd2aa2297](https://github.com/Clickybunty/Collatz/commit/dc90676918355f51f836327c7fd9982dd2aa2297) wurde nach `origin/main` übertragen. Der direkte Abruf von `refs/heads/main` und der lokale HEAD ergaben denselben Hash. Die Differenz zur Ausgangsversion enthielt nur vier neue Dateien. Die Prüfung mit `git diff --check` ergab keine Fehler. Git wies beim Vormerken auf die lokale Zeilenendenkonvertierung von LF nach CRLF hin. Es gab keine offenen Änderungen an versionierten Dateien. Die drei oben genannten unversionierten Dateien blieben bestehen. Dieser Prüfvermerk folgt in einem separaten Dokumentationscommit.
