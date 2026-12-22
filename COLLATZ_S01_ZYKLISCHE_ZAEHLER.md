# L2 · Der zyklische Zähler

Für zwei aufeinanderfolgende Blöcke X,Y mit Längen h,l und Tiefensummen a,b ist

    B(XY)=3^l B(X)+2^a B(Y).

Direkt folgen die beiden Terme aus der Aufteilung der Summe. Induktiv folgt die Formel vom leeren Y aus durch Multiplizieren mit drei und Anfügen der Potenz 2^(a+b). Für X=(aᵢ) und Y den Rest des Umlaufs gilt Bᵢ=3^(k−1)+2^aᵢ B(Y) und Bᵢ₊₁=3B(Y)+2^(A−aᵢ). Eliminieren von B(Y) ergibt

    3Bᵢ + D = 2^aᵢ Bᵢ₊₁.

Diese Identität gilt auch für D<0. Bei k=1 lautet sie 3+D=2^a. Bei k=2 sind die Zähler 3+2^a und 3+2^b. Die Länge und die Summe ändern sich unter Rotation nicht.

Der affine Blockoperator lautet f_X(x)=(3^h x+B(X))/2^a. Es gilt f_XY=f_Y∘f_X. Die homogene Matrix hat erste Zeile (3^h,B(X)) und zweite Zeile (0,2^a). Das Produkt M_Y M_X liefert die obige Verkettung. Alternativ transportiert die erste affine Kante den eindeutig bestimmten Fixpunkt der Gesamtkomposition zum Fixpunkt der gedrehten Komposition. Dies erklärt die Identität unabhängig von einem ganzzahligen Umlauf.

Projektbezug sind Word.headB, Word.rotS und Word.shift. Grain.cat und Grain.shift erlauben zusätzlich Länge eins und vor der Vorzeichenprüfung ganzzahliges D.
