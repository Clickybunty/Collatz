# Die normierte Rückkehr und ihre beiden Anteile

Für einen positiven ungeraden Referenzwert $x_0=n$ sei $a_i=v_2(3x_i+1)$ und $x_{i+1}=U(x_i)=(3x_i+1)/2^{a_i}$. Hier zählt k ungerade Übergänge. In einigen älteren Versuchen hieß der reine inverse Potenzfaktor Q. In Runde 25 bezeichnet **Q stets das tatsächliche Wertverhältnis**.

## A, C · Exakte Rechnung

Mit $A_0=B_0=0$ und $A_{i+1}=A_i+a_i$ folgt durch Multiplikation der Schrittgleichung mit $2^{A_i}$ die Rekursion $B_{i+1}=3B_i+2^{A_i}$. Daher
$$
B_k=\sum_{i<k}3^{k-1-i}2^{A_i},\qquad 2^{A_k}x_k=3^kn+B_k.
$$
Wir setzen $L_k=3^k/2^{A_k}$, $b_k=B_k/2^{A_k}$ und $C_k=B_k/3^k$. Division durch $2^{A_k}n$ liefert
$$
\boxed{Q_k=\frac{x_k}{n}=L_k+\frac{b_k}{n}=L_k(1+C_k/n)},\qquad
\varepsilon_k=Q_k-1=\frac{3^k-2^{A_k}}{2^{A_k}}+\frac{B_k}{2^{A_k}n}.
$$
Bei k=0 gilt immer $Q_0=1$. Für k positiv ist $B_k>0$. Eine spätere Gleichheit ist eine Rückkehr und macht die Bahn ab der Referenz periodisch. Sie setzt nicht voraus, dass die Referenz 1 heißt. Nur die Rückkehr nach genau einem U-Schritt erzwingt 1.

## Wechsel der Referenz

Schreibe $Q_{i,j}=x_j/x_i$ und $\varepsilon_{i,j}=Q_{i,j}-1$. Für $i<j<t$ gilt
$$
Q_{i,t}=Q_{i,j}Q_{j,t},\qquad
\varepsilon_{i,t}=\varepsilon_{i,j}+Q_{i,j}\varepsilon_{j,t}.
$$
Beispiel 27→41→31. Der Wert 31 liegt bei $31/27$ des ersten Wertes und bei $31/41$ des zweiten. Der lokale Verlust $10/41$ macht den früheren Gewinn $14/27$ nur teilweise rückgängig. An einem lokalen Minimum sind beide Nachbarn größer, an einem strikten Schwanzminimum sämtliche späteren Werte. Bei einem periodischen Minimum kommt Gleichheit spätestens nach der Periodenlänge vor. Ein kritischer Start im Sinn von Runde 23 hat $L_j>1$ für alle positiven j und daher stets $Q_j>1$.

## Logarithmische Wippe

Mit $\alpha=\log_2 3$, $g_k=k\alpha-A_k$ und $c(x)=\log_2(1+1/(3x))$ gilt
$$
\log_2(1+\varepsilon_k)=g_k+R_k,\qquad
R_k=\sum_{i<k}c(x_i)=\log_2(1+C_k/n).
$$
Die erste Gleichung folgt aus dem Produkt der Schrittfaktoren, die zweite aus der Division durch $L_k$. Der Logarithmus erhält das Vorzeichen relativ zur Marke 1. In Runde 21 war $W_k=-\log_2 Q_k$. Diese Aussagen beschreiben dieselbe Information. Zusätzliche Einschränkungen stammen aus diskreten Zuständen, Restklassen, Injektivität oder einer ausdrücklich gewählten Verteilung.

[Fehlergitter und Bilder](COLLATZ_RELATIVE_RUECKKEHRFEHLER_RUNDE_25.md) · [Gewichtete Startklassen](COLLATZ_HALBIERUNGSHAEUFIGKEIT_RUNDE_25.md) · [Lean-Nachweise](COLLATZ_LEAN_PRUEFUNG_RUNDE_25.md)
