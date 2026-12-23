# S02 · Die Reichweite des formalen Transfers

Bei kontrahierenden Blöcken ist die nächste Grenze eine konvexe Kombination aus voriger Grenze und lokalem Fixpunkt f=c/b in gekürzter Form. Das kleinste Ziel kann nicht unter allen Fixpunkten liegen, das größte nicht darüber. Daher liegen sämtliche Grenzen p/q in einem Intervall der Länge R aus den Blockfixpunkten.

Bei h aufeinanderfolgenden gleichen Blöcken und s=2^A₀, r=3^l setze xᵢ=bpᵢ−qc. Dann s xᵢ₊₁=r xᵢ. Alle xᵢ sind gerade, da Blockzähler und s−r ungerade sind. x₀=0 würde eine kürzere Rückkehr ergeben, ausgeschlossen bei primitivem Wort und echtem Teilblock. Also 2s^h≤|x₀|≤qbR. Bei gemeinsamen s,r gilt b≤s−r und R=(max Cⱼ−min Cⱼ)/(s−r). Für h=2 folgt q(max Cⱼ−min Cⱼ)≥2s².

More.block beweist den unteren Vergleich aus der Rekursion und den expliziten lokalen Voraussetzungen. blockBound verbindet ihn mit einer gegebenen Hülle R/den in ganzzahliger Schreibweise (den>0 für die Interpretation). Die globale Konstruktion der Hülle und Nichtnullheit aus der primitiven Zerlegung bleiben Papierbeweise.

Für X=(1,1,3), Y=(2) liefert More.family aus den einzelnen Tiefen D=4·32^m−3·27^m und 5B−19D=−14·32^m sowie Nichtteilbarkeit. Da D ungerade, teilt g die sieben. Genau bei 7|D teilt sieben auch B, denn fünf ist invertierbar. Modulo sieben gilt 32/27=3 und 3/4=−1. Die Potenzen von drei sind 1,3,2,6,4,5 periodisch. Daher g=7 genau für m≡3 mod 6, sonst eins. D≥32^m liefert 7q≥32^m. Klassifikation und letzte Abschätzung sind hier mathematisch abgeleitet.
