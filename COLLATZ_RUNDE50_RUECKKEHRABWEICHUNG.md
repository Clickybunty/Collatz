# P1 · Welche Größe soll verschwinden?

Für positive natürliche n sei C die klassische Operation mit $3n+1$ auf ungeraden Quellen und Halbierung sonst. T integriert auf ungeraden Quellen die erste Halbierung. U führt von einer ungeraden Quelle zum ungeraden Ziel nach allen $a=v_2(3n+1)$ Halbierungen. Der bekannte Umlauf hat entsprechend die Längen 3, 2, 1. Jede positive Periode enthält eine ungerade Stelle, denn reines Halbieren fällt strikt. Rotation zum Minimum und Kontraktion oder Expansion der geraden Ketten erhalten dieses Minimum und die erste Rückkehr.

**Offene Kandidaten.** Ab $x_0=N>1$ ungerade setze $x_{i+1}=U(x_i)$, $a_i=v_2(3x_i+1)$, $S_j=\sum_{i<j}a_i$, $A=S_k$. Für einen ersten Rückkehrversuch seien die k Quellen verschieden und $x_i>N$ für $0<i<k$. Das Ende bleibt frei. Die U-, T- und C-Zeiten sind k, A und $k+A$. A ist auch die Zahl klassischer Halbierungen, $h=A-k$ zählt zusätzliche gerade T-Eingänge. Alle späteren ungeraden Ziele sind dreierfrei. Für einen Zusatzzyklus wäre auch $3\nmid N$, $N\equiv3\bmod4$, da sonst der erste Schritt fällt.

**Geprüft.** Induktion über $B_0=0$, $B_{i+1}=3B_i+2^{S_i}$ ergibt $2^{S_j}x_j=3^jN+B_j$. Setze $G=2^A-3^k$. In dieser Runde gilt die Vorzeichenkonvention
$$\Delta=B_k-GN=2^A(x_k-N).$$
[deviation](formal/lean/CollatzFormal/Dust50.lean) folgt aus openPath über ganzen Zahlen. Bei $G\le0$ ist die Abweichung positiv. Sonst bleibt genau die Frage, ob $GN=B_k$ sein kann. Eine tatsächliche Abweichung ist wegen ungerader Endpunkte durch $2^{A+1}$ teilbar. Das liefert eine Lücke **nach** Ausschluss der Null.

**Präfixschnitt.** Nach j Schritten sei $x=x_j$, $t=k-j>0$, $s=A-S_j$, $R=2^sN-3^t x$. Dann $\Delta=2^{S_j}(B_{\rm Rest}-R)$ durch Aufteilen der gewichteten Summe. Jede unabhängig bewiesene positive Restdistanz liefert somit eine untere Grenze für die ganze Abweichung. Bei wechselndem s sind die Schnitte getrennt auszuwerten. Siehe [Restextrema](COLLATZ_RUNDE50_RESTEXTREMA.md).
