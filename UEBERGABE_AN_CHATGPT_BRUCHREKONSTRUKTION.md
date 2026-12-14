# Übergabe an ChatGPT – Bruchrekonstruktion

14. Dezember 2026 · [Forschungsbericht](FORSCHUNG_BRUCHREKONSTRUKTION_COLLATZ.md) · [Repository](https://github.com/Clickybunty/Collatz)

## Ergebnis und Prüfauftrag

**BEWIESEN.** Für echte ungerade Blöcke mit $f_i=1/(3x_i+1)$ ergibt sich aus den späteren Faktoren der Sollwert

$$
\widehat f_0=1-\frac{3^k}{2^A\prod_{i=1}^{k-1}(1-f_i)},\qquad
\widehat f_0-f_0=(1-f_0)E_k(N).
$$

Die lokale Rekonstruktion aus $x_1$ bei $a_0=1$ gelingt auch ohne Schluss. Beim ersten Abstieg ab 7 nach 5 ist der Sollwert $7/22$ gegenüber $1/22$. Die transportierte Korrektur allein kann relativ zum Start über 100 Prozent liegen, etwa nach 23 Blöcken ab 31. Zur Rückkehr müsste sie genau $1-3^k/2^A$ betragen.

**BEWIESEN.** Bitte insbesondere § 6 gegenprüfen. Die Paare $(u,4u+1)$ mit $u\equiv1\bmod6$ in $[N,y_j]$ sind disjunkt und haben jeweils denselben ungeraden Nachfolger. Ihr Platzbedarf liefert für die sortierten Periodenwerte $3y_j\ge10j+2N-19/3$. Die Produktabschätzung daraus ergibt

$$
(12N-65)(2^{10A}-3^{10k})<60k\,3^{10k}.
$$

Nur Paare mit beiden Gliedern im Kandidatenbereich zählen. Ein pauschaler Ausschluss aller Zahlen $4u+1$ wäre ungültig. Die Schranke ergänzt den früheren Exponenten 9, beide können gemeinsam verwendet werden.

**WIDERLEGT.** Gerade Nenner, exakte Zweierbewertungen und ein maximaler erster Anteil reichen im rationalen Modell nicht aus. Das Wort $(1,1,3)$ schließt ab $19/5$. Die historische Schranke $0{,}00418$ scheitert auch an wechselnden ganzzahligen Starts mit Annäherung von oben (§ 7). Das lokale Original [Version 3.1](27JanuarCollatzSchrankeDe.pdf) wurde auf S. 1, 6, 9 und 14–15 geprüft.

**OFFEN.** Für primitive Wörter mit $D=2^A-3^k>0$ und kleinstem Rotationszähler $M>D$ bleibt $D\nmid M$ zu beweisen. Bei einem Gegenbeispiel wären die exakten Halbierungen automatisch erfüllt. Als nächster Ansatz bietet sich an, für die nach § 6 verbleibenden Wörter die ungeraden Primzahlpotenzen von $D$ mit den Rotationsdifferenzen aus [Versuch C](BEWEISVERSUCH_NULL_KONSTRUKTION.md) zu vergleichen. Die Produktgleichung ist keine zweite unabhängige Kongruenz.

## Git und Prüfung

Ausgangsstand auf main und origin/main war `918d8d27353491b404ad4244f844cc1776d706a3`, der Arbeitsbaum war sauber. Nur die beiden neuen Markdown-Dateien gehören zu diesem Durchlauf. Die Beispiele ab 7 und 31 wurden durch ganzzahlige Iteration und rationale Produktrechnung nachgerechnet.

Die erste Remote-Abfrage scheiterte am Netzwerkzugriff der Sandbox. Die freigegebene Wiederholung bestätigte den Ausgangsstand. MiKTeX konnte innerhalb der Sandbox sein Protokoll nicht schreiben. Der PDF-Text einschließlich der geprüften Gleichungen war lesbar.

Der erste Schreibversuch auf den Git-Index scheiterte an den Sandbox-Rechten für index.lock. Die freigegebene Wiederholung gelang. Git meldete die vorgesehene lokale Zeilenendenumstellung von LF auf CRLF. `git diff --cached --check` und der Vergleich mit dem Ausgangsstand blieben ohne Befund.

**Verifizierter Forschungsstand.** [2713fb34fd81398c54b64409efce77aa75ea2e2a](https://github.com/Clickybunty/Collatz/commit/2713fb34fd81398c54b64409efce77aa75ea2e2a) wurde erfolgreich nach origin/main gepusht. `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` ergaben denselben Hash. `git status -sb` zeigte ausschließlich `## main...origin/main`. Dieser Prüfvermerk folgt als separater Dokumentationscommit.
