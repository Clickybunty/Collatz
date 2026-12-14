# Übergabe an ChatGPT – Strukturelle Bruchasymmetrie

14. Dezember 2026 · [Vollständiger Bericht](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md) · [Vorarbeit](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md)

## BEWIESEN – Drei getrennte Resultate

1. $u\oplus v=1-(1-u)(1-v)$ ist assoziativ, kommutativ und hat neutrales Element 0. Für ein striktes Minimum $N>1$ ist die direkte Verknüpfung $1-Q$ der späteren Beiträge immer verschieden von $f_0$. Bei mindestens zwei Folgetermen erzwingt die Zweierbewertung diese Trennung. Für die zyklische Sollgröße $1-3^k/(2^A Q)$ stimmt die Bewertung dagegen immer mit der des Ausgangsbruchs überein. Bei 1 ist der einzige positive ganzzahlige Einzelfixpunkt durch $(2^a-3)N=1$ erklärt. Der letzte Schritt über $2N$ liefert für größere Minima zwei lokal zulässige Exponentenklassen modulo 6, sofern $3\nmid N$.
2. **Gemischte Exponenten, § 4.** Für je $5m$ Blöcke $U=(1^{16},11)$ und $V=(1^{15},2,10)$ sei $I$ die Zahl der Paare mit $V$ vor $U$. Die affine Translation ist $5m+15I\bmod25$. Nur $I\equiv3m\bmod5$ bleibt möglich. Das greift auch bei $\gcd_i(a_i-1)=1$. Die exakte Kontrollrechnung für $U^5V^5$ und $U^2VU^3V^4$ ergab Translationen 5 und 0 modulo 25. Null im zweiten Test ist keine Rückkehrbestätigung.
3. **Verschobene Blockgrenzen, § 5.** Im Wort $W^m$ mit $W=(1^{n-2},2,b)$ werden an allen inneren Grenzen $h$ Halbierungen vom linken auf den rechten Schritt übertragen. Mit $P=2^{n+b}$, $J=3^n$, $T=(P^m-J^m)/(P-J)$ gilt für den geänderten Zähler $B$ exakt $\gcd(T,B)=\gcd(T,2^h-1)$. Bei $T>2^h-1$ verhindert das eine ganzzahlige Rekonstruktion. Die Präfixrechnung sichert für die gewählten Parameter das strikte Minimum bis zum Endpunkt.

## WIDERLEGT – Vollständigkeit einer festen Primzahlliste

Zu jeder vorgegebenen endlichen Menge von Primzahlen über 3 lässt sich § 5 so parametrisieren, dass alle diese Primzahlen $D$ teilen und ihre vollständigen in $D$ vorkommenden Potenzen auch $B$ teilen. Dennoch bleibt ein Faktor von $T$ im rationalen Nenner. Die rationalen Minima können beliebig groß sein. Echte ganzzahlige Abschnitte mit denselben Exponenten und strikten inneren Ungleichungen existieren. Diese Unterscheidung ist für die Auswertung entscheidend.

## OFFEN – Allgemeiner Ausschluss

Es fehlt ein vom jeweiligen Wort abhängiger Teiler von $D=2^A-3^k$, der den kleinsten Rotationszähler $B_*>D$ nicht teilt. Ein möglicher Anschluss ist die Untersuchung mehrerer unterschiedlich verschobener Grenzen. Zu prüfen wäre, wann die Summe ihrer gewichteten Änderungen einen echten Rest modulo $T$ erzwingt. Das Ergebnis über feste Listen schließt andere modulare Argumente nicht aus.

## Rechenkontrolle und Git

Bei der Kontrolle des Grenzterms in § 5 fehlte im ersten Rechenansatz der Faktor 3 wegen des Exponenten $mn-1-in$. Die korrigierte Identität wurde mit $n=41,a=65,m=4,h=4$ direkt geprüft. Es ergaben sich $48B\equiv15P^4\bmod T$ und $\gcd(T,B)=5$. Auf einer echten Strecke waren alle 164 Bewertungen exakt, alle 163 inneren ungeraden Werte lagen über dem Start. Der letzte Wert lag darunter. Die Beispiele dienten ausschließlich der Gegenprüfung.

Ausgangsstand auf main war `fea40ddae588ae2e326e39cc33a1ff774b09a057`. Der Arbeitsbaum war sauber. Der Durchlauf fügt ausschließlich diesen Übergabetext und den verlinkten Forschungsbericht hinzu.

**Verifizierter Forschungscommit** [6dd880d258c2671969b0b0ad7ff82dbe78032900](https://github.com/Clickybunty/Collatz/commit/6dd880d258c2671969b0b0ad7ff82dbe78032900). Push nach origin/main erfolgreich. HEAD und die direkte GitHub-Abfrage von refs/heads/main ergaben denselben Hash. Die Statusausgabe war ausschließlich `## main...origin/main`. Der Vergleich mit dem Ausgangsstand zeigte nur die beiden neuen Dateien. Git meldete die vorgesehene lokale Umstellung von LF auf CRLF, keine Git-Fehler. Dieser Prüfvermerk folgt in einem separaten Übergabecommit.
