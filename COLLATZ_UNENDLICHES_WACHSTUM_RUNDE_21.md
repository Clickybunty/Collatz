# Runde 21 · Notwendige Eigenschaften einer nichtperiodischen Bahn

## Flucht und Halbierungsbilanz

Bei einer deterministischen Abbildung erzwingt jede Wiederholung eine schließlich periodische Bahn. Eine injektive Folge positiver ganzer Zahlen trifft jede endliche Menge nur endlich oft. Für jede Schranke L liegen daher schließlich alle Werte über L. `escape` formalisiert dies auch für die gewöhnliche Folge. Jedes positive gerade Glied gelangt nach endlich vielen Halbierungen zu einem ungeraden. Die U-Folge einer nicht schließlich periodischen Bahn ist also ebenfalls injektiv und geht gegen unendlich.

Für $\alpha=\log_2 3$ und $R_k=\sum_{i<k}\log_2(1+1/(3x_i))$ folgt $R_k/k\to0$ per Cesàro. Aus der [Bilanz](COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md) ergibt sich
$$
\frac{A_k}{k}=\alpha+\frac{R_k}k-\frac{\log_2(x_k/x_0)}k,\qquad
\boxed{\limsup A_k/k\le\alpha}.
$$
**FORMAL VERIFIZIERT** als schließliche strikte obere Schranke $\alpha+\epsilon$ für jedes $\epsilon>0$ in `divergentBudget`. Die letzte Logarithmusdifferenz ist schließlich positiv. Ein Grenzwert des Quotienten wird nicht verlangt. Bei $A_k/k\to s$ beträgt die logarithmische Wachstumsrate $\alpha-s$. Insbesondere lässt $s=\alpha$ subexponentielles Wachstum offen. Exakt gilt $x_k\to\infty\iff k\alpha+R_k-A_k\to+\infty$.

## Eine quantitative Verschärfung durch Injektivität

**MATHEMATISCH BEWIESEN.** Ab Index 1 sind die $x_i$ teilerfremd zu 6, weil $3x_{i-1}+1$ nicht durch 3 teilbar ist. Für jeden Abschnitt der Länge l sind die Werte paarweise verschieden. Unter den positiven ganzen Zahlen liegen in jedem Block $6j+1,\dots,6j+6$ nur $6j+1,6j+5$ in diesen beiden Klassen. Die Summe der Kehrwerte ist folglich höchstens die der ersten l zulässigen Werte plus 1 für den möglichen ersten Sonderwert. Block 0 trägt höchstens $1+1/5$ bei, jeder weitere höchstens $1/(3j)$. Mit $\ln(1+t)\le t$ folgt gleichmäßig für jeden Startindex h und $l\ge1$
$$
R_{h+l}-R_h\le \frac{1+1+1/5+(1+\ln l)/3}{3\ln2}.
$$
Damit ist $A_k-k\alpha-(\ln k)/(9\ln2)\to-\infty$, denn der übrige positive Teil ist beschränkt und $\log_2(x_k/x_0)\to\infty$. Für jeden Abschnitt mit $x_{h+l}\ge x_h$ liegt die lokale Exponentensumme höchstens bei $l\alpha$ plus der angezeigten Korrektur. Ein beliebig weit überhöhtes Budget auf einem solchen Abschnitt ist damit ausgeschlossen.

Sei $h_r(k)$ die Anzahl der Exponenten r unter den ersten k. Exakt gilt
$$
h_1(k)=2k-A_k+\sum_{r\ge3}(r-2)h_r(k).
$$
Damit liegt die untere zeitliche Häufigkeit von 1 mindestens bei $2-\alpha$. Die geometrische Häufigkeit $1/2$ allein widerspricht dem nicht. Jede Grenzverteilung der empirischen Häufigkeiten hat Mittel höchstens $\alpha$ durch Abschneiden bei endlicher Tiefe. Schon koordinatenweise Konvergenz zu allen geometrischen Häufigkeiten ist daher ausgeschlossen. Die gewöhnlichen Halbierungsanteile an Blockenden haben Limes superior höchstens $\alpha/(1+\alpha)$. Innerhalb eines Blocks nimmt der Anteil nach dem ungeraden Schritt nur zu, sodass dieselbe obere Grenze auch in gewöhnlicher Zeit gilt.

## Logarithmische Phasen trotz abweichender Tiefen

Für $m\in\mathbb Z\setminus\{0\}$ setze $z_i=\exp(2\pi\mathrm i m\log_2 x_i)$ und $\lambda=\exp(2\pi\mathrm i m\alpha)$. Eindeutige Primfaktorzerlegung ergibt $\lambda\ne1$. Aus dem Übergang folgt $|z_{i+1}-\lambda z_i|\le2\pi|m|c(x_i)$. Teleskopieren ergibt
$$
\left|\frac1k\sum_{i<k}z_i\right|\le
\frac{2+2\pi|m|R_k}{k|1-\lambda|}=O_m((1+\ln k)/k).
$$
Nach dem [Weyl-Kriterium und der Phasenrechnung aus Runde 20](COLLATZ_MATHEMATISCHE_KONSTANTEN_RUNDE_20.md) sind die gebrochenen binären Logarithmen gleichverteilt. Dieselbe Rechnung gilt gleichmäßig auf verschobenen Abschnitten, weil die Kehrwertschranke uniform ist. Die ganzzahligen Exponenten fallen im Kreischarakter heraus. Die Aussage kontrolliert daher keine Zweierrestklassen der Zustände.

## Die genauen Quantoren

**ÄQUIVALENZ.** Jede positive ungerade Bahn hat $\liminf A_k/k>\alpha$ genau dann, wenn es keine divergierende positive Bahn gibt. Dasselbe gilt mit $\limsup$ anstelle von $\liminf$. Denn eine schließlich periodische Bahn hat nach einem endlichen Vorlauf den Mittelwert ihres Zyklus, der wegen der positiven Korrektur strikt über $\alpha$ liegt. Der Abstand von $\alpha$ darf von der Bahn abhängen. Dies lässt zusätzliche Zyklen zu. Der bekannte Fixpunkt hat Mittel 2.

**HINREICHENDE BEDINGUNG.** Würde jede ungerade Bahn für jede feste Tiefe die geometrischen zeitlichen Häufigkeiten besitzen, wäre der Limes inferior durch endliche Teilsummen mindestens 2. Die Prämisse ist schon bei 1 falsch. Beschränkt man sie auf nichtperiodische Bahnen, wäre sie wegen des obigen Ausschlusses dieser Häufigkeiten bereits gleichwertig mit deren Nichtexistenz. Dagegen ist $A_k/k\to2$ für jede positive ungerade Bahn genau äquivalent zur Rückkehr aller Starts zu 1, da zusätzliche Perioden einen Mittelwert unter 2 hätten.

**OFFEN.** Eine positive Fluchtbahn müsste dauerhaft von der Startverteilung abweichen. Ob eine solche ganzzahlige Realisierung existiert, wird durch Gleichverteilung der Phasen und die festen Anfangsklassen nicht entschieden.
