# L1 · Von Kanten zur Teilbarkeit

Unter 2^aᵢ xᵢ₊₁=3xᵢ+1 gilt für jedes j≤k

    2^Sⱼ xⱼ = 3^j x₀ + Pⱼ,      Pⱼ₊₁ = 3Pⱼ+2^Sⱼ.

Für j=0 ist dies die Identität. Multiplikation der nächsten Kante mit 2^Sⱼ gibt den Schritt. Ausrollen gibt genau die Definition von B. Multiplikation der Rückkehrbedingung mit 2^A ergibt Dx₀=B, umgekehrt impliziert diese Gleichung bei gegebenen Kanten die Rückkehr. Das Argument gilt auch über den Rationalen und mit negativen Zuständen. Positive x₀ verlangen D>0.

## Abgleich der Konventionen

* [Words.lean](formal/lean/CollatzFormal/Words.lean) enthält weighted, openPath, closure mit ganzzahligem D. Die älteren Register Alt-00 bis Alt-03 und V7–V9 verwenden dieselbe Vorwärtsrichtung. Δ=B−Dx₀ ist 2^A(xₖ−x₀). Bei umgekehrter Subtraktion wechselt das Vorzeichen.
* Jede Eins im verkürzten Paritätsvektor steht an Position Sᵢ ab null. Ihre Gewichtung hat genau k−1−i spätere Dreierschritte. Bei rückwärts aufgelisteten Einspositionen muss auch der Dreierexponent umgekehrt werden. Schon (1,3) und (3,1) haben Zähler 5 bzw. 11.
* R49 One49 und R51 Balance51 trennen offene Reststücke ab. Für die letzten beiden Tiefen a,b gilt 2^(a+b)xₖ=9xₖ₋₂+2^a+3. Daher B=9Pₖ₋₂+2^Sₖ₋₂(2^a+3). Der letzte Exponent b fehlt im Zähler und bleibt im Nenner. Für einen Rest mit d Halbierungen und j ungeraden Schritten gilt dieselbe Verkettung mit 3^j und 2^d.
* R47/48 verwenden einen positiven gemeinsamen Rohnenner. Bei S01 ist er D. Der ggT muss vor einem Vergleich reduzierter Nenner entfernt werden. Bei (1) gilt D=−1, B=1 und der negative Fixpunkt ist −1. Die natürliche Subtraktion würde null melden.
* Die Basisdokumente V01 und V01-B unterscheiden Rückkehr, Minimalität und Primitivität. Die älteren 2025er empirischen Aussagen werden hier nicht als Lemma verwendet. Die Transferdatei ist ein Registerabgleich. Eine lückenlose historische Zeilenrevision aller PDF- und Git-Fassungen ist weiterhin offen.
