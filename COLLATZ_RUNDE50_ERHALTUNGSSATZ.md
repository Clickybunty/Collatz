# Potentialbilanz für T

Für $V(n)=\log_2(n+1)$ gilt beim ungeraden Schritt $T(n)+1=3(n+1)/2$. Der Gewinn ist $\alpha=\log_2(3/2)$. Bei geradem y ist der Verlust
$$L(y)=\log_2(2(y+1)/(y+2)),\quad D(y)=\log_2(4(y+1)/(3(y+2))).$$
Hier ist D der Überschuss über α. $L'(y)=1/[(y+1)(y+2)\ln2]$ ist positiv und fällt streng. L ist konkav, $L(2)=\alpha$, $L<1$ und $L\to1$. Die zusätzliche Asymmetrie ist streng für y>2.

Auf k ungeraden und h geraden Quellen folgt durch Summation
$$\Delta V=(k-h)\alpha-\sum D(y)= k\alpha-h+\sum \log_2((y+2)/(y+1)).$$
Bei geschlossener Zusatzperiode gilt $H=k-h=2k-A>0$. Beim Umlauf 1,2 und seinen Wiederholungen sind H und D null. Für den offenen Weg n nach m unterscheidet sich die Bilanz von der für log₂ n um den Randterm $\log_2((1+1/m)/(1+1/n))$. Er verschwindet genau bei gleichen Enden.

Die mitgeführte Buchgröße $V+\sum L-k\alpha$ ist konstant. Das ist eine Teleskopsumme. Ein Dissipationssatz für die Zustände verlangt zusätzlich eine Schranke für die Energiezufuhr. Lean energyStep und balance verwenden natürliche Logarithmen, also alle Beiträge mit ln 2 multipliziert. [Prüfung](COLLATZ_RUNDE50_LEAN_PRUEFUNG.md).
