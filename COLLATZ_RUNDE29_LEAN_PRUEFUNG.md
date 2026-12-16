# Runde 29 · Lean-Prüfung

**LEAN-VERIFIZIERT** sind die nachstehenden 13 Sätze in [Collatz.R29](formal/lean/CollatzFormal/Neutral.lean). [Audit29](formal/lean/Audit29.lean) importiert das Hauptmodul und gibt jeden Typ und seine Axiome aus. [Vollständiges Protokoll](formal/lean/AXIOMS29.txt). Lokaler Lauf im Verzeichnis formal/lean mit Lean 4.36.0, lake build erfolgreich (8167 Jobs), lake env lean Audit29.lean mit Exitcode 0. Vorhandene Warnungen etwa in Blocks und PairBound betreffen ältere Module. Jeder neue Satz meldet nur propext, Classical.choice und Quot.sound. Kein sorryAx, keine neuen Axiome oder Platzhalter.

C bezeichnet Cycle w gemäß [Definitions](formal/lean/CollatzFormal/Definitions.lean), also k>1, positive periodische Tiefen, ungerade periodische Zustände über 1 mit exakter Schrittgleichung und Injektivität in der ersten Periode. X ergänzt die globalen Extrema an u und v. Die Filter hits und losses laufen über range k und vergleichen Präfixsummen direkt ohne natürliche Subtraktion. Die Symbole folgen [P1](COLLATZ_RUNDE29_P1_E08.md).

| Satz | Voraussetzungen und kompilierte Aussage | Wesentliche Abhängigkeiten |
|---|---|---|
| orbit | C, beliebige i,j. j Iterationen von U ergeben den Wert an i+j. | uniqueStep |
| neutralGap | X, t+b<k, alle Stellen t bis t+b neutral. Breite mindestens $2\cdot3^b$. | orbit, repeatGap, J06 |
| lengthL | X, natürliche b, Breite kleiner als $2\cdot3^b$. $k\le(h+z)(b+1)$. | neutralGap, card_biUnion_le |
| signed | Word, beliebige u,v. $B_v+\sum_Z T_u\le2B_u+\sum_J T_v$. | weighted, sum_filter |
| path | C, i,j beliebig. Affine offene Schrittgleichung. | openPath |
| close | C, beliebiger Start i. $B_i=Gx_i$ für k Schritte. | path, rotS |
| weightL | X. $(3N+1)(MG\delta+zcN)\le hEM^2$. | signed, path, close, R28.suffixCap, J06 |
| rotProduct | C, beliebiger Start. Das volle Zustandsprodukt bleibt gleich. | Periodizität, Produktkürzung |
| prefixCap | C, $j\le k$. $3^{k-j}2^{S_i(j)}x_{i+j}\le Ex_i$. | Schrittgleichung, rotS |
| shiftCompare | C, $j<k$, kein Treffer. $Dx_v x_{u+j}\le2Ex_u x_{v+j}$. | path, prefixCap |
| cyclicProduct | X. $(DM)^{k-h}N^h\le(2EN)^{k-h}M^h$. | shiftCompare, rotProduct, prod_sdiff |
| density | X. $k\delta(3N+1)\le hM(3M+k)$. | weightL, weighted, path, close |
| segmentWidth | Nat, $x<y,p>0,2pF\mid y-x,pj+ax=pi+ay,y\le x+W,j\le i+W$. Dann $2\max(p,a)F\le W$. | Nat-Teilbarkeit und Kürzung |

**Grenzen der Verifikation.** Die Herleitung der Teilbarkeit für segmentWidth verwendet separat R28.segmentDiv. Das Zwischenmaximum, die Form mit $2^z$, logarithmische Umrechnungen, die reelle Wachstumsabschätzung, der Schnittgraph und die vollständige Zusammensetzung zum Satz $h\ge3$ wurden nicht in Lean formalisiert. Insbesondere gibt es keinen Lean-Satz cycleThree. Das [exakte Prüfprogramm](pruefe_runde29.py) läuft separat im Projektstamm mit python pruefe_runde29.py und prüft rationale Intervalle, endliche Abstiege und beide Tabellenwege. Seine Korrektheit ist kein Ergebnis der Axiomprüfung.
