# Gegenmodelle und Grenzen der Ausschlüsse

## F · Beide kurzen Randvertreter können gleich sein

Ein besonders naheliegender Beweisversuch nach logBarrier ist die Behauptung, dass die beiden einzelnen kurzen Lösungen der Randkongruenzen niemals übereinstimmen können. [collision39.py](collision39.py) liefert bei $N=7279,\ k=306,\ A=485,\ h=38$ einen [vollständigen Gegenzeugen](research/round39/collision.json) zu dieser Aussage.

Der vordere Rand hat Summe 59 und endet bei 17063. Der hintere hat Summe 91 und beginnt bei 13340496662713. Beide liefern genau den kleinsten Rest 7279 in den Moduln $2^{59}$ und $3^{38}$. Alle identifizierten Randwerte sind verschieden, dreierfrei, ungerade und oberhalb des Minimums außer am Minimum selbst. Die Gesamtproduktgrenzen, die binäre Schranke und die grobe innere Produktklammer für 230 Schritte mit Summe 335 gelten. Die Mitte aus 125 Einsen und 105 Zweien macht das Wort primitiv. Ihre dritte verlangte Tiefe ist bereits falsch. Der reale Weg steigt im 48. U-Schritt auf 961 ab. Somit scheitert die reine Randtrennung, während der Zyklusausschluss für diesen Kandidaten direkt gelingt.

## F · Verpflichtende Negativkontrollen

[Memory37](formal/lean/CollatzFormal/Memory37.lean) enthält mit notM und sides die erneut im Build erfassten Belege. Bei 29 bilden zwei verschiedene Geschichten eine Lücke, die eine gemeinsame Hülle verdeckt. Bei 46 trifft selbst ein einzelnes Wortintervall das Ziel. Weder ein hinreichend langes gemeinsames Suffix noch die Vereinigung freier Produktintervalle entscheidet alle Fälle. Diese Beispiele werden nicht zu Positivzeugen gemeinsamer Belegungen umgedeutet.

* Die [17 Wörter](COLLATZ_RUNDE39_PRIMFAKTORBILANZEN.md) widerlegen den Schluss von erfüllbaren Einzelbilanzen auf gemeinsame Erfüllbarkeit. Zeile 11 übersteht sogar jedes Tripel der untersuchten einzelnen Schichtbedingungen.
* Die [Gegenfamilie](COLLATZ_RUNDE39_EIGENE_ANSATZE.md) widerlegt universelle Trennung durch fest gewählte Primzahlen, feste modulare Momente, exakte additive Masse, beidseitige Produktzeugen und beliebig vorgeschriebene, aber zahlenmäßig beschränkte exakte Kanten ohne V2-Höhen.
* Das unbeschränkte freie Listenmodell widerlegt eine absolute Konstantenschranke für minimale Primkonflikte im freien Modell. Ob vollständige V2-Listen dieselbe Erscheinung zeigen, ist offen.

Keines dieser Gegenmodelle ist ein zusätzlicher ganzzahliger Zyklus oder ein Gegenmodell zu H, H2 oder H3.
