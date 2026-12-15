# Übergabe · Runde 16

**BEWIESEN mit dem zitierten Satz von Matveev.** Es gibt eine explizit angegebene absolute Konstante $c>0$, so dass jeder zusätzliche primitive positive ganzzahlige Zyklus $M>(2+c)N$ erfüllen müsste. **OFFEN** bleibt, ob es einen solchen Zyklus gibt. Die Aussage ist eine notwendige Bedingung, keine Existenzbehauptung. Es wird keine historische Erstentdeckung beansprucht.

## Antworten auf die zwölf Prüffragen

1. **Bestand.** [Alle 147 bisherigen IDs](COLLATZ_UNIVERSALITAET_RUNDE_16.md) wurden nach ihrer Hauptrolle eingeordnet und in die Prüfung einbezogen. Die neuen Beweise rekonstruieren die benötigten Schritte. Es gab keine neue unabhängige Vollprüfung sämtlicher Altbeweise. Mit T01–T09 stehen je 156 Einträge in Katalog und Gegebenheitenregister.
2. **Universelle Bedingungen.** [T03](COLLATZ_SYNERGIEN_RUNDE_16.md) ersetzt die bloß additive Untergrenze am unteren Höhenrand durch eine feste relative Lücke. Die Konstante ist sehr klein. T04–T07 kontrollieren Gruppenmittel, Maximalschnitte und die Nenner bestimmter Abstände.
3. **Gegebenheiten.** Die logarithmischen Phasen liegen an einem verschobenen rationalen Gitter mit kontrolliertem Fehler. Bei geringer Breite bleiben nur wenige Positionen mit zwei möglichen ganzzahligen Präfixsummen.
4. **Synergien.** R06 erzwingt verschiedene Fenster. T01 begrenzt, wie viele davon zur Phasenlage passen. Die erneut geprüfte [Produktfassung bei Ddamulira, Gómez und Luca, Theorem 2](https://arxiv.org/pdf/1707.07519#page=4) liefert die entgegengesetzte Größenordnung. Die elementare Fensterzählung kommt ohne externen Satz aus.
5. **Aktivierungen.** T06 liefert die Gitterverbindung von S01 in jedem Anstiegsintervall. T04 kontrolliert S06 für dieselben Stellen. Bei beschränkter relativer Höhe und wachsendem k aktiviert T05 Q02 an jedem maximalen Schnitt. Eine bestimmte Paarwiederholung ist damit nicht für alle Einzelzyklen erzwungen.
6. **Schließung.** [T06 und T07](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_16.md) liefern vollständige Tests. T08 begrenzt die Klasse mit nur teilweiser Nennererkennung an Paarstarts. T09 liefert eine untere Grenze für q. Nur eine strikte Überschreitung der Eins schließt Z aus.
7. **Ausschlüsse.** Verboten sind alle Einzelzyklen mit $M/N\le2+c$ sowie wachsende Familien mit $\liminf M/N<2\cdot3^{1/K}$, $K=1+\kappa$ aus N03. Insbesondere können Familien in Z nicht gegen das Verhältnis zwei streben. Die stärkere asymptotische Zahl ist keine bewiesene Schranke für jeden Einzelzyklus.
8. **Universeller Widerspruch.** **OFFEN.** Die ausgeschlossene Klasse ist keine vollständige Überdeckung. Die Übertragung des Extremwertsatzes auf alle rationalen Schleifen ist **WIDERLEGT**.
9. **Offene Fälle.** Der übrige enge Höhenbereich, größere feste Verhältnisse und unbeschränkte Höhen bleiben als Klassen unentschieden. Eine fehlende Paarwiederholung an einem Maximalschnitt würde nach T05 besonders große Höhe erfordern.
10. **Fehlender Baustein.** Die [Lückenanalyse](COLLATZ_FEHLENDER_BAUSTEIN_RUNDE_16.md) trennt die exakte Nennererkennung von einer erzwingbaren Nichtganzzahligkeit. Es fehlt etwa eine hinreichend starke obere Grenze für die Zahl tatsächlich unterscheidbarer Fenster im verbleibenden Bereich.
11. **Nächste Prüfung.** Wie viele der in T01 gezählten Doppelwahlen sind gleichzeitig mit den beidseitigen Restklassen von M01 möglich? Welche lokalen Intervalle können die unter T05 geforderten Startgruppen aufnehmen? **BEDINGT BEWIESEN** sind die Schranken für solche Gruppen, **OFFEN** bleibt die Verletzung für alle Wörter.
12. **Größte Tragweite.** Die Verbindung der diskreten Phasenlage mit der notwendigen Fensterzahl schließt die bisher separat untersuchte Grenzlage $M/N\to2$ aus. Vor einer externen Prioritätsbehauptung wäre eine Literaturprüfung nötig. Ein allgemeiner Ausschluss und eine Aussage über unbeschränkte nichtperiodische Bahnen folgen nicht.

## Git und Methodik

Ausgangsbranch main bei efbc8ef24b87cf5b3d31345da66f53508e368cf0. Keine numerischen Verifikationsgrenzen, Simulationen oder Kandidatensuchen. Die drei bereits unversionierten Dateien FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md, FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md und FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md bleiben außerhalb dieser Runde.
