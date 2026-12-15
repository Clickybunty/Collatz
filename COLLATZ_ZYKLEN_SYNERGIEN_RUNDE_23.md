# Runde 23 · Übertragungen auf positive Perioden

## Ein gemeinsames V für alle Perioden

Die Menge V aller periodischen positiven Punkte der verkürzten Abbildung T ist vorwärts abgeschlossen. T ist dort injektiv, da zwei periodische Vorgänger desselben Punkts auf dessen einzigem periodischen Umlauf liegen und dort der Vorgänger eindeutig ist. Alternativ iteriere nach der Gleichheit der Bilder noch ein gemeinsames Vielfaches beider Periodenlängen minus eins. Damit gilt der [Besuchssatz](COLLATZ_AUSNAHMEMENGE_BESUCHSDICHTE_RUNDE_23.md) sogar für die Vereinigung aller Perioden. Das zählt jeden Punkt genau einmal. Sämtliche ungeraden U-Periodenpunkte sind darunter, denn `shortClock` ordnet einer U-Rückkehr eine T-Rückkehr nach A Schritten zu.

Für eine zusätzliche primitive Periode mit k ungeraden Werten, Minimum N und Maximum M folgt daher
$$
M\gg k^{1/\theta}(1+\ln k)^{3/(2\theta)} .
$$
Die zyklische Wiederholung liefert keine weiteren verschiedenen Punkte. Auf einem einzigen Umlauf ist die Korrektursumme beschränkt. Auf unendlich vielen Umläufen wächst sie unbegrenzt.

## Summierbare Überschüsse über die gesamte Periodenfamilie

Schreibe $\mathcal P$ für die Menge primitiver U-Perioden bis auf Rotation, einschließlich des Fixpunkts. Ihre ungeraden Zustandsmengen sind disjunkt. Mit $\theta=H(1/\alpha)/\ln2$ gilt
$$
\sum_{P\in\mathcal P}(A(P)-k(P)\alpha)
=\sum_{x\text{ ungerade periodisch}}\log_2(1+1/(3x))<\infty .
$$
Die Summe ist durch (1) und die dyadische Abschätzung für V endlich. Sogar $\sum_P(A(P)-k(P)\alpha)^\theta<\infty$ folgt aus $(a+b)^\theta\le a^\theta+b^\theta$ für nichtnegative a,b und $\sum_{x\in V}x^{-\theta}<\infty$. Für eine einzelne Periode liegt der Überschuss bei $O(N^{\theta-1}/(1+\ln N)^{3/2})$, weil alle ihre ungeraden Werte mindestens N sind.

**Folge.** Bis auf höchstens endlich viele primitive Perioden müsste $A=\lceil k\alpha\rceil$ gelten. Tatsächlich hat jede Periode positiven Überschuss und nur endlich viele können mindestens 1 beitragen. Für jede Folge verschiedener Perioden tendiert der Überschuss gegen null. Eine absolute Größenannahme an $M/N$ entfällt hier. Daraus folgt kein Ausschluss sehr guter oberer Approximationen. Insbesondere wäre für das Legendre-Kriterium im Allgemeinen zusätzlich ein Fehler unter $1/(2k)$ beim unnormierten Überschuss hinreichend. Diese stärkere Rate wurde nicht gezeigt.

## Schließung und Hebungen

Am bekannten Fixpunkt 1 gilt $A=2$, $k=1$. Für jede weitere primitive Periode gilt
$$
0<A-k\alpha<k\log_2(1+1/(3N)),\quad
D=2^A-3^k>0,\quad DN=B.
$$
[`Word.flatIff` aus Runde 22](formal/lean/CollatzFormal/PeriodicLift.lean) ergibt bei primitivem Wort der Länge $k>1$ mit $D>0$ die Äquivalenz $q=1\iff m_{3k}=m_{2k}$. `flatHit` und `hitUnique` liefern ab der Minimumsrotation $4N\to2N\to N$ und den einzigen Treffer von $2N$ im ersten gewöhnlichen Umlauf nach $k+A-1$ Schritten. Der letzte ungerade Vorgänger erfüllt $3y+1=2^aN$, $a\ge2$.

[`returnLoss`](formal/lean/CollatzFormal/EscapeTest.lean) liefert auf jeder tatsächlichen Rückkehr negativen Zuwachs von $k\ln3-A_k\ln2$. Daher ist kein kritischer Start schließlich periodisch. Die neue kritische Hebungsaussage testet gerade den Bereich, den jede positive Periode irgendwann verlässt. Ihre Gültigkeit würde allein die Flucht ausschließen. Der Nachweis $m_{3k}>m_{2k}$ für alle geeigneten primitiven Wörter bleibt gesondert offen. Die [bedingte Rhin-Anwendung](COLLATZ_RHIN_AUDIT_RUNDE_21.md) wird für keine der hier abgeleiteten Summenschranken benötigt.
