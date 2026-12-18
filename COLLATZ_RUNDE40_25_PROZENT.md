# P2 · Drei Referenzen für denselben Rohschritt

Setze $Y=3x+1$, $p=N/x$. Die lokale Abweichung ist
$$D_{25}=x/Y-1/4=(x-1)/(4Y).$$
**A.** [quarter](formal/lean/CollatzFormal/Phase40.lean) beweist über den rationalen Zahlen $0<D_{25}<1/12$ für x>1. Bei 1 ist sie null. Die Ableitung ist $1/Y^2>0$.

**B.** Zum festen Minimum beträgt der Anteil $N/Y=p(1/4+D_{25})$. Sein Abstand mit Vorzeichen von der festen 25-Prozent-Linie ist $(p-1)/4+pD_{25}=(4N-Y)/(4Y)$. Gegenüber dem Rohziel $4N$ beträgt die absolute, gerichtete Differenz $4N-Y=(x-1)-4(x-N)$, relativ zum Ziel teilt man durch $4N$. So kehrt bei N=7 der Rohwert von 22 auf 34 das Vorzeichen gegenüber 28 um, obwohl beide lokalen Verluste positiv sind.

Nach r zulässigen Halbierungen wird die reziproke Differenz von der mitbewegten Idealmarke $2^r p/4$ genau $2^r pD_{25}$. Die absolute Rohdifferenz zu $4N/2^r$ wird dagegen durch $2^r$ geteilt. Für $r=2$ ist lokal $4x/Y-1=4D_{25}\in(0,1/3)$, doch zwei echte Halbierungen verlangen $x\equiv1\bmod4$. Bei 7 ist die zweite illegal. Für ein ganzes Wort multiplizieren sich die relativen Faktoren $p_{i+1}/p_i=2^{a_i-2}(1+4D_{25}(x_i))$. Weil $1+4D_{25}=1/q$ gilt, fällt die Blockbilanz exakt mit [P4](COLLATZ_RUNDE40_MULTIPLIKATIVE_ASYMMETRIE.md) zusammen.
