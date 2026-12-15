# Runde 22 · Exakte Drift und arithmetische Sperren

## Der richtige Test für einen Abstieg

Für die tatsächliche Bahn eines positiven ungeraden n seien $\alpha=\log_2 3$, $R_k=\sum_{i<k}\log_2(1+1/(3x_i))$ und $W_k=A_k-k\alpha-R_k$. Aus [`logBudget`](formal/lean/CollatzFormal/OrbitDrift.lean) folgt $-W_k=\log_2(x_k/n)$. Nach [`affineGround`](formal/lean/CollatzFormal/MinimumBudget.lean) gilt sogar
$$
W_k\le0\iff x_k\ge n\iff B_k\ge(2^{A_k}-3^k)n.
$$
Der genaue Abstand ist
$$
B_k-(2^{A_k}-3^k)n=2^{A_k}(x_k-n)\in 2^{A_k+1}\mathbb Z .
$$
Für $W_k<0$ ist er mindestens $2^{A_k+1}$, für $W_k>0$ höchstens $-2^{A_k+1}$. Die Gleichheit null ist der echte Rückkehrfall. Ein dauerhaft nichtpositives W für $n>1$ kennzeichnet genau einen Mindeststart in G. Die schwächere Voraussetzung $n\in E$ erzwingt diese Vorzeichenfolge nicht durch ihre Definition.

**Endlicher Ausschluss.** Liegt $D_k=2^{A_k}-3^k>0$ vor und hat der Weg bis einschließlich k keinen Rückkehrtreffer und keinen Abstieg, muss
$$
n\le\frac{B_k-2^{A_k+1}}{D_k}.
$$
Übersteigt schon der kleinste Vertreter des Präfixes diese Schranke, ist die ganze Klasse als streng über dem Start verbleibender Weg ausgeschlossen. Bei $D_k<0$ ist dagegen $x_k>n$ automatisch. Die fehlende universelle Aussage müsste garantieren, dass jede positive Realisierung irgendwann die Schranke verletzt oder bei einer Rückkehr eine unabhängige Schließungssperre trifft.

## Logarithmischer Symmetriebruch

Für 1 gilt exakt $3+1=4$, also $\alpha-2+\log_2(4/3)=0$. Jede weitere primitive positive Periode hätte ausschließlich Werte größer als 1, damit
$$
\alpha<A/k<\beta(N)=\log_2(3+1/N)<2.
$$
Ein Beweis von $A/k\ge2$ für jede positive primitive Periode wäre genau ein Beweis des Ausschlusses aller zusätzlichen Perioden. Umgekehrt gilt die Forderung bei Ausschluss, weil nur der Fixpunkt übrig bleibt. Ein ganzzahliges A macht $A/k$ nicht ganzzahlig. Aus $A<2k$ folgt lediglich $A\le2k-1$.

Für das Histogramm $h_r$ gilt $h_1=2k-A+\sum_{r\ge3}(r-2)h_r$. Damit ist eine erhebliche Zahl von Einsen erforderlich. R06 und T01 begrenzen die von einem Zyklus benötigten und belegbaren Fenster. Sie geben kein Gesetz einer unabhängigen geometrischen Zeitfolge auf einer Periode. Die Phasenrotation ändert die Reihenfolge der Exponenten zyklisch. Sie erhält $A/k$, jedoch im Allgemeinen nicht jede Präfixbedingung. Die Rotation zum Minimum erfüllt die stärkere lokale Schranke.

**Algebraische Gegenprobe zu einem schwächeren Schluss.** Das primitive Wort $(1,2,2)$ hat $k=3,A=5,D=5,B=23$. Es ist die einfachste Form eines einzelnen Anstiegs vor zwei Abstiegen in diesem Beispiel. Alle Präfixe seiner periodischen Fortsetzung erfüllen $S_i\le5i/3<\beta i$ für $i>0$, und $3^3<2^5$. Dennoch ist $B/D=23/5$ positiv rational mit $q=5$. Dies ist eine symbolische Konstruktion, keine Startwertsuche. Sie zeigt die Vereinbarkeit von niedrigem Budget mit rationaler Schließung und widerlegt die Folgerung auf positive Ganzzahligkeit. Die [lokale Schranke](COLLATZ_PRAEFIXSCHWELLEN_RUNDE_22.md) schließt dieses Präfix am ganzzahligen Minimum aus.

## Nichtperiodische Realisierung

Für injektive Bahnen liefert [Runde 21](COLLATZ_UNENDLICHES_WACHSTUM_RUNDE_21.md) $R_k\le(\ln k)/(9\ln2)+O(1)$ und $x_k\to\infty$. Daher
$$
A_k-k\alpha-\frac{\ln k}{9\ln2}\to-\infty,\qquad
\limsup A_k/k\le\alpha.
$$
Für eine injektive Mindestbahn muss zusätzlich bei jedem wiederholten Anfangsfenster der Länge l an Stelle t gelten
$$
x_t\ge n+2^{A_l+1},\qquad
(3/2)^t(n+1)\ge n+1+2^{A_l+1}.
$$
Denn $x_t$ liegt in derselben Klasse wie n, kann nicht n sein und ist größer. Die zweite Schranke folgt durch Iteration von $U(x)+1\le(3/2)(x+1)$. Dies schränkt kurze Wiederholungen in einer stabilisierten positiven Realisierung ein. Es erzwingt keine frühe Wiederholung. Eine solche zusätzliche kombinatorische Forderung wäre gesondert zu beweisen.
