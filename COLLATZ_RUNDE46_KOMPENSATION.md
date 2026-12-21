# P9 · Eine gemeinsame Obergrenze für den Umlauf

Seien S₀=B₀=0 und Bᵢ₊₁=3Bᵢ+2^Sᵢ. Dann 2^Sᵢ xᵢ=3^i N+Bᵢ. Insbesondere

    Δ=(2^A−3^k)N−Bₖ=2^A(N−xₖ),
    Bₖ/3^k=(1/3)∑ 2^Sᵢ/3^i,
    1+Bₖ/(3^k N)=∏(1+1/(3xᵢ)).

Bei D≤0 gilt Δ<0. Bei D>0 und Bₖ<DN gilt Δ>0, also Abstieg. Vor dem ersten positiven Koeffizientenschnitt gelten die freie Drittelhülle und die Gitterverluste aus Runde 41. Ab dem Schnitt darf diese Hülle nicht unverändert weiterlaufen. Bei fester realisierter Tiefe ist Δ durch 2^(A+1) teilbar. Die diskrete Mindestabweichung setzt Δ≠0 voraus.

## Rationale Fensterkapazität

In jedem 665er-Fenster ab H=4000000 vergleiche die ganzzahligen Phasen hᵢ aus NIEDRIGBAND. Setze t=1001042869/1000000000 und w=10001/10000. Dann

    t^665<2,  (3+1/H)^665 < w·2^1054,  w∑_{r=0}^{664} t^(−r)<480.

Die drei Vergleiche sind in cert.py exakt verifiziert. Schreibe xᵢ=C·2^(hᵢ/665)·eᵢ mit C dem Fensterstart. Die tatsächlichen Schrittprodukte liefern 1≤eᵢ≤w. Ordne nach h aufsteigend. Der Rang r ab null übersteigt die kleinste Phase um mindestens r, weil alle Phasen verschieden sind. Damit x am Rang r ≥N t^r/w, falls alle Quellen ≥N≥H. Dies benötigt keine zeitliche Sortierung der Höhen. Aufsummieren und zyklisches Mitteln liefert

    ∑_{i<k} 1/xᵢ < 480k/(665N),
    A log 2−k log 3 < 480k/(1995N).

Die zweite Zeile verlangt Schließung. Gegenüber der freien Schranke k/(3N) sinkt die Kapazität durch den Faktor 480/665. Ist 480k<1995N, folgt aus exp(u)≤1/(1−u) für 0≤u<1 der rein rationale Ausschluss bei (1995N−480k)2^A ≥1995N·3^k. Ein Wort mit k Quellen ≥N unter dieser Bedingung hat Δ>0, sofern die Fensterabschätzung auf seine Quellen anwendbar ist. Für ein offenes Wort fehlen zyklische Fenster. Dann ersetze 480k/665 durch 480 floor(k/665)+min(480,k mod 665). Das kürzere Endfenster verwendet dieselbe Rangrechnung oder die triviale Grenze. Bei Rest null gilt die strikte Grenze durch die vollen Blöcke, sonst ist die Exponentialabschätzung bei positivem Argument strikt.

## Gemeinsame Belegung

Für die sortierten Umlaufquellen yᵢ ab null verknüpfe die Ränge von lowRank und gridHeight unter deren jeweiligen Voraussetzungen mit folgenden Untergrenzen. Sei rᵢ der i-te Z-Wert ab N und H₁=floor(21N/20)+1. Dann yᵢ≥min(rᵢ,H₁) und yᵢ≥H₁ für i≥m, insbesondere ab floor(47k/665). Maximieren je Rang und daraus das Korrekturprodukt nach oben abschätzen. Dieser Schritt ist bei einem niedrigen freien Rang N+2 strikt stärker, weil g≥4. Das beweist keinen strikten Gewinn gegenüber jeder Kombination alter Schranken.

Für bekannte Besuche sind je Zeitposition Wert, Vorgänger und erzwungene Folgebilder genau einmal zu reservieren. Verschiedene Positionen beanspruchen verschiedene Werte. Bei jeder Anzahl s ungerader Schritte müssen auch die ungeraden Teile der Kurzschrittbilder verschieden sein, da U^s eine Permutation ist. Damit können die Schalenkapazitäten aus [Runde 42](COLLATZ_RUNDE42_KOMPENSATION.md) um die tatsächlich belegten Plätze vermindert werden. Um einen unbekannten Pfad zu testen, maximiere die Restmasse über alle Verträglichkeiten oder eine nachweisliche Obermenge. Verwende das Minimum aus der Fenstergrenze, dem Rangprodukt, der endlichen neunten Potenzschranke und der Schalenhülle. Die Faserdichte 9/32 führt zu 3/32 nur asymptotisch. Vorzeichen, Momententransport, Drittelfehler und Produkt sind am selben Pfad auszuwerten. Sie sind keine summierbaren unabhängigen Verluste.

Die Lücke D ist bei festem (k,A) unveränderlich. Die Schranken verwerfen Paare oder Belegungen. Der Beweis einer einheitlich zu kleinen gemeinsamen Kapazität für alle Paare fehlt.
