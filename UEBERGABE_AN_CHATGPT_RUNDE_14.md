# Übergabe · Runde 14

**Die Existenz einer weiteren positiven ganzzahligen Periode bleibt OFFEN.** Für ein gegebenes primitives Wort mit $k>1$ und $D>0$ entscheidet $q=D/\gcd(D,B)$. Die Kernaussage G03 war bereits im Katalog enthalten. Die Erweiterung erklärt, wo q sichtbar wird und wie viel Platz eine ganzzahlige Schleife benötigt.

## Ergebnisse nach Reichweite

- **Universelle Spannweite.** [R06 und R07](COLLATZ_SYNERGIEN_RUNDE_14.md) verknüpfen die Vielfalt der Rückwärtsfenster mit dem Halbierungsdurchschnitt. In jeder hypothetischen Familie mit wachsendem k wächst die Spannweite schneller als k. Beschränkte relative Höhe erzwingt $k/N\to0$, daher $2^A/3^k\to1$ und schließlich $A=\lceil k\log_2 3\rceil$. Das aktiviert H04, ohne $k/N\to0$ gesondert anzunehmen.
- **Rang und Teilbarkeit.** [R02–R05](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md) bestimmen den gekürzten Nenner eines Abstands. Bei binären primitiven Wörtern mit $k>4$ reichen höchstens zwei ausgewählte Abstände zwischen Wiederholungen gleicher Paare. Unter $N\ge7$ und $4M<9N+5$ genügt ein bestimmter Abstand zweier Starts von $(1,2)$ am selben maximal belegten Schnitt. Damit ist die Anschlussfrage aus Runde 13 für diesen Bereich beantwortet. Die Ganzzahligkeit des Testabstands ist äquivalent zur Ganzzahligkeit aller Zustände.
- **Phasengrenze.** Im engen ganzzahligen Bereich liefern R08 und R09 zwei Gitter und $k=O(N^\sigma)$ mit $9^{-\sigma}+27^{-\sigma}=1$ und $\sigma<1/3$. Die Phasen dürfen beliebig ungleich verteilt sein.
- **Offene Wiederholung.** R01 zeigt, dass jede endliche Zahl von Wortkopien durch echte positive ganze Starts realisierbar ist. Für einen festen Start sind unbegrenzt viele Kopien genau bei tatsächlicher Schließung möglich.
- **WIDERLEGT** ist der Schluss von einem beliebigen ganzzahligen Abstand auf eine ganze Schleife. Beim rationalen Gegenbeispiel in R02 kürzt sich der Nenner 5 im letzten Abstand vollständig.

Der [Katalog](COLLATZ_BEDINGUNGSKATALOG.md), das [Gegebenheitenregister](COLLATZ_GEGEBENHEITEN_REGISTER.md) und der [Graph](COLLATZ_ABHAENGIGKEITSGRAPH.md) führen jetzt R01–R09. Die 140 Katalogzeilen umfassen auch Identitäten, Äquivalenzen, bedingte und offene Aussagen. Die neue Dimension ordnet die Ergebnisse nach ihrem Beitrag zur Schließung. Es wurde keine neue Unabhängigkeitszählung vorgenommen.

**Nächste Prüfung.** Bei größerer relativer Höhe kann die Untergrenze R05 null sein. Zu untersuchen bleibt, ob dann mehrere belegte Schnitte gemeinsam genügend Verbindungen liefern, deren Potenzdifferenzen zusammen mit D den ggT eins haben. R02 würde in diesem Fall den ganzen Nenner aus den Abständen zurückgewinnen. Auch das wäre zunächst ein Kriterium. Für einen Ausschluss müsste anschließend zwingend ein nichtganzzahliger Abstand nachgewiesen werden. Unbeschränkte Bahnen bleiben außerhalb der Zyklusfrage.

## Reproduzierbarkeit

Branch main, Ausgangscommit 0171b00db939a0093a5a80eabca516fa65c91254. Ausschließlich symbolische Herleitungen und gezielte Gegenprüfung. Keine Simulation, keine Suche über Wörter oder Startwerte, keine empirische Verifikationsgrenze. Die drei bereits unversionierten Dateien zu geschlossenen Komponenten, Anstiegen und Halbierungen bleiben unverändert außerhalb des Commits.

**Prüfprotokoll.** Forschungscommit [ee05d59cb76faaa9299c5248cf9d3b8996b15c98](https://github.com/Clickybunty/Collatz/commit/ee05d59cb76faaa9299c5248cf9d3b8996b15c98) nach origin/main übertragen. HEAD und die mit git ls-remote abgerufene Referenz stimmten überein. Je 140 eindeutige IDs in Katalog und Gegebenheitenregister. Git diff --check war fehlerfrei. Git meldete nur die lokale Zeilenendenkonvertierung LF nach CRLF. Nach dem Push blieben ausschließlich die drei vorher unversionierten Dateien offen. Dieser Nachweis folgt im Dokumentationscommit.
