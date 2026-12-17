# Runde 32 · Vergleich ohne Addition

**LEAN-VERIFIZIERT.** Für $S>0$ und jedes $k\ge0$ ist $3^k$ ungerade und $2^S$ gerade, siehe noPure. Mit positiven vorgegebenen Tiefen lautet die rein multiplikative Bahn $A_k=3^kN/2^{S_k}$. Für positives N ist exakte Wiederkehr nach positiv vielen Schritten ausgeschlossen. Schon der erste Wert braucht im Allgemeinen rationale Arithmetik. Die Exponenten sind von außen vorgegeben. Es gibt keine Fibonacci-Rekursion.

## Absolute und relative Lücke

**MATHEMATISCH BEWIESEN.** $|2^S-3^k|$ ist positiv, ungerade und nicht durch drei teilbar. Bei $S\ge3$ gilt $2^S-3^k\equiv5$ für ungerades k und 7 für gerades k modulo 8. Auf der positiven Seite sind dies bereits untere Schranken. Auf der negativen Seite hat der Betrag entsprechend Rest 3 oder 1. Für ein Zykluswort mit $N>1$ gilt
$$0<\lambda=S\ln2-k\ln3=\sum_i\ln(1+1/(3x_i))< k/(3N),\qquad S<2k.$$
Die letzte Ungleichung folgt durch Multiplikation von $3+1/x_i<4$. Damit ist der relative Ausgleichsbedarf $E=1-3^k/2^S=1-e^{-\lambda}$ positiv und kleiner als $k/(3N)$. Vorgeschriebene Minimalität verlangt für jedes echte innere Präfix $2^{S_i}< (3+1/N)^i$, da $x_i>N$. Die exakte Bedingung ist A05 aus dem [Katalog](COLLATZ_BEDINGUNGSKATALOG.md). Am Maximum gilt für jeden echten Ausgang $2^{S_v(i)}>3^i$. Diese Schnittbedingungen verwerfen manche Wörter mit zulässigem Gesamtbudget.

**WIDERLEGT im freien Modell** ist eine einheitliche positive relative Untergrenze. $\alpha=\log_2 3$ ist irrational, sonst ergäbe sich eine Potenzgleichheit. Durch das Schubfachprinzip besitzen Vielfache beliebig kleine positive oder negative Abstände zu ganzen Zahlen. Bei kleiner positiver Nachkommastelle ε liefert das $\lfloor1/\epsilon\rfloor$-fache eine Nachkommastelle nahe 1. Damit gibt es unbeschränkt große k mit $0<\lceil k\alpha\rceil-k\alpha\to0$. Jedes solche Budget lässt sich auf k positive Tiefen verteilen und über die offene Zweierklasse 03 realisieren. Daraus folgen keine abgeschlossenen Zyklen.

## Explizite Verstärkungen

Für reduzierte Nachbarn $p/q<\alpha<r/s$ mit $rq-ps=1$ hat jeder echte Zwischenbruch Nenner mindestens q+s. Denn $k=q(rk-sS)+s(qS-pk)$ und beide Klammern sind dann positive ganze Zahlen. Für $k<q+s$ und positives G folgt also $S/k\ge r/s$ und $\lambda\ge k((r/s)\ln2-\ln3)$. Beispiel $19/12<\alpha<65/41$, belegt durch $2^{19}<3^{12}$ und $3^{41}<2^{65}$. Hier ist $65\cdot12-19\cdot41=1$. Für k unter 53 folgt $N<1/[3((65/41)\ln2-\ln3)]$. Durch nächste Kettenbruchnachbarn lässt sich der Bereich verschieben. Dies ist ein endlicher Filter.

[matveev23](formal/lean/CollatzFormal/Logarithms.lean) liefert unter $S\le2k,3^k<2^S$ für $z=\exp[-\kappa(1+\ln(2k))]$ mit $\kappa=\mathrm{Matveev.CReal}(2)\ln2\ln3$ genau $2^S/3^k-1>z$. Folglich
$$G>3^kz,\qquad E>z/(1+z),\qquad N<k(1+z)/(3z).$$
Die relative Grenze fällt polynomial statt exponentiell. Sie ist für kleine k wegen der Konstanten äußerst schwach. Auf der anderen Seite der Potenzdifferenz wird dieser Satz hier nicht angewandt. Eine zusätzliche Rhin-Annahme wird nicht verwendet. Die in [P9](COLLATZ_RUNDE32_P9_EXTERNE_LEAN_ANALYSE.md) betrachteten stärkeren terminalen Schranken brauchen jeweils eine passende obere Schranke und eine geprüfte Vertrauensbasis. Strikte Nichtgleichheit des Vergleichsprodukts lässt den additiven Ausgleich offen.
