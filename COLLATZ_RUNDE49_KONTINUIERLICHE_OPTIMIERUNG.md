# P11 · Ränge statt einzelner Schwellen

Setze $q=665,w=10001/10000$. Für jede Teilmenge eines q-Fensters mit Verhältnis R der extremen reduzierten Höhen und Größe j+1 gilt
$$2^{j/q}\le wR.$$
Andernfalls liefert sparse mit r=j einen Widerspruch. Das Verhältnis ist rational. Für die absteigend geordneten Hochlaufanfänge und separat die aufsteigend geordneten y aller Positionen ergibt sich
$$p_j=\min(1/2,\max(1/3,2^{j/q}/(3w)))\le N/x_{(j)},\qquad N/y_{[j]}\le\min(1,w2^{-j/q}).$$
Die Kappung bei 1/2 setzt nur die Kostenkurve über physisch mögliche Ränge hinaus fort. Definiere $D_0=q^{-1}\sum_{j<q}\min(1,w2^{-j/q})$ und L linear zwischen den Werten $L(n)=\sum_{j<n}p_j$. Dann ist L konvex. Der Integralansatz liefert dieselbe Ordnung, da $1/z=1/3+\int_z^3 t^{-2}dt$ für $z=x/N$ und man die Zahl unter t durch die Obergrenze über t ergänzt.

**Gemeinsamer Preis.** In jedem Fenster mit n Anfängen kosten diese mindestens L(n). Jede übrige hohe Stelle kostet mindestens 1/4. Jede Position wird q-mal erfasst, also
$$Q\ge(k/q)L(qg/k)+(u-g)/4.$$
Dies folgt durch Jensen oder die Stützgeraden. Da $W_b=(k-P_b)_+/(b+1)\le g+(u-g)/(b+1)$ und die Steigungen höchstens 1/2 betragen, folgt für jedes $b\ge1$
$$Q\ge(k/q)L(qW_b/k).$$
Eine nützliche Familie gleichzeitiger Stützgeraden für $1/3\le\tau\le10/21$ lautet
$$Q\ge\tau g+(u-g)/4+(10/21-\tau)r-(k/q)\sum_{j<q}(\tau-p_j)_+.$$
Denn ein erhöhter virtueller Treffer kostet mindestens $10/21$, auch als Fortsetzung. Auf jedem Anfang wird zunächst $\min(\tau,p_j)$ gebucht. Der Zusatz ist nur der ungedeckte Teil. [tangent](formal/lean/CollatzFormal/One49.lean) prüft den Übergang von der angenommenen Preisgeraden zur Formel mit $\tau(k-P_b)/(b+1)$ anstelle der ersten zwei Terme. Die Summen- und Rangargumente sind Papierbeweise.

## Periodenraster

Für $\gcd(k,A)=1$ gilt dieselbe Rechnung mit $q=k,w=\exp K$. In natürlichen Logarithmen unterscheiden sich die Phasen von $iA\ln2/k$ modulo $\ln2$ um $d_i=\sum_{j<i}\ln(1+1/(3x_j))-iK/k$. Für jedes Paar ist $|d_i-d_j|\le K$, da sowohl Teilkorrektur als auch anteiliges K in $[0,K]$ liegen. Ein Bogen der Länge $\ln R$ wird deshalb in der Grundbewegung von einem Bogen der Länge höchstens $\ln R+K$ überdeckt. j+1 verschiedene Rasterpunkte erfordern mindestens $j\ln2/k$, auch über die Naht. Allgemein ersetze die Rastergröße durch $k/\gcd(k,A)$ und wiederhole jeden Rang entsprechend der Vielfachheit.

Die reelle Optimierung ist für die einzelnen Ranguntergrenzen scharf im entspannten Listenproblem. Arithmetische Erreichbarkeit der Extremallisten und gleiche Extremalität beider Ordnungen wurden nicht angenommen. Die Kurve bleibt bei dünnen Hochläufen nahe der Steigung 1/3.
