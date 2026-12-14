# Übergabe an ChatGPT – Runde 10

[Einzelprüfung](COLLATZ_EINZELPRUEFUNG_ALLER_BEDINGUNGEN.md) · [Gegebenheiten](COLLATZ_GEGEBENHEITEN_REGISTER.md) · [Beweise und Gegenprüfung](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_10.md) · [Katalog](COLLATZ_BEDINGUNGSKATALOG.md) · [Graph](COLLATZ_ABHAENGIGKEITSGRAPH.md)

## 1. Stärkste neue Voraussetzung

**BEWIESEN unter der Zyklusannahme.** Setze $\delta=M-2N$. Für jedes feste $\eta>0$ muss in einer gedachten Familie mit $N\to\infty$ gelten

$$
\delta/N^{1-\eta}\to\infty.
$$

Der entscheidende Zwischenschritt ist M04 aus Runde 9. Bei $\delta<N/2$ liegt $2^{m_j+1}/3^{j+1}$ im Abstand höchstens $4\delta/(3N)$ von 1 und $j=v_3(\delta)\le\log_3 N$. Eine untere Schranke für genau diesen Abstand liefert [Matveev in der Fassung von Theorem 2, S. 4–5](https://arxiv.org/pdf/1707.07519#page=4). N03 prüft die Voraussetzungen und gibt die vollständige Konstante an. Dieselbe externe Schranke zeigt zusammen mit G09, dass $N$ höchstens polynomial in $k$ wächst. Die große Konstante macht die Aussage vor allem asymptotisch relevant. Für einzelne Zyklen gelten weiterhin K02 und M04. Die übrigen neuen Beweise benötigen diesen externen Satz nicht.

## 2. Neue zwangsläufige Gegebenheiten

N01 und N02 liefern die elementare Ergänzung zu M04. Bei $0<\delta<N/2$ ist $v_2(3\delta-1)-2$ die Halbierungszahl vom Minimum bis zur ersten erneuten Abweichung der Ausgänge. Rückwärts zählt $v_3(\delta)$ dagegen ungerade Schritte bis zur ersten erneuten Eingangsabweichung. Beide Bewertungen müssen bei $M/N\to2$ gegen unendlich gehen. N04 koppelt ihre möglichen Werte an kurze lokale Phasen. Eine gemeinsame absolute Zeitachse darf man aus den zwei verschiedenen Zählweisen nicht ableiten.

## 3. Neue Abhängigkeiten

N05 rekonstruiert aus der vollen Schwellenmatrix die Nachfolgerpermutation durch gemischte Differenzen. N06 verknüpft ihren quadratischen Ausdruck mit der Momentenbilanz J05. N08 zeigt, welche Verteilung gewöhnlicher gerader Werte aus den Exponentenzahlen folgt. N10 beweist die Rückrichtung von H04 unter beschränktem $M/N$. Für J04 genügt mit $\gcd(A,k)=1$ die gewichtete Bedingung, um J03 zurückzugewinnen.

## 4. Produktive Synergien

N07 verschärft die kontinuierliche Mittelwertschranke M03 durch ganzzahlige Stufenkosten und Kapazitäten jeder Abstiegsphase. N09 überträgt die Spanne gemeinsamer Vergangenheits- und Zukunftskontexte auf sämtliche Zwischenzeitpunkte. Eine ausreichend enge Gruppe erzwingt gleichzeitige Querungen und eine Mindestzahl lokaler Extrema. N10 ordnet die Beiträge der festen Einheit nach den gewöhnlichen Zweierschichten.

## 5. Erweiterte Ketten

- J06 → M04 → N03 verbindet Rangordnung, Rückwärtstiefe und eine externe Potenzabstandsschranke.
- V2 + Extremnachbarn → N01 → N02 → N04 verbindet Vorwärtsbewertungen und Phasenlängen.
- L01 + V4 → N05 → N06 kombiniert Austausch an zwei Schwellen mit den Paarteilern aus Runde 7.
- K04 → K05 → M03 → N07 führt von Extremabständen zu diskreten Zusatzkosten.
- G05 + B06 → N08 → N10 verfeinert die Produktbilanz. Zum Grenzwertteil in N10 genügen G01 und G09 mit der Höhenannahme.

## 6. Unerwartete mittelbare Folgen

Schon eine Schwelle mit zwei Aufwärtsquerungen erzwingt einen positiven gemischten Term, der in der diagonalen Grenze L04 fehlt. Die kleine Zahl gemeinsamer Rückwärtsschritte relativ zur Größe von $N$ begrenzt die mögliche Nähe des Maximums zum Doppelten des Minimums. Eine lokale Phasenlänge schränkt über N07 den gesamten verteilbaren Vorrat an Zusatzhalbierungen ein.

## 7. Geprüfte Gegenannahmen

**WIDERLEGT im jeweiligen Vergleichsmodell.** Im Permutationsmodell bestimmen die Querungszahlen allein die Permutation nicht. Tests nur an Rangintervallen genügen nicht zur Einzyklizität. Die Umkehr des Ausschlusstests I02 scheitert bereits im Wortmodell. Die uneingeschränkte Rückrichtung von J04 auf strikte Präfixe scheitert im Listenmodell. Keine dieser Gegenproben beansprucht einen zusätzlichen Collatz-Zyklus.

## 8. Einzelprüfung und Qualitätssicherung

Alle 101 IDs aus d488f72 wurden einzeln erneut untersucht. Der Abgleich ergab 101 verschiedene Alt-IDs im Prüfregister und dieselbe Ausgangsmenge wie vor der Erweiterung. Der Katalog und das Gegebenheitenregister enthalten jeweils 111 verschiedene korrespondierende IDs. Die zehn neuen Beweisabschnitte umfassen auch Identitäten, Äquivalenzen und konditionale Aussagen. Es handelt sich nicht um 111 unabhängige notwendige Gesetze. An den früheren IDs war keine textliche Korrektur erforderlich. Geltungspräzisierungen sind im Einzelregister protokolliert. Die Prüfung erfolgte symbolisch, ohne Simulation, Massentests oder Kandidatensuche. Die technischen Kontrollen betreffen nur Dokumente und Git.

## 9. Grenzen

**OFFEN.** N03 lässt eine gegen null gehende relative Differenz zu. Ob $M/N$ einen festen Abstand über 2 halten muss, ist unbeantwortet. Die gleichzeitige Realisierbarkeit der Rangmatrix, der beiden Bewertungsbedingungen und der diskreten Phasenkosten bleibt offen. Ebenso offen bleiben Vollständigkeit, logische Unabhängigkeit und allgemeiner Zyklenausschluss. Die Einzelprüfung umfasst alle bisherigen Einträge. Die Synergieanalyse wählt begründete Kombinationen aus allen Bereichen und beansprucht keine Erschöpfung aller Teilmengen.

## 10. Konkrete nächste Fragen

1. Welche zusätzliche Einschränkung folgt, wenn sich die beiden durch N04 bestimmten Zeitfenster überlappen und dieselben Exponenten festlegen müssen?
2. Lassen sich die Einträge von N05 direkt durch die konkreten beidseitigen Klassen von M01 begrenzen, bevor die vollständige Permutation vorliegt?
3. Können die beiden Nachbartäler einer Phase die Kapazität N07 so reduzieren, dass die globale Verteilung von $E$ unmöglich wird?
4. Welcher schwächere Ersatz für eine uniforme Höhenbindung reicht in N10 für die Rückrichtung auf $k/N\to0$?

## Git-Protokoll

Der bestätigte Branch main startete bei d488f72fb39fbc68d68d467f4d71e18ede416b4d. Zum Umfang gehören zwei erweiterte und vier neue Markdown-Dateien. Die folgenden drei Dateien waren bereits vor der Runde unversioniert und blieben unberührt.

- FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md
- FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md
- FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md

**Verifiziert.** Der [Forschungscommit d20e5a9a62174531ff5a0a3f27ca58ba69bbbebd](https://github.com/Clickybunty/Collatz/commit/d20e5a9a62174531ff5a0a3f27ca58ba69bbbebd) wurde nach `origin/main` übertragen. Der direkte Abruf von `refs/heads/main` und der lokale HEAD ergaben denselben Hash. Die Differenz zur Basis enthält nur die sechs vorgesehenen Dateien und keine Löschungen. `git diff --check` blieb ohne Fehler. Git wies beim Vormerken auf lokale LF/CRLF-Konvertierung hin. Es blieben keine offenen versionierten Änderungen. Die drei bereits unversionierten Dateien bestanden weiterhin. Dieser Vermerk wird separat versioniert.
