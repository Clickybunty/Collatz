# Sieben Anordnungen und ihre Maßstäbe

![Referenzkurven](research/visualizations/round24/curves.png)

| Anordnung | Definition im Experiment | Was das Bild prüft |
|---|---|---|
| Gold | $r=\sqrt n,\ \theta=2\pi n/\varphi^2$ | Annäherungen der Winkel durch Fibonacci-Schritte |
| Ulam | 1 im Ursprung, rechts, oben, links, unten, Lauflängen 1,1,2,2,… | Quadratpolynome auf Diagonalen |
| Sacks | $r=\sqrt n,\ \theta=2\pi\sqrt n$ | Ausrichtung der Quadratzahlen |
| Archimedisch | $r=1+0{,}5\theta$ | konstanter Windungsabstand $\pi$ |
| Logarithmisch | $r=\exp(2\theta\ln\varphi/\pi)$ | Faktor $\varphi$ pro Vierteldrehung |
| Fibonacci | Quadrate 1,1,2,3,5,8,13,21 | stückweise konstante Krümmung $1/F_j$ |
| U-Wachstum | $r_i=\log_2 x_i,\ \theta_i=i\pi/8$ | tatsächliche Differenzen der Logarithmen |

Die glatten Referenzen laufen von 0 bis $5\pi$. Die Viertelbögen drehen jeweils um 90 Grad und treffen mit gemeinsamer Tangente aufeinander. Ihre Krümmung springt an Größenwechseln. Die logarithmische Spirale besitzt dagegen bei jeder Drehung eine feste Ähnlichkeitsskalierung. Die beiden Bilder ähneln sich bei großen Quadraten über das Verhältnis aufeinanderfolgender Radien.

## Welche Arme haben eine arithmetische Ursache?

Bei Ulam liegt $(k,-k)$ auf $(2k+1)^2$. Die anderen Ecken derselben Schale liegen um $2k,4k,6k$ Zahlen davor. Auf der rechten oberen Diagonale steht folglich $4k^2-2k+1$. Für $k\equiv1\bmod3$ ist dieser Wert durch 3 teilbar, ab k=4 also zusammengesetzt. Das erzeugt regelmäßige Lücken. Die Eckenrechnung folgt aus der Seitenlänge $2k$ in Gitterschritten. Ein einzelner linearer Rest beschreibt die gesamte Diagonale nicht.

Bei Sacks liegen $n=k^2$ auf der Achse und $k^2+k+c$ für festes c asymptotisch um eine halbe Drehung versetzt, da $\sqrt{k^2+k+c}-k\to1/2$. Bei geradem c sind alle diese Werte gerade. Dagegen sind die [Goldarme](COLLATZ_GEOMETRISCHE_STRUKTUREN_RUNDE_24.md) durch kleine Rotationsreste charakterisiert. Der Wechsel verschiebt die Arme, die arithmetischen Lücken bleiben als Zahlen erhalten.

Beim Vergleich mit der U-Bahn ist die Winkelgeschwindigkeit eine Konvention. Auf dem Goldbild hängt der Winkelschritt vom Unterschied der Werte ab. Bei der Wachstumskurve ist er konstant. Nur bei gleicher Schrittparametrisierung sind radiale Wachstumsraten direkt vergleichbar.
