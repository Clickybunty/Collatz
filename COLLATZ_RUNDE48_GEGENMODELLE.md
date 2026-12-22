# P13 · Kontrollgruppe und zusätzliche Trennbeispiele

**Exakt nachgerechnet.** [models.py](tools48/models.py) baut den Anfangszähler durch rückwärts gewichtete Potenzen auf, traversiert dann rückwärts mit Division durch drei und ermittelt alle Paare über sortierte Endwerte und binäre Suche. Der Nenner ist $G=2^{75235}-3^{47468}$. Die drei Präfixsummen sind $\lfloor iA/k\rfloor$ abzüglich null, des Indikators von i=35 oder des Indikators $13k\le100(iA\bmod k)\le54k$. Alle Modelle haben $k=47468,A=75235,v=3342,E=227,r=0$. Die [Daten](research/round48/models.json) enthalten alle Längen 1 bis 20. Geprüft wird die strikte Verletzung von $2\cdot3^b$ bei gleichem b-Vorgängerwort. Die Fixkommadarstellung mit $10^{19}$ Stellenwert ist hier exakt entscheidend, da die abgeschnittenen Nachkommareste paarweise verschieden sind. Eine Differenz exakt auf der skalierten Schwelle ist daher ausgeschlossen, der Abschneidefehler kleiner als eine letzte Einheit.

|Modell|u|erste Länge|Paare dort|Paare bei 20|disjunkt bei 20|
|---|---:|---:|---:|---:|---:|
|I|0|9|64928|68752400|23728|
|II|1|9|64903|68689113|23719|
|III|19462|8|6166|23773460|23708|

Bei 20 liegen alle Werte innerhalb der Schwelle, da $M<3N$ und $2N<2\cdot3^{20}$. Damit ist jede Klasse eine vollständige Konfliktgruppe und die disjunkte Auswahl genau $\sum\lfloor t_w/2\rfloor$. Sie wurde zusätzlich konstruiert. Als Paare mit vollständig disjunkten 21er-Zeitfenstern bleiben bei III mindestens $\lceil23708/81\rceil=293$ durch greedy Auswahl. Höchstens 40 andere Enden überlappen je Ende. Logische Unabhängigkeit von 23708 Ursachen folgt nicht. Alle Paare teilen die rationale Fixpunktkonstruktion. Das Paar 40,52 hat Abstand zwischen 29069423 und 29069424. Die widersprechende Bedingung ist ganzzahlige Gitterweite. Die rationale Schließung selbst funktioniert.

Eine Reskalierung der x ist wegen der Eins keine Symmetrie. Bei gegebenem Wort gibt es nur eine geschlossene Höhe. Bei beweglichen offenen Intervallen bleibt ein Konflikt erhalten, wenn die größte mögliche Differenz unter der Gitterweite bleibt. Bei Verschiebung des Schnitts bleibt der normierte Abstand erhalten. Die drei unterschiedlichen Modelle belegen Robustheit bei einigen Wortänderungen, keine Robustheit bei beliebigen Änderungen.

## Modell IV und weitere Kontrolle

[Beratungsanlage §6](COLLATZ_RUNDE48_MATHEMATISCHE_ANLAGE.md) gibt für mechanische Wörter mit oberem gekürztem A/k, $K=A\ln2-k\ln3$, den Abstand $1/[6(e^K-1)]$ als Untergrenze aller Paare. Beim Sortieren der Phasen $\{iA/k\}$ verdoppelt sich mindestens ein Summand der rückwärts aufgerollten Fixpunktformel, alle anderen wachsen schwach und der letzte bleibt gleich. Deshalb auch $M<2N$. Die neuen rationalen Logschranken bestätigen für $(A,k)=(217976794617,137528045312)$ einen Abstand über $10^{11}$. Das reicht für alle reinen Tests bis Gesamtlänge 20 einschließlich M02. J06 verwirft die ganzzahlige Realisierung. Obere Konvergenten erlauben für jede feste Länge einen eigenen Zeugen.

**Zusätzliche Kontrolle über alle Wortlängen an einem einzigen kleinen Modell.** Das im Projekt bereits als Wort bekannte 11123 besitzt den rationalen Umlauf
$$(227,347,527,797,601)/13.$$
[small.py](tools48/small.py) prüft die fünf exakten Schritte, alle zehn Paare mit maximalem gemeinsamen Rückwärts- und Vorwärtskontext einschließlich der ersten unterschiedlichen Folgetiefe und alle M02-Spannen. [Zähler und Schwellen](research/round48/small.json) sind in Dreizehnteln angegeben. Ab Länge fünf gibt es keine Wiederholung verschiedener Starts. Daher bestehen sämtliche so definierten reinen Abstandsprüfungen, sogar ohne vorgegebenes Längenlimit. Die Teilbarkeit selbst scheitert, bereits $13\nmid227$. Der Zeuge liegt weit unter der erforderlichen Mindesthöhe und ist kein Beispiel für die großen Parameter. Er trennt Abstandsungleichung und Gittermitgliedschaft.

[Weitere Gegenfamilie](COLLATZ_RUNDE48_LOKALE_GRENZE.md) verbindet r=0, viele hohe Positionen und simultane lokale Bildwahl bei beliebig großen festen Horizonten. Sie scheitert am Produkt. Keine hier bekannte rationale Konstruktion erfüllt sämtliche exakten ganzzahligen Identifikationen über die Naht. Bei erfüllten Kanten, Injektivität und ganzen Werten wäre sie selbst ein echter Zusatzzyklus.
