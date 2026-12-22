# Strategieentwurf · Jubiläumsrunde 50

**Beratungsfassung, keine Durchführung.** Empfehlung an Stevan Menicanin und ChatGPT. Ein gemeinsames Dach für beide Probleme mit zwei getrennten Beweiszielen. Die [Anlage](COLLATZ_RUNDE50_MATHEMATISCHE_ANLAGE.md) begründet die Kandidaten, die [Bilanz](COLLATZ_RUNDE50_ENERGIEBILANZ.md) fixiert die Zeitkonvention. Kein allgemeiner Abstiegsnachweis liegt vor.

## Gemeinsame Prioritätenmatrix

|Rang|Vorschläge|Entscheidung und nachprüfbares Ziel|
|---|---|---|
|1|K, L, eigener Restklassentest|Getrennte Extrema gegen gemeinsame Extrema bei identischen Eingangsdaten testen. Ein größerer Modulus allein zählt nicht als Fortschritt.|
|2|M, O, eigener Satz über Wiederbesuche|Den Polynom-Bewertungssatz aus der Anlage unabhängig rekonstruieren, gezielt widerlegen und gegebenenfalls formalisieren. Das ist eine qualitative Methodengrenze.|
|3|H, N, O|Einen notwendigen Gewinnüberschuss oberhalb der kritischen Frequenz mit natürlichen Maskenvertretern verbinden. Subexponentielle Flucht ausdrücklich erhalten.|
|4|I, J, eigene Bewertung am rationalen Fixpunkt|Kosten für Wiederholung und Wechsel verschiedener Blöcke trennen. Den erneuten Aufbau verbrauchter Bewertungen untersuchen.|
|5|G, K, L|Gerade Ketten und ungerade Phasen gemeinsam belegen. Gegen R49 mit gleichem N,k,A vergleichen.|
|6|A–F|Korrekte Identitäten einmal als Grundlage sichern. Weitere unabhängige Bilanzsummen aus denselben Kanten nicht ansetzen.|

## Lemmaplan in wissenschaftlicher Reihenfolge

Die Aufwände sind grobe Planwerte in Personentagen bei vorhandener Mathlib-Umgebung. Sie betreffen die angegebenen erreichbaren Teilresultate. Für offene Durchbrüche gibt es keine seriöse Zeitschätzung.

### L1 · Gemeinsame Restextrema, höchste operative Priorität

**Aussage.** Für positive ungerade N und x mit $x\ge N$, $t\ge1,s\ge t$, nichtnegative b,p und die Menge V aus Anlage §4 sei $M=2^b3^p$. Ein echter Rückweg in t U-Schritten mit Summe s und Mindesthöhe N verlangt in der Klasse $R\bmod M$ ein nichtleeres Intervall der erreichbaren B mit $\min B\le R\le\max B$. Das Intervall liegt in beiden separat konditionierten Intervallen. Strikte Verbesserung ist möglich.

**Beweis und Kontrolle.** Induktion über die Offsetrekursion, dann Mengeninklusion. Kontrollfall 7,113 aus der Anlage. Keine Auswahl mit bereits vorausgesetztem $B=R$. Der vollständige Binärmodul wäre ein versteckter exakter Worttest. Für beliebige Zykluslängen gültig. Für Flucht nur bei bekannten Zielintervallen, dort die Vereinigung aller erlaubten Zielreste verwenden. Anschluss an Words.openPath, Mask.maskIff, R49.offsetLoss. Geschätzt 3–6 Tage für den Satz, 6–12 weitere für eine geprüfte Tabelle. Ziel ist eine echte zusätzliche lokale Ablehnung. Der kleine Test zeigt keine Verbesserung gegenüber sämtlichen Projektfiltern.

### L2 · Unmöglichkeit eines merkmalsbeschränkten Besuchsranges, höchste strukturelle Priorität

**Aussage.** Auf $S=20\bmod27$ seien M positiv, endlich viele nichttriviale ganzzahlige Polynome, Merkmale aus Rest modulo M und deren Zweier- und Dreierbewertungen, W schließlich nicht fallend je Merkmalsklasse und jeder Horizont eine positive endliche Funktion allein dieser Merkmale. Dann gibt es oberhalb jeder Schranke einen S-Start mit genügend vielen definierten Wiederbesuchen und ohne W-Abstieg im Horizont.

**Beweis und Kontrolle.** Fixpunktwahl, CRT und Farbwiederholung aus Anlage §2. Gegenprobe mit einem Polynom, das bei $c_4$ verschwindet, erzwingt die freie Wahl von r. Keine Annahme eines unendlichen Weges. Der Satz verbietet eine Beweisklasse für beide Probleme, keine echten Zyklen. Eine Version nur für tatsächliche Ausnahmewege wäre ein unzulässiger Quantorenwechsel. Anschluss an shortClass, R41.noMono und die Konstruktionsidee von R45. 4–8 Tage für feste r und 10–20 für die allgemeine Aussage. Vorrang vor numerischen Großtests.

### L3 · Dünne kritische Präfixe, hohe Priorität

**Aussage.** Auf einer injektiven positiven Kurzbahn mit $\sum_m(T^m n)^{-\theta}<\infty$, $0<\theta\le1$, erfüllt $g_m=\gamma k_m-m$ die Schranke
$$\#\{m:g_m\le B\}\le 2^{\theta B}\sum_m 2^{-\theta g_m}<\infty.$$
Insbesondere existieren für jedes reelle C beliebig große m mit $g_m>(\log_2 m)/\theta+C$.

**Beweis und Kontrolle.** Endliche Korrektur mittels Kehrwertreihe und geometrischer Halbierungsketten, dann Vergleich mit harmonischer Reihe. R23 W24 und W34 prüfen, der Wechsel zur Kurzzeit ist der Zusatz. Testwort mit Wurzelüberschuss aus dem Flipper-Dokument besteht die Summenbedingung. Die Reihe darf nicht schon als Konsequenz bloßer Injektivität beliebiger Folgen behauptet werden. Nur für Flucht direkt anwendbar, bei Zyklen ist die Reihe divergent. OrbitDrift, VisitCover, GrowthMasks. 3–6 Tage unter expliziter Summierbarkeit. Die formale Entladung von W24 separat kalkulieren. Quantitative Diagnose, kein zweiter unabhängiger Fluchtausschluss.

### L4 · Wiederholungsreserve und ihre Erneuerung

**Aussage.** Für r ab vier setze $P_r(n)=(3^r-2^{r+2})n+3^r-2^r$. Für jeden ungeraden S-Start ist die Zahl vollständiger aufeinanderfolgender $O^r E^2$-Erstwiederbesuche mit ungeradem Endpunkt exakt $\lfloor(v_2(P_r(n))-1)/(r+2)\rfloor$. Auf jedem solchen Block fällt $P_r(n)2^{v_2(P_r(n))}$ strikt.

**Beweis und Kontrolle.** $P_r(F_r(n))=3^rP_r(n)/2^{r+2}$. Die Bewertung sinkt um r+2, ungerades Ende erfordert mindestens eine verbleibende Stelle. Die Kongruenz zu $c_r$ liefert die Umkehrung. Der Rangfaktor ist $3^r/4^{r+2}<1$. Wechsel zu r=5 widerlegt die freie Übertragung des Rangs für r=4. Über beliebige endliche Abschnitte beider Bahnarten anwendbar. Kein Zählgewinn durch mehrfach belastete überlappende Wiederholungen. Anschluss an longRise, riseClass und die affinen offenen Wege. 3–7 Tage. **Offen** ist eine Schranke für den Wiederaufbau über beliebig viele Wechsel. L2 schließt eine naive endliche Liste als universelle Lösung aus.

### L5 · Gleichzeitige Reservierung gerader Ketten

**Aussage.** Sei ein U-Abschnitt mit paarweise verschiedenen ungeraden Zielen z und zugeordneten Tiefen a gegeben. Die Mengen $\{2^i z:1\le i<a\}$ sind paarweise disjunkt. Ihr Beitrag zu $\sum C$ ist $\sum(f(z)-f(2^{a-1}z))$. Jede vollständige Belegung durch eine Obermenge solcher Ketten mit korrekten Höhen- und Maskenvorgaben liefert durch Maximierung eine obere Korrekturschranke.

**Beweis und Kontrolle.** Eindeutigkeit des ungeraden Anteils und Teleskopieren. Bei verschiedenen z ist eine zusätzliche Kollisionsprüfung der geraden Quellen somit redundant. Die Kopplung an zugelassene a und an bereits verbrauchte Ziele bleibt relevant. Für beliebige primitive Zyklen und injektive Fluchtabschnitte. Ohne Injektivität ist der Umlauf ab 1 bei mehrfacher Wiederholung eine Gegenprobe. R48.Occupy48 als Modul für Belegung, R49.tangent als Eliminationsvorlage. 3–5 Tage für Ketten, 8–15 für einen geprüften Preisvergleich. Abbruch bei bloßer Wiederholung des R49-Preises.

### L6 · Randterm und rationaler Korridor

**Aussage.** Auf jedem positiven T-Weg gilt die Randtermformel der Energiebilanz. Für einen primitiven Zusatzzyklus mit Minimum N gilt $\alpha<h/k<\alpha/L(2N)$. Die Mediantentests entscheiden die ersten Nenner der drei Tabellenzeilen.

**Beweis und Kontrolle.** Induktion über die Weglänge, Kreuzmultiplikation und Farey-Determinante. Der Fall 1,2 zeigt die Notwendigkeit des Zusatzzyklusvorbehalts. Die Randformel gilt auch auf Fluchtwegen, der obere Korridor setzt Abschluss voraus. Keine Addition derselben Korrektur in zwei Koordinaten. OrbitDrift.logBudget, VisitCover.shortClock und R47.Interval47 als Modulvorlage. 2–5 Tage ohne große Potenzzertifikate. Grundlagenwert, keine qualitative neue Ausschlusswirkung.

## Entwurf für den endgültigen Forschungsauftrag · noch nicht freigegeben

**Arbeitstitel** Gemeinsame arithmetische Grenzen von Wiederbesuchen und Restwegen.

1. Rekonstruiere L1–L6 ohne Vertrauen auf die Beratung. Lege eine einheitliche Zeitnotation und getrennte Hypothesen für offene, injektive und geschlossene Abschnitte fest.
2. Priorisiere L1 und L2. Für L1 liefere einen echten Vergleich bei gleicher Informationsmenge mit dem R49-Halbwegfilter. Für L2 prüfe sämtliche Quantoren einschließlich beliebiger Polynome, fester Nullstellen und klassenabhängiger Schwellen. Formalisiere den stärksten tatsächlich gesicherten Satz.
3. Entwickle ein adaptives Verfahren für den Wechsel der in L4 betrachteten Blöcke. Untersuche insbesondere einen notwendigen Preis für die Wiederherstellung hoher Bewertungen. Vergleiche an alternierenden und nichtperiodischen Wörtern. Trenne den Nachweis für eine Teilfamilie vom offenen Problem aller Erstwiederkehrwörter.
4. Überprüfe W23–W25 und W34 als Eingang von L3. Suche eine quantitative Unvereinbarkeit zwischen der Summierbarkeit und der Stabilisierung der kleinsten natürlichen Vertreter. Fordere eine gesonderte Analyse für kritische Frequenz und fehlenden Frequenzgrenzwert. L5 und L6 nur bis zur unabhängigen formalen oder quantitativen Verbesserung vertiefen.
5. Als gemeinsames Fernziel untersuche, ob jeder Ausnahmetyp über S ausgeschlossen werden kann. Zeige bei einem möglichen Durchbruch die tatsächliche Abdeckung von T-Bahnen, jeder Naht und aller unbeschränkten Parameter. Ohne vollständige Kette keine Lösungsbehauptung.
6. Dokumentiere Beweise, Gegenbeispiele, unabhängige Kontrollrechnungen, Lean-Quellen, Axiomprüfung und Nanoda mit Negativkontrolle. Aktualisiere die Übersicht mit tatsächlichen Abhängigkeiten und liefere ein zweisprachiges Kernmanuskript mit Literaturvergleich. Trenne neue Resultate vom historischen Formalisierungsvorbehalt. Keine externe Einreichung.

**Abnahmekriterium.** Eine echte Methodengrenze mit korrekten Quantoren, ein nachweisbarer zusätzlicher Ausschluss bei identischen Eingängen oder ein verifizierter Beweisschritt mit klar benannter Lücke ist ein belastbares Ergebnis. Die bloße Änderung der Koordinaten oder eine größere Simulation erfüllt dieses Ziel nicht.
