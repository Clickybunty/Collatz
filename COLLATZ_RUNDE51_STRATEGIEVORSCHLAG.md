# Strategieentwurf zur gemeinsamen Auswertung

**Keine Ausführungsfreigabe.** Priorität hat der Zyklusausschluss. Die Fluchtfrage erhält ein eigenes, kleineres Arbeitspaket. Die [mathematische Anlage](COLLATZ_RUNDE51_MATHEMATISCHE_ANLAGE.md), die [Streuungsrechnung](COLLATZ_RUNDE51_STREUUNG_VORPRUEFUNG.md) und die [Integralprüfung](COLLATZ_RUNDE51_INTEGRALRECHNUNG_VORPRUEFUNG.md) liefern die Vorprüfungen.

## Prioritätenmatrix

|Rang|Vorschläge|Erfolgskriterium|Abbruchkriterium für die Methode|
|---|---|---|---|
|1|C, F, Endpaarpartition|Ein tatsächlicher Hinweg wird mit unveränderten Daten durch bedingte statt gepoolte Intervalle ausgeschlossen.|Vollständige Rekonstruktion als einziger Gewinn|
|2|G, F, signierte Treppen|Wenige Schnitte schließen jede Belegung eines sonst offenen Zweigs aus.|Alle inneren Kanten bereits exakt verkettet, nur der Endwert bleibt|
|3|A, G, simultane Verteilung|Nachweisbarer Vorteil gegenüber exaktem Listenmatching durch Phasen- oder Wegbindung|Reine Integralumformung ohne engeren Kandidatenraum|
|4|B, gerichtete Streuung|Zertifizierte Verschärfung mit tatsächlich hergeleitetem Budget, Vergleich mit geordneten Ketten|Nur ein freier Modellpreis wird überschritten|
|5|A, Dreierbewertung|Effektive isolierte Zielprüfung mit weniger Verzweigungen als Wortiteration|Die benötigte Höhe übersteigt schon die bekannte Bahnhülle|
|6|D, gemischte Wiederholungen|Unendliche, nicht schließlich periodische Familien mit erzwungenem Vertreterwachstum|Wiederholungen bleiben zu kurz für die erreichte Höhe|
|7|E, Flipper|Neue unabhängige Häufigkeitsgrenze für einzelne Bahnen|Nur eine weitere äquivalente Bilanz|

## Sieben wiederverwendbare Lemmakandidaten

### L1 · Bedingte Restintervalle

Für $t\ge2,\ s\ge t$, einen echten Präfix und eine unabhängig vollständige endliche Wortobermenge W sei $W_{ab}$ die Teilmenge mit den Endtiefen a,b und $B\equiv R\bmod M$. Dann liegt R bei tatsächlicher Rückkehr in der Vereinigung aller nichtleeren Intervalle $[\min B(W_{ab}),\max B(W_{ab})]$. Diese ist in der gemeinsamen Gesamthülle enthalten. Beweis durch Einordnung des wirklichen Zeugen. Striktheit belegt N=47, j=7, M=216. Der Weg 721 nach 43 verhindert eine pauschale Verwerfung. Das Filtern nach bereits bekannter Nichtrückkehr wäre zirkulär. Für beliebige Längen anwendbar, für Flucht nur bei festem endlichem Ziel. Lean-Anschluss Dust50.bracket, nested, cycleBracket und budgetStep. Aufwand gering bis mittel für die Mengenregel, größer für den tatsächlichen Wortanschluss. **Höchste Priorität.**

### L2 · Wenige signierte Schwellen

Sei eine endliche Liste möglicher Kanten mit Auswahlmenge P gegeben, die jede mögliche geschlossene Belegung eines Zweigs enthält. Für rationale $\lambda_j$ und Schwellen $t_j$ sei $h(x)=\sum_j\lambda_j1_{x\le t_j}$. Gilt für jede Auswahl $\sum(h(x)-h(U(x)))>0$, fehlt jede geschlossene Belegung. Beweis durch Permutation der Zielmultimenge. Auf offenen zusammenhängenden Wegen verbleibt ein Randterm. Eine einzelne Liste mit Produktgleichheit genügt nicht zum Widerlegen aller Auswahlen. Test gegen die 17er-Probe und gegen eine echte Permutation. Alle Periodenlängen, bei Flucht nur mit kontrolliertem Rand. Cut41.mixedSum, Occupy48.price und zyklische Summen sind Anschlüsse. Aufwand mittel für den Beweiskern, hoch für automatische Zertifikate. **Priorität 1.**

### L3 · Simultane Treppenmaximierung

Für k endliche Zustandslisten mit vollem Matching und streng fallendem f erreicht eine einzige injektive Auswahl sämtliche Präfixränge $r(t)$ und damit $\int r(t)/[t(3t+1)]dt$ als Maximum. Beweis per augmentierenden Pfaden. Die unabhängige Auswahl muss alle tatsächlichen Zustände enthalten. Der Test mit {7,23} und {11,13} widerlegt eine unbedachte Übertragung auf gekoppelte Wege. Für alle endlichen Fenster einschließlich Fluchtpräfixen. Occupy48.localHall und deficit als notwendige Vorstufe, ein eigener Austauschbeweis wäre erforderlich. Aufwand hoch, endliche partielle Summation vor reellen Integralen. **Priorität 1.**

### L4 · Gerichtete Mindeststreuung

Für jede geschlossene U-Kantenliste mit Minimum N>1 und k>0 gilt $V\ge k((N-1)/(6N-2))^2\mu^2$. Beweis durch die getrennten Änderungsbeträge beider Richtungen und Cauchy. Bei rationalen geschlossenen Kanten mit positiven Tiefen bleibt das Lemma wahr. Es erzwingt deshalb keine Ganzzahligkeit. Kein Einsatz auf offenen Wegen ohne Randterm. Lean über rationale Kehrwerte, zyklische Summen und danach Mathlib Jensen für die Kombination. Cut41.variance nur als algebraisches Vorbild. Aufwand mittel. **Priorität 2.**

### L5 · Isolierte Kurvenziele

Für festes k und dreierfreie positive ganzzahlige Quellen ist $2^A/3^k$ bei positivem ganzem A kein Häufungswert verschiedener Produkte der Länge k. Jede exakte Darstellung gehört zum endlichen Baum der Anlage. Beweis über Verlust einer Dreierpotenz im Grenzprodukt oder die direkte endliche Rekursion. Wenn x durch drei teilbar sein darf, entfällt das Argument der exakten Bewertung. Ein isolierter Punkt kann erreichbar sein. Für alle festen k, keine uniforme Schranke über unendliche Wörter. Lean zunächst als endliche rationale Rekursion mit Potenzen und Bewertungen neben Dust50, ohne Grenzwertsatz. Aufwand mittel bis hoch. **Priorität 2.**

### L6 · Wiederholungen gegen tatsächliche Höhe

Bei zwei gleichen T-Paritätsstücken der Länge L ab $i<j$ und verschiedenen Startzuständen gilt $2^L\le|T^j(n)-T^i(n)|<(3/2)^j(n+1)$. Beweis durch Paritätsmaske und elementare obere Wachstumsrate. Für injektive Fluchtbahnen die Höhe durch den maximalen logarithmischen Gewinn an beiden Stellen plus beschränkten Korrekturterm ersetzen, sofern die Kehrwertreihe konvergiert. Gegenprobe sind periodisch gleiche Zustände und Wörter mit kurzen Wiederholungen. Keine Frequenzannahme als Beweis der Injektivität verwenden. Für Perioden nur an verschiedenen Positionen, besonders für nichtperiodische Flucht geeignet. Lifts.stableIff, Energy50.energyStep und VisitCover sind Ausgangspunkte. Aufwand mittel für die elementare Version, hoch für W23. **Priorität 3.**

### L7 · Überdeckung aller verbleibenden Zweige

**Offene Forschungshypothese.** Für jedes Tripel mit ungeradem dreierfreiem $N\equiv3\bmod4$, $N\ge4000000$, $k\ge7621$, $k\le A<2k$, $K>0$ betrachte $j=\lfloor k/2\rfloor$ und den tatsächlichen einfachen Hinweg ohne Unterschreitung, alle inneren Zustände über N. Entferne nur Fälle mit nachgewiesen verletzten notwendigen Schranken. Verwende W aus R50 mit Präfixdecken, $M=2^{\lfloor t/2\rfloor}3^{\lfloor t/2\rfloor}$ und L1. Für jeden überlebenden Zweig sollen die folgenden Bedingungen unvereinbar sein.

* Die freien Quellen besitzen volle injektive Belegung innerhalb der unabhängigen Bahnhöhe mit Dreierfreiheit, festen Randstellen und den in W möglichen lokalen Tiefen. Das Bild jeder Quelle liegt in der Höhe und die Bilder sind verschieden. Exakte Gleichheit jedes Bilds mit der zeitlich folgenden Quelle wird für freie innere Kanten noch nicht verlangt.
* Quellen und Bilder stimmen in ihren Anzahlen an den Schwellen N, $21N/20$, $2N$, y, z und den fixierten Präfixhöhen überein. Alle ausgewählten Stellen unterstützen denselben Wortzweig und die notwendigen 665er-Schranken.
* Die Korrekturkapazität erreicht mindestens K. Hier die direkte f-Summe oder eine bewiesene obere Hülle verwenden, keine geforderte Rückkehrgleichheit.

Ein echter Zyklus bestünde alle drei Tests. Daher genügt der Nachweis der Unvereinbarkeit zum allgemeinen Zyklusausschluss. Möglicherweise ist dies zu stark. Die Aussage ist nicht als einfacher bewiesen. Gefährlichste Gegenprobe ist ein gemischter Fluss mit exaktem Produkt, korrekten Randstellen und einer Abweichung nur zwischen den getesteten Schwellen. Erst die Teilklasse $kK<\ln2$ und $\gcd(k,A)=1$ bearbeiten, das Komplement getrennt offenhalten. Lean-Anschluss Cycle, intervalQuota unter seinen Annahmen, Dust50 und L1–L4. Aufwand sehr hoch. Keine Fluchtfolgerung. **Übergeordnetes Ziel, kein vorausgesetztes Lemma.**

## Entwurf eines späteren Forschungsauftrags

> Untersucht zuerst die simultane Verträglichkeit eines tatsächlichen Halbwegs mit den letzten zwei Rückkehrtiefen. Beweist L1 und rekonstruiert den Kontrollfall bei gleichem Modulus. Vergleicht gegen einen zusätzlichen Vorwärtsschritt, die beste bisherige Resthülle und die exakte Prüfung. Trennt kleine Methodentests von Kandidaten oberhalb der historisch abgesicherten Grenzen.
>
> Entwickelt für jeden Zweig dieselbe Belegung von Quellen und Bildern. Prüft wenige signierte Schwellen vor einer vollständigen Pfadrekonstruktion. Verbindet die 665er-Phasen, die 12/17/29-Struktur, reale Höhen und gewichtete Präfixverluste mit dem simultanen Treppenmaximum. Vergleicht die direkte Integralhülle mit der gerichteten Streuung bei identischen Eingangsdaten. Weist einen zusätzlichen Ausschluss mit bewiesenem Budget nach oder dokumentiert einen passenden Gegenzeugen.
>
> Greift L7 durch explizite ganzzahlige Gegenmodelle an. Versucht unabhängig eine Überdeckung für eine unendliche Teilfamilie. Bearbeitet die Fluchtfrage separat mit L6 und variabler Wiederholungslänge. Formalisiert nur tatsächlich hergeleitete Aussagen mit vollständiger Axiomkontrolle und unabhängiger Kernelprüfung. Weist alte bedingte Zahlengrenzen weiterhin als bedingt aus. Trennt mathematische Beweise, endliche Zertifikate, formale Ergebnisse und offene Aussagen. Erhebt keinen Lösungsanspruch ohne vollständige Beweiskette.

Dieser Entwurf wird erst nach gemeinsamer Auswertung und gesonderter Freigabe wirksam.
