# P10 · Ein hinreichendes offenes Belegungslemma

Fixiere beliebige k≥79335 und positive Tiefen a₀,…,aₖ₋₁ mit K=A ln 2−k ln 3>0. Fixiere ungerades N≥1008755705, N≡3 mod 4, 3∤N. Betrachte k verschiedene dreierfreie ungerade Zahlen Xᵢ≥N, X₀=N. Für jedes zyklische Teilwort der Länge b≤⌊k/2⌋ und seines Offsets B fordere am Start und Ende nur

    3^b Xᵢ+B ≡ 2^S mod 2^(S+1),
    2^S Xᵢ₊ᵦ ≡ B mod 3^b.

Ergänze die Gitterabstände für gleiche Wörter, die Phasenzählung für jedes 665er-Fenster und die virtuelle Typenliste mit stufenbereinigten Summen. Setze Yᵢ=Xᵢ/2^hᵢ in [N,2N). Es wird keine exakte Kantengleichung verlangt.

**Offene hinreichende Aussage.** Jede solche Belegung erfüllt

    ∑ N(1/Yᵢ−1/Xᵢ) ≥ 480k/665−3NK.

Jeder echte Zyklus wäre eine solche Belegung und verletzt diese Ungleichung strikt. Das Lemma ist bewusst stärker als der benötigte Schluss und könnte an einer inkonsistent zusammengesetzten Scheinbelegung scheitern. Die Endkongruenz muss bei längeren Teilwörtern gelten, die Startkongruenz erzwingt exakte lokale Tiefen ab dem jeweiligen X, aber die beiden erzwingen ohne Höhenkontrolle keine Identität der Nachbarn.

Erster Gegenversuch sollte die simultane Belegung mit großen, voneinander unabhängigen CRT-Vertretern prüfen. Bei sehr kleinem NK/k kann selbst Q nahe k/2 die rechte Seite verfehlen. Deshalb zuerst die Relaxation auf Widerspruchsfreiheit testen und bei Bedarf gemeinsame Höhenintervalle aus den affinen Vorwärts- und Rückwärtshüllen ergänzen. Ein allgemeines Versagen dieser Relaxation wäre keine Widerlegung der Zyklusvermutung. Die exakte letzte Kante oder ρ≠0 als Voraussetzung würde das Ziel vorwegnehmen.
