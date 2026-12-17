# L1 · Scharfe Differenzgrenze

Seien $D=2^a,\ a\ge1$, ganze x,y,z, $Dy=3x+1+e,\ Dz=3y+1+e$. Für $h>0$ und $x,z\equiv r\bmod h$ setze $L=r+h\lceil(l-r)/h\rceil,\ U=r+h\lfloor(u-r)/h\rfloor$. Zunächst gelten nur $l\le x,\ z\le u$, keine Positivität, Ordnung oder Mittelbox.

Subtraktion gibt $(D+3)y=3x+Dz$. Weil $\gcd(D+3,3)=1$, ist $D+3$ Teiler von $z-x$. Umgekehrt liefert jedes $d=z-x=(D+3)t$ den ganzzahligen Mittelwert $y=x+Dt$. Damit ist $d\in q\mathbb Z,\ q=\operatorname{kgV}(h,D+3)$, und die größte Differenz ist $\delta=q\lfloor(U-L)/q\rfloor$. Es gilt
$$1+e=(D-3)x+D^2d/(D+3)=(D-3)z+9d/(D+3).$$

| Bereich | Maximum von $1+e$ | erreichendes Paar |
|---|---|---|
| $D<3$ | $(D-3)L+D^2\delta/(D+3)$ | $(L,L+\delta)$ |
| $D>3$ | $(D-3)U+9\delta/(D+3)$ | $(U-\delta,U)$ |

Der erste Koeffizient entscheidet, welches Ende festzuhalten ist. Die Differenzkoeffizienten sind positiv. Beide Formeln sind damit scharf. Bei $U<L$ bleibt das einseitige Problem mit negativer Differenz lösbar. Fordert man beide Enden in derselben Box oder $x\le z$, ist es dann leer. Bei strikter Ordnung braucht man $\delta>0$. Für $\delta=0$ ist das konstante Tripel zulässig, soweit keine weitere Bedingung entgegensteht. D=3 ist keine Zweierpotenz und die Teilerherleitung entfiele. h=1 ist erlaubt. Bei zusätzlichen Boxen bleibt nur die Obergrenze garantiert. Für feste d schneide die x-Grenzen mit den um −d verschobenen z-Grenzen und um $-Dt$ verschobenen y-Grenzen, kombiniere Restklassen per CRT und optimiere am passenden Rand. Ein leerer Schnitt hat kein Maximum.

## Schnitt 77

$x\ge5139,\ z\le11623,\ x,z\equiv11\bmod12$ gibt $L=5147,U=11615,q=60,\delta=6420$. Daher $1+e\le-5147+4\cdot6420/5=-11$. Gleichheit bei (5147,7715,11567). Die alte zweite Möglichkeit hat e=−24.

Unter positiven ungeraden geordneten Zuständen, gleicher Fehlerkomponente und positivem Zuwachs sind die sechs Endbedingungen irredundant. In Reihenfolge untere x-Grenze, x modulo 4, x modulo 3, obere z-Grenze, z modulo 4, z modulo 3 lauten die Weglasszeugen

| x | y | z | e |
|---:|---:|---:|---:|
|5111|7703|11591|72|
|5141|7721|11591|18|
|5139|7715|11579|12|
|5147|7739|11627|36|
|5147|7727|11597|12|
|5147|7723|11587|4|

Mit der vollständigen alten Mittelbox $y=7715,7727,7739$ reichen die Bedingungen 1,3,4,5. Aus $5y=3x+2z$ folgen x modulo 4 und z modulo 3 bereits durch Reduktion. Weglasszeugen für die vier übrigen sind (5123,7715,11603), (5139,7715,11579), (5147,7739,11627), (5147,7727,11597). [Kontrolle](pruefe_runde34.py) prüft auch 2665 scharfe Maxima. [Lean](formal/lean/CollatzFormal/Signs.lean) trennt Teilbarkeit, Abrundung, Schranken, Erreichbarkeit und beide konkreten Ausschlüsse.
