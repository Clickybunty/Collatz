# Gegenprüfung · Was schließt welches Argument aus?

Die Buchstaben bezeichnen A für algebraische Herleitung einschließlich der angegebenen Reihen- und Grenzwertargumente, B für modulare Herleitung, C für einen Lean-Beweis des bezeichneten Teilsatzes, D für endliche Beobachtung, E für offen und F für widerlegt. Die Neuheit bezieht sich auf die dokumentierten Ableitungen im Projekt. Eine historische Priorität gegenüber der gesamten Literatur wird nicht beansprucht.

| Aussage | Status | Gegenprüfung und Reichweite |
|---|---|---|
| Normierte und logarithmische Bilanz liefern zwei unabhängige Tests | F | $\log_2(1+\varepsilon)$ ist eine streng monotone Umrechnung. Die Identitäten selbst sind A, C. |
| Jede Rückkehr zu 100 % trifft den Zahlenwert 1 | F als allgemeine Deutung | Bei Zeit 0 hat jeder Start Q gleich 1. Für positive Zeit wäre der Ausschluss jeder anderen periodischen Referenz die offene Zyklusfrage E. |
| Tiefe 2 verursacht für jedes ungerade $x>1$ Verlust, sofern sie tatsächlich vorliegt | A, C | $4(x-Ux)=x-1$. Gegenfall zum Auslassen von $x>1$ ist der Fixpunkt. |
| Ein einziger Abstieg verhindert spätere Überkompensation | F | 9→7→11. |
| Gleich viele Anstiege und Abstiege legen das Vorzeichen fest | F | 11→17→13 und 3→5→1. |
| Globale 50:50-Aufteilung gilt als allgemeine Zeitverteilung | F | U ab 1 hat immer Tiefe 2. Die Übertragung speziell auf eine hypothetische Flucht ist mit deren notwendiger Tiefenlast unvereinbar. |
| Negatives logarithmisches Mittel impliziert mittleres Q kleiner als 1 im Startgrenzwert | F | Bei festem k geht das Q-Mittel gegen 1. Der Logarithmus wird vor bzw. nach dem Mitteln angewandt. |
| Relative Gewichtung ergibt die Tiefenmassen $3/4^r$ | A, B | Uniformer Diskretisierungsfehler und explizite Korrektur. C für Normierung und erstes Moment. |
| Gewicht aller positiven Hauptpräfixe im Grenzmodell | A, B | Exakte Rekursion mit Austrittsrest, endliche Auswertung mit rationalen Zahlen. Keine Schätzung einer Fluchtwahrscheinlichkeit. |
| Positive rationale Schließung genügt für Ganzzahligkeit | F | Wort 13 hat Nenner 7. G03 fordert dessen Wegfall. |
| Anzahl der Fenster mit Verlust des Hauptfaktors und tatsächlichem Anstieg ist eingeschränkt | A, B | Der Zähltest nutzt den ganzzahligen Mindestabstand und die Mehrfachzählung der Korrektur. C für die lokalen Kosten und Komplementbilanz. |
| Jeder Sprung senkt den normierten relativen Zusatzbeitrag um mehr als 20 % | A, B, C | Ab k=2, positive Tiefen, durchgehend leichte Präfixe und kleinste Vertreter. Bezug ist der Zusatzanteil über dem Hauptfaktor. |
| Positive Hauptpräfixe, endliche Korrekturreihe und endliche Realisierbarkeit genügen zusammen | F | Das nichtperiodische Differenzenwort mit $\rho=\sqrt2-1$ besteht diese Tests und scheitert an der Fensterzahl. |
| Wenigstens $1/(\alpha-1)$ als unterer Grenzwert der Fensterzahl geteilt durch Länge bei Flucht | B | C für die endliche quantitative Basis und den Ausschluss mit höchstens l+1 Fenstern. Asymptotik separat hergeleitet. |
| Modellalphabet 1 und 12 insgesamt ausgeschlossen | E | Die neuen Bedingungen schließen niedrige Wortvielfalt und zu lange Wiederholungen aus. Vielfältigere Ketten bleiben zu prüfen. |
| Die ausgewählten Bahnen sind typisch | D nur für die dokumentierten Werte | 60 221 wurde nach Seitenwechseln ausgewählt. Die Minima ab 27 sind bis Schritt 32 definiert. Es wird keine Repräsentativität behauptet. |
| Universeller Ausschluss aller zusätzlichen Perioden oder jeder Flucht | E | Weder die Rotationstests noch der Hebungsnachweis decken sämtliche Kandidaten ab. |

## Anschluss an die Runden 1–24

Die [Übergabe der Runden 1–6](UEBERGABE_AN_CHATGPT_ZYKLUSFORSCHUNG.md) und der [Bedingungskatalog](COLLATZ_BEDINGUNGSKATALOG.md) der folgenden Runden liefern Wortklassen, rationale Rekonstruktion, Wiederholungs- und Extremwertbedingungen. Die [gemeinsame Prüfung](COLLATZ_GESAMTSYSTEM_RUNDE_11.md), der [Audit 12](COLLATZ_KATALOG_AUDIT_RUNDE_12.md), die [Abhängigkeiten 13](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_13.md) und die Synergien [14](COLLATZ_SYNERGIEN_RUNDE_14.md), [15](COLLATZ_SYNERGIEN_RUNDE_15.md), [16](COLLATZ_SYNERGIEN_RUNDE_16.md) verhindern insbesondere die mehrfache Zählung einer äquivalenten Schließungsformel. Die Runden 17–20 liefern den [formalen Zyklusstand](COLLATZ_LEAN_STATUS_156.md), später verschärfte Lücken, Rückkehr über 2N und die endliche Maskenrechnung. Sie gelten für ihre jeweiligen Zeugen.

Runde 21 liefert die relativen Startdichten, Runde 22 die Verschachtelung und Stabilisierung, Runde 23 die [43 Bedingungen](COLLATZ_WACHSTUMSBEDINGUNGEN_RUNDE_23.md) und [Matrix](COLLATZ_WIDERSPRUCHSMATRIX_RUNDE_23.md), Runde 24 die [vollständige lokale Blockform](COLLATZ_KRITISCHE_BLOECKE_RUNDE_24.md). Zusatzfilter für Fibonacci- oder Primzahlmarkierungen bleiben bedingt. Keiner der neuen Tests setzt einen Besuch dieser Familien voraus.

## Welche Annahmen tragen die neuen Schlüsse?

* Das Umgewichten ändert die Fragestellung. Die beiden Startgesetze sind explizit ineinander umrechenbar. Ein seltenes Wort kann hohes Gewicht tragen.
* Der Test am kleinsten Vertreter ist äquivalent zur Stabilisierung. Der quantitative Sprungabstand entsteht erst durch die Größe des Moduls und die Schranke für leichte Präfixe.
* Die Fensterzahl verbindet drei verschiedene Informationen, nämlich Restklassenabstand, Injektivität und maximale Geschwindigkeit. Das Ausschlussbeispiel erfüllt den rein reellen Summierbarkeitstest aus Runde 24. Eine logische Unabhängigkeit von sämtlichen früheren Bedingungen wird nicht behauptet.
* Die Zahl abweichender Fenster verwendet zusätzlich die Parität der tatsächlichen Endpunkte und die gesamte verfügbare Korrektur. Für die analytische Summierbarkeit wird der Besuchssatz der Runde 23 vorausgesetzt. Er ist in diesem Audit nicht als allgemeiner Lean-Satz hinzugekommen.
