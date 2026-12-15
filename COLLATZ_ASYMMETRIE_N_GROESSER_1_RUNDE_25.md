# Einzelverluste und ihre Kompensation

## A, C · Der ungerade Schritt

Das Verhältnis ist $f_a(x)=(3+1/x)/2^a$. Für festes a sinkt es auf der zugehörigen Restklasse mit x strikt gegen $3/2^a$. Der logarithmische Zuwachs ist $\alpha-a+c(x)$.

| Tiefe | relative Änderung $f_a-1$ | logarithmischer Grenzwert |
|---|---|---|
| 1 | $(x+1)/(2x)$ | $+0{,}5849625\ldots$ |
| 2 | $-(x-1)/(4x)$ | $-0{,}4150375\ldots$ |
| ab 3 | $-(2^a-3-1/x)/2^a$ | $\alpha-a\le-1{,}4150374\ldots$ |

Bei 1 ist $3x+1=4x$, $a=2$ und $U(1)=1$. Für $x>1$ folgt $4x-(3x+1)=x-1>0$. Bei tatsächlicher Tiefe 2 gilt daher $U(x)=x-(x-1)/4$. Der relative Verlust steigt gegen 1/4. Tiefe 1 vergrößert den Wert strikt, alle Tiefen ab 2 verkleinern ihn. Somit ist 1 der einzige positive ungerade Fixpunkt.

Die beiden Wörter 12 und 13 haben je einen Anstieg und Abstieg. 11→17→13 endet mit $13/11>1$, 3→5→1 mit $1/3<1$. Auch eine spätere Überkompensation eines Verlusts ist möglich, denn 9→7→11 endet nach den Tiefen 2 und 1 über dem Start.

## A · Was die positiven Differenzen im Umlauf erzwingen

Für beliebige Abschnitte gilt
$$
Q_k=2^{2k-A_k}\prod_{i<k}\left(1-\frac{x_i-1}{4x_i}\right).
$$
Die Faktoren werden multipliziert. In einer zusätzlichen positiven Periode ist jeder Faktor im Produkt kleiner als eins. Daher $A_k<2k$, und mit $B_k>0$ sogar $k\alpha<A_k<2k$. Wenn $h_r$ die Zahl der Schritte der Tiefe r ist, so gilt genau
$$
h_1-\sum_{r\ge3}(r-2)h_r=2k-A_k
=\sum_i\log_2\frac{4x_i}{3x_i+1}\quad\text{bei Rückkehr}.
$$
Die rechte Seite muss eine positive ganze Zahl sein. Dies greift die [Zyklusbilanz aus Runde 21](COLLATZ_ZYKLEN_UND_DRIFT_RUNDE_21.md) auf. Bei Minimum N und Maximum M einer nichtkonstanten primitiven Periode liegt die ganze Zahl strikt zwischen $k\log_2(4N/(3N+1))$ und $k\log_2(4M/(3M+1))$, weil der Summand streng wächst. Ein ganzzahlfreies offenes Intervall scheidet aus.

Eine zweite exakte Rechnung verschiebt den Fixpunkt. Aus
$2^{a_i}(x_{i+1}-1)=3(x_i-1)+4-2^{a_i}$ folgt mit $w_i=3^{k-1-i}2^{A_i}$ bei Rückkehr
$$
2\sum_{a_i=1} w_i
=(2^{A_k}-3^k)(n-1)+\sum_{a_i\ge3}(2^{a_i}-4)w_i .
$$
Dies berücksichtigt die späteren Skalierungen. Die Identität folgt auch durch Teleskopieren der Potenzen und Einsetzen der Rückkehrgleichung. Sie ist kein unabhängiger Ganzzahligkeitstest. Eine positive Einzeldifferenz allein beseitigt das verbleibende Intervall für A nicht.
