# V3 · Drei komplementäre Massengrenzen

Angenommen sei ein primitiver Zyklus mit k verschiedenen ungeraden Zuständen, $k>1$, Minimum N, Maximum M, $F=\sum(x_i-1)$ und $A=\sum a_i$. Für die Ränge ab null gilt $x_{(j)}\ge N+2j$. Summation liefert $F\ge k(N+k-2)$. In Lean übernimmt rankSum die bereits sortierte Rangschranke. Die Verschiedenheit kommt aus Cycle.inj, die Schrittweite zwei aus der Parität.

## Dreierfreiheit und hohe Ränge

Jeder Nachfolger ist modulo 3 gleich $(-1)^{a_i}$, also dreierfrei. Schreibe $b_{2t}=N+6t$, $b_{2t+1}=N+6t+\delta$ mit $\delta=4$ bei N gleich 1 modulo 6 und 2 bei N gleich 5 modulo 6. Dann $F\ge\sum_{j<k}(b_j-1)$. Bei $k=2m$ ist das $k(N-1)+6m(m-1)+m\delta$. Bei $k=2m+1$ kommt ein weiterer Summand $N-1+6m$ hinzu. Dies ist die scharfe Grenze der reinen ungeraden dreierfreien Packung. Ihr quadratischer Leitkoeffizient ist 3/2.

Bei $n_1$ Anstiegen sind mindestens $n_1$ verschiedene Ziele in der Klasse 5 modulo 6 ab $(3N+1)/2$ nötig. Die größten $n_1$ Ränge dominieren die geordnete Liste dieser Ziele koordinatenweise. Schneide deshalb ihre bisherigen unteren Grenzen per Maximum mit den ersten $n_1$ Vertretern dieser Klasse. Auch $2k-A\le n_1$ genügt als schwächerer Parameter. Ebenso verlangen Quellen der Tiefe a mindestens $(2^aN-1)/3$. Verstärkungen für mehrere aufeinanderfolgende Einsen ergeben sich aus D03, für Zweien aus $4^t(y-1)=3^t(x-1)$. Bei überlappenden Gruppen dürfen die Kosten nicht nochmals addiert werden.

Für Stellenlisten werden exakte Randzustände als Singletons behandelt. Gleiche Kontexte, Zweier- und Dreierpotenzen und gerichtete Primklassen schränken die übrigen Listen ein. Bei unabhängigen Listen und Injektivität ist der kleinste erreichbare F-Wert exakt die [Zuordnung](COLLATZ_RUNDE35_V4_KOMPENSATION.md) mit Kosten −x nach Vorzeichenwechsel und Abzug von k. Sie enthält alle durch diese Listen ausgedrückten Rangschranken. Eine reine M02-Spannweite ersetzt die Verteilung nicht.

## Logarithmische Prüfung

Nur für die genaue geschlossene Rekursion liefert das Produkt
$$\Lambda=A\ln2-k\ln3=\sum_i f(x_i)>0,\qquad f(x)=\ln(1+1/(3x)).$$
Auf positiven x gilt $f'=-1/[x(3x+1)]$ und $f''=(6x+1)/[x^2(3x+1)^2]>0$. Damit liefert Jensen wegen verschiedener Zustände strikt $\Lambda>k f(1+F/k)$. Inversion der fallenden Funktion ergibt
$$F>\frac{k}{3(\exp(\Lambda/k)-1)}-k.$$
Bei k=1 oder konstantem Zustand gilt nur die schwache Variante. Für eine behauptete obere Schranke $F\le H$ mit $H+k>0$ muss daher
$$2^A(H+k)^k>(3(H+k)+k)^k$$
gelten. Das ist ein reiner Ganzzahltest nach Nennerbeseitigung. Die logarithmische Grenze kann unabhängig von einer konkreten Rangwahl verwendet werden, ist aber keine neue exakte Produktidentität.

Da $f''$ fällt (beide Summanden der Darstellung $f''=1/x^2-9/(3x+1)^2$ liefern nach Differentiation zusammen einen negativen Wert), folgt durch Taylor mit unterer Krümmung
$$\Lambda\ge k f(\bar x)+\tfrac12 f''(M)\sum_i(x_i-\bar x)^2.$$
G07 und $|x_{(j)}-x_{(i)}|\ge2(j-i)$ geben $\sum_i(x_i-\bar x)^2\ge k(k^2-1)/3$. Bessere bekannte Abstände dürfen paarweise eingesetzt werden. Ohne unabhängige enge Oberhöhe kann der Krümmungsterm sehr klein werden. Für die sieben großen Zuordnungsproben bleiben bereits die extremalen Massen weit oberhalb der einfachen Jensen-Grenze. Das ist keine neue globale Trennung.
