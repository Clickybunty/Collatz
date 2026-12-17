# Runde 38 · Produktpreise auf gemeinsam realisierten Abschnitten

**Vorschlag.** Arbeite mit den Eingaben von [H](COLLATZ_RUNDE36_HYPOTHESE_H.md) nach den Randtests. Für einen inneren Abschnitt J der Länge ein bis drei und jede seiner injektiven Belegungen u aus X mit den geforderten Fehlerbindungen und Nullsumme reserviere alle benutzten Werte. Außerhalb J sollen alle Stellen gemeinsam injektiv belegt werden. Minimiere und maximiere das Produkt der Außenfaktoren über diese Zuordnungen. Fehlt eine Zuordnung, verwerfe u. Verwerfe u auch, wenn
$$2^A/\prod_{i\in J}(3+1/u_i)$$
außerhalb des geschlossenen Außenintervalls liegt. J zählt hier die beteiligten Stellen einschließlich beider Randstellen, die Abschnittslänge zählt Kanten. Die Rückkehrposition k zählt bei den Produkten nie zusätzlich. Bei h=0 identifiziere sie mit 0.

**Sichere Regel.** Für jedes solche Wort und jeden solchen Abschnitt muss ein tatsächlicher Zyklus mindestens eine Belegung überleben lassen. Seine eigene Einschränkung liefert sie und der Rest ist ein zulässiges Matching mit genau dem benötigten Produkt. Dieselbe Regel gilt mit zertifizierten äußeren Schranken statt scharfer Extrema.

**Offene Existenzfrage.** Gibt es k>50, N,A,w mit den genannten Voraussetzungen, bei denen alle Einzelwerte eines lokal zulässigen Weges die reinen Einzelpreise und den einzelnen Matchingtest bestehen, jedes zulässige Fenster von Länge höchstens drei mindestens einen solchen Weg besitzt, aber ein Fenster nach gemeinsamer Reservierung vollständig leer wird? Ein Treffer würde einen zusätzlichen lokalen Ausschluss belegen. Ein Gegenbeispiel zur Gleichwertigkeit der beiden Prüfungen in künstlichen Listen allein reicht dafür nicht.

**Stärkere, unbewiesene Deckungsfrage.** Für jedes k≥2 und jede H-Eingabe mit bestandenen Rändern existiere ein innerer Abschnitt der Länge 1 bis $\min(\lceil\sqrt k\rceil,k-2h-1)$ ohne überlebende Belegung nach gemeinsamer Reservierung, nun mit der gesamten H-Blockregel. Diese hinreichende Aussage verändert das Prüfverfahren und ist gesondert von H zu testen. Weder 50 Längen noch die Unendlichkeit der Hebungsfamilien begründen sie.

Zuerst die beiden minimalen Preisfälle und die 15 Dreierabschnitte als Kontrollen verwenden. Danach gemeinsame rationale Dualpreise für die beiden Produktseiten prüfen und die Semantik des Tabellenprogramms in Lean an die quantifizierte H-Definition binden. Für unbeschränkte Bahnen separat nach Sprungerzwingung bei kurzen Einsläufen suchen.
