# Runde 18 · Rückkehr über 2N

**OFFEN bleibt der universelle Ausschluss.** Als neues Teilergebnis ist für jede zusätzliche ganzzahlige Periode formal bewiesen
$$
4M<9N+5\ \Longrightarrow\ M-2N\equiv4779\pmod{5184},\quad N\ge19963
$$
wobei beide Folgerungen die angegebene Höhenannahme benötigen. Auch die Klasse von N ist formal geprüft. Kein Ergebnis setzt eine empirische Verifikationsgrenze voraus.

[Rückkehr und lokale Gegenfamilie](COLLATZ_RUECKKEHR_2N_RUNDE_18.md) · [Konstante](COLLATZ_KONSTANTE_C_RUNDE_18.md) · [Synergien und Katalog](COLLATZ_SYNERGIEN_RUNDE_18.md) · [Lean-Prüfung](COLLATZ_LEAN_PRUEFUNG_RUNDE_18.md) · [Axiomausgabe](formal/lean/AXIOMS18.txt)

## Neun Antworten

1. **Warum 2N?** Ein ungerades Argument der gewöhnlichen Abbildung C liefert einen geraden Wert. Nur die Halbierung von $2N$ führt zu N. Für den letzten ungeraden Vorgänger y gilt exakt $C^a(y)=2N$ und $C(2N)=N$.
2. **Was beweist c?** **FORMAL VERIFIZIERT** ist $M>(2+c)N$ mit $c=\min(1/N_*,2^{1+1/J}-2)>0$ für die ungeraden Extremwerte jeder ersten Periode der Länge größer eins. Fensterzählung und Matveev geben bei zu geringer Höhe unvereinbare Längenforderungen. J06 deckt kleine N ab.
3. **Verhindert c die Erreichbarkeit?** **WIDERLEGT** ist der Schluss allein aus der Höhe und der letzten Kante. Die affine Familie im Rückkehrbericht erfüllt sogar $y=M$ und eine echte Vorgängerkante zu M. Die Verbindung zum vollständigen Weg ist die notwendige Ungleichung $2^{H_-}N>3^h(2+c)N+B_-$ vom Maximum zum Minimum. Sie schließt zu kleine Suffixsummen aus.
4. **Welche Bedingungen trägt y?** $3y+1=2^aN$, $a\ge2$, $2^aN\le3M+1$, $2^aN\equiv1\bmod3$, $2^aN\not\equiv1\bmod9$, $\gcd(y,N)=1$. Bei $a=2$ muss bereits der Eingang zu y absteigen. Der Vorgänger p von M erfüllt dann $p-y=2\delta/3>2cN/3$. Bei $a\ge3$ liegt y oberhalb von $2N$.
5. **Was ergibt die gemeinsame Anwendung?** **BEDINGT BEWIESEN** und in Lean geprüft ist die angegebene enge Restklasse. Die vier Vorgängerschritte liefern $81\mid\delta$, die Vorwärtsordnung $64\mid9\delta-3$. **FORMAL VERIFIZIERT** ist zusätzlich $N\equiv1819\bmod2592$. Alle Weg-, Rang-, Phasen- und Teilbarkeitsbedingungen betreffen dieselbe Rotation. Familiengrenzen werden nicht in Einzelperioden eingesetzt.
6. **Universeller Widerspruch?** Es wurde keiner bewiesen. Auch ein Gegenbeispiel zur vollständigen Ausschlussimplikation liegt nicht vor. Die lokalen Daten schließen den offenen Weg von N zurück zu y nicht.
7. **Was hat Lean geprüft?** G03, J06, R06, T01–T03, `gap_pos` und `firstReturnGap` wurden erneut abgefragt. Hinzu kommen `viaDouble`, `sourceGap`, `suffixGap` sowie die acht öffentlichen Sätze von `binaryOfLow` bis `narrowMinimumClass` im [neuen Modul](formal/lean/CollatzFormal/Return.lean). Die genaue Liste und Voraussetzungen stehen im Prüfbericht.
8. **Was bleibt offen?** Ob ein primitives positives Exponentenwort sämtliche Tests einschließlich $D\mid B$ erfüllt, sowohl im verbleibenden engen Bereich als auch bei $4M\ge9N+5$. Eine beliebig lange offene Realisierung kann wechselnde Starts haben.
9. **Welcher Satz würde genügen?** Rotiere jedes noch mögliche primitive Wort mit $k>1$ und $D>0$ zu seinem rationalen Minimum. Für die Zähler B am Minimum und P am Maximum wäre $\gcd(D,P-B,P-2B)<D$ zu beweisen. Dies ist ein äquivalentes Ziel. Der Rückweg liefert $3^h(P-2B)=(2^{H_-}-2\cdot3^h)B-DB_-$. **MATHEMATISCH BEWIESEN** ist die daraus folgende Identität $\gcd(D,P-2B)=g\gcd(D/g,2^{H_-}-2\cdot3^h)$ mit $g=\gcd(D,B)$. Die Größe des Abstands allein verhindert keine Teilbarkeit. Gesucht ist ein Beweis, dass in mindestens einem der beiden Abstände ein Nenner größer eins verbleibt, oder ein unabhängiger Ausschluss des Wortes.

## Versionsstand

Ausgang war `edd6233d3384a7bde1ecb8c6ff29c3860ad26f3d` auf main. Die drei bereits unversionierten historischen Forschungsdateien blieben außerhalb des Commits.

Der [Forschungscommit 2e10a187d8c972c23e7c7f0741d8364c69cdd1a3](https://github.com/Clickybunty/Collatz/commit/2e10a187d8c972c23e7c7f0741d8364c69cdd1a3) enthält die fünf Berichte und vier Lean- bzw. Prüfdateien. Build und Audit waren erfolgreich. `git diff --check` und `git diff --cached --check` blieben ohne Befund. Nach dem Push am 15. Dezember 2026 lieferten `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` denselben vollständigen Hash. Dieser Vermerk folgt im Dokumentationscommit.
