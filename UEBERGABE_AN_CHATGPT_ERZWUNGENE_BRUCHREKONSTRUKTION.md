# Übergabe – Erzwungene Bruchrekonstruktion

14. Dezember 2026 · [Forschungsbericht](FORSCHUNG_ERZWUNGENE_BRUCHREKONSTRUKTION.md)

## BEWIESEN – Was die Fortsetzung ändern kann

Die freie Zerlegung von $1/22$ ist richtig. Die Zähler zum Nenner 47740 sind 1705, 310, 154 und 1. Keine Anordnung der vier Eingaben beginnt mit dem erzwungenen Nachfolger 11.

**Direkte Folgebeiträge (§ 2).** Für $x_i>1$ und $a_i=1$ gilt streng $f_{i+1}<f_i<f_{i+1}\oplus f_{i+2}<f_{i+1}+f_{i+2}$. Bei $a_i\ge2$ ist schon $f_{i+1}>f_i$. Damit ist für beide Verknüpfungen der genaue Zeitpunkt des Überspringens geklärt. Dies gilt für lückenlose Folgebeiträge ohne globale Minimumsannahme. Die zyklische Sollgröße hat eine andere Definition.

**Zeitlicher Verlauf (§§ 3–4).** Der Betrag von $\Delta$ wächst oder sinkt gemäß dem Vorzeichen von $(x_{j+1}-x_j)(x_j+x_{j+1}-2N)$. Der Anteil aller transportierten Einheiten wächst strikt. Der Anteil jeder einzelnen früheren Einheit sinkt. Das Ziel für den Gesamtanteil ändert sich ebenfalls.

**Ausschluss (§ 5).** Für den Schnitt $uv$ und ungerades $M>1$ mit $M\mid B(u)$ gilt $\gcd(M,B(uv))=\gcd(M,B(v))$. Ein einzelner Schlussblock liefert $B(v)=1$. Ein gemeinsamer Teiler von $D_k$ und $B_{k-1}$ größer als 1 verhindert daher den Schluss. Insbesondere genügen $k=2s+1$, $a_{2i}\equiv1\bmod4$ für $0\le i<s$ und $A\equiv-k\bmod4$. Jedes der ersten $s$ Paare hat Zähler null modulo 5. Der letzte Schritt hinterlässt eine Einheit modulo 5, während $5\mid D_k$. Die Familie aus $s\ge8$ Paaren $(1,2)$ und dem in § 5 bestimmten Endblock hat ausschließlich größere innere Werte.

**Echte Null (§ 6).** Bei erster Rückkehr nach $p$ Schritten sind die Nullstellen genau die nichtnegativen Vielfachen von $p$. Für $p>1$ verlässt der nächste Endpunkt die Null und wiederholt den ersten Schritt. Die Periode bleibt erhalten.

## WIDERLEGT und OFFEN

**WIDERLEGT.** Monotone Fehlerzunahme scheitert an 7. Modulare Passung kann verloren gehen und später wiederkehren, wie die Paare $(B_j,D_j)$ ab 15 modulo 5 zeigen. Eine echte Rückkehr kann durch Fortsetzung nicht rückwirkend zerstört werden.

**OFFEN.** Der allgemeine Ausschluss des ersten positiven Treffers für $N>1$. Die Restbedingung aus § 5 tritt nicht automatisch auf. Für längere Restwörter kann $M\mid B(v)$ erneut gelten. Die rationale Schleife ab $19/5$ ist nur eine algebraische Gegenprobe.

## Prüfung und Repository

Die freie Summe, die beiden direkten Folgeanteile ab 7, die Fehlerverläufe ab 3 und 7 sowie die Teilbarkeitsbeispiele ab 15 und 17 wurden exakt nachgerechnet. Für $(1,2)^8(3)$ wurden die Bewertungen und alle inneren Ungleichungen ab 301989883 geprüft. Der Endwert war 290565365, $B_{17}\equiv1\bmod5$, $D_{17}\equiv0\bmod5$.

Ausgangsstand auf main war `4428511b227bf866afaade5731114ef2f3ab8dfd`. Bereits vor Beginn lagen drei unverfolgte Forschungsdateien zu geschlossenen Komponenten, Anstiegen und Abstiegen sowie der Synthese vor. Sie bleiben unverändert außerhalb dieses Commits.

**Prüfprotokoll.** Eine zusätzliche Kontrollrechnung enthielt irrtümlich den Test $3^{17}<2^{23}$. Dieser Test schlug fehl. Die im Bericht verwendete Formel $3^k<2^{2k-4}$ ergibt für $k=17$ den Exponenten 30. Die korrigierte Kontrolle bestätigte $129140163<1073741824$. Am Beweis war keine Änderung erforderlich.

**Git-Nachweis.** Der [Forschungscommit a3b19daa639bfdd3d526a562a6b7ff0207a810e8](https://github.com/Clickybunty/Collatz/commit/a3b19daa639bfdd3d526a562a6b7ff0207a810e8) wurde nach origin/main gepusht. HEAD und die direkte Abfrage von refs/heads/main bei GitHub waren identisch. Der Vergleich mit dem Ausgangsstand zeigte ausschließlich die zwei neuen Dateien. Git meldete keine offenen Änderungen an verfolgten Dateien und weiterhin die drei zuvor genannten unverfolgten Dokumente. Die lokale LF/CRLF-Meldung war ein Hinweis zur Zeilenendenumstellung. Keine Git-Fehler. Dieser Prüfvermerk folgt als separater Übergabecommit.
