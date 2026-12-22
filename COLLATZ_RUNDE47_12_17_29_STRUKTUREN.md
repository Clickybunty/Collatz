# P2 · Erster virtueller Treffer

Notation wie [P1](COLLATZ_RUNDE47_ZERLEGUNG.md). R=3+1/20000. Bei Bandenden müssen 3^d<λ2^s und 2^s≤λR^d gelten. Bis d=29 genügt 0≤s≤48. Durch ganzzahlige Vergleiche bleiben 12/19, 17/27, 24/38, 29/46. Der Vergleich mit 19 Halbierungen bei 12 liegt bereits in [N,2N), weil 3^12>2^19 und λR^12<2^20. Nach einem Fehlschlag ist er über λN. Ein weiterer 12er mit 19 erhöht wieder und bleibt unter 2N wegen λR^24<2^39. Damit entfällt 24. Nach dem verfehlten 12er führen 17 Schritte mit 27 effektiven Halbierungen sicher ins Band, da λ3^17>2^27 und R^29<2^46. Eindeutigkeit der Reduktion rechtfertigt die gewählten Exponenten. Diese Tests gelten sogar für alle λ von 1,05 bis 1,051 durch Monotonie und die beiden Randtests in tools47/returns.py. Die Phasenzahlen für das breitere Band sind separat zu prüfen.

## Anschlüsse bei N≥4 Millionen

Schreibe A, B, C hier lokal für 12, 17, 29. A wächst, B und C schrumpfen, auch mit den additiven Beiträgen. Für jeden Buchstaben sei [g,j]=[3^d,R₀^d]/2^s mit R₀=3+1/4000000. Transportiere das Startintervall [l,h] in Einheiten N. Bei A muss h auf höchstens λ/g_A gekappt, bei B l auf mindestens 1/j_B erhöht werden. C erfordert verfehlte A und B, also Start in [λ/j_A,1/g_B]. Bei B ist der Test exakt in der nötigen Richtung, denn ein Vergleich mit 27 über eins liegt höchstens bei λ und wäre schon ein Treffer. Anschließend schneide [lg,hj] mit [1,λ]. Geschlossene Hüllen erweitern die Auswahl.

Der vollständige Intervallbaum ab C lässt zwischen zwei C nur folgende Wörter übrig (returns.json, Rekursion bricht auf leeren Intervallen ab).

    AA
    AABAAABAAABAAABAA
    AABAAABAAABAAABAAABAA

Somit sind die Abstände der C-Positionen 3,18 oder 22. Jedes B steht einzeln, jeder A-Lauf hat Länge zwei oder drei, vor und nach C stehen genau zwei A. Ein C-freier Kreis scheitert bereits an der positiven c-Schranke in P7. Diese Liste enthält notwendige Muster. Die Verkettung verlangt Weitergabe desselben Intervalls und letztlich derselben exakten Höhe. Für beliebige Vorgaben entscheidet die Rekursion xᵢ₊₁=(3xᵢ+1)/2^aᵢ mit Stufenprüfung und identischem Endwert die Realisierung bei gegebenem N und Tiefenwort. Die Parameteridentität 29=12+17 und 46=19+27 garantiert keinen Zwischenbesuch.

In einem echten Abstand mit cⱼ≥1 gilt rⱼ+1≥1+3(cⱼ−1). Summation ergibt **J≥c−⌊r/3⌋**. Dies verbessert die Beratungsgrenze. J kann bei steigenden Kosten dennoch fallen. Die Anschlussliste ist ganzzahlig reproduziert, außerhalb des Lean-Beweises der Ersttypen.
