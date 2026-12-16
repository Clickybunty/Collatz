# Runde 29 · Höhen, Lage und Rückkehr zu E08

Die Bezeichnungen und Gleichungen (1) bis (3) stehen in [P1](COLLATZ_RUNDE29_P1_E08.md). Alle Dezimalzahlen im Beweis bezeichnen exakte rationale Schranken.

## Kurzer Abschluss

**MATHEMATISCH BEWIESEN.** Unter der Widerspruchsannahme $h=2$ ist $N\ge400$. Die folgende Rechnung setzt bis zum zweiten Bruch keine diophantische Längengrenze voraus.

Für $k\ge100$ folgt aus (2) mit $r<4$, $w=2$ zuerst $r<2.33$. Ist $r\le2.05$, so gilt $\rho<1.81$ nach der ersten Schranke in P1 mit $N\ge400$ (verwende $2(2N+3)/(3(3N+1))$). Andernfalls gilt $\delta>20$ und nach (1) $1-1/\rho<2\cdot2.33/60$, also $\rho<1.09$. In beiden Fällen $r^2\rho<8$. Wegen $2^{d_j}\le r^2\rho$ sind beide Treffer genau Zweier. Mit $w=1$ folgt $r\le2+2.33^2/100+2.33/1200<2.06$.

Allein der Verlust am Nullindex gibt jetzt
$$
\delta(\rho-1)+1/3\le\rho M/(3N+1).
$$
Damit $\rho<1.15$. Tatsächlich gilt $1.15(2N+\delta)/(3N+1)<0.15\delta+1/3$. Für $\delta=3$ ist die linke Seite höchstens $1.15\cdot803/1201<0.45+1/3$, da der Quotient mit N fällt. Für größere $\delta$ wächst sie mit Steigung $1.15/(3N+1)<0.15$. Also ist bei $\rho=1.15$ die linke Seite der Verlustungleichung schon größer als die rechte und wächst wegen $\delta>M/(3N+1)$ schneller. Somit
$$z\le1+r(\rho r-1)<1+2.06(1.15\cdot2.06-1)<4.$$
Also $h+z\le5$. Mit $N<10^{38}$ aus P1 genügt $b=81$, daher $k\le410$. Der [zweite zertifizierte Bruch](pruefe_runde29.py) erfüllt $0<1539/971-\log_2 3<1/(500\cdot971)$ und ist gekürzt. Mit $K=500$ ergibt das Bruchargument aus P1 $N<500\cdot971/2$, da $\ln2>2/3$. Somit $M-N<1.06\cdot500\cdot971/2<2\cdot3^{11}$. L gibt $k\le60$, ein Widerspruch.

Für $8\le k<100$ liefert die exakte Tabelle short_check durch fortgesetztes Verdoppeln bis $E>D$ und Ganzzahldivision für $U_k$ sämtliche Fälle mit $U_k\ge400$.

| k | 41 | 70 | 82 | 87 | 94 | 99 |
|---|---:|---:|---:|---:|---:|---:|
| $U_k$ |1199|651|1205|401|3357|553|

Jetzt $\rho\le1200/(1200-99)<1.09$ wegen $G/E<k/(3N)$. Zweimal (2) mit $k\ge41,w=2$ gibt aus 4 zuerst 2.79 und dann 2.39 als obere Schranken für r. Wegen $2.39^2\cdot1.09<8$ gilt wiederum $w=1$. Ein weiterer Schritt liefert $r<2.15$. Folglich $z<1+2.15(1.09\cdot2.15-1)<4$. Es genügen $b=7$ wegen $1.15\cdot3357<2\cdot3^7$ und somit $k\le40$. Keine Tabellenzeile bleibt übrig. Zusammen mit P1 ist der Zweitrefferfall ausgeschlossen.

## Was die beiden Stellen vor dem Widerspruch erfüllen müssten

**BEDINGT BEWIESEN.** Die folgenden lokalen Schlüsse benutzen nur die angegebenen Schranken, keine Nichtexistenz. Unter $r<2.06,\rho<1.15,N\ge400$ gilt $0\le d_j\le2$. Für jeden Treffer ist
$$
x_{v+j}\le r^2\rho N/4 <1.23N,\qquad x_{u+j}\ge4N/(r\rho)>1.68N .
$$
Für jeden Verlust gilt umgekehrt $x_{u+j}\le\rho N$ und $x_{v+j}\ge M/\rho$. Kein Schritt hat Tiefe über zwei, denn $3M+1<8N$. Niedrige Werte mit $3x+1<4N$ haben nach lowClass Tiefe eins und Rest 7 oder 11 modulo 12. Werte über $1.68N$ haben Tiefe zwei, da Tiefe eins über M führen würde. Das gilt auch für $M/\rho>1.68N$. Somit folgt nach jedem Treffer und jedem Verlust genau eine neutrale Position als unmittelbarer Nachfolger, weitere neutrale Positionen sind möglich. Insbesondere liegen die Treffer nicht nebeneinander, auch nicht über den Schnitt. Da $d_k=0$ und $d_1=1$, liegen sie zwischen 2 und $k-2$. Ihre beiden Werte ab v sind nach lowRank mindestens vier auseinander (mindestens acht, falls der kleinere Rest 11 hat). Ohne die Niedrigkeitsbedingung wäre der Schluss auf vier aus Ungeradheit allein falsch.

**MATHEMATISCH BEWIESEN · Zeitgewicht.** Für zwei Treffer $j_1<j_2$ mit Tiefevorsprung zwei und den obigen niedrigen Werten setze $b_i=f(M)^{-(k-1-j_i)}$. Aus der Restproduktformel in P1 folgt
$$
G\delta+c+(z-1)c/r\le\frac{EM}{2}
\left(\frac{b_2}{3N+1}+\frac{b_1}{3(N+4)+1}\right).
$$
Denn $b_2>b_1$ und die größere der beiden reziproken Schranken beim größeren Gewicht liefert durch Subtraktion der beiden Paarungen das Maximum. Das verschärft w=1 strikt. Einsetzen in (2) verkleinert dessen rechte Seite, ohne für den Abschluss erforderlich zu sein. Aus $z\le3$ folgt schon ein gemeinsames Wort der Länge mindestens $\lceil k/5\rceil-2$ durch [P3](COLLATZ_RUNDE29_P3_BLOCKMUSTER.md).

## Allgemeine Fenster

**MATHEMATISCH BEWIESEN.** Für jedes Fenster der Länge $1\le s\le k$ und jedes zu s teilerfremde ganze p verwende [window und gridHeight](formal/lean/CollatzFormal/OffsetMass.lean). Mit $\alpha=\log_2 3$, $C(x)=\log_2 f(x)$ und $e=\max(|\alpha-p/s|,|\alpha+C(N)-p/s|)$ ist der aufsteigend sortierte Rang i ab null mindestens
$$
\max\{N2^{\max(0,i/s-(s-1)e)},\,N+2i,\,
\min((4N-1)/3,N+4i+4\lfloor i/2\rfloor)\}.
$$
Die tatsächlichen positiven Tiefen liefern die Schrittgleichungen und die logarithmischen Inkremente nach Addition der Tiefe liegen in $[\alpha,\alpha+C(N)]$. Die permutierten Gitteruntergrenzen aus gridHeight bleiben nach Sortieren rangweise gültig (für jeden Schwellenwert zählen). Die Fensterwerte sind verschieden. Liegt Rang i unter der Niedrigkeitsschwelle, gelten lowClass und lowRank für alle Ränge bis i. Sonst genügt die Schwelle. Durch Monotonie von C und Summieren über alle k Fensterstarts folgt für $A-k\alpha$ höchstens k/s mal die Summe von C der angegebenen Schranken, da jeder Wert s-mal vorkommt. Ränge allein ordnen keine bestimmten Zeiten zu. Erst die Verschiebung identifiziert oben die niedrigen Trefferwerte.
