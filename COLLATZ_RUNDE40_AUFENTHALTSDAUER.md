# P8 · Erste Unterschreitung

**F, formal abgesichert.** Sei $S(N)=\inf\{j\ge1:U^j(N)<N\}$, bei leerer Menge unendlich. $K(N)=10\,\mathrm{bitlength}(N)+1$. [Drop40.record](formal/lean/CollatzFormal/Drop40.lean) prüft für **1008932249296231** ungerade, dreierfrei, K=501, die ersten 559 Schritte und den erstmaligen strikten Abstieg bei 559. Die 559 Paare aus Tiefe und ungeradem Ziel werden im Lean-Kern durch die Schrittgleichung geprüft. sound überträgt diese Rechnung mittels uniqueStep auf U. Ein separater Durchlauf mit Bitoperationen liefert folgende Werte.

|N|Rest mod 3|S|K|Endwert|
|---:|---:|---:|---:|---:|
|27|0|37|51|23|
|63728127|0|237|261|49521089|
|12235060455|0|345|341|10740669913|
|1008932249296231|1|559|501|1004771328803533|
|180352746940718527|1|609|581|106657420053618641|
|1236472189813512351|0|624|611|625390947517363789|
|2602714556700227743|1|634|621|1186113899831216729|

**D.** [Programm](research40.py) und [Daten](research/round40/checks.json). Alle 499999 ungeraden Werte von 3 bis 999999 haben S<K, einziges Maximum des Quotienten bei 27. Die größere Auswahl ist gezielt und unvollständig. Fünf der 20 Einzelprüfungen widerlegen die Schranke. Keine Minimalitätsbehauptung. Selbst $N\equiv7\bmod12$, N≥7000 und ein größerer dreierfreier Vorgänger helfen beim Lean-Zeugen nicht. Der Vorgänger 5380971996246565 hat Tiefe vier. Beliebig lange strikt aufsteigende Rückwärtsketten sind möglich, denn von drei aufeinanderfolgenden Exponenten derselben zulässigen Parität ab zwei verbietet modulo 9 genau einer die Dreierfreiheit. Das folgt aus der Ordnung drei von 4 modulo 9. Gemeinsame Höhen- und Längentests fehlen solchen freien Ketten.

**D/B · Schwächere Fassung.** Verlange für ein Paar N,k die unabhängig prüfbare Produktklammer $3^k<2^A\le(3+1/N)^k$. Für den Lean-Zeugen und jedes $k<8·559$ ist bereits die kleinste größere Zweierpotenz mindestens $1+1/10000$ mal $3^k$ (Ganzzahltest im Programm). Dagegen ist $(1+1/(3N))^k\le1/(1-k/(3N))<1+1/10000$ durch Binomialentwicklung und geometrische Reihe. Für jedes passende k gilt also $S(N)\le\lfloor k/8\rfloor$. Der exakte Vorderrand schließt dieses N immer aus. Allgemein ist diese Aussage für alle passenden Paare offen. Schon die Forderung endlichen Abstiegs für jeden ungeraden Start über eins ergäbe durch starke Induktion die vollständige Vermutung. Eine engere Forschungsfrage beschränkt sich auf Paare mit zwei kompatiblen, injektiven Randstücken und fragt nach einem Abstieg vor k oder einer fehlenden gemeinsamen Ergänzung.

## Quellen und Zählweisen

Die Startwerte stammen unter anderem aus [OEIS A060412, Tabelle](https://oeis.org/A060412/b060412.txt). [A398447](https://oeis.org/A398447) sucht innerhalb binärer Intervalle. Beide dienen zur Auswahl, die Zeiten sind neu gerechnet. [A122458](https://oeis.org/A122458) indexiert die reduzierte Abbildung bei Start 2n+1. Bei der Kurzform T mit einer sofortigen Halbierung nach dem Rohschritt kann die Schwelle innerhalb der letzten Kette fallen. S zählt die ungeraden Eingaben bis dahin, die T-Zeit zählt auch gerade Eingaben. Die klassische Zeit addiert dazu S. Die Tiefe des letzten Blocks darf für die T-Zeit nicht unbesehen ganz gezählt werden.

[Terras 1976](https://doi.org/10.4064/aa-30-3-241-252) behandelt das Stoppzeitproblem. Der erste reine Koeffizientenabfall ist wegen des positiven affinen Terms nur eine notwendige Voraussetzung des tatsächlichen Abstiegs. [Applegate und Lagarias](https://arxiv.org/abs/math/0103054) geben für unendlich viele Starts eine untere Grenze $6.14316\log n$ für die **Gesamtzeit bis 1** unter T. Daraus folgt keine entsprechende Untergrenze für S. Keine externe Rekordangabe ist Beweisprämisse.
