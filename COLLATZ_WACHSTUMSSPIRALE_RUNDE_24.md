# Die Wippe der ungeraden Bahn ab 27

![Wachstum und Korrektur](research/visualizations/round24/growth.png)

Der Radius ist $r_i=\log_2 x_i$ mit Ursprung bei 1. Der Winkel $i\pi/8$ schafft 16 Schritte pro Umdrehung. Er kodiert nur die Zeit. In der [Tabelle](research/visualizations/round24/orbit.csv) steht jede ausgehende Tiefe. Die geraden Verbindungen interpolieren zwischen diskreten Punkten, Zwischenwerte sind keine Zustände.

Aus $2^{a_i}x_{i+1}=3x_i+1$ folgt
$$
r_{i+1}-r_i=\log_2 3-a_i+\log_2(1+1/(3x_i)).
$$
Summieren ergibt $r_k-r_0=k\log_2 3-A_k+R_k=g_k+R_k$. Dabei ist A die kumulierte Tiefe und R die Summe der positiven letzten Terme. Grün steht für Tiefe 1, Rot für größere Tiefen, Strichbreite für a. Ab $x>1$ schrumpft jeder Schritt mit $a\ge2$. Der Fixpunkt 1 mit Tiefe 2 hat Differenz null.

## Endliche Minima und Rückübersetzung

Der Horizont 32 ist der Gipfel des Hauptgewinns auf dieser endlichen Bahn. Ein Kreis markiert i genau bei $3^{j-i}>2^{A_j-A_i}$ für jedes $i<j\le32$. Der Endpunkt zählt per Konvention. Bis dahin ergeben sich die Ränder 0, 2, 3, 4, 8, 10, 11, 18, 19, 21, 23, 24, 25, 29, 30, 31, 32. Das sind **Fensterminima**. Bei Schritt 41 wird die 1 erreicht, deshalb ist keiner dieser früheren Punkte ein unendliches kritisches Minimum.

* Anstieg, Abstieg, Anstieg bei 27→41→31→47 ergibt 12|1. Die erste Maske verlangt 11 modulo 16. Der Anschluss verlangt 27 modulo 32. Der Zwischenrand 31 ist 4 modulo 9.
* Von Schritt 4 bis 8 verläuft 71→107→161→121→91. Die Tiefen 1122 ergeben den Start 71 modulo 128, das Ende 10 modulo 81. Die Hauptbilanz beträgt $4\log_2 3-6$. Das schwache Netto­wachstum verdeckt zwei deutliche lokale Abstiege.
* Von 319 bis 2429 folgen fünf Einsen. Für m Einsen gilt $x_m+1=(3/2)^m(x_0+1)$ und genau die Startbedingung $2^{m+1}\mid x_0+1$. Das nächste a ist 3. Bei Schritt 32 fällt 3077 durch Tiefe 4 auf 577. Am Ende sind $A_{41}=70$, $g_{41}\approx-5{,}017$, $R_{41}\approx0{,}262$.

## Vergleich der Steigungen

![Ideale und tatsächliche Radien](research/visualizations/round24/scale.png)

Die zweite Grafik wickelt die logarithmischen Spiralen bei gleichem Winkeltakt ab. Für $r(\theta)=r_0e^{b\theta}$ und Schrittwinkel $\omega$ ist die Steigung von $\log_2(r/r_0)$ pro Schritt $b\omega/\ln2$. Wir wählen $b=\ln(f)/\omega$ mit $f=\varphi$ oder $3/2$. Für die Fibonacci-Rekursion liefern die Wurzeln $\varphi,-1/\varphi$ das Verhältnislimit $\varphi$. Die Differenz der idealen Steigungen beträgt rund 0,109 Bit pro Schritt. Auf einer Einsenserie wächst der verschobene Collatz-Wert exakt mit 1,5, der unverschobene Faktor ist $1,5+1/(2x)$. Eine größere Tiefe beendet diese lokale Skalierung. Die gemessene Kurve in beiden Bildern verwendet immer die tatsächlichen Zustände.
