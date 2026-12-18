# Vier Bezugspunkte der Asymmetrie

**A/G.** Bei $x>1$ ist $4x-(3x+1)=x-1>0$ und relativ zu $3x$ fehlt $(1-1/x)/3$. Nach [Runde 40](COLLATZ_RUNDE40_FEHLERFORTPFLANZUNG.md) ist

$$L_j=\sum_{i<j}4^{j-1-i}2^{A_i}(x_i-1),\qquad
R_j=(4^j-2^{A_j})N-L_j=3^j(c_j-(r_j-1)N).$$

Die fortgetragenen Fehlbeträge bleiben positiv. Auch der Vergleichsterm verändert sich. Am Schnitt ist $N/x_\ell=N(1+d)/(N+c)$ und $1-N/x_\ell=(c-dN)/(N+c)$. Alle drei Tests desselben Endrestes sind äquivalent. Die ungewichtete lokale Summe hat diese Eigenschaft nicht.

**A/B.** Der neue Verlust $\delta_i=(1-r_i)/3$ misst das Präfix gegenüber der Schranke eins. $\delta_0=0$ trotz lokal positivem Fehlbetrag bei $N>1$. Vor dem Schnitt ist er für positive Indizes strikt positiv. Es gilt

$$\sum_{i<\ell}\delta_i=\ell/3-c\ge\ell/3-C_\ell+Z/12.$$

Die Identität und der Preis sind formalisiert. Bei freien Präfixen ist die Untergrenze ohne Z exakt scharf. Bei Nichtabstieg mit Injektivität gilt die [zusätzliche Mindestanzahl Z](COLLATZ_RUNDE41_KOMPENSATION.md). Hinter dem Schnitt kann δ negativ sein. Diese Summe ist bei festem ℓ dieselbe Information wie c.

**B/F.** Bei ungleichen ungeraden Enden ist $|x_j-N|\ge2$, daher $|1-N/x_j|\ge2/x_j$. Bei festem N gilt sogar $2/(N+2)$ als Untergrenze durch Monotonie auf beiden Seiten. Für variable N ist kein solcher Schluss aus Parität allein möglich. Das rationale Wort 113 schließt exakt trotz positiver lokaler Quellen. Der Nachweis eines positiven Abstandes unter der Bedingung ungleicher Enden entscheidet nicht, ob Gleichheit eintritt. Ein Infimum von null für tatsächliche Zykluskandidaten wird nicht behauptet.
