# Runde 22 · Eine endliche Hebungsprüfung für Schließung und Treffer

Ein positives Exponentenwort w der Länge $k>1$ wird periodisch fortgesetzt. Es seien $A=S_k$, $P=2^A$, $B=B_k$, $D=P-3^k>0$, $q=D/\gcd(D,B)$. Die Vertreter $m_j$ gehören immer zur selben Rotation. Sie sind zunächst nur kleinste positive Starts der offenen Präfixe.

## Ein einziges konstantes Intervall

**FORMAL VERIFIZIERT** in [PeriodicLift](formal/lean/CollatzFormal/PeriodicLift.lean). Für $j\ge k$ gilt ohne Primitivitätsannahme
$$
m_{j+k}=m_j\ \Longrightarrow\
U^k(m_j)=m_j,\quad q=1,\quad C^{k+A-1}(m_j)=2m_j.
$$
Für primitive Wörter und $j\ge2k$ gilt sogar
$$
\boxed{m_{j+k}=m_j\iff q=1.}
$$
Somit genügt $m_{3k}=m_{2k}$. Bei $q>1$ muss bereits **in jedem** Abschnitt von k Hebungsentscheidungen ab Index $j\ge k$ mindestens eine echte Hebung liegen. Das unterscheidet periodische Wörter mit positivem D und Restnenner von allgemeinen niedrigen Wörtern mit beliebig langen Pausen. Die Umkehrung für $k\le j<2k$ wird nicht beansprucht.

### Beweis

Für jede positive Maske gilt $B_i<2^{2S_i}$. Bei $i=0$ ist das klar. Mit $p=2^{S_i}$ ist $3B_i+p<3p^2+p\le4p^2\le2^{2S_{i+1}}$. Damit $B<P^2$.

Sei $n=m_j=m_{j+k}$. Dann realisiert n die ersten $j+k$ Bewertungen. Wegen Periodizität realisiert $z=U^k(n)$ wieder das Präfix der Länge j. Wegen Minimalität von n in dieser Klasse gilt $z=n+t2^{S_j+1}$ mit $t\ge0$. Für $t>0$ wäre $z-n\ge P$. Aber
$$
P(z-n)=B-Dn<P^2.
$$
Also $t=0$ und $Dn=B$. `timedMask` gibt unmittelbar den angegebenen gewöhnlichen Treffer.

Umgekehrt liefert G03 bei primitivem Wort und $q=1$ eine tatsächliche erste Periode ab $n=B/D$. Dann $n\le B<P^2=2^{S_{2k}}$. Das Wort bleibt für alle Zeiten realisiert. Ab $j=2k$ sind die Moduln größer als n und die Vertreter daher gleich n. Dies beweist die behauptete Äquivalenz.

## Verknüpfung mit der Nennerprüfung

Für $P_0$ als Präfixlänge mit $P_0\le k$, $2^{S_{P_0}}>3^{P_0}$ und $r_{P_0}\ge r_0$ benutze die Rotation mit Resten $r_i=B_i^{\mathrm{rot}}\bmod D$ und $b_i=\lfloor B_i^{\mathrm{rot}}/D\rfloor$. Dann folgt aus [`Word.localJump`](formal/lean/CollatzFormal/LocalJump.lean) für primitive w und $j\ge2k$
$$
m_{j+k}>m_j\iff q>1
\iff \exists i<P_0:\ 3b_i+1>2^{a_i}b_{i+1}.
$$
Bei $P_0=k$ gelten die Randbedingungen automatisch, entsprechend `Word.residueJump`. `Word.maskClearance` prüft bei jedem tatsächlichen Start der Maske, ob $|B-Dn|<2P$ vorliegt. Die neue Rechnung verwendet die stärkere Teilbarkeit $P2^{S_j+1}\mid B-Dm_j$ **unter** der konstanten Fortsetzung. Sie folgt aus der zusätzlichen Startklasse des Bildes. Die Hebungsziffer $t_i$ und der Abrundungsfehler der rationalen Schleife werden dabei nicht punktweise identifiziert.

Für $q>1$ fehlt mindestens eine Bewertung bei $p^e\Vert D$ mit $p\ge5$. Da $B=3^{k-1}\sum_{i<k}2^{S_i}3^{-i}$ modulo $p^e$, wäre ein nichtverschwindender Summenrest hinreichend. Die Zweierkodierung gibt hierfür einen gleichwertigen endlichen Test. Ein von $q>1$ unabhängiger Beweis, dass dieser Test für alle primitiven Wörter eine Hebung zeigen muss, fehlt.

## Die Nullstelle am Minimum

Bei der Rotation zum kleinsten ungeraden Zustand N liefert [`Cycle.atMinimum`](formal/lean/CollatzFormal/MinimumBudget.lean) alle lokalen Präfixschranken. Für $0<i<k$ gilt wegen Primitivität sogar $x_i\ge N+2$, also
$$
B_i-(2^{S_i}-3^i)N\ge2^{S_i+1}.
$$
Bei $i=k$ muss der Ausdruck exakt null werden. Das budgetierte Endwort braucht $k\alpha<A<k\beta(N)$, also $\lceil k\alpha\rceil\le A\le\lfloor k\beta(N)\rfloor$. Der letzte Exponent a ist mindestens 2. Der Vorgänger $y=(2^aN-1)/3$ ist ungerade und $N+2\le y\le M$. Somit
$$
3N+7\le 2^aN\le3M+1,\qquad 2^aN\equiv1\bmod3 .
$$
Die letzte Strecke enthält $4N,2N,N$. Ihr Budget bis zum Treffer verbraucht alle k ungeraden Schritte und $A-1$ Halbierungen. [`hitUnique`](formal/lean/CollatzFormal/Hit.lean) lokalisiert für $0\le t<k+A$ die einzige Nullstelle von $d_t=C^t(N)-2N$ bei $t=k+A-1$. `flatHit` braucht für den Treffer allein kein Minimum. Eindeutigkeit im ersten Umlauf braucht die erste Periode.

Bedingte Gitter bleiben bestehen. Beispielsweise verlangt $243M+557<512N$ nach [Runde 20](COLLATZ_PI_STRUKTURPRUEFUNG_RUNDE_20.md) zusätzlich $N\equiv40786939\bmod63700992$ und $M-2N\equiv101362347\bmod127401984$. Die Bedingungen entscheiden die unbedingte Frage nach $m_{3k}>m_{2k}$ nicht. Der Mindestabstand des Maximums zu $2N$ wird nirgends als Verbot der geraden Nullstelle verwendet.
