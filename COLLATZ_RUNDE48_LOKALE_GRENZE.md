# Gegenfamilie für feste lokale Prüfbereiche

**Eigenständiger Papierbeweis.** Die folgende Negativaussage betrifft eine genau definierte Lockerung. Sie erklärt, weshalb selbst eine hohe Zahl überlappender defizitfreier Fenster keine kompatible Bahn liefern muss.

Für jede feste ganze Reichweite $H\ge665$ gibt es beliebig große k, eine positive primitive zyklische Tiefenfolge, ein ganzes $N\asymp k^{3/2}$ und ein zyklisches Stufen- und Trefferprofil mit folgenden Eigenschaften.

* In jedem 665er-Fenster liegen 46 oder 47 virtuelle Treffer. Alle sind auf Stufe null. Ein positiver Anteil aller Stellen liegt auf Stufe eins.
* Für jede Position i existiert ein ganzzahliger, ungerader, dreierfreier offener Weg von $i-H$ bis $i+H$ mit genau diesen Tiefen, Stufen und Trefferentscheidungen, durchgehend mindestens N. Enthält er die Stelle null, belegt er sie mit N.
* Man kann diese Wege je Zentrum so auswählen, dass **für jeden festen Versatz** $|d|\le H$ ihre Werte am Versatz d untereinander verschieden sind. Damit bestehen sämtliche Hall-Tests aus P2 mit $0\le d\le H$ zugleich. Sogar die Wahl je Zeile ist fest. Eine Übereinstimmung der verschiedenen Kopien derselben Zeitposition über verschiedene Versätze wird nicht verlangt.
* Die aus den gewählten Zentren berechnete Q-Summe bleibt unter der 480er-Obergrenze. Die genaue Produktgleichheit ist nicht enthalten.

## Konstruktion

Nimm obere gekürzte Kettenbruchkonvergenten $A/k$ zu $\alpha=\log_2 3$. Dann $0<A/k-\alpha<1/k^2$. Für die idealen Phasen $p_i=\{iA/k\}$ und $s_i=\lfloor(i+1)A/k\rfloor-\lfloor iA/k\rfloor$ setze
$$h_i=1_{[0.13,0.54]}(p_i),\quad a_i=s_i+h_i-h_{i+1},\quad V=\{i:p_i\le\tau=\log_2(21/20)\}.$$
Die $p_i$ durchlaufen genau das k-Raster. Für große k liegt der Bruchteil des Schritts zwischen 0.58 und 0.59. Ein Eintritt in die hohe Stufe benötigt also einen Umlauf der Phase, $s_i=2$. Somit $1\le a_i\le3$, die Summe ist A, und ggT eins erzwingt Wortprimitivität. Die hohe Dichte geht gegen 0.41. Die Idealhöhen $N2^{p_i+h_i}$ folgen der Multiplikation mit $2^{A/k-a_i}$, noch ohne Plus-eins.

## Lokale Realisierung

Wähle zuerst den Weg von $-2H$ bis $2H$ mit Anker N am Index null. Das offene Gitter aus P5 lässt zwei Klassen modulo $2^{S_F+1}3^{2H+1}$ zu, wenn der älteste Start dreierfrei bleibt. Der Modul ist durch eine Konstante nur in H begrenzt. Wähle N daraus zwischen $k^{3/2}$ und $k^{3/2}+O_H(1)$. Am Anker stimmt die Phase exakt. Alle anderen der endlich vielen Phasen in diesem Abschnitt bleiben für große k in festem positivem Abstand von 0 und $\tau$. Denn $j\alpha$ ist für festes $j\ne0$ weder ganz noch gleich $\tau$ modulo eins, letzteres schon wegen des Primfaktors 7. Die exakten Rückwärts- und Vorwärtsschritte weichen bei festem H in der nicht reduzierten logarithmischen Höhe um $O_H(k^{-2}+N^{-1})=o(1/k)$ ab. Dies folgt direkt aus dem affinen Schritt und seiner Inversen, da alle idealen Werte zwischen N und 4N liegen und nur endlich viele Tiefen möglich sind. Alle Fenster mit Index null erhalten ihre Werte durch Einschränkung dieses einen Weges.

Bei jedem übrigen Fenster ist jeder ideale Abstand von der Oktavgrenze mindestens $1/k$. Es kann höchstens eine Position mit Abstand unter $1/(4k)$ zu $\tau$ geben. Zwei solche würden für eine feste Differenz $1\le j\le2H$ den Abstand von $j\alpha$ zu einer ganzen Zahl gegen null treiben. Verschiebe alle idealen Loghöhen dieses Fensters bei einer solchen Position um $1/(8k)$ von der Schwelle weg, sonst gar nicht. Das ändert keine Entscheidung. Runde den Mittelpunkt auf den nächsten zulässigen Gitterwert mit dreierfreiem ältestem Start, also um $O_H(1)$ in absoluter Höhe. Rekonstruiere beide Richtungen. Die verbleibende logarithmische Abweichung vom verschobenen Soll bleibt wie oben $o(1/k)$. Das rechtfertigt alle Stufen und Treffer einschließlich beider Enden. Die Wege sind auch intern injektiv. An jedem festen Versatz sind alle reduzierten Phasen innerhalb $1/(4k)$ ihrer jeweils verschiedenen k-Rastermarken. Das beweist die simultane Injektivität. Auf jedes so realisierte 665er-Stück ist das lokale R47-Markenargument anwendbar, da die Quellhöhen mindestens vier Millionen betragen. Es folgt die behauptete beidseitige Zählung.

## Was trotzdem fehlt

$Q/k\le(0.41+o(1))/2$, während $3NK/k=O(k^{-1/2})$ wegen $K<\ln(2)/k$. Die grobe Kapazität passt. Hingegen ist $\sum_i\ln(1+1/(3x_i))\ge k/(12N+1)$, weil $x_i<4N$ und $\ln(1+t)\ge t/(1+t)$. Das übersteigt K für große k. Die vollständige Produktprüfung verwirft diese Familie. Ebenso wenig darf eine von der globalen Rückkehr hergeleitete enge Phasenhülle im lokalen Gegenbeweis vorausgesetzt werden.

**Folgerung.** Weder ein fixes Set von Versätzen noch ein beliebig großes, aber festes lokales Wortfenster mit diesen Stufen- und Hall-Regeln erzwingt schon $r>0$. Das ist eine Grenze des ausdrücklich genannten Tests. Der Quantor lautet für jedes H eine eigene Familie. Es gibt keine Behauptung über alle H an derselben Bahn. Anders als bei der [adaptiven Sperre R45](COLLATZ_RUNDE45_HAUPTTHEOREM.md) werden viele zyklische Zeilen gleichzeitig besetzt. Die gemeinsame Identifikation ihrer Überlappungen und das Produkt bleiben die Stellen für einen stärkeren Ansatz.
