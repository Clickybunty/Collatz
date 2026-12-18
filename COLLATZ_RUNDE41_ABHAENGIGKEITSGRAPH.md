# Abhängigkeitsgraph nach Runde 41

[Maschinenlesbarer Graph](research/round41/dependencies.json) · [Inventar](formal/lean/INVENTORY41.tsv) · [Vorstand Runde 40](COLLATZ_RUNDE40_ABHAENGIGKEITSGRAPH.md). 3853 erreichbare geordnete Satzpaare, Breite 418 im ausgewerteten Abhängigkeitsgraphen. Dies misst keine logische Unabhängigkeit.

~~~text
Bridge39.classicalIff + wordIff → finiteIff / permIff → targets
Cycle + skalierte Schrittgleichung → dichotomy
thirds + unit → Kapazität ≤ ℓ/3
Matveev23 + binaryCut + compare → bitCut → firstLength
firstLength + dichotomy + min7000 → cycleFirst
Präfixgrenzen → sharp / pair / peakBound → lokale Blöcke
lossTotal + Fensterzählung (Papier) → Injektivitätsabschlag
Präfixboxen + Längenbarriere → bandHeight → fromBoxes
fromBoxes + supportCycle + Minimumsrotation + R39.target → supportTarget
Euler + Einserpfad → downReturn → noMono
~~~

Die Pfeile beschreiben die mathematischen Wege, der JSON-Graph enthält die tatsächlichen Lean-Abhängigkeiten. Die Suchdaten ergänzen die mathematische Hülle unabhängig vom formalen Satzbestand. Die historische Löschung der allgemeinen Graphdatei bleibt unverändert.
