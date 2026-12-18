# P6 · Formalisierte Fensterzählung

**A.** [Window42](formal/lean/CollatzFormal/Window42.lean) schließt die offene kombinatorische Formalisierung aus [Runde 41](COLLATZ_RUNDE41_KOMPENSATION.md). Sei ℓ der erste positive Koeffizientenschnitt und $Z=\#\{i<\ell:A_i<\lfloor\log_2(3^i)\rfloor\}$. An einer maximalen Stelle gilt $1/2<r_i\le1$. Für die Zählung genügen eine echte Weggleichung, positive Tiefen, Injektivität der ℓ Quellen und $x_i<2^b$ an solchen Stellen.

## Beweis mit rationalen Zahlen

Für ein ganz maximales Fenster ab i mit b Schritten setze $D_i(s)=A_{i+s}-A_i$. Dann ist $r_{i+s}3^s=r_i2^{D_i(s)}$. Sind die Fenster ab i und j maximal und $r_i\le r_j$, folgt für $0\le s\le b$
$$D_j(s)\le D_i(s)\le D_j(s)+1.$$
Die erste Verletzung würde $r_{j+s}\ge2r_{i+s}>1$ erzwingen. Die zweite würde wegen $r_i>r_j/2$ ebenfalls die obere Grenze überschreiten. Damit sind die Vektoren vergleichbar. Die Summe ihrer b Einträge für s von eins bis b liegt in einem ganzzahligen Intervall der Breite höchstens b. Gleiche Summe erzwingt gleiche Vektoren, damit durch Differenzen dasselbe Tiefenwort.

Zwei solche Starts unter $2^b$ wären gleich. Die beiden Weggleichungen erzwingen Teilbarkeit ihrer Differenz durch $2^{D_i(b)}$ mit $D_i(b)\ge b$. Injektivität erlaubt also höchstens b+1 Fenster. Die übrigen Fenster enthalten mindestens eine der Z fehlenden Stellen. Jeder Defekt zerstört höchstens b+1 mögliche Fenster, also
$$\boxed{\ell\le2b+1+(b+1)Z}.$$
Die Indizes umfassen jeweils b+1 Zustände, die Startmenge hat $\max(0,\ell-b)$ Elemente. Die Ungleichung gilt auch bei b=0 und kurzen Präfixen. Der Beweis über eine endliche Bildmenge benötigt keine disjunkte Wahl der zerstörten Fenster.

**price** verwendet $2(N+\ell/3)\le2^b$ und R41.lossTotal. Mit $C_\ell=\tfrac13\sum_{i<\ell}2^{h_i}/3^i$ folgt
$$\ell\le2b+1+12(b+1)(C_\ell-c_\ell).$$
Für schärfere Höhen getrennt windows und lossTotal einsetzen. Die Übertragung der optimierten numerischen Höhe ist eine mathematische Folgerung.

## B · Beidseitige Variante und Redundanztest

Für den gemeinsamen Wert x am Ende eines Wortes u der Länge p und am Anfang eines Wortes v der Länge f gelten
$$2^{A(u)}x\equiv B_u\bmod3^p,\qquad
3^f x+B_v\equiv2^{A(v)}\bmod2^{A(v)+1}.$$
Das bestimmt eine Klasse modulo $M=3^p2^{A(v)+1}$. Auf $[L,H]$ teste $L+((r-L)\bmod M)\le H$. Bei $H-L<M$ ist höchstens ein Vertreter möglich. Der gemeinsame Wert muss im Bild beider Wortteile liegen. Zeitlich überlappende Reservierungen dürfen nur einmal gezählt werden.

Bei einem festen Defektvektor über p+f Schritte ergeben sich höchstens p+f+1 Wörter. Die Abrundungen sind innerhalb der durch die p+f Schwellen $1-\{s\alpha\}$ getrennten Phasenintervalle konstant. Die Differenzen der Defekte sind bereits vorgegeben. Komprimiert man mehrere Vektoren, muss man ihre Zahl gesondert begrenzen. Das Lean-Fensterlemma behandelt die vollständig maximalen Fenster.

**G.** Für zwei Belegungen desselben Wortes ist $2^{A(u)}\Delta x=3^p\Delta z$ am vorderen Start z. Der Abstand M in x entspricht genau dem Abstand $2^{A(u)+A(v)+1}$ in z. Bei exakt transportierten Höhen entsteht so keine zusätzliche Auflösung. Der Nutzen der mittleren Klasse liegt bei unabhängigen Schranken, mehreren Kopplungen und günstigerer Verwerfung vor Gesamtrekonstruktion.
