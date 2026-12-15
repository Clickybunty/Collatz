# Runde 23 · Höhenbereich und endliche Gesamtkorrektur

Für eine injektive U-Bahn ab positivem ungeradem n seien $X_L=\max_{i<L}x_i$ für $L\ge1$, $g_i=i\alpha-A_i$ und $R_i=\sum_{j<i}\log_2(1+1/(3x_j))$. In diesem Bericht ist $\theta=H(1/\alpha)/\ln2$ wie im [Besuchssatz](COLLATZ_AUSNAHMEMENGE_BESUCHSDICHTE_RUNDE_23.md).

## Was aus der Zählung folgt

Die ungeraden Werte liegen in der injektiven T-Bahn V. Dyadische Summation von (1) gibt einheitlich
$$
\sum_{x\in V}x^{-\theta}\ll\sum_{h\ge0}(1+h)^{-3/2}<\infty,\qquad
\sum_{x\in V,\ x\ge Y}1/x\ll Y^{\theta-1}(1+\ln Y)^{-3/2}\quad(Y\ge1).
$$
Für die zweite Reihe benutze die Schalen $[2^hY,2^{h+1}Y)$ und summiere die geometrischen Gewichte $2^{h(\theta-1)}$. Da $\log_2(1+t)\le t/\ln2$, folgt mit $b_i=\min_{j\ge i}x_j$
$$
0<R_\infty-R_i\ll b_i^{\theta-1}(1+\ln b_i)^{-3/2},\qquad R_\infty\le C_0
$$
für eine absolute Konstante $C_0$. Dies verbessert den früheren logarithmischen Fehler in der Zeit zu einer beschränkten Gesamtsumme. Die Herleitung setzt Injektivität voraus. Auf einer wiederholten Periode werden die Beiträge immer wieder gezählt.

**MATHEMATISCH BEWIESEN.** Für eine Fluchtbahn gilt deshalb
$$
\boxed{g_i=\log_2(x_i/n)-R_i\longrightarrow+\infty},\qquad
x_i\sim n2^{R_\infty}\,3^i/2^{A_i}.
$$
Das ist eine strengere Aussage als $\limsup A_i/i\le\alpha$. Der unnormierte Abstand wächst ohne Schranke, auch wenn $A_i/i\to\alpha$ gelten sollte. Gleichermaßen gilt für jeden festen Abschnittsbeginn h und sogar gleichmäßig in der Länge j
$$
1\le \frac{x_{h+j}}{x_h}\frac{2^{A_{h+j}-A_h}}{3^j}
\le2^{R_\infty-R_h}\longrightarrow1\quad(h\to\infty).
$$
Eine feste Rate des Rückgangs in h folgt ohne weitere Kontrolle der Schwanzminima nicht.

## Gemeinsame untere und obere Höhen

Für jeden Abschnitt von L verschiedenen aufeinanderfolgenden Stellen derselben injektiven Bahn hat sein Maximum Y die Untergrenze
$$
\boxed{Y\gg L^{1/\theta}(1+\ln L)^{3/(2\theta)}}.
$$
Denn $L\le V(Y)$ und $Y\ge L$. Dies verbessert den logarithmischen Faktor aus [Runde 22](COLLATZ_SYNERGIEN_RUNDE_22.md) von $1/(2\theta)$ auf $3/(2\theta)$ als Exponent. Die Schranke gilt sogar für jede Auswahl von L verschiedenen Punkten aus V. Es folgt für die nach Größe geordneten Zustände dieselbe untere Grenze beim L-ten Wert. Die zeitliche Nummerierung darf damit nicht gleichgesetzt werden.

Setze $G_L=\max_{0\le i<L} g_i$. Die exakte Bilanz gibt
$$
n2^{G_L}\le X_L\le n2^{G_L+C_0},\quad
X_L+1\le(n+1)(3/2)^{L-1}.
$$
Die letzte Ungleichung folgt durch $U(x)+1\le3(x+1)/2$. Insbesondere ist für hinreichend große L
$$
G_L\ge \theta^{-1}\log_2 L+\frac3{2\theta}\log_2(1+\ln L)-O_n(1).
$$
Das gilt für ein Maximum, nicht für jedes einzelne $g_L$. Die konkrete Endsumme kontrolliert über die noch möglichen Abstiege auch frühere Höhen. Für $i<L$ ist $x_i\le x_L 2^{A_L-A_i}/3^{L-i}$ und $A_i\ge i$. Mit $3>2$ folgt $X_L\le x_L 2^{A_L-L}$. Die genauere Obergrenze ist $x_L\max_{i<L}2^{g_i-g_L}$. Die Endsumme allein legt den Ort eines hohen Zwischenwerts nicht fest.

Für die Zahl $J_L$ der Schwanzminimumstellen bis vor L folgt zusätzlich $J_L\le\#(G\cap[1,X_L])$ mit G aus [Runde 22](COLLATZ_AUSNAHMEMENGE_RUNDE_22.md). Für die E-Besuche siehe [Gleichung (4)](COLLATZ_AUSNAHMEMENGE_BESUCHSDICHTE_RUNDE_23.md). Die neue Gesamtzählung bindet alle Besuche im selben Größenbereich.

**AUSGESCHLOSSEN** sind etwa $X_L=O(L^{1/\theta})$ oder eine unbeschränkte Folge von L mit $X_L=o(L^{1/\theta}(1+\ln L)^{3/(2\theta)})$. Die allgemeine exponentielle Obergrenze lässt die neue Untergrenze zu. Eine Fortsetzung der Höhenstrategie braucht eine kleinere obere Hülle auf einer unbeschränkten Teilfolge, oder stärkere Besetzungsverbote speziell für die tatsächlichen Bahnhöhen.
