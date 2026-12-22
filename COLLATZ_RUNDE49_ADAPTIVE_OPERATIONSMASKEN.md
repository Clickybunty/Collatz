# P12 · Der Preis eines nicht identifizierten Übergangs

Grundlage ist die [schwache Fassung aus R48](COLLATZ_RUNDE48_FEHLENDES_LEMMA.md). Nur die Gesamtkorrektur wird zwischen den beiden Summen aus Stufenenden eingeschlossen. Exakte Einzelkorrekturen mit diesen Intervallen würden bereits die Kanten erzwingen.

**Satz über Kopien.** Zwei offene Wege auf derselben Folge von m Positionen und denselben m−1 Tiefen, mit ungeraden Enden, seien an einer Stelle verschieden. Jede Kante ist als rationale affine Abbildung injektiv. Also unterscheiden sie sich überall. Am Index j ab null ist die Differenz ein von null verschiedenes Vielfaches von
$$G_j=2^{1+S_{\text{Rest},j}}3^j\ge2^{m-j}3^j.$$
Die Vergangenheit liefert die Dreierpotenz, die Zukunft einschließlich ungeradem Ende die Zweierpotenz. Liegen beide in derselben Schale $[L_j,2L_j)$, so gilt zwingend $L_j>G_j$. Das ist die punktweise Implikation [overlap](formal/lean/CollatzFormal/Anchor49.lean). Bei einem engeren gemeinsamen Intervall genügt Breite kleiner G zur Gleichheit, an der oberen offenen Grenze auch Gleichheit der Breite.

**Neue Schlussregel.** Bei zwei benachbarten Zentren mit Radius l teilen sich die Wege $m=2l$ Positionen. Ein fehlerhafter Übergang der Zentren erzwingt auf dem ganzen Block $2^{h_j}N>2^{m-j}3^j$. Sind die Blockpositionen verschieden, so
$$\sum_{\rm Block} N/x_j<3N/2^m,\qquad Q_{\rm Block}>m/2-3N/2^m.$$
Denn die Summe der geometrischen Reihe mit Quotient 2/3 ist drei und $N/y>1/2$. Bei mehreren Blöcken ist die Vereinigung mit dem jeweils stärksten lokalen Zwang zu verwenden. Die schwache Stufenobergrenze der Logsumme impliziert sogar $3NK< k-m+3N/2^m$ bei vorhandenem Defekt. Für die Bedingung $Q<480k/665-3NK$ folgt der stärkere notwendige Test $3NK<480k/665-m/2+3N/2^m$.

Bei $k\ge7621$, $N<k/(3K)$ und $l=\lfloor k/8\rfloor$ liefert die [R48-Größenrechnung](COLLATZ_RUNDE48_MASKENREICHWEITE.md) $\ln(N+1)<k/40$, also $2^m>N$. Alle m Positionen sind hoch. Wenn die normierten Erstabstände höchstens 29 betragen, enthält jeder volle 29er-Teilblock einen erhöhten Treffer. Somit
$$r<\lfloor2\lfloor k/8\rfloor/29\rfloor\quad\Longrightarrow\quad\text{alle Kanten exakt}.$$
Das gilt insbesondere für r=0. Der Schluss gilt für die beschriebene Lockerung, er schließt echte Zyklen nicht aus.

**Adaptive Wahl.** Verlängere die gemeinsame Strecke nur bis zu einer Stelle mit $2^{h_j}N\le G_j$, oder bis zum Minimum mit vorgegebenem Wert. Für konstantes l genügen $2^{2l}\ge N$ und $2l\ge29(r+1)$, sofern $2l\le k$. Die tatsächliche Restsumme kann früher stoppen lassen. Bei einer niedrigen Position genügen dort schon $\lceil\log_3 N\rceil$ gemeinsame Vorgängerkanten. Der Vorteil besteht in kürzeren Zertifikaten und der Aufspaltung nach dem Fehlerpreis. Die globale Gleichheit im übrigen Hochlastbereich ist offen.
