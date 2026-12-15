# Drei Maße für die Abweichung vom Fixpunktmuster

Sei $N$ positiv ungerade, $x_0=N$, $Y_i=3x_i+1$, $a_i=v_2(Y_i)$ und $x_{i+1}=Y_i/2^{a_i}$. Nach k vollständigen Übergängen enthält $Y_k$ bereits die **(k+1)-te** Multiplikation. Die aktuelle Halbierungstiefe $a_k$ geht erst beim Übergang zu $x_{k+1}$ in die Exponentensumme ein.

## Anfang [A,C]

$D_0=4N-Y_0=N-1$, $\mathcal A_0=D_0/(4N)=1/4-1/(4N)$ und $L_0=\log_2(3/4+1/(4N))$. Bei 1 verschwinden alle drei Größen. Für $N>1$ wächst die absolute Differenz unbegrenzt, der relative Fehlbetrag wächst gegen 25 %, der logarithmische Vergleich fällt gegen $\log_2(3/4)$. Das folgt jeweils aus der Monotonie von $1/N$ und des Logarithmus.

## Exakte Asymmetrieformel [A,C für den affinen Kern]

Mit $A_i=\sum_{j<i}a_j$ und $B_k=\sum_{i<k}3^{k-1-i}2^{A_i}$ ist $B_0=0$ und $B_{k+1}=3B_k+2^{A_k}$. Induktion über die Schrittgleichungen gibt $2^{A_k}x_k=3^kN+B_k$. Also
$$
D_k=4N-Y_k=\frac{(4N-1)2^{A_k}-3^{k+1}N-3B_k}{2^{A_k}},
\qquad \boxed{\mathcal A_k=d_k=\frac{D_k}{4N}},\quad L_k=\log_2(1-d_k).
$$
D ist eine vorzeichenbehaftete ganze Differenz, der metrische Abstand ist $|D|$. Für die Rückkehrbilanz $Q_k=x_k/N$ aus [Runde 25](COLLATZ_100_PROZENT_BILANZ_RUNDE_25.md) gilt
$$
d_k=\mathcal A_0-\tfrac34(Q_k-1),\qquad
1-d_k=2^{a_k-2}Q_{k+1}.
$$
Die erste Gleichung isoliert die ursprüngliche Asymmetrie. Die zweite erklärt, weshalb eine Rückkehr bei Tiefe 3 den direkten Wert 200 % erzeugt. Die beiden 100-Prozent-Marken fallen bei Tiefe 2 zusammen.

[Gewichtete Akkumulation](COLLATZ_PLUS_EINS_AKKUMULATION_RUNDE_26.md) · [Vorhersage](COLLATZ_VORHERSAGEFORMEL_RUNDE_26.md) · [Logarithmen](COLLATZ_LOGARITHMISCHE_VIERFACHSCHRANKE_RUNDE_26.md)
