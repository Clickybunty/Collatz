# Von der einzelnen Kante zum Fenster

Setze uᵢ=1/xᵢ, μ=Σu/k, V=Σ(u−μ)². Es gilt kV=Σ_{i<j}(uᵢ−uⱼ)² durch Ausmultiplizieren. Damit V>0 genau bei einer nichtkonstanten Liste. Ein einzelnes Minimum und k−1 verschiedene andere ungerade Werte geben V≥(k−1)(1/N−1/(N+2))²/k. Mit H hohen und v−r niedrigen Stellen erhält man mindestens (v−r)H(20/21−1/2)²/(kN²). Für feste Rückkehrwerte lassen sich sämtliche zugehörigen Paare exakt einsetzen. Bei Abstand d und Obergrenzen B_i,B_j ist der Abstand der Kehrwerte ≥d/(B_i B_j). Nur disjunkte Paare addieren, sonst das Maximum nehmen.

**Rekonstruktion L4.** Für u=1/x,v=1/U(x) gilt bei Tiefe eins (u−v)/(u+v)=(x+1)/(5x+1)>1/5, sonst (v−u)/(u+v)≥(x−1)/(7x+1)≥ρ=(N−1)/(7N+1). Die beiden gerichteten Summen der absoluten Änderungen sind wegen Periodizität gleich T. Daher 2kμ≤(5+1/ρ)T und T≤Σ|u−μ|≤√(kV). Das beweist V≥kμ²((N−1)/(6N−2))². Bei n fallenden Kehrwertkanten gilt auch 4V≥T²(1/n+1/(k−n)) durch Cauchy und Zentrierung. Beide Richtungen müssen bei N>1 vorkommen.

**Stärkere Kantenformel.** Bei Tiefe eins gilt v/u<2/3, sonst v/u≥4N/(3N+1). Also ist P=(3v−2u)((3N+1)v−4Nu)≥0. Summiere
$$2P+(18N+2)(u+v-2μ)^2.$$
Nach zyklischer Verschiebung ergibt das 10(7N+1)V−2(N−1)kμ². Damit
$$V≥kμ²\frac{N-1}{5(7N+1)}.$$
Die Verbesserung ist strikt, weil (6N−2)²−5(7N+1)(N−1)=(N+3)². Die tatsächliche Summe ist sogar positiv wegen mindestens einer einfachen Kante. Zusatzkosten einzelner bekannter Kanten lassen sich direkt im nichtnegativen Rest behalten. Der schwache Schluss ist in cycleSpread formalisiert. Kein solcher Schluss für offene Einzelkanten mit V=0.

**665 Verschiebungen einschließlich der Identität.** Papierbeweis für N≥N₀=4000000. Für 1≤j<665 setze p=3^j, z=2^⌊log₂p⌋, r=z/p, R=2z/(3+1/N₀)^j. Die ganzzahlige Prüfung zeigt r<1<R für alle j. Das Verhältnis u_{i+j}/uᵢ ist 2^s/∏(3+u) über das Fenster. Also liegt es ≤r oder ≥R. Summieren von (v−ru)(v−Ru)≥0 für v=u_{i+j} gibt
$$\sum_i u_i u_{i+j}≤c_j\sum_i u_i^2,\qquad c_j=(1+rR)/(r+R).$$
Für b=665 haben die gleitenden Mittel denselben Mittelwert μ. Cauchy nach unten und Ausmultiplizieren nach oben liefern
$$kμ²≤\sum_i(\sum_{h<b}u_{i+h}/b)^2≤C\sum_i u_i²,\quad C=(b+2\sum_{j=1}^{b-1}(b-j)c_j)/b².$$
Aufrundung jedes c_j auf 10⁻¹⁰ in [joint.py](tools51/joint.py) liefert
$$V≥(1111388741901/27982361258099)kμ²>0.0397kμ².$$
Keine Unabhängigkeit von Fenstern angenommen. Der Wert verwendet allein die Lücken der Zweierpotenzen und die Mindesthöhe. Auch rationale Schleifen mit denselben Tiefenbedingungen erfüllen ihn. Die zulässigen Koeffizienten lassen sich maximieren, nicht addieren.
