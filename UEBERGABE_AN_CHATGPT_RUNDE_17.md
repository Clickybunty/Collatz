# Übergabe · Runde 17 · Formale Verifikation

**Der explizite relative Abstand ist formal verifiziert.** Für jede zusätzliche primitive positive ganzzahlige Periode gilt $M>(2+c)N$ mit der Konstante aus Runde 16. Der Beweis reicht bis zur ersten Rückkehr eines ungeraden Werts unter der tatsächlichen Abbildung. Es ist weiterhin offen, ob eine solche Rückkehr mit $k>1$ existiert.

[Verifikationsbericht](COLLATZ_LEAN_VERIFIKATION_RUNDE_17.md) · [Register](COLLATZ_LEAN_STATUS_156.md) · [Abweichungen](COLLATZ_LEAN_ABWEICHUNGEN_RUNDE_17.md) · [Lean-Projekt](formal/lean/README.md) · [Prüfausgabe](formal/lean/AXIOMS.txt)

1. **Reproduktion.** Toolchain und alle zehn Paketstände sind fixiert. Der lokale Gesamtbuild und vier direkte Lean-Prüfungen waren erfolgreich. Eine zweite unabhängige Installation wurde nicht geprüft.
2. **Modell.** Definiert sind $C,U,v$, offene Präfixdaten, periodische Wörter, Primitivität, rationale Schleifen, ungerade ganzzahlige Zyklen, normierte Zähler, Nenner, Extremwertzeugen, Familien und logarithmische Größen. `firstReturn` überprüft die Zyklusdefinition in beiden Richtungen.
3. **Vollständig verifizierte Katalogzeilen.** 00, 01, 02, 04, A01, B01, B03, D01, E03, E04, F02, G01, G02, G03, J06, R06, T01, T02 und T03. Es sind 19 von 156. Keiner dieser Einträge steht unter einer unbelegten externen Annahme.
4. **G03.** Ja. `Word.G03` und `wordRealization` zeigen die Äquivalenz für primitive positive Wörter mit $k>1$. Die aktuelle Rotation muss kein Minimum sein.
5. **J06.** Ja, einschließlich $M\ge2N+3$. Die lokale Nachbarschaftsinduktion ersetzt den vollständigen Rangrotationsbeweis.
6. **R06.** Ja, für rationale positive Schleifen mit primitivem Wort und tatsächlichem q. Fenstertrennung und Gewichtszählung sind beide geprüft.
7. **T01.** Ja, unter den beiden ursprünglichen Breitenbedingungen und positivem ganzzahligem J. Die Doppelwahlpositionen werden über die Starts gemittelt.
8. **T02.** Ja. Die Aussage gilt für Folgen mit $N\to\infty$ oder $k\to\infty$. Das Ziel ist $\liminf M/N\ge2\cdot3^{1/K}>2$.
9. **T03.** Ja. `gap_pos`, `universalGap` und `firstReturnGap` verwenden dieselbe explizite Konstante. Es wird keine asymptotische Aussage auf einzelne Zyklen übertragen.
10. **Matveev.** Die Anwendung `matveev23` trägt die logarithmische Längenschranke für T02 und T03. Die importierte reelle Produktfassung ist formal bewiesen. G03, J06, R06 und T01 benötigen sie nicht. Die 98 Axiomabfragen nennen ausschließlich Teilmengen von `propext`, `Classical.choice`, `Quot.sound`.
11. **Fehler.** Kein mathematischer Gegenfall zu den geprüften Aussagen. Für abweichende Beweiswege wird keine Verifikation jedes historischen Zwischenschritts behauptet.
12. **Zusatzannahmen.** Keine neue Voraussetzung für die ausgewiesenen 19 Zeilen. Echte Bereichsbedingungen wie $E\le1$ im Längenlemma werden im Anwendungszweig bewiesen.
13. **Offen.** 137 Katalogzeilen bleiben ohne vollständige Formalisierung. Dazu gehören die volle N03-Fassung, R07 und die weiteren Sätze T04–T09. O01 und O02 sind informell widerlegt, ohne geprüfte Lean-Gegenbeispiele. O03 und O04 bleiben offen.
14. **Priorität.** Beim nächsten Abgleich zuerst N03 und R07 in vollem Umfang, danach V5/V6 als historischen Alternativweg und T04–T09 einschließlich der jeweiligen Modellgrenzen prüfen.
15. **Neubewertung.** Die geprüften Aussagen benötigen keine Textkorrektur. T02 und T03 können jetzt als formal geprüft geführt werden. Das gilt nicht pauschal für ihre sämtlichen informellen Querverweise. Die bisherigen Kennungen und Forschungsdateien bleiben erhalten.

## Git-Protokoll

Ausgangspunkt war `main` bei `f7138c61394d730d56d4662614cd393ad02e60af`. Unverändert außerhalb der Versionierung bleiben `FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md`, `FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md` und `FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md`. Buildverzeichnisse, Elan-Installationsdateien, Rohlogs und die lokale Scratch-Datei sind vom Commit ausgenommen.

Der [Forschungscommit e7ad8dd](https://github.com/Clickybunty/Collatz/commit/e7ad8dd4f33b2effffd6ff5d63e9ce80406e3fd7) umfasst 33 neue Dateien. Nach dem Push stimmten `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` auf `e7ad8dd4f33b2effffd6ff5d63e9ce80406e3fd7` überein. `git diff --check` und die Indexprüfung meldeten keine Fehler. Git wies beim Vormerken auf die lokale Zeilenendenkonvertierung hin. Es blieben nur die drei oben genannten unversionierten Dateien. Der anschließende Protokollcommit ergänzt ausschließlich diesen Absatz.
