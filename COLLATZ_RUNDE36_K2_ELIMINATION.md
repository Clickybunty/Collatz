# K2 · Ganzzahlige Elimination mit wenigen Grenzen

## Allgemeine Regel

Es seien beliebige positive Tiefen, ein Gitter $x_i=l_i+d_i u_i$ pro Position mit $d_i>0$ und $u_i\in\mathbb Z$ sowie ganze Indexgrenzen gegeben. Geteilte Positionen erhalten dieselbe Spalte. Eine Fehlerzeile hat die Koeffizienten $-3d_i,2^{a_i}d_{i+1}$ und den konstanten Term $2^{a_i}l_{i+1}-3l_i-1$. Bilde Differenzen gebundener Zeilen und die gewünschten Momentsummen. Bringe Konstanten nach rechts. Das ergibt $Au=b$. Keine Vorzeichen werden vorausgesetzt.

Für jede ganze Zeilenkombination p und $m\ge2$ folgt aus $p^\top A\equiv v^\top\bmod m$ die notwendige Bedingung $v^\top u\equiv p^\top b\bmod m$. Die kleinste und größte mögliche linke Seite folgen durch Auswahl des jeweils passenden Intervallendes nach dem Vorzeichen. Verfehlt das Intervall den Rest, ist Null ausgeschlossen. Bei $v=0$ reicht die reine Kongruenz. Allgemeiner darf man nach einzelnen Resten vollständig verzweigen. Die [Lean-Regel modularCut](formal/lean/CollatzFormal/Phase.lean) prüft den aggregierten Divisibilitätsschritt. [seam14 und widePhase](formal/lean/CollatzFormal/Cover36.lean) prüfen konkrete Kombinationen bis zu den Koeffizienten.

Für einfache, offene, gerichtete Collatz-Klassen ohne Höhen existiert immer eine exakte ganzzahlige Fortsetzung. Die aufeinanderfolgenden Zweierbedingungen ergeben eine Startklasse, die Eingangsklasse modulo drei ist frei kombinierbar. Ein hinreichend großer Vertreter vermeidet endlich viele Kollisionen. Damit kann in diesem Grundmodell keine reine Kongruenz alle Nullwege beseitigen. Zusätzliche fixierte Phasen ändern dies. Etwa widerspricht $2u-4v=1$ bereits modulo zwei. Für die errechneten offenen Beispiele sind tatsächlich Grenzen nötig.

## Verfahren und unabhängige Prüfung

[Elimination](elimination_runde36.py) hält $u=u_0+Vz$ mit ganzzahlig freiem z. Anfangs ist V die Einheitsmatrix. Eine neue Zeile wird auf den freien Parametern ausgewertet. Für Koeffizienten a,b setzt man $g=\gcd(a,b)>0$, $ax+by=g$ und kombiniert die beiden Spalten mit $(x,y)$ und $(-b/g,a/g)$. Die Determinante eins erhält das ganze Gitter. Iteration erzeugt eine Pivotzeile mit genau einem von null verschiedenen Koeffizienten. Nichtteilbarkeit verwirft den Zweig, sonst wird dieser Parameter festgelegt. Eine Nullzeile muss rechts null haben. Das ist eine schrittweise Hermite-artige Reduktion ohne Berechnung einer kanonischen Normalform.

Für eine ausgewählte Indexmenge wird nur auf den in der aktuellen Projektion erreichbaren Werten verzweigt. Die übrigen Parameter bleiben frei. Aufsteigende Teilmengengröße und ein Zeuge für jede kleinere Wahl zertifizieren das Minimum an **ganzen Koordinatenintervallen**. Lineare Kombinationen mehrerer Grenzen sind dabei keine einzelne Koordinate.

Eine Smith-Normalform $UAV=S$ würde dieselben Lösbarkeitsbedingungen durch Teilbarkeit der Komponenten von Ub und Nullzeilen liefern. Für wenige Zeilen erspart der direkte Pivot die vollständige Diagonalform. Der [zweite Prüfer](pruefe_kernel36.py) nutzt stattdessen Determinantenteiler. Nach Fixieren der ausgewählten Koordinaten muss die rechte Seite im rationalen Spaltenraum liegen. Auf r unabhängigen Zeilen des Ranges r darf das Anfügen der rechten Seite den ggT der r-Minoren nicht verringern. Das folgt unmittelbar aus Multilinearität für jede ganzzahlige Lösung. Der Prüfer findet für jede geprüfte Fixierung eine Rang- oder Teilbarkeitsverletzung. Für die unteren Minimalitätsgrenzen genügen die gespeicherten ganzzahligen Zeugen.

## Ergebnisse

Nullbasierte Indizes. Bei zwei Fenstern werden die Bindungen je Fenster und zwei Nullsummen verlangt. Die Bindungen über die Naht sind für diesen Widerspruch entbehrlich.

| Daten | Tiefen | minimale Zahl | eine genügende Wahl |
|---|---|---:|---|
| cost_gaplink |1221|2|0,1 oder 1,2|
| cost_strictlink |2112|2|1,3|
| cost_plain |2121|2|1,2|
| cost_strict |1212|2|0,1|
| 14Bplus |3113|2|0,2|
| 20Aplus |2121|2|1,2|
| seam14 |1221/1221|2|1,3|
| seam20 |1221/1313|3|0,1,7|
| seamWide14 |3131/1441|3|1,2,8 oder 1,4,8|
| seamWide20 |1221/1441|3|0,1,8|

Bei 14Achain (1212) und 20Bplus (2112) ist die Nullsumme selbst auf allen Listen möglich. Deshalb ist die Anzahl keine reine Funktion des Tiefenworts. Im separaten Modell mit Anfangshöhe 100000 und drei gerichteten Vertretern pro Stelle genügen bei 12121 ein Intervall, bei 121, 132132, 112211 und 123123 jeweils zwei. 1231 lässt null zu. [Vollständige Zeilen, Basen und Zeugen](research/round36/kernels.json).

Als knappe Beispiele erzwingt cost_plain $u_1-2u_2\equiv35\bmod48$ im Bereich −10 bis 7, cost_gaplink $u_0-2u_1\equiv27\bmod64$ im Bereich −14 bis 9. Die [Nahtfälle](COLLATZ_RUNDE36_K4_RANDKONFLIKTE.md) zeigen, wie aus einer dritten Grenze ein zweistufiges Zertifikat entsteht.
