# P7 · Zwei präzise Ausschlusstests

Für die Definitionen siehe [Variablen](COLLATZ_RUNDE49_VARIABLENELIMINATION.md). Aus $\ln(1+t)<t$ folgt
$$3NK+Q<\sum_i N/y_i\le kD_0.$$
Mit jeder **gemeinsam gültigen** Untergrenze L für Q ist also
$$F_*=3NK+L-kD_0<0.$$
Bei mehreren Rastern ist das kleinste gültige D und beim Preis das größte L erlaubt. Das 665er-Raster verbessert bereits $480/665$ strikt. Nichtnegative Werte schließen einen Kandidaten aus. Negative Werte beweisen keine Belegbarkeit.

**Ganzzahlige Alternative.** Setze $e_i=\lfloor\log_2(3+1/N)^i\rfloor$ (Logarithmus der i-ten Potenz). Aus $2^{S_i}x_i\le N(3+1/N)^i$ folgt $S_i\le e_i$. Mit $G=2^A-3^k$ gilt exakt
$$GN+\sum_{i<k}3^{k-1-i}(2^{e_i}-2^{S_i})=\sum_{i<k}3^{k-1-i}2^{e_i}=B^+.$$
[Lean offsetLoss](formal/lean/CollatzFormal/One49.lean) prüft die Identität für jede vorgegebene obere Folge, bei expliziten Kanten und Rückkehr. Noch enger ist $e_i=\lfloor\log_2(\min((3+1/N)^i,3^i e^K))\rfloor$, weil jede Teilkorrektur die gesamte nicht übersteigt. Auch $S_i+h_i\le e_i$. Jede hohe Position kostet daher mindestens die Hälfte ihres Maximalterms. Bei $e_i\ge1$ ist der kleinste solche halbe Term eine direkt berechenbare Einheit.

Bei $kK<\ln2$ und teilerfremden k,A gilt genau $S_i+h_i=\lfloor iA/k\rfloor$ für $0\le i<k$. Die gestörte Rasterphase aus P11 kann keine Grenze überqueren. Somit ist der Verlustanteil jedes Terms exakt $1-2^{-h_i}$. Der unbelastete mechanische Vergleich hat eine bekannte Entsprechung bei Halbeisen und Hungerbühler. Der nutzbare Zusatz liegt im Erzwingen bestimmter belegter Ränge.

Eine Untergrenze für den Verlust oberhalb $B^+-GN$ genügt. Die Gleichung mit allen tatsächlichen S allein ist umgeschriebene Rückkehr. Für die nächste Forschung bevorzuge ich die gewichtete ganzzahlige Variante, da sie ohne Rundung jede aus Restklassen erzwungene Absenkung einbaut.
