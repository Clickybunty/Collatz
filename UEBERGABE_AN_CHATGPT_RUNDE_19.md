# Runde 19 · Abweichung und ganzzahlige Rückkehr

**Kein allgemeiner Widerspruch.** Die universelle relative Abstandskonstante lässt sich mit der bestehenden Definition von c um den Faktor 336555 erhöhen. Der stärkste neue formale Satz lautet
$$
\boxed{M>(2+336555c)N.}
$$
Er gilt bereits für jede erste U-Rückkehr der Länge größer eins. Der starke Faktor ändert nichts daran, dass die explizite Konstante sehr klein ist.

[Konstanten und Zählbeweis](COLLATZ_KONSTANTENSTRUKTUR_RUNDE_19.md) · [Rückweg](COLLATZ_RUECKKEHRABWEICHUNG_RUNDE_19.md) · [Restklassen](COLLATZ_RESTKLASSEN_RUNDE_19.md) · [Schließbarkeit und Robin](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_19.md) · [Synergien](COLLATZ_SYNERGIEN_RUNDE_19.md) · [Lean-Prüfung](COLLATZ_LEAN_PRUEFUNG_RUNDE_19.md)

## Antworten auf den Auftrag

1. **Neue Notwendigkeiten.** Neben der universellen Höhenverbesserung gelten eine Schranke für benachbarte Suffixabweichungen, längere Zwangsfolgen in drei Höhenbereichen und ein notwendiger Nennervergleich bei Änderung eines Exponentenpaares.
2. **Verschärfung von c.** **FORMAL VERIFIZIERT.** Eine Verletzung der verbesserten Schranke erzwingt die innere Höhenbedingung. Dort gilt $\delta\ge336555$. Für $N<N_*$ reicht das aus, für größere N greifen die vorhandene Fensterzählung und Matveev. Die Fallgrenze ist analytisch hergeleitet.
3. **Zweite Abweichung.** Für die durch $3^{k-i}$ geteilten Suffixreste $d_i=x_i-N$ gilt $\max(d_i,d_{i+1})\ge(N-1)/3$. Das folgt lokal ohne Matveev. **MATHEMATISCH BEWIESEN** ist darüber hinaus ein absolut positiver Anteil von Zuständen oberhalb $2^{1+\eta}N$ für ein explizites $\eta>0$. Der Zählbeweis erlaubt Ausnahmen und benötigt keine obere Schranke für $M/N$.
4. **Rückkehr über 2N.** Der einzige gewöhnliche Vorgänger von N ist $2N$. Bei $3y+1=2^aN$ hebt die letzte Kante die innere Abweichung exakt auf. Ein positiver Fehler am Ende des vollständigen Umlaufs ist nicht bewiesen.
5. **Restklassen.** **BEDINGT BEWIESEN und FORMAL VERIFIZIERT.** Unter $4M<9N+5$ gelten $N\equiv61435\bmod82944$, $M\equiv3233\bmod20736$, $\delta\equiv4779\bmod20736$. Unter $243M+557<512N$ gilt sogar $\delta\equiv336555\bmod497664$ und $N\ge3145517$. Für die weitere Zone $27M+37<64N$ bleibt die Vier-Schritt-Gleichung ab M gültig.
6. **Kongruenzwiderspruch.** Die neuen Klassen reduzieren sich auf die alten. Es gibt gemeinsame arithmetische Hebungen. Die Behauptung, dass diese Klassen und die relative Lücke allein bereits unvereinbar seien, ist **WIDERLEGT**. Die Hebungen sind keine Zyklen.
7. **Ganzzahlige Schließbarkeit.** Mit vollen Rotationszählern $B_i$ und $r_i=B_i\bmod D$ ist $q>1$ äquivalent zu einer Stelle mit $2^{a_i}r_{i+1}\ge D+3r_i$. Bei zwei Wörtern mit gleichem D und $B'=B+2^s$ gilt $D\mid qq'$. Insbesondere schließt $q'<D$ das erste Wort aus. Die kgV-Verstärkung ist im Bericht bewiesen.
8. **Universeller Ausschluss.** **OFFEN.** Es gibt weder einen solchen Beweis noch eine zusätzliche Periode als Gegenbeispiel. Die Aussage betrifft ausschließlich Perioden, nicht die Frage unbeschränkter Bahnen.
9. **Lean.** Der Bestand aus Runde 18 wurde zuerst geprüft. Die 19 neuen öffentlichen Sätze einschließlich `firstReturnStrongerGap`, `innerClass` und `residueJump` sind mit [Signaturen und Axiomen](formal/lean/AXIOMS19.txt) dokumentiert.
10. **Fehlende Verbindung.** Für jedes primitive positive Wort mit $k>1$ und $D>0$ muss ohne Annahme der Nichtteilbarkeit mindestens ein positiver Abrundungsfehler $3\lfloor B_i/D\rfloor+1-2^{a_i}\lfloor B_{i+1}/D\rfloor$ erzwungen werden. Das ist äquivalent zum gewünschten Ausschluss. Größe und Häufigkeit innerer Zustandsabstände liefern bisher kein solches Vorzeichen.
11. **Katalog.** J06, A04, B03 und die Rangordnung steuern die Extremfenster. M04 und N01–N02 erhalten größere Mindestbewertungen. E04 begrenzt die Kosten der Ausnahmen. N03 und T01–T03 koppeln Länge und Höhe. F07 und G03 ergeben den Nachbartest. Die übrigen Bereiche sind im Synergienbericht nach Geltungsbereich zugeordnet.
12. **Prüfgrenze.** Die Zählung mit Ausnahmen, die daraus folgende Produktverschärfung, die innere Weiterrechnung $N\ge3213307$ und die Primrestanalyse sind mathematische Beweise außerhalb von Lean. Hypothetisch bleibt, dass die Tests alle Wörter erfassen. Der Robin-Vergleich betrifft nur die Logik eines universell quantifizierten Äquivalenzkriteriums.

## Versionierung

Ausgangspunkt war `4c302b8f6b60e95cdbba851da74521a71e8e38f1` auf main. Die drei bereits unversionierten historischen Forschungsdateien sind von Runde 19 ausgenommen.

Der [Forschungscommit 5dbe63ba949b14e50589e939e2519ad4b5ae35b0](https://github.com/Clickybunty/Collatz/commit/5dbe63ba949b14e50589e939e2519ad4b5ae35b0) umfasst 13 Dateien. Am 15. Dezember 2026 waren der Gesamtbuild, beide Audits und die beiden Git-Differenzprüfungen erfolgreich. Der erneute Vergleich der Audit-Ausgaben 18 und 19 mit den gespeicherten Dateien ergab jeweils Übereinstimmung nach Bereinigung der Zeilenenden. Nach dem Push lieferten `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` denselben vollständigen Forschungscommit. Dieser Vermerk folgt separat.
