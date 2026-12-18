# P5 · Korrekturprodukt und gemeinsame Kapazitäten

## A · Uniformer Satz

Für die ersten k verschiedenen ungeraden Quellen $x_i=U^i(n)\ge N$ und $J=\lfloor\log_{32}N\rfloor$ gilt mit $c_k=B_k/3^k$
$$1+c_k/n=\prod_{i<k}(1+1/(3x_i))\le\exp((H(J)+E(J))/3).$$
[finiteComp](formal/lean/CollatzFormal/Synthesis42.lean) prüft die Identität und die Schranke. Auf einem Zyklus oder einer unendlich injektiven Bahn kann E entfallen, weil alle Kurzschrittbilder injektiv bleiben. [cycleComp, freeCap](formal/lean/CollatzFormal/Shell42.lean) behandeln die periodische und die unendliche Anwendung. Bei identischem n=N ist c bei festem N gleichmäßig in k beschränkt. Wenn N mitwächst, verschwindet die relative obere Grenze für c/N. Absolute Kleinheit von c folgt nicht. Schon $c_1=1/3$ ist konstant.

Zum Vergleich gelten die [neunte Wurzel aus Runde 41](COLLATZ_RUNDE41_KOMPENSATION.md) bei verschiedenen dreierfreien Quellen ab $N=n>3$ und die zusätzliche [Fenstergrenze](COLLATZ_RUNDE42_FENSTERZAEHLUNG.md) vor dem ersten Schnitt. Es ist jeweils das Minimum der zulässigen Obergrenzen zu verwenden. Bei $3\mid n$ den ersten Produktfaktor gesondert behandeln. Die neunte Wurzel ist für kurze Wege oft günstiger. Mit fester Obergrenze W für die Kehrwertmasse gewinnt die Exponentialschranke genau dann gegenüber der neunten Wurzel, wenn $6\lceil k/2\rceil>(N-3)(\exp(3W)-1)$.

## B · Exakte Ein-Schritt-Rangverbesserung

Bei U-injektiver Auswahl aus ungeraden dreierfreien Zahlen in $[N,X]$ ist die maximale Zahl belegbarer Bildfasern die Anzahl dieser Zahlen minus
$$\#\{p\ge N:p\equiv1\bmod6,\ 4p+1\le X\}+
\#\{p\ge N:p\equiv5\bmod6,\ 16p+5\le X\}.$$
Ab einem erlaubten p ist der nächste dreierfreie Vertreter der Faser im ersten Fall $4p+1$, im zweiten wegen eines übersprungenen Vielfachen von drei $16p+5$. Jeder nichtkleinste Vertreter besitzt genau einen Vorgänger in dieser sortierten Liste. Die kleinsten Vertreter realisieren das Maximum der Lockerung. Bei festem N ist die Dichte $1/3-1/24-1/96=9/32$ und der logarithmische Wachstumskoeffizient des maximalen Korrekturprodukts höchstens 3/32. Bei $X<4N+1$ fällt keine Faser doppelt an. Dieses Rangargument allein ergibt noch keine uniform beschränkte Summe.

## B/D · Gemeinsame Bilder über verschiedene Schalen

Nimm eine Menge verschiedener ungerader Zykluspunkte mit gesamtem Umlauf oberhalb oder auf $2^j$. Für $2^h\le x<2^{h+1}$ führe h Kurzschritte aus. Sei s die Zahl ungerader Quellen und $y=S^h x$. Für $h\ge1$ gilt
$$\max(2^j,3^s)\le y\le 2\cdot3^s+\lfloor(3^s-1)/2^s\rfloor,\qquad3\nmid y.$$
Die untere Höhe folgt, weil reine Halbierungen bis zum nächsten ungeraden Umlaufpunkt führen. Der lineare Hauptterm liegt zwischen $3^s$ und $2\cdot3^s$. Der additive Offset liegt höchstens bei $(3/2)^s-1$, denn reine Halbierungen verkleinern ihn. Nach dem ersten ungeraden Schritt bleibt y dreierfrei.

**Entscheidende Kopplung.** Bei festem s und unterschiedlichen h müssen die y trotzdem verschieden sein. Entfernen der Zweier aus y gibt genau $U^s x$. Auf dem Umlauf ist $U^s$ injektiv. Das gilt auch für eine Vereinigung verschiedener Zyklen, wenn jede Quelle einmal gezählt wird. Eine Anwendung auf freie Vorfahren oder eine beliebige endliche Strecke ohne diese Injektivität wäre falsch.

Schreibe $m_{hs}$ für die Zahl der Quellen dieses Typs. Innerhalb einer Schale erzwingt die Paritätskodierung $m_{hs}\le\binom{h-1}{s-1}$, weil das erste Bit eins ist und pro Wort nur ein Start in einer Schale der Breite $2^h$ liegt. Über alle h ist $\sum_h m_{hs}\le D_s$, wobei $D_s$ die Zahl der dreierfreien ganzen Werte im obigen Intervall ist. Die Kehrwertmasse bis zur Schale L−1 ist höchstens $\sum_{h,s}2^{-h}m_{hs}$. Für jedes s zuerst die kleinsten h bis zur Kapazität belegen, denn ein Tausch nach links vergrößert das Gewicht. Für $L=5t$ deckt H(t) den gesamten Rest ab.

[Direkte Rechnung](bounds42.py) und [unabhängige duale Auswertung](dual42.py) für j=62 und 71 stimmen überein. Letztere nimmt für jeden Preis $p\ge0$ die sichere Schranke
$$pD_s+\sum_{j\le h<L,\ h\ge s}\max(0,2^{-h}-p)\binom{h-1}{s-1}.$$
Die getesteten Preise null und $2^{-h}$ umfassen alle Knicke. Die beiden Skripte berechnen dieselbe mathematische Lockerung über verschiedene Optimierungswege. Sie ersetzen keinen Lean-Beweis der Kapazitäten.

|j|L|H ab j, aufgerundet|Einzelne dyadische Schalen|Gemeinsame obere Grenze in Einheiten $10^{-9}$|
|---:|---:|---:|---:|---:|
|28|1000|284|7,977070912|5239932004|
|40|1000|198|5,654661835|3721720092|
|62|1000|124|3,000282354|1987688174|
|71|1000|99|2,310755230|1531675559|
|128|1000|30|0,486299595|323623009|
|256|1000|2|0,016902983|11299517|
|512|1020|1|0,000023628|15968|
|1024|2045|1|0,000000001|1|

Die Einzelspalte optimiert je h den Trennindex s zwischen kleinen Bildern und hohen Paritätszahlen und benutzt zusätzlich die Anzahl möglicher Quellen. Alle endlichen Vergleiche und Aufrundungen erfolgen rational. [Daten](research/round42/bounds.json). Insbesondere liegt die gemeinsame Schranke ab $2^{62}$ exakt unter 2. Die [Folgerung für die Zweierpotenz](COLLATZ_RUNDE42_GLEICHHEITSFALL.md) ist formal unter dieser Massenvoraussetzung geprüft.
