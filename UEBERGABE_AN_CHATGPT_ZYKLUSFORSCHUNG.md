# Übergabe zur Zyklusforschung

14. Dezember 2026 · [Hauptbericht](FORSCHUNG_HYPOTHETISCHER_ZYKLUS_THESE_ANTITHESE.md) · [Konstruktionsprotokoll](KONSTRUKTIONSVERSUCHE_COLLATZ.md)

## Runde 1

Ausgangsstand auf main war `265c042c1d4b8237a9510eefec20b0c1eca630f8`. Drei unverfolgte Vorarbeiten zu geschlossenen Komponenten, zur Synthese und zum Produkt aus Anstiegen und Abstiegen bleiben lokal unverändert. Die neuen Dokumente sind ohne diese Dateien verständlich.

**BEWIESEN.** Alle zulässigen Summen und primitiven Wortklassen bis einschließlich zehn ungerader Schritte wurden geprüft. Kein positiver ganzzahliger Treffer über 1. Die Rotationsgleichung widerlegt die Hoffnung, eine rationale Periode mit einigen ganzzahligen Zwischenwerten konstruieren zu können. Alle Glieder haben denselben gekürzten Nenner.

Runde 1 wurde unter [2e8d257e42da9771f506aae8f36e8fef3d04c9dc](https://github.com/Clickybunty/Collatz/commit/2e8d257e42da9771f506aae8f36e8fef3d04c9dc) auf origin/main verifiziert.

## Runde 2

**BEWIESEN.** Wiederholte Abschnitte erzwingen gleichzeitig einen Mindestabstand der Startwerte und der Endwerte. Die dazugehörige Höhenprüfung schließt ganze Klassen vor Berechnung des Rückkehrzählers aus. Die Bodenfolge $(41,65)$ erreicht ein rationales Minimum über 800, scheitert aber zwingend an den Abständen. Der kleine Nenner 11 aus Runde 1 zeigt die Grenze der groben Abschätzung.

Runde 2 wurde unter [1384e933fbd86377a11f3595de9e426e38553ca5](https://github.com/Clickybunty/Collatz/commit/1384e933fbd86377a11f3595de9e426e38553ca5) auf origin/main verifiziert.

## Runde 3

**WIDERLEGT.** Die globale Packung allein entscheidet nicht alle Wörter. Die zweite Zeile der 17er-Konstruktionen besteht sämtliche zugehörigen Spannweitentests und bleibt trotzdem rational. Ein wirklicher ganzzahliger Lauf realisiert dieselben Schritte bis zum ersten Abstieg.

Runde 3 wurde unter [dfb96308f98a252c05618047e7ed03363494f7d7](https://github.com/Clickybunty/Collatz/commit/dfb96308f98a252c05618047e7ed03363494f7d7) auf origin/main verifiziert.

## Runde 4

**BEWIESEN.** Der direkte Vergleich zweier konkreter Stellen schließt den Überlebenden aus Runde 3 aus. Bei einer Verbindungsstrecke mit Verhältnis zwischen 1 und dem Gesamtverhältnis entfällt sogar die Abhängigkeit von der kleinen Differenz $2^A-3^k$ in der Abstandsschranke. Die zusätzliche Voraussetzung gilt nicht für den 17er-Vergleich. Dort wurde die allgemeinere Schranke benutzt.

Runde 4 wurde unter [69aff76ea9f558c3132ddbbadefdfd33afcc9437](https://github.com/Clickybunty/Collatz/commit/69aff76ea9f558c3132ddbbadefdfd33afcc9437) auf origin/main verifiziert.

## Runde 5

**BEWIESEN.** Wenige Abweichungen von den maximalen Präfixsummen erzwingen lange übereinstimmende Abschnitte an zwei Stellen mit kontrolliertem Abstand. Die gemeinsame Untergrenze für den gekürzten Nenner ist in Runde 5 des Hauptberichts formuliert. Für $(k,A)=(1000,1585)$ und $(1001,1587)$ wären mindestens 24 abweichende Präfixpositionen nötig, für $(10000,15850)$ und $(10001,15852)$ mindestens 82. Die Zahlen sind keine allgemeinen Längengrenzen.

Runde 5 wurde unter [8ef1ab520c0935f5fa08830f3440638399c9f238](https://github.com/Clickybunty/Collatz/commit/8ef1ab520c0935f5fa08830f3440638399c9f238) auf origin/main verifiziert.

## Runde 6

**BEWIESEN.** Die Familie aus $X=(1,2)$ und $Y=(1,1,2)$ mit geändertem letzten Exponenten erreicht gleichzeitig beliebig hohes rationales Minimum, beliebig großen gemeinsamen Teiler und beliebig kleinen relativen Nenner $q/D$. Der absolute Nenner wächst zwingend unbegrenzt. Die Verschiebung um 5 im Beweis ist nur eine algebraische Identität für den aus zwei ursprünglichen Schritten zusammengesetzten Block $X$. Alle Schritte verwenden ausschließlich die ursprüngliche Regel.

Runde 6 wurde unter [e658f93676350f4ca496d3195636e7d7650bf90d](https://github.com/Clickybunty/Collatz/commit/e658f93676350f4ca496d3195636e7d7650bf90d) auf origin/main verifiziert.

## Schlussstand und weitere Prüfung

1. **Konstruktion.** Rational sind Primitivität, exakte Zweierbewertungen, strikte Minimalität und beliebig hohes Minimum gleichzeitig erreichbar. Auf echten ganzzahligen Abschnitten lassen sich die Wörter mit größerem Start und erstem Abstieg am Schluss realisieren. Ganzzahlige periodische Zwischenwerte bei gebrochenem Minimum sind unmöglich.
2. **Widerlegt.** Eine bestandene globale Abstandsschranke genügt nicht. Große Kürzungsfaktoren erzwingen selbst bei hohem Minimum keinen kleinen absoluten Nenner.
3. **Bewiesen.** Runden 2 und 4 verbinden gemeinsame Vergangenheiten und Fortsetzungen mit der örtlichen Differenz. Runde 5 wandelt dies in eine Mindestzahl abweichender Präfixsummen um. Runde 6 zeigt zugleich relative Kürzung und absolutes Nennerwachstum. Die Resultate sind hier hergeleitet, ohne Anspruch auf weltweite Erstveröffentlichung.
4. **Stärkste Kandidaten.** Es gibt keinen unentschiedenen Einzelkandidaten aus der Tabelle. Für reine Nennernähe bleibt dort $q=5$ bei Länge 3. Für das Umgehen der globalen Abstandsprüfung ist das zweite 17er-Wort am aufschlussreichsten. Für unbeschränkt große Minima ist die Familie aus Runde 6 entscheidend.
5. **Hindernis.** Beim 17er-Wort sind gleichzeitig ein Abstand unter 61 und mindestens 256 erforderlich. In Runde 6 wächst eine durch die ersten $r$ Wiederholungen erzwungene Zweierpotenz schneller als der zulässige verschobene Startwert.
6. **Offen.** Keine Entscheidung zwischen einem weiteren Zyklus und der Einzigartigkeit der bekannten Periode. Die endlichen Rechnungen haben keine unbeschränkte Beweiskraft.
7. **Nächster Versuch.** Für jede Verschiebung $t$ die guten Fenster $1\le 2^{H_i}/3^t\le R$ bestimmen. Ihre Läufe erzwingen gemeinsame Abschnitte, wenn die Summen innerhalb eines Laufs gleich bleiben. Die Überschneidungen der Verbote über mehrere Verschiebungen sind aussichtsreicher als eine weitere feste Primzahlliste. Entscheidend wäre ein Nachweis, dass selbst bei vielen Abweichungen irgendwo ein für Runde 4 zu langer konstanter Lauf auftreten muss.

**Prüfprotokoll.** Alle sechs Forschungscommits wurden jeweils direkt mit refs/heads/main bei GitHub verglichen. Die lokale Zeilenendenumstellung LF auf CRLF erzeugte Warnungen. Es gab keine fehlgeschlagenen Git-Schritte. Die drei bereits anfangs unverfolgten Dokumente blieben außerhalb der Commits. Die abschließende Zusammenführung und der ergänzte Prüfcode werden separat versioniert.
