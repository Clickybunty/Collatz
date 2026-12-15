# Runde 23 · Lokale Tiefpunkte, Schwanzminima und kritische Stellen

## Drei verschiedene Ordnungen

Ein strikter lokaler Tiefpunkt $x_i>1$ mit $i>0$ verlangt $a_{i-1}\ge2$, $a_i=1$ und damit $x_i\equiv3\bmod4$. Weil $2^{a_{i-1}}x_i\equiv1\bmod3$, ist $x_i\equiv(-1)^{a_{i-1}}\bmod3$. Bei geradem Eingangsexponenten folgt $x_i\equiv7\bmod12$, bei ungeradem $11\bmod12$. Daraus folgt noch keine Aussage über spätere Minima.

G bezeichnet die ungeraden $x>1$, die in ihrer gesamten U-Zukunft nie unterschritten werden. Eine injektive Folge positiver ganzer Zahlen geht gegen unendlich und hat ab jedem K ein eindeutiges kleinstes Element. Seine Stelle i erfüllt $x_{i+j}>x_i$ für jedes $j>0$. [`tailGround`](formal/lean/CollatzFormal/EscapeTest.lean) prüft dies. Die erste solche Stelle muss kein lokaler Tiefpunkt sein. Jeder spätere Schwanzminimumwert ist größer als sein Vorgänger in der Liste der Schwanzminima.

Kritische Stellen erfüllen zusätzlich $2^{A_{i+j}-A_i}<3^j$ für alle $j>0$. Das erzwingt striktes Wachstum gegenüber $x_i$ direkt aus der affinen Gleichung. Mit $g_i=i\alpha-A_i$ sind es genau die strikten Schwanzminimumstellen von g. Nach der [Korrekturschranke](COLLATZ_WACHSTUMSHOEHE_RUNDE_23.md) gilt $g_i\to+\infty$, und wegen der Irrationalität von $\alpha$ sind verschiedene $g_i$ verschieden. Es gibt also unendlich viele kritische Stellen auf jeder Fluchtbahn. Die Umkehrung von G zu kritischer Stelle wird nicht vorausgesetzt.

## Die ganze Kette ist arithmetisch gebunden

Seien $i_0<i_1<\cdots$ sämtliche Schwanzminimumstellen, $b_j=x_{i_j}$. Dann ist $b_{j+1}=\min_{i>i_j}x_i$ und insbesondere
$$
b_j+2\le b_{j+1}\le(3b_j+1)/2.
$$
Beide Werte sind $3\bmod4$, also ist sogar $b_{j+1}\ge b_j+4$. Die ersten beiden Exponenten sind 11 oder 12. Daher $b_j\equiv7\bmod8$ oder $11\bmod16$. Der Zweig 122 ist wegen $(27b_j+23)/32<b_j$ für $b_j\equiv11\bmod16$ unmöglich. Bei $j\ge1$ sind die Werte zusätzlich teilerfremd zu 3. Die [lokale Schranke aus Runde 22](COLLATZ_PRAEFIXSCHWELLEN_RUNDE_22.md) verlangt $A_{i_j+l}-A_{i_j}\le l\log_2(3+1/b_j)$ und die stärkere sortierte Summenschranke bei verschiedenen Folgestellen.

Für aufeinanderfolgende **kritische** Stellen $h_j,h_{j+1}$ gilt mit $l=h_{j+1}-h_j$ sogar
$$
0<g_{h_{j+1}}-g_{h_j}\le\alpha-1,\qquad
A_{h_{j+1}}-A_{h_j}=\lfloor l\alpha\rfloor .
$$
Denn das nächste Schwanzminimum von g ist höchstens $g_{h_j+1}=g_{h_j}+\alpha-1$. Insbesondere ist der Abstand l auf $\{l\alpha\}\le\alpha-1$ beschränkt, mit Gleichheit nur bei $l=1$. Für $0<t<l$ ist $g_{h_j+t}>g_{h_{j+1}}$. Damit gilt auf jedem echten Anfangsabschnitt des Blocks
$$
A_{h_j+t}-A_{h_j}<t\alpha-\{l\alpha\}.
$$
Jeder echte nichtleere Endabschnitt hat dagegen eine Summe strikt über seiner Länge mal $\alpha$. Diese simultanen Randbedingungen sind stärker als eine Mittelwertforderung. Zum Beispiel ist $l=3$ ausgeschlossen, weil $4<3\alpha<5$ und $2\alpha>3$. Der Blockabstand l ist keine Zykluslänge.

## Quantor und Größe

Schreibt man $J_L$ für die Zahl kritischer Stellen vor L und $H_i=\min_{r\ge i}g_r$, so gilt $(\alpha-1)J_L\ge H_L-H_0$. Insbesondere $J_L\to\infty$. Wegen $H_L\ge\log_2(\min_{r\ge L}x_r/n)-R_\infty$ folgt eine logarithmische Mindestzahl in Abhängigkeit von der tatsächlich erreichten unteren Zukunftshöhe. Aus $J_L\to\infty$ allein folgt keine positive Zeitdichte kritischer Stellen. Diese ist in Runde 23 nur für E mit der größeren Schwelle $\beta$ gesichert.

Für die j-te Schwanzminimumhöhe gilt aus der Zählung von G bzw. dem allgemeinen Besuchssatz $b_j\gg (j+1)^{1/\theta}(1+\ln(j+1))^{3/(2\theta)}$. Das ist mit $b_j+1\le(b_0+1)(3/2)^j$ vereinbar. Kein bisheriges Argument zwingt einen unmöglichen Abstand zwischen allen aufeinanderfolgenden Mindeststellen.
