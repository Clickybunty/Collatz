# Exaktheit der Wortgleichung

Sei k≥1, aᵢ∈ℤ positiv, Sⱼ die Summe vor j. Definiere die Folge zunächst über den Rationalen durch 2^aᵢ xᵢ₊₁=3xᵢ+1. Mit B₀=0 und Bⱼ₊₁=3Bⱼ+2^Sⱼ folgt induktiv

    Bⱼ=Σ_{i<j} 3^(j−1−i)2^Sᵢ,   2^Sⱼ xⱼ=3^jN+Bⱼ.
    A=Sₖ, D=2^A−3^k, Δ=Bₖ−DN=2^A(xₖ−N).

**Suffizienz.** Für positives ganzzahliges N genügt bereits DN=Bₖ für einen wirklichen U-Umlauf. D ist dann positiv, Bₖ und D ungerade. Also ist N ungerade. Jede Zwischenzahl hat gekürzt vorwärts einen Zweierpotenznenner und rückwärts ab xₖ=N wegen xᵢ=(2^aᵢ xᵢ₊₁−1)/3 einen Dreierpotenznenner. Diese sind teilerfremd. Alle Werte sind also ganz, vorwärts positiv, rückwärts ungerade. Das macht jede Bewertung exakt. Alternativ liefert zyklisches Rotieren des Worts einen Offset B' mit 2^a₀ B'=3Bₖ+D. Weil D ungerade ist, bleibt D-Teilbarkeit unter Rotation erhalten. So folgt Integrität auch ohne Zwischenbrüche.

Zusätzlich zu prüfen sind N>1, Wahl der minimalen Rotation und Primitivität. (2,2) bei N=1 erfüllt die Gleichung ohne primitive Länge. Ein kürzeres Rückkehrstück erzwingt Wortwiederholung durch Determinismus. Umgekehrt ist eine Wiederholung eines Blocks nur dann geschlossen, wenn schon der Block schließt, denn seine affine Abbildung ist strikt steigend. Die formale Lösung Bₖ/D ohne Ganzzahligkeit reicht nicht. Für feste k begrenzt 2^A≤(10/3)^k bei N≥3 die Suche. Das gibt keine einheitliche Längenschranke.

## R49–51 im selben Koordinatensystem

Ein Schnitt nach j lässt t=k−j, s=A−Sⱼ und ein neu indiziertes Restwort mit Offset B_R. Dann Bₖ=3^t Bⱼ+2^Sⱼ B_R. Mit R=2^sN−3^t xⱼ gilt Δ=2^Sⱼ(B_R−R). Damit ist R>0 für t>0 bei Rückkehr notwendig. Die R49-Positivität und die R50-Intervalle entscheiden keine innere Gitterlücke. Bei t=0 ist der Offset null, bei t=1 eins. Für t≥2 und letzte Tiefen a,b mit d=s−a−b folgt B_R=9B_M+2^d(2^a+3) und 9x_{k−2}=2^(a+b)N−2^a−3. Bei t=2 ist d=B_M=0. Der letzte Exponent b fehlt im Offset, steckt aber in der Gesamttiefe. Das ist die R51-Spaltung. Eine Zelle kann verbotene Werte zwischen ihren Extrema enthalten. Die Prüfung aller Schnitte in test.py deckt nur den dort angegebenen endlichen Bereich ab.
