# Runde 20 · Die tatsächliche Nullstelle

**FORMAL VERIFIZIERT.** Für eine primitive ungerade Periode der Länge k mit Halbierungssumme A, von einer beliebigen ungeraden Stelle N aus gelesen, gilt im ersten gewöhnlichen Umlauf
$$
0\le t<k+A\quad\Longrightarrow\quad C^t(N)-2N=0\iff t=k+A-1.
$$
[`Cycle.hitUnique`](formal/lean/CollatzFormal/Hit.lean) braucht hier keine Minimalität. Die folgenden Lage- und Vorzeichenaussagen benutzen dagegen das globale Minimum. Der Satz zeigt, wo eine Nullstelle unter der Periodenannahme zwingend liegt. Er beweist keine Existenz einer solchen Periode.

## 1. Dynamik des vorzeichenbehafteten Abstands

Schreibe $z_t=C^t(N)$, $d_t=z_t-2N\in\mathbb Z$ und $\epsilon_t=z_t\bmod2=d_t\bmod2$ mit nichtnegativem Rest. Dann $d_0=-N$ und
$$
d_{t+1}=\begin{cases}
d_t/2-N,&\epsilon_t=0,\\
3d_t+4N+1,&\epsilon_t=1 .
\end{cases}
$$
Gemeinsam gilt $2d_{t+1}=(1+5\epsilon_t)d_t-2N+(10N+2)\epsilon_t$. Dies ist eine deterministische Rekursion. Für festes N enthält der signierte Abstand den ganzen aktuellen Zustand. Der Betrag allein verliert die Seite der Schwelle.

Für jedes ungerade N, auch ohne Zyklus, gilt $d_t=0\iff z_{t+1}=N$. Denn ein ungerades Argument liefert ein gerades Ergebnis und nur $2N$ halbiert sich zu N. Die möglichen unmittelbaren Vorgänger von $2N$ sind $4N$ sowie $(2N-1)/3$, falls letzterer ganzzahlig ist. Der zweite liegt unter N und ist im Zyklus mit Minimum N ausgeschlossen. Vor der Nullstelle stehen somit $d_{t-1}=2N$ und danach $d_{t+1}=-N$. Die Anfangsbedingungen $N>1$, $N$ ungerade und erste U-Periode $k>1$ schließen den Fixpunkt 1 aus.

## 2. Die Zeitstellen eines Blocks

Setze $x_0=N$, $x_{i+1}=U(x_i)$, $a_i=v_2(3x_i+1)$, $S_i=\sum_{j<i}a_j$ und $\tau_i=i+S_i$. Für jeden Block gilt exakt
$$
z_{\tau_i}=x_i,\qquad
z_{\tau_i+1+r}=2^{a_i-r}x_{i+1}\qquad(0\le r<a_i).
$$
Die Intervalle $[\tau_i,\tau_{i+1})$ partitionieren den Umlauf. In einer geraden Position mit $s=a_i-r\ge1$ ist
$$
d_{\tau_i+1+r}=2(x_{i+1}-N)+(2^s-2)x_{i+1}.
$$
Beide Summanden sind nichtnegativ. Null verlangt $s=1$ und $x_{i+1}=N$, und diese Bedingungen genügen. Die Injektivität im ersten Umlauf erzwingt $i=k-1$. Damit hat die gewöhnliche Periode die erste Länge $T=k+A$ und sämtliche Nullstellen liegen bei $t\equiv-1\bmod T$. Die Fortsetzung folgt aus Determinismus und Periodizität.

**Zusätzliche Ausschlüsse.** Außer der Nullstelle hat jede gerade Position $d_t\ge4$ (`evenSeparation`). Bei $s=1$ ist $d_t$ ein Vielfaches von vier, bei $s\ge2$ ist $d_t\equiv2\bmod4$ und $d_t\ge2N$. Insbesondere ist $2N+2$ unmöglich. Ungerade Positionen haben ungeraden Abstand und können die Null nicht treffen. Wegen $3\nmid x_i$ gilt für jede gewöhnliche Position $d_t\not\equiv-2N\bmod3$. Liegt $x_i<2N$, ist sein Abstand negativ und der folgende positiv. Davor steht $2x_i$ mit positivem Abstand, außer beim Minimum selbst. Negative Stellen sind also isoliert. Bei h ungeraden Rängen unter $2N$ gibt es h Übergänge von negativ nach positiv, $h-1$ von positiv nach negativ und einmal die Folge positiv, null, negativ. Das zählt gewöhnliche Schritte und unterscheidet sich vom Schnitt J02 in der ungeraden Folge.

## 3. Restzeit aus Vorgeschichte und Abstand

Vor Zeit t seien j Schritte vom Typ $3x+1$ und b Halbierungen erfolgt. Dann $t=j+b$. Im ersten Umlauf bis einschließlich der Nullstelle bleiben
$$
(k-j)+(A-1-b)=T-1-t
$$
Schritte zum Treffer. Hier sind k und A noch zu bestimmen. Aus G01 folgt
$$
k(1+\log_2(3+1/M))-1<T-1<k(1+\log_2(3+1/N))-1.
$$
Bei bekanntem $z=2N+d_t$ setze $s=v_2(z)$ und $u=z/2^s$. Ist $s>0$ und $u=N$, beträgt die Restzeit genau $s-1$. Ist $s>0$ und $u>N$, folgen zunächst s Halbierungen ohne Treffer. Für $s=0$ startet der nächste Abschnitt sofort bei u.

Für einen verbleibenden Abschnitt von l positiven U-Schritten ab u mit Exponentenwort a, Summe H und Zähler Q gilt
$$
2^HN=3^l u+Q.
$$
Für ungerade u und N ist dies nach [`timedMask`](formal/lean/CollatzFormal/Mask.lean) **notwendig und hinreichend** für die vorgegebenen Bewertungen und den Treffer von $2N$ nach weiteren $l+H-1$ gewöhnlichen Operationen ab u. Für den ersten Treffer ist zusätzlich jedes frühere Auftreten von N nach dem Abschnittsstart auszuschließen. Bei $u>N$ gilt $H>l\log_2 3+\log_2(u/N)$ und aus B03 $H\le l\lfloor\log_2((3M+1)/N)\rfloor$. Diese Schranken beschränken l und H und liefern ohne das verbleibende Wort keine allgemeine explizite Rückkehrzeit.

## 4. Verbindung mit dem Maximum

Ist $x_m=M$, dann $d_{\tau_m}=\delta$. Das gewöhnliche Maximum liefert dagegen $d_{\tau_m+1}=3M+1-2N=4N+3\delta+1$. Für die l ungeraden Schritte vom Maximum zum Minimum gilt
$$
(2^H-2\cdot3^l)N=3^l\delta+Q .
$$
Insbesondere ist die Restzeit ab M mindestens $l+\lfloor l\log_2 3+\log_2(2+\delta/N)\rfloor$. Ist die vorgegebene Summe H kleiner als die strikte Anforderung, entfällt genau dieser Weg. Bei binären Exponenten sind mindestens drei U-Schritte ab M nötig, da $(4/3)^2<2$.

Die Restklassen von $\delta$ filtern über diese Gleichung vorgeschlagene Suffixe. Beispielsweise muss im [inneren Bereich](COLLATZ_PI_STRUKTURPRUEFUNG_RUNDE_20.md) die rechte Seite nach Abzug von Q gleich $3^l\cdot101362347$ modulo $3^l\cdot127401984$ sein. Die Gleichung am Maximum und die affine Präfixgleichung müssen dieselbe Zeitstelle m verwenden. Eine zulässige Klasse entscheidet nicht, ob die letzte Halbierung erreicht wird. Die volle Gleichung für $u=N,l=k$ ist wieder G03 samt Festpunktbedingung. Die offene Frage nach der Existenz eines solchen Wortes bleibt bestehen.
