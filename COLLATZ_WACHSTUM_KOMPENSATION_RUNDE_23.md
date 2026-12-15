# Runde 23 · Länge, Kosten und spätere Kompensation

## Genau welche Schritte wachsen?

Für ungerades $x>1$ wächst U genau bei Tiefe 1. Für Tiefe mindestens 2 gilt $U(x)\le(3x+1)/4<x$. Bei 1 ist Tiefe 2 stationär. Ein Lauf von l Einsen ab x erfüllt mit Endwert y
$$
2^l(y+1)=3^l(x+1),\qquad 2^{l+1}\mid x+1,\qquad 3^l\mid y+1.
$$
[`longRise` und `riseClass`](formal/lean/CollatzFormal/GrowthMasks.lean) beweisen die Identität und die Teilbarkeiten. Umgekehrt ist der Lauf genau $v_2(x+1)-1$ Schritte lang, denn $x\equiv3\bmod4$ entspricht Tiefe 1 und bei jedem solchen Schritt sinkt $v_2(x+1)$ exakt um 1. Somit sind mehr als $\log_2(x+1)-1$ aufeinanderfolgende Anstiege unmöglich.

Am Ende eines maximalen Laufs schreibe $x+1=2^{l+1}u$ mit ungeradem u. Dann
$$
y=2\cdot3^l u-1,\qquad v_2(3y+1)=1+v_2(3^{l+1}u-1).
$$
Der nächste Schritt hat mindestens Tiefe 2. Für jede vorgeschriebene Tiefe $r\ge2$ ist genau die ungerade Klasse
$$
u\equiv (3^{l+1})^{-1}(1+2^{r-1})\pmod{2^r}
$$
erforderlich und ausreichend. Es gibt also unabhängig von l positive Starts mit nächster Tiefe genau 2. Ein mit l wachsender Zwang zur unmittelbaren Tiefenkompensation ist **WIDERLEGT**.

## Eine obere Wachstumsschranke mit erzwungenen Abstiegen

Sei $s_j$ die verstrichene Zahl der U-Schritte unmittelbar nach dem j-ten Schritt mit Tiefe mindestens 2 und $s_0=0$. Diese Stellen existieren unbegrenzt, da kein positiver Start unendlich viele Einsen in Folge hat. Setze $c=\log_2(n+1)$ und $\alpha=\log_2 3$. Wegen $x_i+1\le(n+1)(3/2)^i$ folgt
$$
s_{j+1}-s_j\le\log_2(x_{s_j}+1)\le c+(\alpha-1)s_j,
\quad s_j\le c(\alpha^j-1)/(\alpha-1).
$$
Für $d=H_2(L)$ Abstiege bzw. stationäre Zweierschritte bis vor L ist $L<s_{d+1}$. Daher
$$
d>\log_\alpha(1+(\alpha-1)L/c)-1,\qquad A_L\ge L+d .
$$
Diese deterministische untere Schranke verbietet extrem weit auseinanderliegende Abstiege. Für eine injektive Bahn liefert die [beschränkte Korrektur](COLLATZ_WACHSTUMSHOEHE_RUNDE_23.md) mit $\lambda=\ln2/\ln\alpha$
$$
x_L\ll_n (3/2)^L(1+L)^{-\lambda},\qquad
X_L\ll_n (3/2)^L(1+L)^{-\lambda}.
$$
Die zweite Aussage folgt, da die rechte Vergleichsfolge schließlich steigt. Eine exponentielle Lücke zur polynomialen unteren Höhenanforderung bleibt bestehen.

## Ein beliebiger Abschnitt und seine Reserve

Für l Schritte ab x mit Summe S und Zähler B ist $2^l$ nur die kleinste mögliche Zweierpotenz im Nenner. Exakt gilt $y=(3^l x+B)/2^S$. Ein Anstieg liegt genau bei $(2^S-3^l)x<B$ vor. Für einen zuvor erreichten unteren Schutzwert m ist nach weiteren j Schritten ab y mit Summe T und Zähler Q die notwendige und hinreichende Endbedingung
$$
2^T m\le3^j y+Q,
\quad\text{äquivalent zu}\quad
T\le j\alpha+\log_2(y/m)+R_{l,j},
$$
wobei $R_{l,j}$ die Korrektur auf dieser Anschlussstrecke bezeichnet. Die Bedingung muss für **alle** ihre Präfixe gelten, um keinen Zwischenabstieg unter m zuzulassen. Bei Injektivität und früherem Besuch von m ist m durch $m+2$ zu ersetzen. Ein zusätzlicher Halbierungsschritt bei gleichem Eingangsprodukt halbiert den momentanen Quotienten. Das freie Ändern einer Bewertung bei unverändertem Start wäre unzulässig.

Nach einem reinen Lauf der Länge l ist die Reserve zum Laufbeginn $\log_2(y/x)=l(\alpha-1)+\log_2((x+1)/x)-\log_2((y+1)/y)$. Für eine spätere Rückkehr unter x muss $T-j\alpha$ diese Reserve zuzüglich der Anschlusskorrektur übersteigen. Für jedes feste l und jede endliche Wartezeit kann man nach dem Lauf eine 2 und beliebig viele Einsen vorgeben. Die Maske besitzt positive Vertreter. Für $l\ge1$ bleibt schon nach der 2 der Wert über x, denn $(3/4)(3/2)^l>1$. Die folgenden Einsen vergrößern ihn. Somit erzwingt l allein keine endliche Frist für das Unterschreiten von x. Die Frage nach irgendeiner späteren Kompensation auf einer konkreten positiven Bahn bleibt offen.
