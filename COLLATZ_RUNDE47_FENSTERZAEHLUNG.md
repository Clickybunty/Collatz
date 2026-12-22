# P3 · Ordnung und Endrang

Sei N das kleinste Element der primitiven ungeraden Periode, u die Zahl der Quellen ab 2N. Ein gutes Fenster hat b Schritte und b+1 Zustände in [N,2N). Die Zahl G guter Startpositionen erfüllt k−G≤(b+1)u, da eine hohe Quelle höchstens b+1 Starts trifft. Dies gilt auch mit Mehrfachumläufen.

Für zwei solche Fenster mit X<Y bezeichne Sⱼ und Tⱼ die Tiefensummen bis j. Es gilt für P=2^Sⱼ Xⱼ und Q=2^Tⱼ Yⱼ immer P<Q<2P. Anfangs ist das klar. Da der Quotient der Zustände zwischen 1/2 und 2 liegt, folgt Tⱼ−Sⱼ∈{0,1}. Die Aktualisierung 3P+2^Sⱼ bzw. 3Q+2^Tⱼ erhält beide strikten Vergleiche. Somit sind die Vektoren komponentenweise geordnet. Ihre Summen über j=1,…,b differieren höchstens um b. Bei gleicher Summe sind die Wörter gleich.

**Endrang.** Setze Z=∑Sⱼ−(b+1)S_b. Bei gleicher letzter Summe wächst der Endwert mit dem Start, Z fällt nicht. Bei T_b=S_b+1 kehrt sich die Endordnung um und der Rang fällt um 1 bis b. Also stimmen Rangordnung und Endordnung bis auf Gleichstände überein. Gleicher Rang erzwingt gleiches Wort und damit [Endabstand](COLLATZ_RUNDE47_FENSTERVERSCHAERFUNG.md) mindestens M=2·3^b. Die ganze Zahl Z+⌊(X_b−N)/M⌋ wächst strikt mit dem Endwert. Ihre Spannweite ist höchstens b+e mit e=⌊(N−1)/M⌋. Folglich

    G≤b+1+e,   k≤(b+1)(u+1)+e.

Rank47.rankedHeight beweist dies für alle b, auch bei e>0. Die zyklische Injektivität verhindert das mehrfache Zählen desselben Startwerts.

**Dreierfreiheit.** Pro Wort liegen die Endwerte im Abstandsgitter M. Dessen aufeinanderfolgende Plätze entsprechen Starts in Schritten von 2^(S_b+1), also ist jeder dritte Platz gesperrt. Hat die Hülle L Gitterabstände, bleiben höchstens ⌈2(L+1)/3⌉≤(2L+4)/3 Plätze. Die nach Z geordneten Hüllen sind disjunkt und ∑L≤e. Damit zusätzlich G≤⌊(2e+4(b+1))/3⌋. Dieser Zusatz ist ein Papierbeweis.
