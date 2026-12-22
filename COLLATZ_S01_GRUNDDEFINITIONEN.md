# S01 · Bezugsgrößen und Domänen

Ein Wort besteht aus k≥1 positiven ganzzahligen Tiefen a₀,…,aₖ₋₁. Für beliebige Indizes wird es periodisch fortgesetzt. Sᵢ ist die Summe vor Stelle i, A=Sₖ. Wir verwenden

    B = Σ_{0≤i<k} 3^(k−1−i) 2^Sᵢ,     D = 2^A−3^k.

Bᵢ bezeichnet in S01 den vollständigen Zähler der Linksrotation um i. Pⱼ ist der Zähler eines offenen Präfixes der Länge j. Somit P₀=0 und B₀=Pₖ. Der historische Name Bⱼ in Präfixrechnungen meint häufig Pⱼ. Für ein Teilwort U schreiben wir B(U), D(U). Ein Buchstabe als Blockname bezeichnet keine Abbildung.

D ist ungerade und hat modulo drei denselben Rest wie 2^A. Insbesondere D≠0. Für D>0 stehen σ=B mod D, g=ggT(B,D), pᵢ=Bᵢ/g, q=D/g für Rest, gemeinsamen Teiler, reduzierte Zähler und positiven Nenner. Bei D<0 ist B/D negativ, in vergleichenden Daten bleibt σ undefiniert. Für ein leeres Wort wäre B=D=0. Eine Tiefe null zerstört die automatische Ungeradheit. Beide Fälle sind ausgeschlossen.

C halbiert gerade Eingaben und bildet ungerade x auf 3x+1 ab. Die verkürzte Abbildung halbiert in letzterem Fall sofort einmal. U fasst alle anschließenden Halbierungen zusammen. Vom ungeraden Start bis zur Rückkehr zählen wir k Schritte unter U, A unter der verkürzten Abbildung und A+k unter C. Die kleinste Periode muss diese gegebenen Längen nur teilen.
