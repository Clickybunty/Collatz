# Runde 28 · Abschlussbericht vom 16. Dezember 2026

**Ein universeller Zyklusausschluss bleibt offen.** Zwei neue Resultate im Projekt tragen direkt bis zum formalen Zyklusmodell. Das erste schließt wiederholte kontrahierende Blöcke gleicher Halbierungssumme aus. Das zweite verschärft E08 von einer auf mindestens zwei verschiedene Längen. Keines setzt die Nichtexistenz zusätzlicher Zyklen voraus.

## 1. Neue Ausschlüsse

**LEAN-VERIFIZIERT.** Für eine primitive zusätzliche Periode zerlegt man die tatsächlichen Tiefen zyklisch in nichtleere Blöcke derselben Summe H. Gilt $3^l<2^H$ für jede verwendete Länge l, so sind die Blockwörter paarweise verschieden. Die Zahl der Längen ist beliebig. Der Beweis über cycleBlocks benötigt nur eine passende Aufzeichnung der Schnitte. [P1 mit Beweisen und Gegenkontrollen](COLLATZ_RUNDE28_P1_BLOCKMUSTER.md)

**BEDINGT BEWIESEN.** Ein Wort dieser Klasse mit Wiederholung kann die ganzzahlige Schließung nicht erfüllen. Für jedes gerade $m\ge4$ ergibt sich eine Familie aus $m-1$ frei gewählten Blöcken 11222 oder 12122 und einem abschließenden 1124. Sämtliche rationalen Umläufe haben Minimum über 1. Ihre Längen $5m-1$ und Summen $8m$ sind teilerfremd. Damit lässt sich [C11](BEWEISVERSUCH_NULL_KONSTRUKTION.md) mit gleicher Länge und Summe bei keiner Rotation anwenden. Der neue Beweis greift über verschiedene Längen. Auch bei fester Länge wird der frühere Ausschluss doppelter Nachbarpaare verschärft. G03 bleibt als vollständiges Kriterium gültig. Die zusätzliche Information ist die Nichtteilbarkeit für eine ganze Familie ohne Ausrechnen aller G und B.

**LEAN-VERIFIZIERT.** In jeder primitiven Zusatzperiode gibt es mindestens zwei verschiedene Fensterlängen j mit $S_v(j)\ge S_u(j)+2$ ab Maximum v gegenüber Minimum u. Damit scheiden auch Muster mit genau einem solchen Index aus. Die Extremstellen müssen durch die Werte bezeugt sein. [P2 mit Ausschluss beider Einzelfälle](COLLATZ_RUNDE28_P2_E08.md)

Die Vergleiche betreffen die genannten bisherigen Strukturtests. Es gibt keinen Anspruch auf eine erstmals in der Literatur ausgeschlossene Periodenlänge oder einen Erstbeweis gegenüber allen bisherigen Verfahren. [Halbeisen und Hungerbühler](https://www.math.ch/norbert.hungerbuehler/publications/Optimal_bounds_for_the_length_of_rational_Collatz_cycles.pdf) untersuchen rationale Zyklen und Extremalwörter. Bei [Hercher](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html) zählt m lokale Minima. Die freie Blockzahl in diesem Bericht ist eine andere Größe. Eine gezielte Literaturprüfung ergab keinen gesicherten Prioritätsnachweis für die hier formulierten Sätze.

## 2. Beweisbare Zwischensätze

**LEAN-VERIFIZIERT.** Lemma A mit der stärkeren Schranke $3\cdot4^{H-1}$, der Nennervergleich C für die Randgleichungen, der gewichtete E08-Vergleich samt Nullindex, die zusätzliche Abstandsteilbarkeit, der vollständige allgemeine Fenstersatz aus Runde 27 und die lokalen Ranggrenzen. [30 Signaturen, Axiome und Prüfgrenzen](COLLATZ_RUNDE28_LEAN_PRUEFUNG.md)

**MATHEMATISCH BEWIESEN.** Für die maximal mögliche Offsetsumme bei fester Summe H über die Wahl der Länge geht der Quotient zu $4^H$ gegen $1/2$. Die unabhängige Herleitung benutzt Kompositionsgewichte. Die kurzen kombinatorischen Kontrollen in P1 sind ausschließlich NUMERISCH GEPRÜFT.

## 3. Verschärfte Bedingungen und Rückkopplungen

**BEDINGT BEWIESEN.** Bei wiederholten kontrahierenden Blöcken gleicher Summe muss nach Kürzung mit einem Verbindungsfaktor noch ein Nenneranteil von mindestens 5 für wenigstens ein Paar bleiben. Bei variablen Summen und auch mit expandierenden Blöcken gibt es einen hinreichenden Ausschlusstest anhand der maximalen positiven Höhenänderung. [P3](COLLATZ_RUNDE28_P3_TEILBARKEIT.md) · [P4](COLLATZ_RUNDE28_P4_HOEHENVERTEILUNG.md)

**MATHEMATISCH BEWIESEN.** Die Paargrenze verkleinert die mögliche Verschiebung des logarithmischen Gitters. Die Restklassen niedriger Werte verschärfen seine diskreten Ränge und die E08-Produktgrenze. Einzelheiten und Grenzen im [Rückkopplungsprotokoll](COLLATZ_RUNDE28_RUECKKOPPLUNGEN.md).

## 4. Widerlegte Erweiterungen

**WIDERLEGT.** Die globale Potenzungleichung garantiert keine lokale Kontraktion für eine vorgegebene Zerlegung gleicher Summe. Gegenbeispiel 11·2·2·2·2. Auch eine universelle Zerlegung aller primitiven rationalen Wörter mit Minimum über 1 ist durch 113 widerlegt. Sein Nenner 5 verhindert die ganzzahlige Interpretation. Keines der Lemmata A, B oder C musste unter den ausgesprochenen Voraussetzungen verworfen werden.

## 5. Universelle Lücke

**OFFEN.** Es fehlt eine unabhängige Unverträglichkeit für alle übrigen primitiven Wörter. Insbesondere können passende Schnitte fehlen, alle Blöcke verschieden sein oder expandierende Blöcke die Kostengrenze überschreiten. Zwei Extremtreffer sind noch kein Widerspruch. Das rationale Wort 113 hat genau zwei. Die universelle Aussage $G\nmid B_k$ für alle primitiven positiven Wörter mit $k>1,G>0$ bleibt zu beweisen. Selbst ein solcher Beweis würde die Frage unbeschränkter nichtperiodischer Bahnen offenlassen.

[Übergabe und nächstes genaues Ziel](UEBERGABE_AN_CHATGPT_RUNDE_28.md)

## Versionsstand

Ausgangsstand auf main war 9224be8462dda593ac35528829542501be715e67. Die drei schon vorhandenen unversionierten Forschungsdateien gehören nicht zur Runde.

Der [Forschungscommit d8741b976fd01c6d0e6188510658ed9547ad00c2](https://github.com/Clickybunty/Collatz/commit/d8741b976fd01c6d0e6188510658ed9547ad00c2) umfasst 15 Dateien. Der Push von main an origin (https://github.com/Clickybunty/Collatz.git) auf main war erfolgreich. Unmittelbar danach stimmten `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` in dieser vollständigen SHA überein. Alle Forschungsänderungen sind enthalten. Der nachfolgende Dokumentationscommit ergänzt ausschließlich diesen Git-Nachweis.
