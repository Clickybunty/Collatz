# Widerspruchsmatrix · Gleiche Variablen in jeder Zeile

|Hintergrund|Gemeinsame Forderung|Folge|Klasse|
|---|---|---|---|
|N>1, ungerade|erste Tiefe ≥2, Minimum|sofortiger Abstieg|A, deepLoss|
|echter Cycle|$k\le10\,\mathrm{bitlength}(N)$|Längenwiderspruch|A, logBarrier|
|verschiedene ungerade Enden|ganzzahlige Drehung|unmöglich|A, phaseZero|
|alle lokalen Verluste positiv|exakte Drehung ohne Ganzzahligkeit der Zustände|möglich bei 19/5|F für Vorzeichenargument|
|N=7279, Wort 306|V2-Band 40 und Tiefenklasse mit Vorgeschichte|leere Zeile|D|
|R39 Zeile 9|229 und 841 als getrennte Schichten|lokaler Zweierkonflikt|A im geprüften Modell|
|33 Gitter bei 46|alle Resthäufigkeiten modulo 81|positives Potential|A auf Lean-Gittern|
|gemeinsame H3-Wahl|Höhen, Bildrestabdeckung und ClassicalGoal|unvereinbar|B, abstrakter Kern A|
|freier einzelner Platz unten|5, 7 und 11 gleichzeitig|minimaler Dreierkonflikt|B/D|
|dreierfreier Start, Tiefe eins|$S<K$ für alle|559 gegen 501|F mit A-Zertifikat|

## Ein paarweise erfüllbares System

Belege einen Platz mit $x\in\{2267,3455,755\}$. Alle liegen in derselben Klasse 107 modulo 108, also Tiefe eins und Vergangenheit 111 modulo 27 (die dreifache inverse Einserabbildung verlangt $27\mid x+1$). Fordere für p=5,7,11 jeweils $U(x)\equiv13\bmod p$. Die Bilder sind 3401, 5183, 1133. Ihre Differenzen zu 13 sind 3388, 5170, 1120. Jede Zeile verfehlt genau die jeweils genannte Primzahl in dieser Reihenfolge. Somit ist jedes Paar erfüllbar, das Tripel nicht. [Rechenkontrolle](research40.py). Die Minimalität gilt auf dieser fest vorgegebenen Dreierliste. Die drei Werte sind keine vollständige V2-Progression. Hier werden lokale Treffer geprüft, keine globalen Häufigkeitsbilanzen.

Ein gemeinsamer Widerspruch mit ClassicalGoal als zusätzlicher Prämisse beweist ClassicalGoal nicht. Auch erfüllen die gelockerten Gegenmodelle nicht alle Spalten gleichzeitig. Eine universelle unvereinbare Gruppe von ausschließlich notwendigen Zyklusbedingungen ist unbekannt.
