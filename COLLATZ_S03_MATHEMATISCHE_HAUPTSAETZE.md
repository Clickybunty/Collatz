# S03 · Voraussetzungen und Ergebnisse

Für ein nichtleeres periodisch gelesenes Wort positiver Tiefen sei Sⱼ die Summe vor j und A=Sₖ. B=Σⱼ<k 3^(k−1−j)2^Sⱼ. Bᵢ ist der Zähler nach Linksrotation. D=2^A−3^k wird vor jedem Größenvergleich in ℤ bestimmt. Die folgenden Ausschlüsse verlangen D>0. In Lean transferiert Grain.castD bei positiver natürlicher Differenz. Grain.shift und der neue gewichtete Transport benötigen keine Positivität von D.

**Reduktion.** Die Verkettung gibt 2^aᵢ Bᵢ₊₁=3Bᵢ+D. Wegen ggT(D,6)=1 bleibt g=ggT(Bᵢ,D) konstant. Bei positivem D ist q=D/g entweder eins oder mindestens fünf. D|B liefert durch Division positive ungerade Zustände, weil alle Bᵢ ungerade sind. Jede Kante hat die exakte Zweierbewertung. Die Umkehrung liefert die affine Schließung. Bei B>D kann kein Zustand eins sein, denn U(1)=1. Wiederholung multipliziert B und D mit demselben positiven geometrischen Faktor, ändert also q nicht. Die kürzeste Rückkehr liefert paarweise verschiedene Quellen und ein primitives Wort. Grain.T1 und T2 behandeln die Existenz und das klassische Zyklusziel. B=D entspricht nur dem konstanten Zweierwort. B<D schließt Teilbarkeit wegen B>0 aus.

**Drei Ergebnisse mit verschiedenen Voraussetzungen.**

1. Für jede endliche ganzzahlige Form L ist bei D|B ihr positiver bereinigter Kern ein Vielfaches mD mit m≡1 oder 5 modulo sechs. Das neue [Intervallkriterium](COLLATZ_S03_MULTIPLIKATORINTERVALLE.md) betrifft genau solche Werte.
2. Beim Dreischrittmuster 2,1,2 gilt am Anfang der Eins für den reduzierten Zähler z die Kongruenz z+5q≡0 modulo 48. Liegt z/q in (24,29), folgt q≥11. Die [Blockfamilie](COLLATZ_S03_UNENDLICHE_FAMILIEN.md) sichert die Hülle aus dem Wort unabhängig von D|B.
3. Am neuen [306er-Wort](s03/candidate.json) liegt jedes positive Paar- und Dreierminimum über 5D. Die gemeinsame Überdeckung durch diese zwei endlichen Tests scheitert. Eine Viererform genügt dort.

Ein positives Resultat zu einer ausgewählten Form ersetzt keinen Existenzsatz für alle Wörter. Unbeschränkte Bahnen und Einzugsgebiete sind von keiner der drei Aussagen entschieden.
