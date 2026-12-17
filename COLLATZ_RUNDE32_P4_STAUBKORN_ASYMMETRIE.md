# Runde 32 · Was die additive Asymmetrie bewirkt

**MATHEMATISCH BEWIESEN.** Am Start gilt $(3N+1)/N=4-(1-1/N)$. Die Abweichung von vier ist positiv bei $N>1$. Der Summand $1/N$ ist klein, aber ungleich null. Beim i-ten Schritt relativ zum festen N bleibt er $1/N$, relativ zur jeweiligen Höhe ist es $1/x_i$. Diese beiden Normierungen darf man nicht vertauschen.

Bei denselben vorgegebenen Tiefen und demselben Start seien A und B die beiden Bahnen ohne und mit Eins. Hier bezeichnet P den im Lean-Code B genannten Offset. Durch Subtraktion und Induktion
$$\Delta_0=0,\quad\Delta_{i+1}=(3\Delta_i+1)/2^{a_i},\qquad
\Delta_k=\frac{P_k}{2^{S_k}}=\sum_{j=0}^{k-1}3^{k-1-j}2^{S_j-S_k}.$$
Jeder Beitrag ist positiv, er kann schrumpfen oder wachsen. Für k positiv ist der Gesamtwert strikt positiv und unabhängig von N bei festem Wort. [weighted und openPath](formal/lean/CollatzFormal/Words.lean) sowie [positive, excess, accumulated und relativeStrict](formal/lean/CollatzFormal/Recovery.lean) sichern die algebraischen Bausteine.

## Monotonie hängt vom Bezug ab

$2^{a_i}(\Delta_{i+1}-\Delta_i)=1-(2^{a_i}-3)\Delta_i$. Bei Tiefe 1 wächst die Differenz. Bei Tiefe ab 2 entscheidet der Schwellenwert $1/(2^{a_i}-3)$. Positive Δ haben gekürzt einen echten Zweiernenner, weil P ungerade ist. Daher trifft man die Schwelle mit ungeradem Nenner nie. Bei Start 3 und Tiefen 1,4 ergibt sich $0,1/2,5/32$. Absolute Monotonie und Monotonie von $\Delta/N$ sind **WIDERLEGT**.

Dagegen wächst
$$\frac{\Delta_{i+1}}{A_{i+1}}-\frac{\Delta_i}{A_i}=\frac{2^{S_i}}{3^{i+1}N}>0.$$
Auch $\Delta_i/B_i=t/(1+t)$ wächst mit $t=\Delta_i/A_i$. Der Quotient $B_i/A_i=\prod_{j<i}(1+1/(3B_j))$ steigt strikt. Das Ziel $N/A_i$ bewegt sich ebenfalls. Ein zunehmender relativer Effekt verhindert keinen Schnitt mit diesem Ziel.

## Ausgleichsrechnung

Mit $G=2^{S_k}-3^k$, $L=NG$ gilt $P_k-L=2^{S_k}(B_k-N)$. An echten ungeraden Schnitten ist bei Fehlschlag $|L-P_k|\ge2^{S_k+1}$. Die Forderung $L=P_k$ ist G02 für festen Start. Für ein primitives Wort mit positivem G ist die Existenz eines positiven ganzzahligen Fixpunkts **ÄQUIVALENT ZU G03**. Das reine Ausschreiben des Absolutbetrags liefert keinen Widerspruch.

* P und positives G sind beide ungerade und dreierfrei. $P\equiv2^{S_{k-1}}\bmod3$, $G\equiv2^{S_k}\bmod3$. Die Gleichheit reproduziert die letzte Eingangsparität. Für $p\mid N$ braucht man $v_p(P)=v_p(N)+v_p(G)$. Die Forderung $N\mid P$ allein prüft nur einen Teil davon.
* Für einen Schnitt uv gilt $P(uv)=3^{|v|}P(u)+2^{S(u)}P(v)$. Bei $m\mid N$ und Nullrest am Schnitt muss auch der Restoffset durch m teilbar sein. Bei ungleichen abgeschnittenen Bewertungen kann keine vollständige Auslöschung stattfinden. Der gemeinsame Teiler $\gcd(P,G)$ ist rotationsinvariant. Er erfasst den gesamten Nenner wie in P7.
* Bei festem k,S steht P zwischen den Werten der Wörter $(1,\ldots,1,S-k+1)$ und $(S-k+1,1,\ldots,1)$. Denn $j\le S_j\le j+S-k$ für j positiv. Das untere Extrem ist $3^k-2^k$, das obere $3^{k-1}+2^{S-k}(3^k-2^k-3^{k-1})$. Die beiden Extreme stimmen für k=1 überein. Das Vertauschen benachbarter Tiefen a,b verändert nur einen Summanden, beim Austausch von ab zu ba um $3^{k-i-2}2^{S_i}(2^b-2^a)$ an Index i. Somit ist eine von der Reihenfolge losgelöste Primfaktorannahme unbegründet.
* Gemeinsame Teiler lassen sich auch als Teilersumme $\gcd(P,N)=\sum_{d\mid P,\ d\mid N}\varphi(d)$ zählen. Die Identität folgt durch Gruppieren der Reste nach ihrer additiven Ordnung modulo ggT. Eine Prüfung der Summe auf N ist genau der volle Präfixtreffer. Sie erhöht die Reichweite nicht.
* Aus der Minimalität folgt $P_i>N(2^{S_i}-3^i)$ für jedes echte innere Präfix. Am Ende würde Gleichheit gelten. Präfixe und Suffixe dürfen daher nicht unabhängig maximiert werden. Insbesondere D03, gemeinsame Tiefenläufe und die Extremhülle aus Runde 31 schränken die Platzierung großer Beiträge ein.

**Gegenkontrolle.** Für 113 ist $P=19,G=5$ und N=19/5 kompensiert exakt. Bei N=1 und Tiefe 2 gilt tatsächlich $1=1$. Für ungerade ganze N über 1 bleibt der Ausschluss einer vollständigen Kompensation offen. Der positive Staubkornbeitrag erklärt gerade die Möglichkeit des Ausgleichs im rationalen Modell.
