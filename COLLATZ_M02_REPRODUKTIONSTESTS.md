# Entscheidungsverfahren und Zusatznutzen

Sei P(z)=Σ c_x z^x die Differenz der Histogrammpolynome. P(1)=0 bedeutet gleiche Größe, (z d/dz)^r P(1)=0 gleiche r-te Momente. Kongruenz modulo z^m−1 misst die Restverteilung, äquivalent zu allen m Fourierwerten an Einheitswurzeln durch Inversion. X5a übersteht m=24. Bei m größer als der Durchmesser entscheidet das Raster. P(2) und P(1/2) haben die in EXPONENTIELLE_KODIERUNG bewiesenen scharfen Grenzen.

|Test|Warum vollständig|Zusatznutzen und Grenze|
|---|---|---|
|∏p_x mit x-ter Primzahl|Eindeutige Primfaktorzerlegung, auch mit Vielfachheiten|Einzelbewertungen entsprechen Plätzen. ∏x selbst scheitert an X17.|
|Σ√p_x|Verschiedene rationale Quadratklassen und CO|Funktioniert ohne gleiche Masse. Normkosten wachsen.|
|ΣD(x)|CO mit Klassenkorrektur|Abstand über Spur, Sonderfälle Eins und 2/4.|
|P(t) bei transzendentem t|Ein nichttriviales ganzzahliges Polynom kann dort nicht verschwinden.|Etwa e, e^(−1) oder exp(i) nach Hermite–Lindemann. Exakte Gleichheitsfrage, keine Entscheidung aus Näherungsnull.|
|Charakteristische Funktion, Laplace- und Momentenerzeugende Funktion|P(exp(it)), P(exp(−t)), P(exp(t)) auf einem Intervall haben unendlich viele Auswertungsstellen.|Normalisieren verliert Masse. Einzelne rationale Frequenzen können aliasieren.|
|Σc_x/(t+x)|Residuen an −x liefern die Koeffizienten, auch ein transzendentes t reicht durch Nennerbeseitigung.|Bei rationalem t liegen alle Summanden in ℚ, daher lineare Relationen bei freien Massen.|
|Σc_x x^(−s)|Für s→∞ mit kleinstem Restindex hoch s multiplizieren, Grenzwert ist dessen Koeffizient.|Ganze feste s>0 liefern rationale Gewichte. Bei bekannter Höhe H und Masse k genügt (1+1/H)^s>2k für Dominanz.|

Der letzte Test hat bereits vor vollständiger Auswertung einen Nutzen, wenn der kleinste Defektindex in einem Intervall isoliert werden kann. Dasselbe leisten lokale Schnittpreise mit kleinerem Rechenaufwand. Auf vollständig bekannten Listen entscheidet das dünn gespeicherte Histogramm direkt, ohne riesige Potenzen. Bei rationalen geschlossenen Modellen verschwinden alle definierten Differenzen, ganzzahlige Indizes sind dort teilweise nicht definiert.
