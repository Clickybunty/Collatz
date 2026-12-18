# Von der lokalen Asymmetrie zur gemeinsamen Kapazität

## G · Drei verschiedene Abweichungen

Für x>1 gilt $4x-(3x+1)=x-1>0$. Die beiden vorgeschlagenen Quotienten sind positiv und verschieden. Für ein exaktes offenes Wort mit $S_i=\sum_{j<i}a_j$, $A=S_k$, $B=\sum_{i<k}3^{k-1-i}2^{S_i}$ ist dagegen
$$2^A(x_k-N)=B-(2^A-3^k)N.$$
Der Betrag rechts ist die skalierte ganzzahlige Abweichung. Division durch $2^A$ gibt den absoluten Abstand, weitere Division durch N den relativen. Ein von null verschiedener ganzzahliger Rest hätte Betrag mindestens eins. Bei korrekter ungerader Bahn wäre der Abstand sogar mindestens zwei. Genau das Verschwinden ist ungeklärt.

Für eine zyklisch indizierte freie Wahl mit $e_i=2^{a_i}x_{i+1}-3x_i-1$ gilt
$$\sum e_i=F-C,\quad F=\sum(x_i-1),\quad C=\sum(4-2^{a_i})x_{i+1}.$$
Die rechte Seite kann trotz F>0 verschwinden. Die K6-Masse hat das umgekehrte Vorzeichen. Bei tatsächlicher Schließung ist $A\log2-k\log3=\sum b(x_i)$ mit $b(x)=\log(1+1/(3x))$. Das ist die logarithmische Produktform. Die [Gegenfamilie](COLLATZ_RUNDE39_EIGENE_ANSATZE.md) zeigt genau, weshalb die lokale Positivität zusammen mit Additivität und beidseitigen Produktzeugen noch keine Nichtnullheit liefert.

## B · Reservierte Rangschranken

Reserviere auf einer gemeinsamen injektiven Teilwahl R alle bereits erzwungenen Werte. Sortiere die noch verfügbaren ungeraden dreierfreien ganzen Zahlen zwischen N und der zulässigen Höchstgrenze M ohne R als $u_1<\cdots<u_l$. Sind noch d Stellen zu besetzen, so muss $l\ge d$ sein und
$$\sum_{j=l-d+1}^l b(u_j)\ \le\ \Lambda-\sum_{x\in R}b(x)\ \le\ \sum_{j=1}^d b(u_j).$$
Der j-te gewählte Rang liegt zwischen j und l−d+j. b fällt strikt. Fehlt bei der oberen Extremwahl ein zulässiges Matching, sinkt die Grenze für $0<d<l$ mindestens um $b(u_d)-b(u_{d+1})>0$. Denn jede andere d-Menge tauscht mindestens einen Wert über die Ranggrenze. Analog steigt die untere Schranke. Bei d=l bleibt nur eine Menge. Die Ganzzahlfassung verwendet Produkte statt gerundeter Logarithmen.

Ein zweiter gemeinsamer Schnitt sortiert die freien Koeffizienten $3-2^{a_{i-1}}$ und die Werte einer festen d-Menge. Die maximale Summe entsteht in gleicher, die minimale in umgekehrter Ordnung, weil das Vertauschen zweier falsch sortierter Paare die Summe um das Produkt der Differenzen erhöht. Eine Menge ohne passende Massenklammer entfällt vor dem Produkttest. Restklassen und Positionsverbote können die Extremwerte weiter einschränken. Zwei getrennte Optima bezeugen keine gemeinsame Lösung.

## A und B · Nichtlineare Momente

[moment](formal/lean/CollatzFormal/Conflict39.lean) gilt für beliebige ganzzahlige Funktionen. So sind $\sum U(x_i)^j=\sum x_i^j$ für positive ganze j und die Gleichheit aller abgeschnittenen Massen $\sum(U(x_i)-t)_+=\sum(x_i-t)_+$ notwendig. Benachbarte Schwellen liefern durch Differenz die Häufigkeiten oberhalb t. Alle Schwellen zusammen rekonstruieren die gesamte Multimenge. Auf einer endlichen Menge verschiedener Werte über eins bedeutete das eine Permutation durch U und somit bereits mindestens einen Zusatzzyklus. Darin steckt die ursprüngliche Schwierigkeit.

**Einseitige Hebung.** Lassen sich die U-Bilder y mit den Zuständen x so paaren, dass $y\equiv x\pmod q$, $y\ge N$ und $x<N+q$, dann ist $y\ge x$. Schon $\sum y\le\sum x$ erzwingt Gleichheit aller Paare, siehe noWrap. Ebenso genügt bei positiven Werten $\prod y\le\prod x$. Bei kleineren Moduln kann man nach oben und unten springen. Der bloße Modulschnitt liefert dann keinen gerichteten Fehler. Für einen einzigen vollständigen Zyklus muss zusätzlich die Zuordnung zum verlangten Wort stimmen.

## A · Quantitative Grenze am Minimum

[Length39](formal/lean/CollatzFormal/Length39.lean) zeigt $10(\lfloor\log_2 N\rfloor+1)<k$. Der Beweis setzt zuerst das Gegenteil voraus. Die 1750 möglichen Restklassenvertreter 3 modulo 4 unter 7000 steigen in höchstens 200 klassischen Schritten unter ihren Anfang. Die Abstiegstabelle wird im Lean-Kern ausgewertet. Das Minimum müsste also mindestens 7000 betragen. Unter der Gegenannahme ist k ≤ N und der logarithmische Exzess kleiner als eins. lengthBound mit Matveev und die Tangentenschranke in binaryCut geben $k<10^{16}$.

Für $\alpha=\log_2 3$ liegt $A/k$ strikt über $\alpha$ und weniger als $1/N$ darüber. Liegen benachbarte Brüche $p/q<\alpha<r/s$ mit $rq-ps=1$ vor und gilt $k<q+s$, muss $A/k\ge r/s$ sein. Ist $r/s-\alpha\ge1/B$, folgt $N<B$. Mit der angenommenen Bitlängengrenze entstehen nacheinander die Schranken

|B|Nächste obere Grenze für k|
|---:|---:|
|$10^{35}$|1170|
|$10^6$|200|
|210000|180|
|15000|140|
|7000|Widerspruch|

Die rationalen Vergleiche stehen vollständig im Beweisterm. Daraus folgen $N^{10}<2^k$ und $N<2^{\lfloor k/8\rfloor}$. Das gibt eine obere Grenze für ein hypothetisches Minimum bei fester Länge. Es macht den Abstand des gesamten Umlaufs noch nicht strikt positiv.
