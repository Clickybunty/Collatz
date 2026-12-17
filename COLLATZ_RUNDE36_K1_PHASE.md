# K1 · Warum die Null bei 66943 fehlt

**Der Ausschluss dieses Worts ist jetzt bis Cycle formalisiert.** [Originalwort](research/round35/cost_gaplink.json) · [16 Wege](research/round36/gap.json) · [Lean](formal/lean/CollatzFormal/Phase.lean).

Am Minimum $x_0=N=66943$ seien $k=306$, $S_j=\sum_{\ell<j}a_\ell$, $T_j=3^j/2^{S_j}$, $B=1+1/(3N)$. Ein exakter Schritt erfüllt $2^{a_i}x_{i+1}=3x_i+1$. Die tatsächlich eingeführten Fehler sind dann null. Im Listenmodell bezeichnet $\epsilon_i=2^{a_i}x_{i+1}-3x_i-1$ die Abweichung. Für vier Kanten ab 103 gilt
$$D^*=C^*-F=-\sum\epsilon_i,\quad F=\sum(x_i-1),\quad C^*=\sum(4-2^{a_i})x_{i+1}+4(x_{103}-x_{107}).$$

## Ableitung der Listen

Die ersten und letzten 14 Schritte geben $x_{14}=1221439$, $x_{292}=61555103917$, $S_{14}=18,S_{292}=443$. Für $14<j<292$ setze $P=x_{14}T_j/T_{14},R=x_{292}T_j/T_{292}$. Aus den Faktorgrenzen $1<1+1/(3x)\le B$ folgt der Schnitt von $[P,PB^{j-14}]$, $[RB^{j-292},R]$, $[NT_j,NT_jB^j]$ und $[N+2,\infty)$. Runde nach innen. Hinzu kommen $2^{a_{j-1}}x_j\equiv1\bmod3$ und $3x_j+1\equiv2^{a_j}\bmod 2^{a_j+1}$. Die Klassen ergeben Weite $6\cdot2^{a_j}$.

| j | $S_j$ | ganzzahlige Höhe | Gitter | Index |
|---|---:|---|---|---|
|103|161|318711–318835|318719+12a|0…9|
|104|162|478069–478255|478073+24b|0…7|
|105|164|358554–358693|358561+24c|0…5|
|106|166|268917–269021|268927+12d|0…7|
|107|167|403377–403534|403385+24f|0…6|

Für 104 und 105 genügen jeweils die hintere Untergrenze und die vordere Obergrenze. Lean berechnet nur diese vier Höhenabschätzungen. Die restlichen drei Variablen dürfen in ihren Klassen beliebig weit laufen. Die vollständige Liste dient der numerischen Schärfe.

## Teilbarkeit, Phase und Lage

Wegen der beiden gerichteten Klassen und ungeradem Folgewert ist $\epsilon_i$ durch $3\cdot2^{a_i+1}$ teilbar. Für 1221 schreibe die Fehler in Zwölfern als
$$E=-1+4b-3a,\quad G=2+8c-6b,\quad H=2+4d-6c,\quad J=-1+4f-3d.$$
Die beiden Gleichheiten $E=J,G=H$ liefern $D^*=-24(E+G)$. Die Teilbarkeit erlaubt die Null. Setze $t=D^*/24$. Es folgt $a-d\equiv0\bmod4$, da 3 invertierbar ist. Außerdem $4d=14c-6b$. Damit
$$4t=12a+8b-32c-4\equiv12d+8b-32c-4=10(c-b)-4\bmod48.$$
Nach Division durch zwei und Multiplikation mit $5^{-1}=5\bmod24$ erhält man
$$c-b\equiv10(t+1)\pmod{24}.$$
Die Indexgrenzen geben $-7\le c-b\le5$. Die Nullphase würde −14 oder 10 oder einen entfernteren Vertreter verlangen.

Für beliebige konstante Anfangsterme $E_0,G_0,H_0,J_0$ statt −1,2,2,−1 gilt analog $a-d\equiv J_0-E_0\bmod4$ und $4d=14c-6b+G_0-H_0$. Dies ergibt
$$4t\equiv10(c-b)-4(E_0+G_0)+12(J_0-E_0)+3(G_0-H_0)\bmod48.$$
Diese Fassung prüft generalPhase, die Spezialfälle phase und phaseGap.

## Schärfe und Weglassproben

Alle $10\cdot8\cdot6\cdot8\cdot7=26880$ Belegungen liefern 16 gebundene Wege und genau $24\{-13,-8,-6,-1,1,4,6,13\}$. Der Nullindexvektor liefert −24. Der Vektor $(4,7,3,0,4)$ liefert die Zustände $(318767,478241,358633,268927,403481)$ und die beiden Fehler 180 und −192, also +24. Beide Wege sind injektiv. Die Phase allein beschreibt nicht alle erreichbaren Werte.

| weggelassene Gruppe | Indizes a,b,c,d,f | Fehler in Zwölfern |
|---|---|---|
| $E=J$ | 2,0,0,0,1 | −7,2,2,3 |
| $G=H$ | 1,0,0,1,0 | −4,2,6,−4 |
| Nullsumme | 0,0,0,0,0 | −1,2,2,−1 |
| obere Differenzgrenze | 27,0,10,35,6 | −82,82,82,−82 |
| untere Differenzgrenze | −9,14,0,−21,5 | 82,−82,−82,82 |

Die letzten beiden Zeilen benutzen unbeschränkte Indexgeraden mit nur der jeweils verbliebenen Halbgrenze. In der Variante mit zwei ganzen Indexintervallen kann man beim Entfernen von c den vierten Zeugen verwenden und beim Entfernen von b den Zeugen $(7,-10,0,15,-4)$. Diese Minimalität gilt relativ zu den festen Gittergleichungen. [K2](COLLATZ_RUNDE36_K2_ELIMINATION.md) überprüft zusätzlich alle Einzelintervalle, auch alternative Koordinaten. Injektivität trägt hier nichts bei, weil die fünf ursprünglichen Intervalle disjunkt sind.

Der [Nachprüfer](pruefe_runde36.py) vergleicht alle 307 codierten Präfixsummen mit dem gespeicherten Wort. Der Schlusssatz setzt genau die Wortdaten, das Minimum und Cycle voraus. Er nutzt keine falsche spätere Präfixtiefe und keine vollständige affine Endgleichung.
