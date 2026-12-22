# P4 · Mehrere Höhenstufen

uⱼ zählt Quellen ≥2^j N. Die Folge fällt schwach und endet bei null. Aus x'≤(3x+1)/2<2x folgt h'≤h+1. Erreicht eine Bahn vom Minimum aus Stufe j, so hat sie jede Zwischenstufe besucht. Im Zyklus gilt dann uᵢ≥uⱼ+j−i für 1≤i<j. Ein Fall um t Stufen erfordert a=t+s, dabei s der effektive Einzelschritt, hier 1 oder 2. Das folgt aus 3≤3+1/x≤3+1/N und y<2N.

Die direkte Ordnung scheitert in [1001,4004). Die Folgen 1007→1511→2267 und 3565→1337→1003 haben Summen 2 und 4. Für Fenster unter 2^j N fixiere daher die Stufenfolge. Bei gleichen Stufen pro Position bleiben die paarweisen Quotienten strikt zwischen 1/2 und 2. Die Endrangrechnung liefert für alle solchen Fenster zusammen höchstens

    P = j^b ∑_{h=0}^{j−1} (b+1+⌊(2^h N−1)/(2·3^b)⌋).

Also uⱼ≥max(0,⌈(k−P)/(b+1)⌉, k−Zⱼ), wobei Zⱼ die Zahl der 1- und 5-Reste modulo 6 in [N,2^j N) ist. Unmögliche Stufenfolgen können vor dem Summieren entfernt werden. Bei den Vergleichsgrößen geben diese groben Tests für 4N und 8N nur null. Sie erzwingen keine unendliche Stufenfolge. Für ein einzelnes feineres Intervall [H,H+W), 0<W≤H ganzzahlig, ersetzt W die Endbreite. Die Deckung zählt dann sämtliche Quellen außerhalb, auch die unterhalb H. Sie darf nur bei H=N direkt als obere Höhenüberschreitung gelesen werden.
