# Runde 18 · Warum der Abstand relativ positiv ist

**FORMAL VERIFIZIERT** durch [RelativeGap](formal/lean/CollatzFormal/RelativeGap.lean), einschließlich `gap_pos`. Hier wird der [Beweis aus Runde 16](COLLATZ_SYNERGIEN_RUNDE_16.md) mit den Definitionen aus Runde 17 abgeglichen. Der Beweis hat zwei voneinander unabhängige Längenschranken. Nahe der doppelten Höhe lassen sich zu wenige verschiedene Fenster unterbringen, um die zahlentheoretisch erforderliche Periodenlänge zu erreichen.

## Definitionen

Für die ungerade Periode der Länge $k>1$ setze
$$
X=M-N,\quad H=\log_2(M/N),\quad A=\sum a_i,\quad
\rho=A/k,\quad \alpha=\log_2 3,\quad t=k/\gcd(A,k).
$$
Mit $e_i=\log_2(1+1/(3x_i))$ ist $E=\sum e_i=A-k\alpha$ nach Multiplikation der Übergänge. Hier bezeichnet E den logarithmischen Überschuss. Für rationale Schleifen ist $q$ der gemeinsame gekürzte Nenner, im ganzzahligen Fall $q=1$. Setze
$$
F(r)=r^r/(r-1)^{r-1},\quad \theta(r)=\ln F(r)/\ln3,\quad
\theta_0=\theta(8/5),\quad l=1+\lfloor\log_3(qX/2)\rfloor .
$$
Die absoluten Konstanten sind
$$
\kappa=(7/5)30^5 2^{9/2}\ln2\ln3,\quad K=1+\kappa,\quad J=\lceil16K\rceil,
$$
$$
T_1=(2^{8/5}-3)^{-1},\qquad T_2=(3^J3^{\theta_0})^{1/(1-\theta_0)},
\qquad T_3=[(2\mathrm e)^\kappa(4J)^K]^2,
$$
$$
N_*=\max(2,T_1,T_2,T_3),\qquad c=\min(1/N_*,2^{1+1/J}-2).
$$
In Lean entsprechen $\theta_0,\max(T_1,T_2),N_*,c$ den Namen `θ`, `cut J`, `cutoff`, `gap`. Die Zahl $\mathrm e=\exp(1)$ stammt aus der natürlichen Logarithmusform. Es gilt $2^8>3^5$ und $8^8<3^8 5^5$, also $T_1>0$ und $F(8/5)<3$. Aus $F(r)=r(1+1/(r-1))^{r-1}>1$ folgt $0<\theta_0<1$. Alle Größen sind endlich, $K>4$, $J>64$, beide Einträge des Minimums sind positiv. Keine davon enthält Zyklusdaten.

## Untere Forderung an k

[Logarithms](formal/lean/CollatzFormal/Logarithms.lean) instanziiert `Matveev.matveev_real` im [festgeschriebenen Paket](formal/lean/lake-manifest.json). Der Faktor ist $1.4\cdot30^{n+3}n^{4.5}d^2(1+\ln d)$ mal den Höhen und $1+\ln B_*$. Hier sind $n=2$, $d=1$ über $\mathbb Q$, die positiven Basen 2 und 3 haben Höhen $\ln2,\ln3$, jeweils größer als $0.16$. Die Exponenten $A,-k$ erlauben $B_*=2k$ wegen $k<A<2k$ aus dem Produkt und $N>1$. Das Produkt $2^A3^{-k}>1$ ist von eins verschieden. Damit
$$
(2\mathrm e k)^{-\kappa}<D/3^k=2^E-1.
$$
Für $0<E\le1$ liefert die Sekante $2^E-1\le E$. Weiter $E<k/(3N\ln2)<k/N$. Also
$$
N<(2\mathrm e)^\kappa k^K .
$$
Der zusätzliche Exponent 1 in K kommt vom Faktor k der Fehlersumme. Dies ist der benötigte Teil von N03. Die Anwendung steht in [Near](formal/lean/CollatzFormal/Near.lean). Matveev wird für diese untere Forderung benötigt, die Zählungen kommen ohne ihn aus.

## Zwei Einsätze der Fensterzählung

1. **R06.** Bei zwei gleichen Fenstern der Länge l zeigt Subtraktion der affinen Wege, dass die verschiedenen ungeraden normierten Endzähler mindestens $2\cdot3^l$ auseinanderliegen. Primitivität sichert verschiedene Endstellen mit verschiedenen Werten. Die Wahl von l macht das unmöglich. Die k Fenster sind also verschieden. Unter den unabhängigen geometrischen Gewichten $p_a=\rho^{-1}(1-1/\rho)^{a-1}$ summieren sich ihre Gewichte zu höchstens eins. Jede Stelle wird l-mal gezählt, das geometrische Mittel ist $F(\rho)^{-l}$. Daher $k\le F(\rho)^l\le(3qX/2)^{\theta(\rho)}$. Der Faktor 3 deckt den zusätzlichen Schritt in l ab.
2. **T01.** Rotiere zu N. Mit $S_i=\sum_{j<i}a_j$ ist $\log_2(x_i/N)=i\rho-S_i+d_i$, wobei $d_i=\sum_{j<i}e_j-iE/k$ periodisch ist und Breite höchstens E hat. Jede Differenz innerhalb eines Umlaufs ist eine Differenz zweier Zahlen in $[0,E]$. Gruppiere $\{i\rho\}$ in J gleiche Intervalle. Für Gruppenrand b und Position $0\le j\le l$ liegt $S_{i+j}-\lfloor i\rho\rfloor$ zwischen $b+j\rho+\min d-H$ und $b+j\rho+1/J+\min d+E$. Bei $1\le H+1/J+E<2$ gibt es höchstens zwei ganze Möglichkeiten. Zwei erfordern, dass der Bruchteil der oberen Grenze höchstens $H-1+1/J+E$ beträgt. Der Wechsel vom Rand zum einzelnen Start erweitert den Kreisbogen um $1/J$. Das verschobene t-Gitter mit gleicher Vielfachheit kostet höchstens $1/t$ am Rand. Somit ist der mittlere Anteil je Position höchstens $\Psi=H-1+2/J+E+1/t$. Die Differenzen der Präfixe bestimmen das Fenster. Bei $m_b$ Doppelwahlen passen höchstens $2^{m_b}$ Starts in Gruppe b. Für die Gruppengrößen $k_b$ gilt $\sum_b k_b2^{-m_b}\le J$. Das geometrische Mittel über alle Starts liefert $\log_2(k/J)\le(l+1)\Psi$. Hier ist das gewichtete Mittel wesentlich.

## Endlicher Widerspruch unter der Gegenannahme

Für $N<N_*$ ist $cN<1$, während J06 $\delta\ge3$ gibt. Sei jetzt $N\ge N_*$ und $M\le(2+c)N$. Dann $1<H\le1+1/J<\log_2 3$, also $X<2N$. Aus $T_1$ folgt $\rho<\log_2(3+1/N)\le8/5$. Wegen $(\ln F)'=\ln(r/(r-1))>0$ liefert R06
$$
k\le(3N)^{\theta_0},\qquad E<k/N\le3^{-J}
$$
mit der letzten Ungleichung genau durch $T_2$. Kürze $A/k$ mit $g=\gcd(A,k)$. Dann $2^E-1\ge 2^{A/g}/3^t-1\ge3^{-t}$ durch den positiven ganzzahligen Zählerunterschied. Also $t>J$. T01 ist anwendbar, denn $E<1/J$ und $1+3/J<2$. Die fünf Anteile in Einheiten $1/J$ sind höchstens $1+2+1+1$. Mit $l+1\le2+\log_3 N$ folgt
$$
k\le J2^{(5/J)(2+\log_3 N)}\le4J N^{1/(2K)} .
$$
Die 4 kommt von $2^{2\cdot5/J}\le4$, die 16 in J gibt Spielraum für $5/J\le1/(2K)$ und $\ln2<\ln3$. Einsetzen in die untere Forderung ergibt $N<(2\mathrm e)^\kappa(4J)^K\sqrt N$, also $N<T_3$. Das widerspricht der Fallwahl. Der Exponent 2 in $T_3$ beseitigt die Wurzel.

Damit gilt die strikte Lücke für jede einzelne erste Periode, auch für $1<N<2^{73}$. Wiederholungen haben dieselben Extrema. Der Familienwert aus T02 ist keine Eingabe. Weder eine beobachtete Lücke noch eine endliche Startwertprüfung geht ein.
