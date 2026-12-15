# Übergabe · Runde 25 · Rückkehr, Gewichtung und Ganzzahligkeit

**Ein universeller Widerspruch ist nicht erreicht.** Die Untersuchung liefert einen Ausschluss für eine nichtperiodische Teilfamilie des Modellalphabets 1 und 12, einen quantitativen Test für Hebungen und eine zweite Verteilung auf den bekannten Startklassen. Die normierte Marke 100 % bezeichnet immer die Rückkehr zur gewählten Referenz.

## Die drei wichtigsten neuen Ergebnisse

### 1. Eine Fluchtbahn benötigt viele verschiedene Tiefenfenster

Für die Anzahl p(l) der verschiedenen Wörter von l aufeinanderfolgenden Halbierungstiefen auf einer unbeschränkten positiven Bahn gilt
$$
\liminf_{l\to\infty}p(l)/l\ge1/(\log_2 3-1)\approx1{,}70951.
$$
Der Beweis kombiniert die maximale Wachstumsgeschwindigkeit mit der Zweierklasse gleicher Wörter und der Injektivität. Die endliche Grundlage und der Spezialfall $p(l)\le l+1$ sind formal verifiziert. Das Wort $a_i=1+\lfloor(i+1)(\sqrt2-1)\rfloor-\lfloor i(\sqrt2-1)\rfloor$ ist nichtperiodisch, besitzt ausschließlich die kritischen Blöcke 1 und 12 und erfüllt den reellen Summierbarkeitstest aus Runde 24. Dennoch gibt es keinen gemeinsamen positiven ganzzahligen Start. [Beweis und Verschärfungen](COLLATZ_STRUKTURELLE_KOMPENSATION_RUNDE_25.md)

### 2. Die Änderung des relativen Zusatzbeitrags erkennt jede späte Hebung

Für ein durchgehend leichtes Wort mit kleinstem Startvertreter $m_k$ setze $H_k=B_k/(3^km_k)$. Das ist die relative Abweichung vom reinen Hauptfaktor am jeweils kleinsten Vertreter. Ab k=2 steigt H bei unverändertem Vertreter. Bei einer Hebung fällt H strikt unter 80 % des vorherigen Wertes. Schließlich strikte Zunahme ist äquivalent zur positiven Realisierbarkeit. Lean prüft die Kreuzprodukte und die Stabilisierung. Der quantitative Abstand liefert einen Test, die Äquivalenz allein keinen Fluchtausschluss. [Plus-Eins-Struktur](COLLATZ_PLUS_EINS_STRUKTUR_RUNDE_25.md)

### 3. Startanteil und Anteil an der gesamten normierten Bilanz unterscheiden sich

Ein Wort der Länge k mit Summe S hat Startdichte $2^{-S}$. Sein Anteil an der Summe aller $Q_k$ geht gegen $3^k4^{-S}$. Tiefe 1 trägt damit 75 % bei 50 % Startanteil. Bei festem k geht das arithmetische Q-Mittel gegen 1, während die mittlere logarithmische Änderung pro Schritt gegen $\log_2 3-2$ geht.

Für die Wörter mit **positivem Hauptgewinn in jedem Präfix** geht die Startmasse gegen null. Ihr Gewichtsanteil konvergiert dagegen zu einem Wert zwischen 0,5067342621900415 und 0,5067342621900419. Die exakten Brüche bis k=512 und eine obere Schranke für das gesamte Restgewicht liefern das Intervall. Das ist ein Grenzwert über Startmengen. Er gibt keinen Anteil fliehender ganzer Zahlen an. [Herleitung und Restabschätzung](COLLATZ_HALBIERUNGSHAEUFIGKEIT_RUNDE_25.md) · [Blockverteilung und Modellalphabet](COLLATZ_KRITISCHE_BLOCKBILANZ_RUNDE_25.md)

![Gewichte über Startklassen](research/visualizations/round25/weights.png)

## Die drei wichtigsten offenen Fragen

1. **Modellalphabet.** Können auch Folgen aus 1 und 12 mit hoher Fensterzahl grundsätzlich nur durch unendlich viele Hebungen realisiert werden? Der nächste Ansatz ist, die exakten Zweier- und Dreierbewertungen gleicher Blockumgebungen mit der Geschwindigkeit ihrer Randwerte zu verbinden.
2. **Flucht.** Kann irgendein durchgehend leichtes Wort mit summierbaren Korrekturen und ausreichender Wortvielfalt einen schließlich konstanten positiven Vertreter besitzen? Dies bleibt der entscheidende Quantor für die Fluchtfrage.
3. **Zyklen.** Kann ein primitives Tiefenwort der Länge größer eins mit $D=2^A-3^k>0$ sämtliche rotierenden Fensterkosten erfüllen und zugleich $D\mid B$ erreichen? Der Ausschluss rationaler Scheinlösungen entscheidet diese Frage noch nicht.

## Weitere Befunde und Prüfpfade

* [100-Prozent-Bilanz](COLLATZ_100_PROZENT_BILANZ_RUNDE_25.md) und [Asymmetrie](COLLATZ_ASYMMETRIE_N_GROESSER_1_RUNDE_25.md) unterscheiden Einzelverluste, skalierte Kompensation und tatsächliche Schließung.
* [Fehler und Referenzwechsel](COLLATZ_RELATIVE_RUECKKEHRFEHLER_RUNDE_25.md) zeigen 18 Seitenwechsel ab 60 221 und die endlichen Blockgrenzen ab 27. [Linear](research/visualizations/round25/relative.png) · [Logarithmisch](research/visualizations/round25/log.png)
* [Zyklusfenster](COLLATZ_ZYKLEN_100_PROZENT_RUNDE_25.md) begrenzen die Anzahl der Anstiege trotz negativer Hauptbilanz. [Fluchtfenster](COLLATZ_FLUCHT_100_PROZENT_RUNDE_25.md) verlangen summierbare Rundungslücken bei begrenzter Überlappung.
* [Gegenprüfung A–F](COLLATZ_WIDERSPRUCHSPRUEFUNG_RUNDE_25.md) dokumentiert Voraussetzungen und Abhängigkeiten aus den Runden 1–24.
* [Lean-Prüfbericht](COLLATZ_LEAN_PRUEFUNG_RUNDE_25.md) enthält den Umfang der 28 neuen Teilsätze. [Audit](formal/lean/AXIOMS25.txt) · [Reproduktion](research/visualizations/round25/study.py) · [Exakte Zählwerte](research/visualizations/round25/survival.csv)

Ausgangsstand auf main und origin/main war `3315acd5bbb9919f3d05e7b92126f0257a18fb46`. Die drei unversionierten historischen Forschungsdateien blieben außerhalb der Untersuchung.

## Git-Nachweis

Der [Forschungscommit aa702aee86b8c48d962664768a1f609e8ec55a49](https://github.com/Clickybunty/Collatz/commit/aa702aee86b8c48d962664768a1f609e8ec55a49) enthält 25 Dateien. Gesamtbuild, neun Audits, doppelte Reproduktion und beide Diff-Prüfungen waren erfolgreich. Nach dem Push lieferten `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` denselben vollständigen Hash. Dieser Vermerk folgt als separater Dokumentationscommit.
