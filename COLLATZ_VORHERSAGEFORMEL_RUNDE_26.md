# Vorhersage ohne Durchlaufen der Bahn

Für ungerades $N>0$ sei $x_k=U^k(N)$, $Y_k=3x_k+1$, $T=2^aN$ mit $a\ge2$. Das Vorzeichen von $D=T-Y_k$ ist positiv unter der Marke. Bei $k=0$ gilt exakt $D=T-3N-1$. Im Folgenden ist $k\ge1$.

## A · Vollständiges Wort

Für die tatsächlichen Tiefen, ihre Präfixsummen $A_i$ und $S=A_k$ liefert [die affine Formel](COLLATZ_ASYMMETRIEFORMEL_RUNDE_26.md) direkt
$$
2^S D=(T-1)2^S-3^{k+1}N-3B_k.
$$
Eine vorgegebene Folge lässt sich unabhängig durch die einzige Kongruenz $3^kN+B_k\equiv2^S\bmod 2^{S+1}$ prüfen. Rückwärts folgt aus einem ungeraden ganzzahligen Endwert durch Reduktion der Gleichung modulo 3 die Ganzzahligkeit des Vorgängers, dessen Zähler $2^{a_{k-1}}x_k-1$ ungerade ist. Wiederholung liefert alle Schritte. Positivität folgt auch aus den positiven affinen Präfixen.

## B · Scharfe Hülle bei fester Summe [A]

Schreibe $p=3^k$. Die [Extremalwörter](COLLATZ_PLUS_EINS_AKKUMULATION_RUNDE_26.md) liefern
$$
l(s)=1+\frac{3(p(N+1)-2^k)}{2^s},\qquad
u(s)=1+\frac{3pN+p}{2^s}+3((3/2)^{k-1}-1).
$$
Damit $T-u(S)\le D\le T-l(S)$ und $|D|\ge\max(0,l(S)-T,T-u(S))$. Beide Extremwerte sind über abstrakte Wörter optimal. Die Zweierklasse des festen Starts kann beide verwerfen.

## C · Nur N und k, deterministisch [A,B]

Beide Funktionen fallen streng. Setze $c=3(p(N+1)-2^k)$ und
$$
s_0=\max(k,\lceil\log_2(c/(T-1))\rceil).
$$
Dies ist die erste mögliche Summe mit $l(s_0)\le T$. Der Logarithmus wird exakt durch die Bitlänge von $\lfloor(c-1)/(T-1)\rfloor$ berechnet. Jede kleinere Summe erzwingt $Y_k\ge l(s_0-1)>T$, jede größere oder gleiche erzwingt $Y_k\le u(s_0)$. Daher
$$
\boxed{|D|\ge H=\min\{l(s_0-1)-T,\ \max(0,T-u(s_0))\}.}
$$
Bei $s_0=k$ entfällt der erste Term. Für eine obere Schranke gilt $4\le Y_k\le u(k)$ und somit $|D|\le\max(T-4,u(k)-T)$. Für jede dieser Garantien sind nur Potenzen und rationale Operationen nötig. $H=0$ lässt beide Möglichkeiten offen.

**Gitterkorrektur.** Runde $H$ auf die kleinste ganze Zahl $h\ge H$ auf, die modulo 18 eine der Klassen $\pm(T-4),\pm(T-16)$ trifft. Denn $Y_k$ kann ab $k=1$ nur 4 oder 16 modulo 18 sein. Für $N=9,k=2$ ist $s_0=3$, $l(2)=65{,}5$, $u(3)=34$, also $H=2$. Die Bahn erreicht genau diese Schranke.

## Endliche Reduktion eines unendlichen Minimums [A]

Speziell für $T=4N$ setze $s=\lfloor\log_2(3p)\rfloor-1$. Es gilt $s>k$ und $2^{s+1}<3p<2^{s+2}$, da $3^{k+1}>2^{k+2}$ und keine Zweierpotenz vorliegt. Definiere
$$
b=3p/2^{s-1}-4,\quad e=4-3p/2^s,\quad C=p/2^s+3(3/2)^{k-1}-2.
$$
Beide Steigungen sind positiv. Bei $S<s$ ist $Y_k-4N>bN$ durch die positive Korrektur. Bei $S\ge s$ ist $4N-Y_k\ge eN-C$ durch $u(s)$. Folglich
$$
\boxed{|D|\ge\max(0,\min(bN,eN-C)).}
$$
Der Abstand wächst für **festes k** mindestens linear mit N. Ein Treffer verlangt $N\le C/e$. Für jeden gewünschten Abstand $h\ge0$ genügen zur Suche nach $|D|\le h$ die ungeraden Starts bis
$$
K=\left\lfloor\max(h/b,(h+C)/e)\right\rfloor.
$$
Beispiel $k=16$ mit $h=8$ ergibt $K=8729$. Bei $N=125$ erzeugt die Bahn 502 statt 500. [Ergebnisse für die ersten 20 k](COLLATZ_NUMERISCHE_VALIDIERUNG_RUNDE_26.md). Der Test endet für jedes feste k. Die Grenzen sind nicht gleichmäßig in k. Eine bedingungslose positive Lücke für sämtliche k und N>1 bleibt offen.

## Prognose über Startmengen

Für festes k und gleichgewichtete ungerade Starts bis X, $X\to\infty$, hat $S=s$ Masse $\binom{s-1}{k-1}2^{-s}$ durch Zählen der Kompositionen und die Startklasse. Der Überschuss $Y_k>4N$ hat daher Grenzanteil der Summen $k\le S<s$ mit s aus dem vorigen Abschnitt. Der Vorzeichenbeweis gilt oberhalb einer endlichen Ausnahmeschwelle. Nach [Runde 25](COLLATZ_HALBIERUNGSHAEUFIGKEIT_RUNDE_25.md) geht der Mittelwert von $Y_k/(4N)=3Q_k/4+1/(4N)$ gegen $3/4$, der normierte Gewichtsanteil eines Wortes gegen $3^k4^{-S}$. Diese Gewichtung und die Startmasse beantworten verschiedene Fragen. Keine der beiden ist ein Zeitgesetz für eine einzelne Bahn.
