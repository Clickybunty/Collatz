# Wie viel Kompensation bleibt erreichbar?

Sei $d=2^{A_\ell}/3^\ell-1>0$. Aus $r_jx_j=N+c_j$ folgt $x_\ell-N=(c-dN)/(1+d)$. Für verschiedene innere Enden braucht man $c\ge dN+2(1+d)$, bei Rückkehr genau $c=dN$. Eine obere Hülle U unter der jeweiligen rechten Seite genügt. Für die Gleichheit genügt auch jede untere Hülle über dN, insbesondere $1-(2/3)^\ell>dN$. Für A kann man mit einer unabhängigen Endhöhe H zusätzlich $c\le(1+d)H-N$ verlangen. Ohne H trennt eine große Untergrenze A nicht.

**B.** Innen folgt schon $\ell>6$, $d(N+2)<\ell/3-2$. Bei $d\ge1$, $\ell\le3N$ scheitern beide Fälle für $N\ge7000$ (ℓ=1 direkt). Allgemeiner ist $d\ge(2^{h_\ell+1}-3^\ell)/3^\ell\ge3^{-\ell}$. Einseitige gute Approximationen von unten an die nächste ganze Zahl für $\ell\alpha$ machen die erste Grenze beliebig klein. Wähle $A_\ell=h_\ell+1$ auf der oberen Präfixfolge. Das zeigt fehlende uniforme Trennung im Wortmodell. Die wirksame logarithmische Barriere [firstLength](COLLATZ_RUNDE41_KOEFFIZIENTENSCHNITT.md) kontrolliert kurze Längen. Eine obere Grenze für ℓ folgt daraus nicht.

## Erzwungene Abweichungen vom maximalen Wort B

Für einen echten ersten Schnitt mit $R_\ell\ge0$, $N\ge7000$ und paarweise verschiedenen $x_i$ für $0\le i<\ell$ sei

$$t_i=h_i-A_i,\quad Z=\#\{i<\ell:t_i>0\},\quad H=\lceil\log_2(2(N+\ell/3))\rceil.$$

Dann gilt für **beide** Schnittfälle

$$Z\ge\left\lceil\frac{\ell-2H-1}{H+1}\right\rceil,\qquad
c\le C_\ell-\frac1{12}\left\lceil\frac{\ell-2H-1}{H+1}\right\rceil.$$

1. Bei $t_i=0$ ist $r_i=e_i>1/2$, folglich $x_i=(N+c_i)/r_i<2^H$. Wegen firstLength ist $\ell>130$ und $N<2^{\lfloor\ell/10\rfloor}$. Es gilt $H\le\lfloor\ell/4\rfloor$, denn sowohl $2N$ als auch $2\ell/3$ sind höchstens $2^{\lfloor\ell/4\rfloor-1}$ (für den linearen Term ab 128 in Viererschritten). Der Zähler ist positiv.
2. Unter den $\ell-H$ Fenstern aus H+1 aufeinanderfolgenden Positionen sind mindestens $\ell-H-(H+1)Z$ durchgehend maximal. In solchen Fenstern sind die H Tiefen Differenzen von $\lfloor u+j\alpha\rfloor$ mit $u=\{i\alpha\}$. Die H Schwellen $1-\{j\alpha\}$ für $1\le j\le H$ teilen das Einheitsintervall in höchstens H+1 halboffene Teile. Es gibt höchstens H+1 Wörter.
3. Gleiche Wörter der Tiefe S in zwei solchen Fenstern erzwingen dieselbe Startklasse modulo $2^{S+1}$, wobei $S\ge H$. Zwei verschiedene positive Starts unter $2^H$ können das nicht erfüllen. Daher $\ell-H-(H+1)Z\le H+1$.
4. An jeder fehlenden Stelle ist $e_i-r_i=e_i(1-2^{-t_i})>1/4$. [lossTotal](formal/lean/CollatzFormal/Cut41.lean) beweist den nichtstrikten Preis $Z/12$ in Lean. Die Fensterzählung ist ein Papierbeweis.

Das entfernt für unbeschränkte Längen eine ganze Umgebung des Extremums. Engere Variante für beliebiges Fenstermaß b mit $2^{\lfloor b\alpha\rfloor+1}\ge2(N+\ell/3)$ verwendet b anstelle von H in der Zählung, denn $h_{i+b}-h_i\ge\lfloor b\alpha\rfloor$. Dieselbe Rechnung gilt in jedem Teilintervall mit dessen tatsächlicher Höhe. Überlappungen dürfen dieselbe verlorene Stelle nur einmal bepreisen.

## Weitere gleichzeitige Grenzen

Durch Multiplikation der wahren Schritte gilt $1+c/N=\prod_{i<\ell}(1+1/(3x_i))$. Sortiere die verschiedenen dreierfreien ungeraden Werte. Sei $s_j$ die j-te erlaubte Zahl ab N, Zählbeginn null. Dann $x_{(j)}\ge s_j\ge N+2j$. Also $c\le N(\prod_{j<\ell}(1+1/(3s_j))-1)$. Feste Werte zuerst reservieren und aus der freien Liste entfernen. Bei vorgegebenem A und Restmindestsummen gilt zusätzlich $A_i\le A_\ell-(\ell-i)$. Schranken durch Minimum verknüpfen, nicht die getrennt maximalen Zeugen zusammenfügen. Im Fall B liefert die Produktform gerade die bekannte Produktklammer.

**B · Sublineare Schranke für lange Stücke.** Schreibe $b=\lceil\ell/2\rceil$. In jedem Intervall aus sechs aufeinanderfolgenden Zahlen liegen nur zwei ungerade dreierfreie Werte. Beim Paar j sind beide daher mindestens $s=N+6j$. Ergänze ein fehlendes letztes Produktglied durch eins. Dann gilt

$$(1+c/N)^8\le\prod_{j<b}(1+1/(3s_j^*))^{16}\le\prod_{j<b}(1+6/s_j^*)=1+6b/N,\quad s_j^*=N+6j.$$

Denn $(1+1/(3s))^{16}\le(1-16/(3s))^{-1}\le1+6/s$ durch die geometrische Reihe und $s\ge48$. Insbesondere scheitert jeder nichtnegative Schnitt mit $2^{8A_\ell}N>3^{8\ell}(N+6b)$. Im inneren Fall kann man links noch mit $(1+2/N)^8$ multiplizieren. Für festes N fällt damit die obere Schranke für $c/\ell$ gegen null. Dies ist eine vereinfachte Folge des Rangprodukts. Sie ist bei $\ell\gg N$ stärker als die lineare freie Hülle, erlaubt weiterhin kleine d.

**Verschärfung durch zentrierte Intervalle.** Sogar $(1+c/N)^9\le (N+6b-3)/(N-3)$. Für jedes s gilt $18\ln(1+1/(3s))<6/s\le\ln((s+3)/(s-3))$. Die letzte Ungleichung folgt durch Integration von $1/(s-t)+1/(s+t)\ge2/s$ auf $[0,3]$. Die Faktoren teleskopieren wieder. Diese Variante liefert den ganzzahligen Test $2^{9A_\ell}(N-3)\le3^{9\ell}(N+6b-3)$ mit demselben Zusatzfaktor zur neunten Potenz im inneren Fall. Der Exponent 1/9 ist für die reine Rangrelaxation asymptotisch exakt bei festem N, denn beide Werte pro Sechsergruppe sind höchstens $s+5$, also ist der Logarithmus des Paarprodukts $2/(3s)+O(s^{-2})$. Summation gibt $(\ln b)/9+O_N(1)$. Die präzise verkettete Bahn kann strikteren Regeln unterliegen.

Bei N-Untergrenze 7000 bleiben mit $C_\ell$ allein bis 20000 noch 8201 Längen für die Gleichheitsobergrenze und 8193 für die innere Obergrenze offen. Das sind keine realisierten Belegungen. Die Fensterzählung kostet Größenordnung $\ell/H$ im ungünstigen Fall. Ein Widerspruch bei beliebig kleinem d und beliebiger Länge fehlt.
