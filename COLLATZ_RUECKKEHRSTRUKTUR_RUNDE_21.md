# Runde 21 · Rückwärtsabschluss und Reichweite

## Verifizierter Ausgangsbereich

Die [Projektseite von David Barina](https://pcbarina.fit.vutbr.cz/) meldet in der am 15.12.2026 abgerufenen Fassung Konvergenz für **alle positiven Zahlen unter $2075\cdot2^{60}$**. Der Projektverlauf nennt als abgeschlossenen Zweierpotenz-Meilenstein $2^{71}$ am 15.01.2025. Siehe auch [Barina, Journal of Supercomputing 81, 810 (2025)](https://doi.org/10.1007/s11227-025-07337-0). Der Fortschritt zum nächsten Abschnitt gilt hier nicht als abgeschlossener Abschnitt. Für die inklusive Schreibweise ist $B=2075\cdot2^{60}-1$. Eine Bestätigung von $2^{73}$ folgt aus dieser Quelle nicht. Das ist eine Quellenprüfung, keine eigene Nachrechnung und kein Lean-Zertifikat. Alle folgenden strukturellen Aussagen verwenden beliebiges $B\ge1$.

## Exakter Abschluss

Sei $\mathcal R=\{x>0:\exists t\ge0,\ C^t(x)=1\}$. Zu y gehören genau der Vorgänger $2y$ und, falls $y\equiv4\bmod6$, zusätzlich $(y-1)/3$. Denn der zweite Vorgänger muss positiv ungerade sein. Die Vereinigung aller endlichen Vorgängerstufen ab 1 ist genau $\mathcal R$. `pullback`, `doubles` und `oddParent` sind [formal geprüft](formal/lean/CollatzFormal/BalanceTest.lean). Vorwärts ist $\mathcal R$ ebenfalls abgeschlossen, weil auch 1 auf einer Periode liegt. Jede Rückkehrzahl hat also ausschließlich Rückkehrzahlen als unmittelbare Vorgänger und Nachfolger. Das gilt analog für das Komplement.

Sei $E=[1,B]\cap\mathbb N\subseteq\mathcal R$. Dann ist $\bigcup_{t\ge0}C^{-t}(E)=\mathcal R$. Die eine Inklusion folgt aus dem Rückwärtsabschluss, die andere schon aus $1\in E$. Das ist eine vollständige Beschreibung, die Frage nach der vollständigen Abdeckung bleibt offen. Eine vermeidende Bahn darf nie einen Zustand $\le B$ und nie einen seiner Vorfahren treffen.

Die erste Treffzeit von E liefert disjunkte Schichten. In der Rückwärtskonstruktion können verschiedene Tiefen dieselbe Zahl enthalten, wenn auf ihrer Vorwärtsbahn mehrere Ziele oder wiederholte Treffer liegen. Nach Entfernen des Zyklus und Festlegen des ersten Eintritts hat jeder äußere Knoten genau eine Vorwärtskante zum Ziel hin. Bis zur gewöhnlichen Tiefe t hat jedes Ziel höchstens $2^t$ Vorgänger bei genau dieser Tiefe. Die Verzweigung ist durch die jeweilige Klasse modulo 6 bestimmt.

Für ungerades y sind die U-Vorgänger $(2^a y-1)/3$ mit $a\ge1$. Bei $3\mid y$ gibt es keine, bei $y\equiv1\bmod3$ genau die geraden a, bei $y\equiv2\bmod3$ die ungeraden. Die Lösungen sind ungerade und die Bewertung ist exakt. Beim Übergang $a\mapsto a+2$ wächst der Vorgänger nach $x\mapsto4x+1$. Unter drei aufeinanderfolgenden solchen Vorgängern ist genau einer durch 3 teilbar, denn $4x+1\equiv x+1\bmod3$. Unbegrenzte Verzweigung bei U fasst unbeschränkt lange gewöhnliche Wege zusammen.

## Dichte der Familien

Eine feste Verdopplungsfamilie $\{2^j n:j\ge0\}$ hat bis X höchstens $1+\log_2 X$ Elemente und Kehrwertsumme höchstens $2/n$. Ihre natürliche und logarithmische Dichte sind null, ebenso für jede endliche Vereinigung. Familien überlappen genau bei gleichem ungeradem Kern. Daher hat die reine Verdopplung von $[1,B]$ Dichte null. Auch mit höchstens l inversen ungeraden Schritten bei unbeschränkt vielen Verdopplungen bleibt es bei null für jedes feste l. Denn von $x\le X$ aus kann der Wert bis zum Ziel höchstens $4^lX$ erreichen. Die Anzahl b der Halbierungen vor Erreichen eines positiven Ziels erfüllt $1\le 4^l X/2^b$. Die höchstens $l+1$ Halbierungsblöcke haben also jeweils Länge $O_l(1+\ln X)$. Pro Ziel und Operationswort gibt es höchstens einen Start. So entstehen höchstens $O_{B,l}((1+\ln X)^{l+1})$ Werte.

Sei H eine Menge ungerader Kerne und F deren gesamte Verdopplungshülle. Mit Zählfunktionen gilt exakt
$$
F(X)=\sum_{j\ge0}H(X/2^j),\qquad H(X)=F(X)-F(X/2).
$$
Existiert die relative ungerade Dichte d von H, so hat F gewöhnliche Dichte d. Endlich viele Summanden liefern die geometrischen Gewichte $2^{-j-1}$, der abgeschnittene Rest zählt nur Vielfache einer hohen Zweierpotenz. Die Differenz beweist die Umkehrung. Ebenso für logarithmische Dichten mit $L_F(X)=\sum_{x\le X,x\in F}1/x$, denn $L_F(X)=\sum_j2^{-j}L_H(X/2^j)$, $L_H(X)=L_F(X)-L_F(X/2)/2$. Die Normierungen sind $\ln X$ bzw. $(\ln X)/2$, der Rest ist geometrisch beschränkt. Besonders für $\mathcal R$ entscheidet die Dichte der ungeraden Kerne. Unendlichkeit reicht dafür nicht.

## Jede feste Maske lässt sich zur 1 fortsetzen

**MATHEMATISCH BEWIESEN.** Stärker gilt dies für jedes positive ungerade Ziel y mit $3\nmid y$. Sei eine beliebige U-Maske der Länge k mit Summe A und Zähler B vorgegeben. Um nach dieser Maske mit einem weiteren U-Schritt y zu erreichen, setze
$$
x_k=(2^a y-1)/3,\qquad
n=\frac{2^A(2^a y-1)-3B}{3^{k+1}}.
$$
Ganzzahligkeit folgt genau aus
$$
2^a y\equiv1+3B\,2^{-A}\pmod{3^{k+1}}.
$$
Die rechte Seite ist eine Einheit. Die Ordnung von 2 modulo $3^{k+1}$ ist $2\cdot3^k$. Tatsächlich gilt $v_3(4^{3^j}-1)=j+1$ per Induktion, denn beim Kubieren eines $1\bmod3$ stehenden Faktors hat der zusätzliche Faktor $u^2+u+1$ genau eine Dreierpotenz. Die Ordnung teilt nach Euler $2\cdot3^k$, ist gerade und kann keinen Dreierfaktor verlieren. Damit durchläuft 2 die ganze Einheitengruppe. Es gibt eine Klasse a modulo $2\cdot3^k$ und unendlich viele hinreichend große positive Lösungen. Dann sind $x_k,n$ positiv ungerade, für $k>0$ wegen ungeradem B, für $k=0$ direkt. `maskIff` garantiert das ganze Präfix. Die Starts wachsen streng mit a.

**Folge.** Jede endliche Exponentenklasse enthält unendlich viele Rückkehrzahlen. Dies gilt auch für jede ungerade Zweierklasse, denn eine beliebige endliche Paritätsvorgabe kann bis zur nächsten 1 ergänzt werden. Verdopplung ergänzt die geraden Restklassen einschließlich null. Also ist $\mathcal R$ 2-adisch dicht. Existierte irgendeine nicht zurückkehrende Bahn, könnte man als y einen ihrer ungeraden U-Nachfolger wählen. Dann wäre auch das Komplement 2-adisch dicht, mit unendlich vielen Vertretern in jeder festen Maske. Eine vorgegebene endliche Maske allein kann deshalb keine Ausnahme bezeugen. Das individuelle [Präfixkriterium](COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md) verwendet zusätzlich die tatsächliche Größe n.

## Grenzen externer Dichtesätze

[Tao](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/almost-all-orbits-of-the-collatz-map-attain-almost-bounded-values/1008CC2DF91AF87F66D190C5E01C907F) zeigt in logarithmischer Dichte eins das Erreichen von Werten unter jeder vorgegebenen gegen unendlich gehenden Funktion des Starts. Ein festes B ist keine solche Funktion. [Krasikov und Lagarias](https://arxiv.org/abs/math/0205002) geben einen computergestützten unteren Zählsatz für Vorfahren an. Er dient hier nur zur Einordnung und wird in keiner Herleitung vorausgesetzt. Auch ein unterlinearer Potenzunterwert impliziert keine positive Dichte. **OFFEN** bleiben hier Existenz und Wert der Dichten der gesamten Rückkehrmenge sowie die universelle Abdeckung.
