# Welche Kurven dieselbe Rechnung darstellen

|Form|Tatsächliche Verbindung|Grenze|
|---|---|---|
|Hyperbel, Exponential- und Logarithmuskurve|$1/x=\exp(-\ln x)$ und $f=\ln(1+1/(3x))$.|Die neue Achse ist keine Zeit.|
|Logistische Kurve und Sigmoid|Für $h(t)=f(e^t)$ ist $-h'(t)=1/(1+3e^t)$. Die Ableitung dieses Anteils ist $-p(1-p)$.|Exakte logistische Differentialgleichung in der logarithmischen Höhe. Keine logistische Iteration der Bahn.|
|Potenz, Wurzel|Momente in x und Abstände nach monotonen Koordinatenwechseln, etwa $s=\sqrt x$.|Eine strikt steigende Transformation erhält die Nullfrage.|
|Geometrische und harmonische Reihe|Wachstumsfaktor 3/2 in x+1, Halbierung in x. Korrekturen bei verschiedenen Quellen durch harmonische Teilsummen begrenzt.|Der Wechsel zwischen den Koordinaten verhindert einen einheitlichen geometrischen Abstieg.|
|Rekursive Differenzen, Fibonacci|$B_{j+1}=3B_j+2^{S_j}$. Fibonacci-Wörter sind ein Vergleich für niedrige Wortkomplexität.|Keine Fibonacci-Rekursion der Collatz-Werte.|
|Sägezahn, Rotation, periodisch und quasiperiodisch|Phase $\{\log_2(x/N)\}$, Schritt um $\log_2 3+f(x)/\ln2$ modulo eins. Das R47-Raster kontrolliert endliche Fenster.|Abrupte Sprünge an der Naht entstehen auch beim Koordinatenwechsel.|
|Sinus, Kosinus, Wellen, gedämpfte Schwingung|Charaktere messen Histogramme exakt, Rechteckfenster haben bekannte Übertragungsfunktion.|Dämpfung und periodische Rückkehr müssen separat bewiesen werden.|
|Spiralen, Fraktale und Selbstähnlichkeit|Affine Umkehrzweige $y\mapsto(2^a y-1)/3$ mit Restbedingungen und Paritätszylinder.|Ein frei gewählter Winkel erzeugt Spiralen. Eine gemeinsame fraktale Dimension der natürlichen Bahn ist daraus nicht abzuleiten.|
|Geometrische Verteilung, Abweichung von Gleichverteilung|Die relative Dichte der Tiefe a unter ungeraden Starts ist $2^{-a}$. Histogrammabweichungen sind messbar.|Keine Grenzverteilung einer einzelnen positiven Bahn.|

Beim Skalieren um c entsteht auf der dreifachen Rohstufe die Differenz $1-c$. Die Symmetrie der Eins ist exakt lokal. Die Krümmung von f und der Streuungspreis bleiben bei rationalen geschlossenen Kanten mit Minimum über eins erhalten. Für die geometrische Interpretation zeigt [die Vergleichsgrafik](methodM01/cuts.svg) zwei wirklich verschiedene Auslöschungsvorgänge mit exakten Sprungstellen.
