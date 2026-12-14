# Übergabe – Nichtrekonstruierbarkeit des Ausgangsbruchs

14. Dezember 2026 · [Vollständiger Bericht](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md) · [Vorarbeit](FORSCHUNG_BRUCHREKONSTRUKTION_COLLATZ.md)

## BEWIESEN

Die Sollrekonstruktion aus allen späteren Komplementäranteilen kürzt sich auf

$$
\widehat f_0=1-\frac{3^k}{2^A\prod_{i=1}^{k-1}(1-f_i)}
=\frac{1+3(N-x_k)}{3N+1}.
$$

Damit sind beide vorgeschlagenen Fehlerformeln korrekt. Für $R_k=\widehat f_0/f_0$ gilt $R_k-1=3(N-x_k)$ und $\Delta_k=f_0(R_k-1)$. Oberhalb des Starts ist $R_k\le-5$, beim ersten Abstieg $R_k\ge7$. Der dazwischen verbleibende Wert 1 ist genau die offene Rückkehrfrage. Der Vorgänger $2N$ liefert dieselbe Bedingung.

Bei 1 verschwindet der konstante Fehlerterm eines einzigen Blocks, weil $(2^2-3)1=1$. Für ein neues Minimum muss der erste Exponent 1 sein. Die spätere Fehleränderung kann beide Vorzeichen haben.

Für $a_0=1$ und mindestens einen höheren Exponenten ist mit $g=\gcd_i(a_i-1)$ der genaue ggT der ganzzahligen Fehler $R_j-1$ für $1\le j\le k$ gleich $6\gcd(N+1,2^g-1)$. Das begrenzt alle Abstände und lässt den Endfehler null zu.

**Nichtgleichheitssatz in § 6.** Schreibe $D=2^A-3^k$. Wenn $25\mid D$, alle $a_i=1+4t_i$ sind und $\sum_i(-1)^it_i\not\equiv0\bmod5$, dann ist $v_5(R_k-1)=1$. Die Null ist ausgeschlossen. Die Verschiebung $x_i+1$ macht diesen Test sichtbar. Eine Verallgemeinerung auf Primzahlen $p>3$ steht im Bericht.

## WIDERLEGT und OFFEN

**WIDERLEGT** ist der Schluss allein aus der strikten Größenordnung im rationalen Modell. Das Beispiel ab $19/5$ hat keine ganzzahligen Einheitsbruchdaten.

**OFFEN** bleibt für primitive Wörter mit kleinstem Rotationszähler $B_*>D>0$ der Nachweis $D\nmid B_*$. Der Test aus § 6 benötigt eine gemeinsame Exponentenkongruenz. Für $g=1$ fehlt sie. Als nächste Frage bietet sich an, ob man die gewichtete Restklasse bei gemischten Exponenten durch eine Zerlegung in Teilstrecken kontrollieren kann.

## Prüfung und Git

Ausgangsstand auf main war `962248d73ab4a31c8a36d466269ecb8f6772ae42`, Arbeitsbaum sauber. Nur die beiden neuen Dokumente sind für den Commit vorgesehen.

Bei $k=170,A=270$ wurde der Exponent 5 an Index 168 bzw. 167 gesetzt, der Exponent 97 an Index 169, sonst jeweils 1. Für jede Folge wurde der kleinste positive Vertreter der Startklasse $N\equiv(2^A-B_k)3^{-k}\bmod 2^{A+1}$ exakt iteriert. Alle Bewertungen, strikten inneren Abstände, Produktidentitäten und ggT-Werte stimmten. Beide Läufe endeten unter ihrem Start. In der genannten Reihenfolge waren $B_k\bmod25$ gleich 5 und 0, die Fehler-ggT gleich 6 und 18. Dies sind zwei Gegenprüfungen, der allgemeine Satz beruht auf der symbolischen Rechnung.

**Verifizierter Forschungscommit** [0e1ce6b7f8e4aa802d48b3f7565fc0896cd15c7e](https://github.com/Clickybunty/Collatz/commit/0e1ce6b7f8e4aa802d48b3f7565fc0896cd15c7e). Der Push nach origin/main war erfolgreich. Der direkte Vergleich von HEAD mit refs/heads/main auf GitHub ergab identische Hashes. Git meldete ausschließlich `## main...origin/main` und keine offenen Änderungen. Der Vergleich mit dem Ausgangsstand zeigte nur die beiden hinzugefügten Dateien. Die Git-Prüfungen waren fehlerfrei. Git wies auf die lokale Zeilenendenumstellung von LF auf CRLF hin. Dieser Nachweis folgt in einem separaten Übergabecommit.
