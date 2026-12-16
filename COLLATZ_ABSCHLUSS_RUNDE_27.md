# Runde 27 · Was bleibt von der lokalen Symmetrie?

**Ergebnis vom 16. Dezember 2026. Die universelle Rückkehrsperre ist offen.** Lokale Verluste lassen sich exakt addieren. Ein Vergleich mit der Anfangshöhe verlangt aber zusätzlich einen Potenzfaktor. Die stärkste analytische Aussage dieser Runde kontrolliert die Verteilung der Höhen in jedem Fenster. Der stärkste hier formal geprüfte neue Zyklustest nutzt zwei aufeinanderfolgende Werte.

## Ergebnisse und Beweisstatus

| Status | Aussage |
|---|---|
| BEWIESEN | [Auftrag, Audit, Algebra und Prozentrechnung](COLLATZ_AUDIT_RUNDE_27.md). Der Kompensationsüberschuss ist exakt der affine Rückkehrrest. Die untere Schranke für den Verlust allein trennt ihn nicht von null. |
| LEAN-VERIFIZIERT | [Prüfbericht](COLLATZ_LEAN_PRUEFUNG_RUNDE_27.md). Positiver rekursiver Verlust, exakte Vorgängerrekursion mit Resttest, Paargrenze, Kurzperiodenausschluss, gewichteter Offsetvergleich und rationales Beispiel. |
| BEWIESEN | [Fenstersatz](COLLATZ_FENSTER_RUNDE_27.md). Eine verschobene Folge von logarithmischen Höhen liefert eine explizite obere Grenze für jedes q. Der Beweis gilt schon auf offenen Segmenten. Die Zusatzgrenze aus sortierten ungeraden Nichtvielfachen von 3 nutzt Ganzzahligkeit. |
| BEDINGT BEWIESEN | Für jede hypothetische Familie mit wachsendem Minimum $N\to\infty$ ist $\limsup 3N\ln 2\,(A_k/k-\log_2 3)\le1/(2\ln 2)$. Die Existenz einer solchen Familie wird nicht vorausgesagt. Für rationale Umläufe ist die Konstante scharf. |
| BEDINGT BEWIESEN | [Zahlentheorie, Kurzfälle und E08](COLLATZ_TEILBARKEIT_RUNDE_27.md). Der Extremquotient und das Zyklusprodukt erzwingen eine Mindestzahl von Längen mit einem Tiefenvorsprung von mindestens zwei. Die konkrete Grenze hängt von N, M und dem Potenzverhältnis ab. |
| WIDERLEGT | Monotones Wachstum der Dezimalperiode. Ebenfalls widerlegt ist die Behauptung, positive lokale Verluste verhinderten schon mit exakten Zweierbewertungen und Minimum jede rationale Schließung. |
| OFFEN | Für alle primitiven positiven Tiefenwörter der Länge größer eins mit $G=2^{A_k}-3^k>0$ zu zeigen, dass $G\nmid B_k$. Auch die Möglichkeit unbeschränkter Bahnen bleibt offen. |

## Einordnung und Gegenprüfung

Die Paargrenze ist für jedes $N>1$ strenger als die alleinige Verwendung des Minimums, da $4N-1>3N$. Sie verwendet keine Annahme über das Nichttreffen. Eine konkrete Klasse scheidet aus, sobald die untere Ganzzahlschranke für A die neue Obergrenze übersteigt. Eine Verbesserung des publizierten Rekords für Periodenlängen wird hier nicht nachgewiesen. Die Kurzfälle sind bekannt. Zur Literatur siehe [Hercher](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html) sowie zum rationalen Modell und den extremalen Wörtern [Halbeisen und Hungerbühler](https://www.math.ch/norbert.hungerbuehler/publications/Optimal_bounds_for_the_length_of_rational_Collatz_cycles.pdf) und die [frühere Herleitung im Projekt](BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md). Für den bedingten Kettenbruchtest siehe [Legendre, Satz 8.1.5](https://webspace.science.uu.nl/~beuke106/getaltheorie/getalscript.pdf#page=88). Kein Prioritätsanspruch.

Drei Grenzfälle sichern die Interpretation. Bei $N=1$ verschwinden die lokalen Verluste und die obere Potenzgrenze wird zur Gleichheit. Bei ungeradem k darf man keine disjunkten Paare über die ganze Periode voraussetzen, daher zählen die Beweise überlappende Fenster. Bei mehrfach durchlaufener Periode gelten die Produktidentitäten weiterhin, die Abstandsargumente über verschiedene Zustände verwenden die kleinste Periode.

**Entscheidende Lücke.** Ein rationaler Umlauf kann alle lokalen Schrittgleichungen erfüllen und dennoch einen gemeinsamen Nenner größer eins besitzen. Umgekehrt würde Teilbarkeit bei positivem G bereits alle tatsächlichen Schritte garantieren. Ein Beweis, der diese Teilbarkeit aus den vollständigen Voraussetzungen ausschließt, wäre der noch fehlende Zyklussatz selbst. Das rationale Gegenmodell beweist lediglich die Unzulänglichkeit eines eingeschränkten Beweiswegs. Es beweist weder Unentscheidbarkeit noch das Scheitern jedes ganzzahligen Ansatzes.

[Übergabe und Git-Nachweis](UEBERGABE_AN_CHATGPT_RUNDE_27.md)
