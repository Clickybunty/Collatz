# Synergien · Minimale Konflikte mit Gegenzeugen

Die 20 Regeln der ersten Arbeitsfassung sind in [core.json](research/round33/core.json) um sieben Ergebnisse erweitert. Der [Graph](COLLATZ_RUNDE33_ABHAENGIGKEITSGRAPH.md) trennt gemeinsame Variablen und Beweisabhängigkeiten. Die Suche enumeriert exakte Bruchhüllen und Restklassen, keine Solverentscheidung wird vorausgesetzt. Zentral ist der [K2-Nachweis](COLLATZ_RUNDE33_K2_INNERE_SCHNITTE.md).

## Inklusionsminimaler Kern am Schnitt 40

Hintergrund sind positive ungerade $x<y<z$ mit $5y=3x+2z$. Auch ohne y-Intervall reichen die folgenden sieben Bedingungen. In jeder Zeile erfüllt der Zeuge nach Wegnahme genau der bezeichneten Bedingung sämtliche übrigen sechs und den Hintergrund.

| entfernte Bedingung | x | y | z |
|---|---:|---:|---:|
| $x\ge13158$ |13139|19727|29609|
| $x\le13192$ |13193|19769|29633|
| $x\equiv8\bmod9$ |13159|19739|29609|
| $z\ge29605$ |13175|19739|29585|
| $z\le29687$ |13175|19787|29705|
| $z\equiv1\bmod8$ |13175|19751|29615|
| $z\equiv2\bmod3$ |13175|19755|29625|

Die Unmöglichkeit folgt aus $x=13175$ und $5\nmid z$. Lean minConflict verwendet die CRT-Klassen. Der [Prüfer](pruefe_runde33.py) verifiziert die Tabelle direkt. Fügt man die Gleichung als achte Bedingung statt als Hintergrund hinzu, zeigt das M2s-Beispiel ihre Notwendigkeit. Dies ist Inklusionsminimalität relativ zur angegebenen Atomisierung. Die vollen zusätzlichen y-Klassen würden einige Gegenzeugen entfernen. Die exakte Ausgangsbewertung an x ist im Kern durch Ungeradheit ersetzbar. Ohne die Parität von x erlaubt etwa x=13166 die Klasse 8 modulo 9. Ein unabhängiger Erfolg gegenüber 03 folgt daraus nicht.

## Eine zweite minimale Kombination mit Startteiler

Am Anker $4991=7\cdot23\cdot31$ und $u=134$ genügen zunächst B, je ein Dreier-Eingang und die lokalen Bewertungen. Auf den beiden Enden ergänzen wir unabhängig die gerichteten Präfixreste modulo 7. Mit $P_0=0,\ P_{j+1}=3P_j+2^{S_j}$ gilt $x_j\equiv2^{-S_j}P_j\bmod7$. Beide Enden liegen bei 2 bzw. 4 modulo 7. Dann bleiben $X=\{13043,13127\}$ und $Z=\{29411,29495,29579\}$. Y läuft von 19559 bis 19727 in Schritten von 12. Links (13127,19691), rechts (19607,29411) sind exakt. Jede Kombination der drei Domänen ist in M2s mit den lokal bestimmten Fehlern möglich. In M2e sind die X-Reste 3 und 2 modulo 5, die Z-Reste 1,0,4. Wieder ist der Schnitt leer.

* Ohne Startrest an x besteht (13055,19631,29495).
* Ohne Startrest an z besteht (13043,19571,29363).
* Ohne Gleichsetzung der Fehler besteht etwa (13127,19691,29411).

Damit gibt es einen dreiteiligen Konflikt über dem festgehaltenen lokalen Hintergrund. Beide Reste sind Einheiten modulo 7. Ersetzt man sie durch bloße ggT-Information, genügt es, einen Punkt mit beiden Enden teilerfremd zu 7 zu finden. (13043,19571,29363) erfüllt das, wie direkt durch Division prüfbar ist. Die Richtung der Reste liefert hier Information. Die beiden Präfixe überdecken sich und benutzen den zweiten Weg modular, nicht als exakte ganzzahlige Rekonstruktion. Das letzte Drittel ab Index 137 bleibt unbenutzt. Die Ableitung ist eine Projektion echter Bahnen. Für das getrennte Fehlermodell wird keine Realisierbarkeit dieser ganzen Präfixe behauptet.

## Prüfung auf Redundanz

Die gemeinsame Fehlergleichheit bei benachbarten gleichen Tiefen ist genau der alte Sehnentransport. Die Hüllen und Restklassen waren ebenfalls einzeln verfügbar. Neu dokumentiert ist die leere gemeinsame Projektion mit positiven Teilzeugen. Bei Zulassung aller exakten Anfangsschritte oder beider exakter Wege mit gemeinsamem y wird die Zusatzprüfung logisch impliziert. K1 erklärt, weshalb ohne Zustandsidentifikation die gemeinsamen Nullfehler funktionieren. Der frühere Test 7 und 23 am Schnitt des 200er-Wortes zählt eine andere Relaxation. Die Ergebnisse dürfen nicht addiert werden.
