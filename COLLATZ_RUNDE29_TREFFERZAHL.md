# Runde 29 · Wachstum der Trefferzahl

**MATHEMATISCH BEWIESEN.** Unter den [Zyklusvoraussetzungen aus P1](COLLATZ_RUNDE29_P1_E08.md) und $M>(2+\gamma)N$ mit $\gamma>0$ gilt für $m=\min(N,k)$
$$
h\ge\frac{3\gamma}{13(2+\gamma)}m .
$$
Für $0<\gamma\le1$ darf 13 durch **10** ersetzt werden. Die Wahl $\gamma=\min(1,336555\cdot\mathrm{gap})$ ist für alle Zusatzperioden zulässig nach [gap_pos und T03](formal/lean/CollatzFormal/RelativeGap.lean) und [strongerGap](formal/lean/CollatzFormal/Stronger.lean). Damit ist die Voraussetzung unabhängig von der Trefferzahl gesichert. Die Konstante ist sehr klein.

## Beweis

Für die erste Behauptung genügt bei $h\ge m/4$ bereits $3/13<1/4$. Sonst $k>4h$ und $N>4h$. Bei $r\ge4$ ergibt (1) aus P1 $1-1/\rho\le2h/(3N+1)<1/6$. Der zyklische Produktvergleich erzwingt
$$r\le(2\rho)^{(k-h)/(k-2h)}<(12/5)^{3/2}<4.$$
Also $M<4N$. Aus density folgt
$$
h\ge\frac{\delta}{M}\frac{(3N+1)k}{3M+k}>
\frac{\gamma}{2+\gamma}\frac{3Nk}{12N+k}
\ge\frac{3\gamma}{13(2+\gamma)}m .
$$
Die letzte Abschätzung benutzt $12N+k\le13\max(N,k)$.

Für die zweite Behauptung genügt $h\ge m/8$, da der verlangte Faktor höchstens $1/10$ ist. Sonst $k,N>8h$. Bei $r\ge3$ wäre $1-1/\rho\le3h/(3N+1)<1/8$. Wegen $(k-h)/(k-2h)<7/6<6/5$ wäre $r<(16/7)^{6/5}<3$ (prüfe $16^6<3^5\cdot7^6$). Damit $3M+k<9N+k\le10\max(N,k)$ und dieselbe Rechnung liefert die Verschärfung.

## Obergrenze und Reichweite

**MATHEMATISCH BEWIESEN.** Auf J gilt $y_j\le r\rho/4$, sonst $y_j\le r$. Aus $\prod y_j=1$ folgt $4^h\le r^k\rho^h$. Bei $r\rho<4$ ist also $h/k\le\ln r/\ln(4/\rho)<1$. Allgemein gilt auch $h\le k-z\le k-1$. Die reelle Obergrenze und die Wachstumsuntergrenze sind etwa bei $r$ nahe 2 und $\rho$ nahe 1 weit voneinander entfernt. Keine erzwingt eine unzulässige vollständige Blockzerlegung.

In einer hypothetischen Familie mit $k\to\infty$ muss auch $N\to\infty$ gelten. Zu endlich vielen Minima gehören wegen Determinismus und Primitivität nur endlich viele Perioden. Folglich wächst h unbeschränkt entlang jeder solchen Folge. Für festes h ist zunächst nur das Minimum von N und k effektiv beschränkt. Viele Treffer lassen kurze neutrale Läufe zu. Ein universeller Ausschluss folgt nicht.
