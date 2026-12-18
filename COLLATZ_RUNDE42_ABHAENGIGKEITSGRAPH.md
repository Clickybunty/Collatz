# Abhängigkeitsgraph nach Runde 42

[Maschinenlesbarer Graph](research/round42/dependencies.json) · [Inventar](formal/lean/INVENTORY42.tsv) · [Stand 41](COLLATZ_RUNDE41_ABHAENGIGKEITSGRAPH.md). Der Audit ermittelt 4342 erreichbare gerichtete Satzpaare und Breite 443. Diese Angaben messen keine mathematische Unabhängigkeit.

~~~text
stage → level → reach → cover
stable + expand → oddAlong → joinIff / minimum
maskIff → inverseWord → certificate
bandStep + excess → barrier → noShortJoin
initial + oddMultiple + noShortJoin → unbounded
shortEq + sameCode + smallRoot → codeInj → mass
addBound + mass → shell → aggregate → lengthFree → cycleComp
shortPath + oddSlot → distinctImage → finitePath → finiteComp
distinctImage + lengthFree → freeCap → growthJumps angewandt → jumps
jumps + classicalIff + joinIff → splitFull → inverseSplit
ratioShift → orderSpan → spread / equalSpan → pack
pack + topCell → windows → price mit lossTotal
logBudget + Kehrwertmasse ≤ 2 → uniquePower
~~~

Die Darstellung zeigt Argumentgruppen. Der JSON-Graph enthält die tatsächlichen formalen Abhängigkeiten. Die Schwellenauswertung mit gemeinsam belegten Bildern und die Prüfung der sechs Schritte laufen außerhalb von Lean. Sie sind keine Axiome. Die historische Löschung der früheren allgemeinen Graphdatei bleibt unverändert.
