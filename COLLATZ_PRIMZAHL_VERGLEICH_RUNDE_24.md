# Primzahlen als Startwerte und als Ziele

## Feste Masken (A)

Für $r\ge1$ ist $a(x)=r$ genau dann, wenn $x\equiv(2^r-1)3^{-1}\pmod{2^{r+1}}$. Die Klasse ist ungerade. Nach dem [Primzahlsatz für arithmetische Progressionen, Harvard Math 229](https://abel.math.harvard.edu/~elkies/M229.26/index.html) hat jede reduzierte Klasse bei **festem** Modul m den relativen Primzahlanteil $1/\varphi_{\rm Euler}(m)$. Daher
$$
\lim_{X\to\infty}\frac{\#\{2<p\le X:\ p\ {\rm prim},\ a(p)=r\}}{\pi(X)-1}=2^{-r}.
$$
Dasselbe Argument gibt für jedes feste Wort die Wahrscheinlichkeit $2^{-S}$, weil nur eine ungerade Startklasse erforderlich ist. Das Produkt der Einzelfaktoren betrifft den zufälligen Start mit primem Anfang. Es verlangt keine weiteren primen Zustände. Für ungerade zusammengesetzte Zahlen folgt der gleiche Grenzwert durch Abziehen der $o(X)$ Primzahlen von allen ungeraden Zahlen und Entfernen der 1. Es folgt weder Gleichverteilung bei beliebig mitwachsendem Modul noch eine zeitliche Häufigkeit auf einer Einzelbahn.

## Exakte Klassifikation

Für festes r und kleinstes positives Restglied u sind alle Paare
$$
(x,y)=(u+2^{r+1}t,\ (3u+1)/2^r+6t),\quad t\ge0.
$$
Der Zielrest ist 1 modulo 6 bei geradem r und 5 bei ungeradem r. In beiden Spalten bedeutet P einen Wert mindestens 2 ohne Primteiler bis einschließlich seiner Quadratwurzel, C einen Wert über 1 mit solchem Teiler. Damit sind PP, PC, CP und CC exakt durch zwei endliche Teilertests entschieden. Beispiele sind 7→11 (PP), 23→35 (PC), 9→7 (CP) und 33→25 (CC). Die 1 steht separat, etwa 5→1.

Für ein Wort der Gesamttiefe S sind die Zwischenwerte $x_j(t)=x_j(0)+3^j2^{S+1-S_j}t$. Jeder geforderte Primzustand vermeidet für jede Primzahl $q>3$ genau einen t-Rest modulo q, außer wenn der Wert selbst q ist. Für 3 wird nur der Anfang gesiebt, für 2 ist alles ungerade. Dies liefert einen exakten Kettentest mit endlicher Teilerschranke je konkretem t. Es gibt hier sogar keine vollständige lokale Überdeckung durch die verbotenen Reste für q größer als 3, sofern die Anzahl geforderter Zustände kleiner als q ist. Bei längeren Wörtern muss man die Vereinigung prüfen. Beispiel für eine zusätzliche Bedingung bei vier Einsenschritten und fünf Primwerten über 5: $x_j+1\equiv(3/2)^j(x_0+1)\bmod5$. Der Faktor ist −1 modulo 5, also sind $x_0\equiv0,3\bmod5$ ausgeschlossen (bereits für zwei Primwerte). Das ist keine einfache Zweiermaske. Gleichzeitige Primalität zweier Linearformen folgt nicht aus dem verwendeten Primzahlsatz.

## Ein ausgeschlossener Primzahlanschluss (A, Restüberdeckung F)

Die lokal zulässigen Blöcke **12 | 112122** haben zusammen die Startklasse 2651 modulo 8192. Die neun Zustände lauten für ganzzahliges t ab 0 jeweils u + mt. Durch Einsetzen in die acht Schrittgleichungen lässt sich die Tabelle direkt prüfen.

| j | u | m | t modulo 5 mit zusammengesetztem Wert durch Faktor 5 |
|---|---:|---:|---:|
|0|2651|8192|2|
|1|3977|12288|1|
|2|2983|9216|2|
|3|4475|13824|0|
|4|6713|20736|2|
|5|5035|15552|0|
|6|7553|23328|4|
|7|5665|17496|0|
|8|4249|13122|3|

Die Zeilen 0, 1, 3, 6 und 8 decken alle fünf Reste ab. Alle Werte sind größer als 5. Folglich enthält jede Realisierung mindestens eine zusammengesetzte Zahl. Die Aussage gilt auch ohne Annahme einer Flucht. Im Gegensatz dazu besitzt das Wort 12 etwa die Primkette 11→17→13.

## Messung bis 100 000

Alle ungeraden Starts ab 3, Ziele dürfen außerhalb des Fensters liegen. Die Zeile 12 ist eine Teilmenge von Tiefe 1. Gezählt wird dort die erste Kante bei bekanntem Zweischrittpräfix.

| Bedingung | PP | PC | CP | CC | Ziel 1 |
|---|---:|---:|---:|---:|---:|
| alle |2620|6970|12338|28063|8|
| Tiefe 1 |1227|3581|5713|14479|0|
| Tiefe 2 |619|1765|3062|7053|0|
| Tiefe 3 |351|848|1643|3408|0|
| Präfix 12 |308|893|1427|3622|0|

Von 9591 ungeraden Primstarts haben 4808 Tiefe 1, von 40408 zusammengesetzten 20192. Bei Tiefe 1 treffen 25,52 % der Primstarts wieder eine Primzahl, bei 12 sind es 25,65 %, bei Tiefe 3 rund 29,27 %. Die Zielgrößen ändern sich mit r. Daraus folgt keine Wachstumsursache. Die längste anfängliche Primkette umfasst 12 Werte. [Ketten](research/visualizations/round24/chains.csv) · [Übergänge](research/visualizations/round24/transitions.csv) · [Höhenvergleich](COLLATZ_MUSTER_VALIDIERUNG_RUNDE_24.md)
