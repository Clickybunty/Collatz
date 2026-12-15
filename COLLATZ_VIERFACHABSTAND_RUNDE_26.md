# Welche Marke wird tatsächlich gemessen?

Setze $T=4N$, $Y=3x_k+1$ und $z_j=Y/2^j$ für $0\le j\le a_k=v_2(Y)$. Nur $z_{a_k}=x_{k+1}$ ist ungerade. Für jede reale Stufe der Halbierungskette gilt [A,C für die Kette]
$$
T-z_j=2^{-j}D_{k,j+2},\qquad \frac{T-z_j}{T}=1-2^{a_k-j-2}Q_{k+1}.
$$
Daher trifft die Kette $4N$ genau dann, wenn $x_{k+1}=N$ und $a_k\ge2$. Der eindeutige Treffer liegt bei $j=a_k-2$. Unmittelbare Erzeugung verlangt $j=0$. Auch ein zunächst zu großer Wert genügt allein nicht.

## Das Beispiel 28 minus 26

Die ungeraden Pfade beginnen mit $9\to7\to11\to17\to13$ und $7\to11\to17\to13$. Bei 17 ist die tatsächliche Kette $52\to26\to13$. Für jede Zelle steht zuerst die Differenz, dann der relative Fehlbetrag und zuletzt der Logarithmus des erreichten Anteils.

| Stufe | N = 7, k = 2, T = 28 | N = 9, k = 3, T = 36 |
|---|---|---|
| 52 | $-24,\ -6/7,\ \log_2(13/7)$ | $-16,\ -4/9,\ \log_2(13/9)$ |
| 26 | $2,\ 1/14,\ \log_2(13/14)$ | $10,\ 5/18,\ \log_2(13/18)$ |
| 13 | $15,\ 15/28,\ \log_2(13/28)$ | $23,\ 23/36,\ \log_2(13/36)$ |

![Halbierungskette für zwei Referenzen](research/visualizations/round26/halves.png)

Das beobachtete $28-26=2$ ist also ein Abstand nach einer Halbierung. Dagegen ist $36-34=2$ beim Start 9 und $k=2$ ein **direkter** Abstand. Für den Start 7 wäre der direkte Wert 26 schon modulo 3 unmöglich.

## Alle möglichen Zielhöhen auf einmal [A]

Für gegebenes Y genügt zur Minimierung von $|2^aN-Y|$ über $a\ge2$ der Test der zwei benachbarten Exponenten $b=\max(2,\lfloor\log_2(Y/N)\rfloor)$ und $b+1$, da die Marken streng steigen. Bei zusätzlicher Paritätsvorgabe für a nimmt man die nächstgelegenen erlaubten Exponenten beiderseits, soweit vorhanden. Das Minimum über Marken ersetzt nicht den Test der tatsächlichen Tiefe.

[Alle Beispiele](research/visualizations/round26/tables.md) · [Kongruenzen und Treffer](COLLATZ_MODULARE_RUECKKEHRMARKEN_RUNDE_26.md)
