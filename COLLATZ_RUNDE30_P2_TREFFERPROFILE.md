# Runde 30 · Vorzeichen, Reihenfolge und Teilwege

Es gelten die [P1-Konventionen](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md). Im ersten Teil sei $s=t$, $d_j=d_j^{(t)}$, $r=M/N$, $\rho=2^A/3^k$. Die Treffer J haben $d_j\ge2$, Verluste Z haben $d_j\le0$. Der Nullindex zählt einmal.

## Produkt und Richtung

**MATHEMATISCH BEWIESEN.** Setze $P_i(j)=\prod_{b<j}(1+1/(3x_{i+b}))$. Division der Schrittprodukte liefert für $j<k$
$$y_j=\frac{x_{u+j+t}}{x_{u+j}}=r2^{-d_j}\frac{P_v(j)}{P_u(j)},\qquad 1/\rho<P_v(j)/P_u(j)<\rho.$$
Die strikten Schranken folgen aus $1\le P_i(j)<P_i(k)=\rho$. Jede Verschiebungsbahn hat sowohl Produkt eins als auch Differenzsumme null. Ihre Werte sind verschieden, daher müssen beide Vorzeichen auftreten, mit mindestens zwei Wechseln in der zyklischen Bahnreihenfolge.

**BEDINGT BEWIESEN.** Für $r\rho\le4$ sind alle Treffer negative Kanten. Eine Kette von l Treffern in der Reihenfolge $j,j+t,\ldots$ erfüllt $1/r\le\prod y<(r\rho/4)^l$. Bei $r\rho<4$ gilt also strikt
$$l<\frac{\ln r}{\ln(4/(r\rho))}.$$
Schon $r^3\rho^2\le16$ verbietet zwei benachbarte Treffer in dieser Reihenfolge, einschließlich des Gleichheitsfalls. Bei Bahnlänge $b=k/\gcd(k,t)$ folgen höchstens $\lfloor b/2\rfloor$ Treffer je Bahn. Allgemein, bei Kettenlänge höchstens L und mindestens einem Nichttreffer pro Bahn, gilt $h_O\le L(b-h_O)$ durch Zuordnung der folgenden Kette an jeden Nichttreffer. Das betrifft die Schrittweite t, nicht notwendig zeitlich benachbarte j.

Bei $r\ge2\rho$ sind alle Nichttreffer positive Kanten. Gilt zusätzlich $r\rho\le4$, so benötigt jede Bahn mindestens einen Treffer und einen Nichttreffer. Bei $r\ge\rho$ sind zumindest alle Verluste positiv. Daraus allein folgt keine Pflicht zu einem Verlust je Bahn, da neutrale Stellen positiv sein können. Unter dieser letzten Voraussetzung genügt für l aufeinanderfolgende Verluste $r>(r/\rho)^l$, denn jedes Verhältnis ist größer als $r/\rho$. Insbesondere verbietet $r\ge\rho^2$ zwei aufeinanderfolgende Verluste. Hier und oben gilt die Kettenaussage über den Bahnschnitt hinweg.

## Rückwirkung auf P1

**MATHEMATISCH BEWIESEN.** Allgemeiner ergibt für jeden Vorwärtsabstand s die Summe $H_j=S_{u+j}(s)$ einen Vorzeichentest
$$
3^s>2^{H_j}\ \Longrightarrow\ \Delta_j>0,\qquad
(3+1/N)^s<2^{H_j}\ \Longrightarrow\ \Delta_j<0.
$$
Das folgt direkt aus dem Produkt der s Schritte und benötigt keine Rotationszähler. Bei $s=2$ und $N\ge7$ trennt es die Summen bis 3 von denen ab 4 vollständig. Bei $s=3$ trennt es die Summen bis 4 von denen ab 5. Dadurch erhalten beide Beispiele aus P1 alle benötigten Vorzeichen. Ein Vorzeichen gilt für jede Stelle desselben konstanten Laufs. Kollision zweier sicherer Vorzeichenvorgaben in einem Lauf wäre bereits ein Ausschluss.

Schreibe $C_j$ für den Laufkoeffizienten einer Stelle. Auf jeder Kette I von gleichgerichteten Kanten entlang der Verschiebung gilt
$$
\sum_{j\in I} C_j\le \sum_{j\in I}|\Delta_j|\le W.
$$
Die Summe teleskopiert bis zum Endwert. Für negative Kanten verwende die negierte Werteliste. [intervalCap](formal/lean/CollatzFormal/ShiftRuns.lean) ist **LEAN-VERIFIZIERT** für die zugrunde liegende positive Kette. Da $C_j\ge2$, ist die Kettenlänge höchstens $\lfloor W/2\rfloor$. Über die ganze Bahn müssen bei $r\rho\le4$ die negativen Treffer mindestens $\sum_{j\in J\cap O} C_j$ verbrauchen. Die übrigen Stellen können höchstens $(b-h_O)W$ ausgleichen. Diese Schranke bleibt selbst dann notwendig, wenn einzelne Nichttreffer ebenfalls negativ sind.

## Ein gemeinsamer Zählzwang für alle Bahnen

**MATHEMATISCH BEWIESEN.** Die Präfixdifferenz ist $d_j=S_{u+j}(t)-S_u(t)$ durch Zerlegung derselben Strecke der Länge $j+t$. Für $g=\gcd(k,t)$ enthält jede Bahn O genau eine Restklasse modulo g. Bei Summation der t-Fenster über O wird jede Tiefe genau $t/g$-mal erfasst (jede Restklasse im Fenster kommt so oft vor). Daher
$$\sum_{j\in O}(d_j-1)=\frac{tA-k(S_u(t)+1)}{g}.$$
Die rechte Seite ist für alle Bahnen gleich. Falls $\rho\le2$ und $r^2\rho\le8$, liefern $1/r\le y_j\le r$ und die strikten Produktgrenzen $1/\rho<2^{d_j}<r^2\rho$. Dann ist $d_j\in\{0,1,2\}$ und **$h_O-z_O$ ist auf allen Bahnen gleich**. Insbesondere $g\mid h-z$. In jedem anderen Fall ist die gewichtete Differenz $\sum_{J\cap O}(d_j-1)-\sum_{Z\cap O}(1-d_j)$ festgelegt. Sie betrifft die Lagen der Treffer unabhängig von den Abstandsfaktoren. Bei $g=1$ geht die bahnübergreifende Information verloren.

**Grenze.** Bei vielen Treffern können $r\rho$ und die Kettenlänge groß sein, wie die [Familie](COLLATZ_RUNDE30_FAMILIE.md) zeigt. Die Zahl der zeitlichen gemeinsamen Stücke ergibt sich aus den Tiefenwechseln $a_{u+j}\ne a_{u+j+t}$, nicht aus h allein. Die Wachstumsgrenze aus Runde 29 gerät bislang nicht allgemein in Widerspruch zu den bedingten Obergrenzen.
