# P5 · Längenunabhängige Belegung

**A · [Shell42](formal/lean/CollatzFormal/Shell42.lean).** Schreibe S für den Kurzschritt. Sei P eine endliche Menge positiver verschiedener Zahlen. Zunächst fordere für jede relevante Schale Injektivität von $S^{5t}$ auf P. Für $32^t\le x<32^{t+1}$ sei $m=5t$, s die Zahl ungerader Quellen bei diesen m Schritten.

## Endliche Einzelrechnung

Es gilt $2^m S^m x=3^s x+D$, wobei D nur vom Paritätswort abhängt. Bei gerader Quelle bleibt D erhalten, bei ungerader wird $D\leftarrow3D+2^j$ nach j vorangegangenen Schritten. Induktion gibt $D+2^m\le3^m$. Gleiches Paritätswort bei zwei Starts erzwingt $2^m\mid x-x'$ als ganze Differenz, denn 3 ist invertierbar. Der Code aus Quotient $\lfloor x/2^m\rfloor$ und Paritätswort ist injektiv. Der Quotient durchläuft höchstens die 31 Möglichkeiten 1 bis 31.

* Bei $s\le3t$ ist $S^m x<32\cdot27^t+(3/2)^{5t}$. Für die Zählung ganzer Bilder verwendet Lean die stärkere Grenze mit abgezogenem Eins aus der Offsetabschätzung. Wegen der Injektivität gilt die obere Schranke auch für die Anzahl.
* Bei $s>3t$ gewichte die Paritätswörter mit $(3/2)^s$. Die Gesamtmasse ist höchstens $31(5/2)^m$ durch Ausmultiplizieren über die beiden Bits. Division durch $(3/2)^{3t}$ begrenzt die Anzahl ohne Verteilungsannahme.

Damit ist die Anzahl geteilt durch $32^t$ höchstens
$$g_t=32(27/32)^t+(243/1024)^t+31(3125/3456)^t.$$
Dies gilt auch bei t=0. Der Beweis verwendet ausschließlich endliche Summen. Die reale Gewichtung liefert dieselbe rationale Konstante.

## Uniforme Summe

Für $32^J\le\min P$ gilt nach Summation
$$\sum_{x\in P}1/x\le H(J)=\frac{32(27/32)^J}{1-27/32}+\frac{(243/1024)^J}{1-243/1024}+\frac{31(3125/3456)^J}{1-3125/3456}.$$
Lean beweist die Teleskopgleichung $H(j)=g_j+H(j+1)$, die endliche Majorante lengthFree und $H(J)\to0$ durch tailLimit. Insbesondere braucht man keine vorab bekannte größte Höhe. Für unendliche Mengen mit denselben Injektionen gilt dies für jede endliche Teilmenge, also auch für das Supremum ihrer Summen.

## Warum die Injektivität wirklich gilt

1. **Zyklus.** Die U-Quellen eines Cycle liegen auf demselben periodischen S-Weg mit Periode $A_k$. Dies zeigen iterateShort und die Präfixzeit. Kollidierende Bilder nach m Schritten kann man bis zu einem gemeinsamen Vielfachen der Periode weiterführen. Dann waren die Quellen gleich. cycleComp verwendet die tatsächliche Definition Cycle und ihre Injektivität.
2. **Injektive unendliche U-Bahn.** shortPath lokalisiert die ungeraden Zeitpunkte. oddSlot zeigt, dass keine ungeraden Zwischenzeitpunkte fehlen. Bei $i<j$ und $S^m x_i=S^m x_j$ führt man vom späteren Bild bis zum ungeraden $x_{j+m}$ weiter. Das frühere Bild erreicht denselben Wert zu einem echt früheren Zeitpunkt. distinctImage liefert also $x_a=x_{j+m}$ für $a<j+m$. Bei Injektivität unmöglich.
3. **Endliche verschiedene U-Quellen.** Die Fortsetzung braucht nicht injektiv zu sein. Von den k Quellen entferne für die Schale t die letzten $\min(k,5t)$. Für die übrigen wäre die eben gezeigte Wiederholung noch im Stück. Die Randkosten sind höchstens
$$E(J)=\sum_{t\ge J}5t/32^t=\frac{5J\cdot32/31+160/961}{32^J}.$$
finitePath prüft die Abschätzung $H(J)+E(J)$ per endlicher Induktion. Auch $E(J)\to0$ wegen $J\le2^J$. Bei einem tatsächlich periodischen Weg zählt höchstens ein Umlauf, nie beliebig viele Wiederholungen.

## Einordnung

[Die analytische Zählung aus Runde 23](COLLATZ_AUSNAHMEMENGE_BESUCHSDICHTE_RUNDE_23.md) behandelt bereits injektive vorwärts abgeschlossene Mengen einschließlich periodischer Punkte. Ihre asymptotische Potenz ist günstiger. Hier liegen explizite Konstanten, endliche Randkosten und eine Lean-Kette bis zum Zyklusprodukt und zur bisherigen Cap-Voraussetzung vor. [Optimierung und exakte Kontrollen](COLLATZ_RUNDE42_KOMPENSATION.md).
