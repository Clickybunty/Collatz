# Runde 44 · Beweisprüfung und Kandidatenkriterium

**Die Collatz-Vermutung bleibt offen.** Der [neue Lean-Satz](formal/lean/CollatzFormal/Escape44.lean)
formalisiert die zweite Richtung des [Arguments aus Runde 43](COLLATZ_RUNDE43_KANDIDATENMENGEN.md).

## Was E12 aussagt

Ein Kandidat K(j,n) ist eine ungerade Zahl n > 1, für die bis zur Tiefe j
auf beiden Bahnen keine Einmündung eines kleineren ungeraden Starts gefunden wird.
Genau dann, wenn alle positiven Starts 1 erreichen, gibt es für jede Grenze L
eine gemeinsame Stufe j, auf der alle Kandidaten größer als L sind.

Für die neue Richtung liefert die volle Rückkehr über `intersection` zu jeder
Zahl eine Stufe, in der sie fehlt. Für L = 0 genügt Stufe 0. Sind alle Zahlen
bis L in Stufe j ausgeschlossen und fehlt L + 1 in Stufe k, dann bleiben beide
Ausschlüsse in Stufe max(j,k) gültig. Das folgt aus `nested`. Die Gegenrichtung
ist `R43.escape`. Der Beweis setzt kein Minimum einer leeren Menge voraus.
Für nichtleere Stufen entspricht die Aussage dem Wachstum der Minima über
jede feste Grenze. Eine von der vollen Rückkehr unabhängige Begründung
dieses Wachstums fehlt weiterhin.

## Was die Bestandsprüfung abdeckt

Das [Register](COLLATZ_RUNDE44_REGISTER.md) erfasst 82 ausgewählte Aussagen.
Es unterscheidet 40 Einträge mit Lean-Bezug, 26 Papierargumente, acht endliche
Rechnungen und acht offene Ziele nach dem Stand von Runde 43. E12 ist dort
noch als Papierargument erfasst. Der neue Beweis steht separat.

Die folgenden Zahlen beziehen sich ausschließlich auf Git-Stand
`44b2d4fecf9d3252e38db08b1e66d7e7acf49837`. Der neue Satz ist darin nicht mitgezählt.

| Prüfung | Ergebnis |
|---|---|
| [Build](research/round44/build.json) und [Katalog](research/round44/catalog.json) | 79 Module, 764 öffentliche und 20 private Sätze |
| [Axiome](research/round44/axioms.txt) | Alle 784 Protokolle stimmen mit dem Inventar überein. Nur propext, Classical.choice und Quot.sound kommen vor. |
| [Graph](research/round44/graph.json) | 829 Kanten nach transitiver Reduktion ergeben genau die 4.409 Abhängigkeiten aus Runde 43. Eine Kante führt vom Satz zur verwendeten Voraussetzung. |
| [Python-Protokoll](research/round44/replay.json) | 74 erfolgreiche Läufe. Der externe Downloader wurde ausgelassen. Bei pilot37.py änderten sich nur Zeit- und Speicherfelder. |

Die Graphprüfung vergleicht formale Abhängigkeiten. Sie entscheidet weder
über die Richtigkeit der Papierargumente noch über die Vollständigkeit
der informellen Zusammenfassungen. Einige ältere Prüf- und Paketprogramme
liefen auf ihrem jeweiligen historischen Stand. Die Commit-IDs stehen im Protokoll.

## Nachprüfung

Im Projektstamm prüft `python -B audit44.py` die gespeicherten Nachweise und
erzeugt das Register. Für eine Neuerhebung dienen der Reihe nach
`python -B clean44.py`, `python -B catalog44.py` und `python -B replay44.py`.
Der Lean-Neubau erfordert die in der Manifestdatei festgelegten Abhängigkeiten.
Das zusätzliche Lemma lässt sich in `formal/lean` mit
`lake env lean CollatzFormal/Escape44.lean` prüfen, wenn Elimination43 gebaut ist.
