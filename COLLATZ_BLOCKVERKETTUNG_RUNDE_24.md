# Verkettung über die gemeinsame ungerade Zahl

## Zwei Wörter und ein freier Parameter

Für ein beliebiges positives Tiefenwort W mit Länge l und Summe s setze
$$
B_W=\sum_{j<l}3^{l-1-j}2^{S_j},\qquad 2^s y=3^l x+B_W.
$$
Iteration beweist die Formel. Rückwärts folgt aus einem ungeraden ganzzahligen y und der Gleichung für positives x die exakte Maske. Denn $B_W=3^{l-1}+2^{a_0}B_{\rm Rest}$, also teilt $2^{a_0}$ die Zahl $3x+1$. Nach Division gilt die Restgleichung. Rekursiv ist jeder Zwischenstart ungerade, da die rechte Konstante ungerade ist und der linke Term gerade. So ist jede Division exakt.

Mit $M=2^{s+1}$ gibt es genau einen Startrest
$$
r_W=(2^s-B_W)3^{-l}\pmod M,\quad 0<r_W<M.
$$
Dies gilt separat für jedes Präfix. Alle positiven Lösungen sind
$$
x=r_W+Mt,\quad y=y_0+2\cdot3^l t,\quad t\ge0,\quad
y_0=(3^l r_W+B_W)/2^s.
$$
Insbesondere $y\equiv B_W2^{-s}\pmod{3^l}$. Diese Dreierklasse allein garantiert bei kleinen y keinen positiven Vorgänger. Dafür braucht man $y\ge y_0$ bei passender Parität.

Für V mit Summe q muss $y\equiv r_V\bmod 2^{q+1}$ sein. Nach Halbierung erhält man
$$
t\equiv ((r_V-y_0)/2)\,(3^l)^{-1}\pmod{2^q}.
$$
**Kein Paar lokal zulässiger Blöcke scheitert allein an diesem Anschluss.** Der kleinste nichtnegative Rest $t_0$ liefert den neuen Vertreter $r_{WV}=r_W+Mt_0$. Dies folgt auch aus $B_{WV}=3^{|V|}B_W+2^sB_V$. Eine zusätzliche Vorgabe am Knoten kann sehr wohl scheitern.

## Beispiel und Ausschlüsse

12 führt von $11+16t$ nach $13+18t$. Für Anschluss 1 braucht man t ungerade. Der Start 11 scheitert, 27 funktioniert. Für Anschluss 12 braucht man $13+18t\equiv11\bmod16$, also $t\equiv7\bmod8$. Das kleinste Beispiel ist $123\to185\to139\to209\to157$. Das Ende des ersten Blocks liegt stets bei 4 modulo 9. Ein dort gefordertes Vielfaches von 3 oder ein Start unter 123 für 12|12 ist unmöglich. Die Endpunkte aller formal kritischen Blöcke steigen, denn $3^l>2^s$ und $B_W>0$. Für echte kritische Stellen sind sogar alle späteren Zustände größer als der jeweilige Anfang. Die inneren g-Minima sind von den Minima der tatsächlichen Höhe zu unterscheiden, weil R steigt.

[Die Fibonacci-Bedingung](COLLATZ_FIBONACCI_VERGLEICH_RUNDE_24.md) verbietet etwa 12 als ausgehenden Block an einem inneren Fibonacci-Rand. Eine bloße Forderung nach primem Gesamtstart verhindert dagegen kein endliches Wort.

## Unendlich viele Anschlüsse

An den Blockgrenzen $L_j$ wachsen die kleinsten Vertreter monoton. Ein einziger positiver Start existiert genau bei schließlich konstanten Vertretern. Denn ein fester Start ist bei hinreichend großem Modul selbst der kleinste Vertreter. Umgekehrt realisiert der konstante Wert durch Verschachtelung sämtliche Präfixe. Schon eine beschränkte Teilfolge genügt. Jeder falsche Anschluss am bisherigen Vertreter kostet mindestens das bisherige Modul (Lean `blockJump`). Bei lauter Einsen sind die Vertreter $2^{L_j+1}-1$, der 2-adische Grenzwert ist −1. Allgemeiner scheidet ein schließlich periodisches Blockwort aus. Ein periodisches Tiefenmuster bestimmt durch Eindeutigkeit aller Zweierklassen denselben positiven Zustand nach einer Periode, im Widerspruch zum positiven Randgewinn.

Eine äquivalente Prüfung direkt am Dreierrest ist möglich. Sei $z_j$ der kleinste positive **ungerade** Rest von $B2^{-S}$ modulo $3^L$, also $z_j<2\cdot3^L$, mit $L=L_j,S=S_L$. Berechne
$$
D_j=2^{-g_L} z_j-\tfrac13\sum_{i<L}2^{-g_i}.
$$
Multiplikation mit $3^L$ zeigt $D_j\in\mathbb Z$, ungerade, und $D_j\equiv r\bmod 2^{S+1}$. Hier ist $B/3^L$ genau die abgezogene Summe. Wegen $D_j<2^{S+1}$ gilt bei positivem D bereits $D_j=r$. Für einen festen positiven Start n wird $z_j$ schließlich das wirkliche Ende, denn $x_L/3^L=(n+B/3^L)/2^S\le(n+L/3)/2^S\to0$. Daher genügt und erfordert positive Realisierbarkeit, dass für ein festes K unendlich oft $1\le D_j\le K$ gilt. Dieser Test lässt sich vollständig ganzzahlig auswerten. Er beseitigt das Quantorenproblem noch nicht.
