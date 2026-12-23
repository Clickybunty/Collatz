# S02 · Gemeinsamer Nenner und Kern

Für ein periodisch fortgesetztes positives Wort der Länge k>0 schreiben wir Sᵢ für die Summe vor i, A=Sₖ, B=Σᵢ₌₀…ₖ₋₁ 3^(k−1−i)2^Sᵢ und D=2^A−3^k. Index i bezeichnet Linksrotation um i. Außer bei ausdrücklich vorzeichenbehafteten Identitäten ist D>0 erforderlich.

Der erste Summand erzwingt Ungeradheit, der letzte Dreierfreiheit. Auch D ist zu sechs teilerfremd. Verkettung liefert 3Bᵢ+D=2^aᵢ Bᵢ₊₁. Für jeden Divisor von D sind beide Multiplikatoren Einheiten. Daher sind g=ggT(Bᵢ,D) und die Nullheit des Restes invariant. q=D/g ist eins genau bei Teilbarkeit, sonst mindestens fünf. Vgl. Grain.shift, units, gcdAll, residue, one und minimumQ.

C(0)=0 per Konvention. Für x>0 entferne jeweils eine Zwei, sonst eine Drei, bis keine mehr teilt. Jeder Schritt verkleinert x, also reichen x Schritte. Eindeutige Primfaktorzerlegung identifiziert das Ergebnis mit x/(2^v₂ 3^v₃). Es ist positiv, teilerfremd zu sechs, idempotent und multiplikativ. Für b teilerfremd zu sechs gilt b|x genau bei b|C(x), da jeder Schritt eine Einheit modulo b entfernt. Diff.normal, strip und More.coreUnits, idem, coreMul beweisen diese Eigenschaften direkt am Algorithmus.

Für positive ungerade n gilt ggT(n,3n+1)=1 und damit ggT(n,U(n))=1. Modulo drei bleibt nach der Division eine Einheit. Die Striktheit von 4n−(3n+1)=n−1 für n>1 kontrolliert keine spätere Rückkehr früherer Primfaktoren.
