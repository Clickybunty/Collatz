# Runde 22 · Struktur von E und schärfere Zählung

Es sei $\alpha=\log_2 3$, $\beta=\log_2(10/3)$ und
$$
E=\{n>1\text{ ungerade}:\ \forall k\ge1,\ A_k(n)\le\beta k\}.
$$
[`Exceptional`](formal/lean/CollatzFormal/Lifts.lean) verwendet die gleichwertige ganzzahlige Ungleichung $3^k2^{A_k}\le10^k$. Kein Element von E erreicht 1, da die Tiefe danach ständig 2 wäre. Jede nicht zurückkehrende Bahn hat ein kleinstes ungerades Glied, das zu E gehört. `emptyExceptional` prüft die universelle Äquivalenz. Ein beliebiges Element von E braucht für die Definition keine Minimumseigenschaft.

## Erzwungene Klassen

`exceptionalFirst` ergibt $a_0=1$, $n\equiv3\bmod4$. Wegen $3<2\beta<4$ gilt $a_1\le2$. Der Zweig 11 ergibt $n\equiv7\bmod8$. Der Zweig 12 verlangt $9n+5\equiv8\bmod16$, also $n\equiv11\bmod16$. Der Zweig 13 ist ausgeschlossen. Allgemein muss für jede Präfixsumme $S_k$ gelten
$$
3^k n+B_k\equiv 2^{S_k}\pmod{2^{S_k+1}},\qquad
1\le a_k\le\lfloor\beta(k+1)\rfloor-S_k.
$$
Der aktuelle Endwert muss daher $3x_k+1\not\equiv0\bmod2^{\lfloor\beta(k+1)\rfloor-S_k+1}$ erfüllen. Jede Serie von l Einsen verlangt an ihrem Anfang $x_i\equiv-1\bmod2^{l+1}$ und endet bei $x_{i+l}\equiv-1\bmod3^l$. Diese Bindung folgt aus $x_{i+l}+1=3^l(x_i+1)/2^l$. Sie begrenzt l durch $\log_2(x_i+1)-1$. Eine feste Länge kann durch größere Starts realisiert werden.

Für ein Element von E mit $n\equiv2\bmod3$ ist $(2n-1)/3$ ein kleineres Element von E. Der zusätzliche Exponent 1 wahrt jedes Präfixbudget und der Vorgänger ist größer als 1, da $n$ ungerade ist. Folglich hat das kleinste Element von E, falls vorhanden, Rest 0 oder 1 modulo 3. Es ist auch das kleinste ungerade Element außerhalb der Rückkehrmenge, da das Minimum jeder solchen Bahn in E liegt. Weitere Einschränkungen in der [Rückwärtsanalyse](COLLATZ_RUECKWAERTSSTRUKTUR_RUNDE_22.md).

## Verschärfung mit allen Präfixen

**MATHEMATISCH BEWIESEN.** Für festes $1<s<2$ schreibe $p=1/s$, $H(p)=-p\ln p-(1-p)\ln(1-p)$ und $\theta_s=H(p)/\ln2$. Sei $E_s$ wie E mit Schwelle s. Dann
$$
\boxed{\#(E_s\cap[1,X])=O_s\left(\frac{X^{\theta_s}}{(\ln X)^{3/2}}\right),\qquad
\sum_{n\in E_s} n^{-\theta_s}<\infty .}
$$
Für $s=\beta$ ist $\theta_s=1-I(s)/(s\ln2)$ mit der Rate von [Runde 21](COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md). Der zusätzliche Faktor $(\ln X)^{-3/2}$ macht die Reihe bereits am kritischen Exponenten konvergent. Die Potenz selbst wurde für ganz E nicht verkleinert.

### Hilfsabschätzung für endliche Bitwörter

Wir verwenden ein Zählgewicht auf endlichen binären Wörtern. Die Bits $\epsilon_i$ erhalten unabhängig Gewicht p für 1 und $1-p$ für 0. Das ist eine frei gewählte Umgewichtung der Wortanzahlen. Damit wird kein Zeitgesetz einer Bahn postuliert. Sei $Z_j=\sum_{i=1}^j(\epsilon_i-p)$. Für beide Vorzeichen gilt
$$
P(\min_{j\le b}(\pm Z_j)\ge-u)\le C_p (u+1)/\sqrt b,\qquad u\ge0.
$$
Beweis für $Y=\pm Z$. Stoppe bei erster Unterschreitung von $-u$, spätestens bei b. Der Erwartungswert der gestoppten Summe ist null, da vor jedem Schritt das Weiterlaufen durch frühere Bits entschieden wird und der nächste Zuwachs zentriert ist. Beim Austritt liegt der Wert mindestens bei $-u-1$. Für das Überlebensereignis F folgt $E[(Y_b+u)\mathbf1_F]\le u+1$. Auf F ist $Y_b+u\ge(Y_b)_+$. Die Funktionen $\mathbf1_F$ und $(Y_b)_+$ sind beide in jedem Bit gleichgerichtet monoton. Ihre Kovarianz ist nichtnegativ. Für ein Bit ist sie das Produkt der beiden Differenzen mal $p(1-p)$, für mehrere Bits folgt es durch Konditionieren auf das letzte Bit und Induktion. Also
$$
u+1\ge P(F)E[(Y_b)_+].
$$
Es gilt $E[(Y_b)_+]=E|Y_b|/2\gg_p\sqrt b$. Denn $E Y_b^2=bp(1-p)$ und $E Y_b^4=b E Y_1^4+3b(b-1)(E Y_1^2)^2=O_p(b^2)$. Hölder liefert $E|Y_b|\ge(E Y_b^2)^{3/2}/(E Y_b^4)^{1/2}$. Das beweist die Hilfsabschätzung.

Zusätzlich hat jede einzelne Binomialmasse auf b Bits Gewicht $O_p(b^{-1/2})$. Der Quotient benachbarter Massen ist $(b-j)p/((j+1)(1-p))$, das Maximum liegt also bei $\lfloor(b+1)p\rfloor$. Einsetzen in die Stirling-Formel ergibt die Schranke.

### Drei Teilintervalle

Lies nach der ungeraden Startparität die nächsten b Paritätsbits der verkürzten Abbildung T aus [Runde 21](COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md). Die i-te Eins liegt an Stelle $A_i$. Unter dem Präfixbudget müssen bis j wenigstens $\lfloor j/s\rfloor$ Einsen aufgetreten sein. Also $Z_j\ge-1$ für alle $j\le b$.

Fixiere einen möglichen Endwert $z=Z_b\ge-1$ und teile die b Bits in drei annähernd gleich lange Blöcke. Der erste muss oberhalb von $-1$ bleiben. Die rückwärts gelesene Summe der zentrierten letzten Bits ist stets höchstens $z+1$, weil $Z_{b-i}\ge-1$. Beide Bedingungen kosten zusammen höchstens $O_p((z+2)/b)$ nach der Hilfsabschätzung und Unabhängigkeit der äußeren Blöcke. Bei gegebenen äußeren Blöcken ist die Zahl der Einsen im mittleren Block festgelegt. Seine Masse ist höchstens $O_p(b^{-1/2})$. Für kleine b wird die Konstante angepasst.

Jedes Wort mit diesem Endwert hat unter der Umgewichtung Masse
$$
p^{pb+z}(1-p)^{(1-p)b-z}=e^{-bH(p)}(p/(1-p))^z .
$$
Division und Summation über die Endwerte im Abstand 1 ergibt $O_p(e^{bH(p)}b^{-3/2})$ Wörter, denn $p>1/2$ und die Gewichte $(z+2)((1-p)/p)^z$ sind summierbar. Für $b=\lfloor\log_2 X\rfloor$ gehört jedes Wort zu genau einer ungeraden Klasse modulo $2^{b+1}>X$. Also zählt jedes Wort höchstens einen Start bis X. Summation über dyadische Bereiche liefert die kritische Reihe mittels $\sum j^{-3/2}<\infty$.

## Besserer Potenzexponent für wirkliche Mindeststellen

Sei G die Menge der ungeraden $n>1$ mit $x_i\ge n$ für alle i. Für $X/2<n\le X$ gilt $A_i\le i(\alpha+2/(3X\ln2))$ nach der [startabhängigen Schranke](COLLATZ_PRAEFIXSCHWELLEN_RUNDE_22.md). Für $j\le b$ sind damit wenigstens $\lfloor j/(\alpha+2/(3X\ln2))\rfloor$ Einsen erreicht. Bei festem $p=1/\alpha$ ist also $Z_j\ge-2$ für hinreichend großes X. Dieselbe Dreiteilung mit dieser konstanten Barriere ergibt
$$
\#(G\cap[1,X])=O(X^{\theta_\alpha}/(\ln X)^{3/2}),\qquad
\sum_{n\in G}n^{-\theta_\alpha}<\infty .
$$
Für die Zählung summiert man die dyadischen Schalen, deren Beiträge wegen $\theta_\alpha>0$ geometrisch abfallen bis auf den Logarithmusfaktor. Es gilt $\theta_\alpha<\theta_\beta$, da H rechts von $1/2$ streng fällt. Die Verbesserung des Potenzexponenten benutzt die Minimumseigenschaft. G und E dürfen nicht ohne weiteren Beweis identifiziert werden.
