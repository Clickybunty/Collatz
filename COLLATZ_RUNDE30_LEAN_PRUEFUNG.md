# Runde 30 · Lean-Prüfbericht

**LEAN-VERIFIZIERT.** Lean 4.36.0, Projektverzeichnis formal/lean, lake build erfolgreich (8171 Jobs). Danach lake env lean Audit30.lean erfolgreich. [Auditdatei](formal/lean/Audit30.lean) und [alle exakten Typen und Axiome](formal/lean/AXIOMS30.txt). Die 19 neuen Theoreme verwenden höchstens propext, Classical.choice und Quot.sound. descent verwendet keine Axiome. Es gibt keine neuen Axiome, kein sorry, kein native_decide und kein externes Berechnungsorakel. Die Buildwarnung zum Import der Mathlib-Datei Log.Deriv betrifft das Modulsystem. Im ersten Entwicklungsversuch für widthTen reichte omega allein nicht aus. Die bewiesene Reduktion auf $a=1,3$, $b=1$, $d=7,9$ beseitigt das Problem.

Alle Namen stehen im Namensraum Collatz.R30. C bezeichnet [Cycle w](formal/lean/CollatzFormal/Definitions.lean), X ergänzt globale Extrema an u,v. Für die numerischen Hilfssätze gelten genau die Ungleichungen im verlinkten Typenprotokoll.

## [ShiftRuns](formal/lean/CollatzFormal/ShiftRuns.lean)

| Name | Aussage mit Voraussetzungen | Kern des Beweises |
|---|---|---|
| terminal | Ganze Schrittgleichungen mit Exponenten $a<b$, Nachfolger an a ungerade. $y-x=2^an$ mit n ungerade. | Teilerfremdheit zu 3, Parität |
| runFactor | $2^{a_i}D_{i+1}=3D_i$ für $i<L$ und $D_L=2^mz$ mit z ungerade. Gemeinsamer ungerader Faktor für alle i bis L. | Präfixinduktion, Teilerfremdheit der Potenzen |
| orbitZero | Ganze Werteliste mit $x(b+lt)=x(b)$. Die l Differenzen summieren sich zu null. | sum_range_sub |
| cycleRun | C, ab b und b+t genau L gemeinsame Tiefen und dann verschiedene. Vorzeichenbehaftete Formel aus [P1](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md). | terminal, runFactor, C.step, C.odd |
| coupled | Geschlossene Aufzählung und lineare Darstellung jeder einzelnen Differenz. Gruppierte Zeilensumme null mit denselben Faktoren. | orbitZero, Summenvertauschung |
| widthEight | Drei negative Faktoren in der angegebenen Achterzeile, die beiden übrigen Beiträge jeweils höchstens W. $W\ge34$. | omega |
| intervalCap | Endwert höchstens Startwert plus W, jede Differenz mindestens der übergebene Koeffizient. Koeffizientensumme höchstens W. | Teleskopieren |
| widthTen | Fünf positive ungerade ganze Faktoren, beide Zeilen aus P1 und die fünf Einzelgrenzen. $W\ge88$. | Fallzerlegung und omega |

## [Three](formal/lean/CollatzFormal/Three.lean)

| Name | Aussage mit Voraussetzungen | Kern des Beweises |
|---|---|---|
| descent | Für alle $i<225$ fällt die gewöhnliche Bahn ab $4i+3$ im Test mit 200 Stufen unter den Start. | decide +kernel |
| min900 | C und globales Minimum an u. $900\le x_u$. | descent, Cycle.minimum, Induktion über gewöhnliche Schritte |
| farey | $rq=ps+1$, $k<q+s$, $pk<qA$. Dann $rk\le sA$. | Ganzzahlige Determinante |
| logs | Beidseitige Schranken für alpha aus [P3](COLLATZ_RUNDE30_P3_LEAN_ABSCHLUSS.md). | abs_log_sub_add_sum_range_le, norm_num |
| compare | Positive Nenner und Schranke B, $0<A-k\alpha<k/N$, Farey-Voraussetzungen und $\alpha$ im angegebenen Teilintervall. Dann $N<B$. | farey, Ordnungsarithmetik |
| kappaLimit | Projektkonstante $\kappa\le10^{10}$. | Matveev.CReal, rpow, Logarithmusgrenzen |
| powerLimit | Positive D,N, $l\ge10$, $4N\le M$, $2E\le3D$, Produktvergleich mit Exponenten $l+2,2$. Widerspruch. | Induktion über Potenzen |
| tightScalar | $D>0,E>D,N\ge900,k\ge41,M\ge2N+3$, drei Ungleichungen aus P3. $4M<9N+5$. | powerLimit, Polynomabschätzungen |
| caps | Vorige Größenbedingungen, enge Breite, $\delta\ge4779$ und abgeschwächte gewichtete Verlustschranke. $E\le2D,z\le10$. | Multiplikation positiver Ungleichungen |
| lengthCut | Positive k,N, $k\le12(\lfloor\log_3 N\rfloor+2)$ und logarithmische N-Grenze. $k<10^{16}$. | kappaLimit, Tangentenabschätzung |
| cycleThree | X allein. Mindestens drei Elemente in R29.hits w u v. | Obige Hilfssätze, R28.cycleTwo, R29.weightL, density, cyclicProduct, lengthL, narrowResidue, narrowMinimumClass, smallE, lengthBound |

**Geltungsgrenzen.** cycleThree ist vollständig zusammengesetzt. Für P1 sind die Auswahl der maximalen Läufe, die Zerlegung nach ggT, die Erzeugung der Beispielmatrizen und die Schärfe durch konkrete Belegungen separat mathematisch geprüft. Die unendliche Familie, die Profilbilanz, der Nennervergleich und die Schnittgraphanalyse sind keine Lean-Gesamtsätze. Das [Python-Programm](pruefe_runde30.py) dient nur den konkreten Wortkontrollen.
