# P9 · Was die obere Grenze erreicht

Bei festem k ist $A\ge A_0=\lfloor k\log_2 3\rfloor+1$ und $K_0=A_0\ln2-k\ln3>0$. Damit gilt $N<kD_0/(3K_0)$. Für jedes A prüfe anschließend $3NK+L(N,k,A)<kD_0$ in den Sprungzellen von P. Auf jeder Familie $K/k\ge\eta>0$ gilt gleichmäßig $N<D_0/(3\eta)$, z.B. für $A/k\ge8/5$ bereits unter vier Millionen. Auch $3^{53}>2^{84}$ beseitigt $53A\le84k$. Bei guten oberen Approximationen geht $K/k$ gegen null. Die [Matveev-Abschätzung](COLLATZ_RUNDE48_MASKENREICHWEITE.md) liefert eine wachsende polynomiale Hülle. Auch eine Schranke vom Rhin-Typ $K>k^{-C}$ mit positivem C ergäbe nur $O(k^{C+1})$. Kein unkontrollierter Einsatz einer expliziten Rhin-Konstante.

## Durchgehende Ausschlussschwelle für 47468 / 75235

|Verfahren mit b=11 und Dreierform|ab N|
|---|---:|
|R48|1005841384|
|Rangpreis, alter Deckel|1005280219|
|beide 665er-Ränge|1005267243|
|beide Periodenränge|1004613010|

[Rechenweg](tools49/bounds.py) · [Daten](research/round49/bounds.json). Mit $z=1-3^k/2^A$ wird K durch die ersten drei Summanden von $-\ln(1-z)$ und Rest höchstens $z^4/(4(1-z))$ eingeschlossen. Für den Periodenpreis reicht $w=1/(1-K_{\rm oben})$. Die Startnäherung für die q-te Wurzel wird durch zwei exakte Potenzvergleiche korrigiert. Die Iteration rundet die Potenz nach unten, den Kehrwert nach oben. Jede Zelle des konstanten e bis 1050000000 wird einzeln geschnitten, darüber reicht die alte Kapazität. Die Gegenrichtung unmittelbar vor jeder Schwelle bestätigt die Grenze des jeweiligen rational gerundeten Tests.

Differenz zur alten Schwelle 1228374. Das Vergleichspaar war durch R47 schon ausgeschlossen. Eine k-unabhängige obere Grenze für alle Zusatzzyklen, insbesondere $N\le1$, fehlt. Die Reduktion auf N allein durch unbeschränktes Durchlaufen der k wäre kein endliches Entscheidungsverfahren.
