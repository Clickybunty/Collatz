# Änderungsprotokoll vom 29. Dezember 2026

**Projektleitung** Stevan Menicanin · **Ausgangsstand** [6dadf2d](https://github.com/Clickybunty/Collatz/tree/6dadf2d44aed79ac3481f4619ef47103ff72f030)

[Deutsche Synthese, Anhang B](collatz_forschung.pdf) · [Deutsch](Teiler_DE.pdf) · [English](Teiler_EN.pdf) · [Reproduktion](../research/ausschluss/TEILER_A.md)

## Wissenschaftlicher Unterschied

Die Entscheidungskette enthielt bereits den Teilertest, die Präfixklassen und den Hinweis, dass verschiedene Kongruenzen dieselbe Fortsetzung benötigen. Der Nachtrag [f029a4a](https://github.com/Clickybunty/Collatz/tree/f029a4af7edf90008c966d42599c8843617b730c/research/ausschluss) liefert einen expliziten Anwendungsfall. Die simultane Restmenge ist vollständig. Selbst die gemeinsame Nullklasse für jede Rotation reicht nicht für Ganzzahligkeit. Die gesamte konstruierte Familie scheitert an einer separaten Präfixprüfung.

| Test | Reichweite |
|---|---|
| Zwei Primteiler bis einschließlich 100 Millionen | 11190050737 erreichbare Restklassen bei 20160 erhöhten Stufen |
| 21 Kanten | Ausschluss mit separat berechnetem Intervall für die Familie |
| 25 Kanten | Ausschluss aller Fortsetzungen unter der Präfixdecke für das feste Exponentenpaar |
| Allgemeine Fälle A und B | Offen. Keine Verschärfung der globalen Grenzen |

Das Wort (1,1,1,4) stand im bisherigen Manuskript zutreffend als rationales Beispiel. Korrigiert wird seine Interpretation in der nachträglichen Gemini-Antwort. Die Teilbarkeit scheitert mit Rest 18. Die Qualitätsfrage für zusätzliche ganzzahlige Zyklen bleibt offen. Aus der Rotationsinvarianz folgt keine gemeinsame Erfüllbarkeit der zehn angesprochenen Bedingungen. Ihr vollständiger ursprünglicher Wortlaut fehlt im bereitgestellten Austausch.

Gemini regte die Prüfung kleiner Teiler an. ChatGPT und Codex unterstützten Rekonstruktion, Formalisierung, Berechnung und Redaktion. Der Austausch ist kein unabhängiges wissenschaftliches Begutachtungsverfahren. Es wird keine Priorität beansprucht.

## Prüfung und Abgrenzung

* Lean 4.36.0 hat 109 Projektmodule aus Quellen in einem leeren Projektverzeichnis aufgebaut. Die externen Pakete wurden nach Revisionsabgleich wiederverwendet. Drei Ergänzungsmodule wurden separat gegen diesen Build übersetzt.
* 28 neue Sätze und das wieder aufgenommene historische escapeIff ergeben 29 Wurzeln. Der gemeinsame Export enthält 4344 Theoremdeklarationen. Der Archivtest überprüft Wurzeln, Axiome und SHA-256 vor der Nanoda-Prüfung. Das Entfernen jeweils eines der drei erlaubten Axiome führte in allen drei Fällen zur erwarteten Ablehnung.
* Die bisherigen 14 R51- und 59 S03-Wurzeln bestanden den Wiederholungslauf auf demselben Build. Der neue S03-Export stimmt mit dem gespeicherten SHA-256-Wert überein. Diese Anzahlen sind keine disjunkten Bestände von Abhängigkeiten.
* Die Rechensuite `python -B -X utf8 paper/tests.py core` bestand einschließlich des Abstiegs bis 2^33. Sie bleibt außerhalb des Kernels. Die [Prüfgrenzen](../research/ausschluss/TEILER_A.md) unterscheiden weitere numerische und analytische Aussagen von den formalen Sätzen.
* Die neue Synthese ergänzt den deutschen Forschungsstand. Die parallelen deutschen und englischen Kurzarbeiten stellen den Nachtrag dar. Ältere zweisprachige Ausgaben und historische Archive bleiben datierte Primärquellen. Die Synthese hatte am Ausgangsstand keine englische Gesamtausgabe.

## Konsolidierung

Die Sicherung des Ausgangsbestands erfolgte vor der Bereinigung außerhalb des Repositorys. Von 74 Einträgen waren 21 Löschungen, eine Änderung und 52 unversionierte Dateien. Die Löschungen betrafen einen Abhängigkeitsgraphen und 20 durch Verweise oder den historischen Git-Stand belegte Archive. Sie wurden aus 6dadf2d wiederhergestellt. Es gab keinen Beleg für eine fachlich gewollte Entfernung.

[abcb221](https://github.com/Clickybunty/Collatz/commit/abcb221341d27050a341cc2ec2561455c1baf481) sichert 43 historische Forschungsdateien zu den Strategien, Berichten, Daten, Skripten und Lean-Quellen sowie die Ausnahmen für sechs Python-Cachedateien und eine lokale temporäre Pfadangabe. Zwei neue Dateien und die geänderte Entscheidungskette gingen in die mathematische Ergänzung ein. Historische Skripte wurden als Quellen aufgenommen. Ihre früheren Laufberichte sind keine neuen Prüfungen.

Das [Archiv](../COLLATZ_NACHTRAG_A.zip) enthält die aktuellen Publikationen, die zugehörigen Quellen, den Nachtrag mit Beweisexport und die Projektmodule samt Paketmanifest. Für die vollständige Reproduktion der historischen Querverweise und Git-basierten Prüfungen ist der Checkout mit Historie erforderlich. Die externen Pakete und die Prüfprogramme Lean und Nanoda sind nicht eingebettet.
