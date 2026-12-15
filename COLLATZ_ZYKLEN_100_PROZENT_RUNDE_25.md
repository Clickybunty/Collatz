# Welche rationale Rückkehr ist ein ganzzahliger Zyklus?

## A, B · Exakte Schließung

Für ein nichtleeres Wort positiver Tiefen seien $A=\sum a_i$, $D=2^A-3^k$ und $B=\sum_{i<k}3^{k-1-i}2^{A_i}$. Aus $1=3^k/2^A+B/(2^An)$ folgt $Dn=B$. Eine positive rationale Lösung existiert genau für $D>0$, dann eindeutig als $n=B/D$. Die Aufteilung in zwei positive Anteile summiert sich schon bei dieser rationalen Lösung zu 1. Sie erzwingt keine Ganzzahligkeit.

Für die um i rotierte Summe $B_i^\circ$ gilt $2^{a_i}B_{i+1}^\circ=3B_i^\circ+D$ durch Verschieben der Summanden. Weil D ungerade und teilerfremd zu 3 ist, bleibt $\gcd(B_i^\circ,D)$ bei Rotation gleich. Der gekürzte Nenner $q=D/\gcd(D,B)$ ist damit für alle Stellen derselbe. Bei $q=1$ sind alle $B_i^\circ/D$ positiv und ungerade, denn der erste Summand jedes Zählers ist ungerade und alle übrigen gerade. Die Rotationsgleichung garantiert die exakten Tiefen. Bei $q>1$ ist keine Rotation ganzzahlig.

Damit bleibt G03 aus dem [Bedingungskatalog](COLLATZ_BEDINGUNGSKATALOG.md) bestehen. Für eine zusätzliche primitive Periode ist zusätzlich $k>1$ und ein nicht potenziertes Wort erforderlich. Eine kürzere Zustandsperiode würde die Tiefen wiederholen, ein potenziertes Wort liefert bereits nach dem Grundwort denselben rationalen Fixpunkt, da dessen positive Steigung von 1 verschieden ist. Als Minimum wählt man die Rotation mit kleinstem Zähler. Alle echten Präfixe dort haben $Q>1$. Die Einserperiode des Zustands 1 hat das Tiefenwort 2.

**Kontrollbeispiel.** Für 13 ist $A=4,B=5,D=7$. Der rationale Umlauf $5/7\to11/7\to5/7$ erfüllt die affine Rückkehr, hat aber Nenner 7. Der kleinste positive ganze Start dieser Maske ist 3, mit Ende 1. Die Rechnung mit rationalen Zuständen verwendet die vorgegebenen Divisionen.

## A, B · Wie viele Teilstrecken dürfen den Hauptverlust umkehren?

Betrachte eine primitive zusätzliche Periode mit Minimum N, Maximum M, Länge k und $\Delta=A-k\alpha=R_k>0$. Für $0<l<k$ seien $g_{i,l}=l\alpha-(A_{i+l}-A_i)$ und $R_{i,l}$ die Korrektur im zyklischen Fenster. Jeder Anstieg $x_{i+l}>x_i$ verlangt
$$
g_{i,l}>-\Delta.
$$
Denn das restliche Stück muss streng fallen, also negativen Hauptgewinn haben. Dies ist `cycleWindow` mit dem jeweiligen Rotationsstart. Ist der Hauptgewinn trotz Anstieg negativ, schreibe $\delta_l^+=\lceil l\alpha\rceil-l\alpha$. Es folgt
$$
R_{i,l}\ge\delta_l^+ +\log_2(1+2/M).
$$
Grund ist der Abstand zweier verschiedener ungerader Werte. Bezeichne die Zahl solcher Startlagen mit $h_l$. Jeder Summand $c(x)$ wird in den k Fenstern genau l-mal gezählt. Damit
$$
\boxed{h_l(\delta_l^++\log_2(1+2/M))\le l\Delta.}
$$
Schärfer muss für **jede einzelne** solche Lage $\delta_l^++\log_2(1+2/M)+(k-l)c(M)\le\Delta$ gelten, denn die nicht zum Fenster gehörenden Schritte verbrauchen ebenfalls Korrektur. Das ist eine gemeinsame Bedingung an Länge, Höhe und Rotation. Falls $\Delta\le\delta_l^+$ ist, stimmt die Richtung aller l-Fenster bereits mit der reinen Potenzbilanz überein.

Für die Rotation am Minimum muss jedes echte Präfix mit negativem Hauptgewinn diese Schranke bestehen. Bei vorgegebener Tiefe lässt sich $2/M$ durch $2^{S+1}3^m/M$ ersetzen, wenn beide verglichenen Punkte dieselbe Zukunftsmaske mit Summe S und dieselben m letzten Tiefen besitzen. Die gleiche Kontextforderung ist wesentlich.

## Anschluss an die früheren Tests

* Runden 1–9 liefern Primitivität, Rotationen, Packung und Kontextabstände. Die Runden 10–16 kombinieren sie mit Extremwerten, Rängen und Restnennern. Insbesondere gelten J06 mit $M\ge2N+3$ und die strengeren relativen Schranken unter ihren jeweiligen Voraussetzungen.
* Die [formalen Ergebnisse ab Runde 17](COLLATZ_LEAN_STATUS_156.md) sowie die [Runden 18](COLLATZ_SYNERGIEN_RUNDE_18.md), [19](COLLATZ_SYNERGIEN_RUNDE_19.md) und [20](COLLATZ_SYNERGIEN_RUNDE_20.md) binden die gewöhnliche Rückkehr an $4N,2N,N$ und prüfen die ganzzahlige Schließung. Die Verschiebung der 100-Prozent-Referenz ändert diese Bedingungen nicht.
* Aus Runde 21 bleiben $k\alpha<A<2k$ und die Unterscheidung der Start- und Zeitmittel. Bei periodischer Wortfortsetzung ist nach Runde 22 $q=1$ äquivalent zu $m_{3k}=m_{2k}$ unter den dortigen Wortvoraussetzungen. [Runde 23](COLLATZ_ZYKLEN_SYNERGIEN_RUNDE_23.md) liefert $\sum_P\Delta_P^\theta<\infty$ über primitive Perioden bis auf Rotation. Für jedes feste l können folglich nur endlich viele solche Perioden der Länge größer l eine Umkehr des Hauptverlusts in einem l-Fenster haben. Jede davon kostet mindestens $\delta_l^+>0$ im gesamten Umlauf.
* Die lokalen Blockbedingungen aus Runde 24 betreffen strikte Minima des Hauptgewinns. Eine endlose Verkettung solcher Blöcke scheidet als positive Periode aus. Ein einzelnes passendes Teilstück begründet keinen Zyklenausschluss.

Der Zähltest beschränkt die Anordnung der Teilstrecken. Eine Periode, die alle Teilstreckentests besteht, müsste weiterhin $q=1$ aufweisen. Der universelle Ausschluss bleibt offen.
