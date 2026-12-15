# Runde 22 · Wie viele niedrige Wörter gibt es?

## Exakte Größenordnung

Für festes $1<s<2$ sei $L_s(k)$ die Anzahl aller positiven Exponentenwörter der Länge k mit $S_i\le si$ für jedes $1\le i\le k$. Dann
$$
\boxed{L_s(k)\asymp_s k^{-3/2}\exp\{ks H(1/s)\}.}
$$
Hier ist $H(p)=-p\ln p-(1-p)\ln(1-p)$. Die Aussage betrifft Wörter mit markiertem Anfang, einschließlich nichtprimitiver Wörter.

**Obere Schranke.** Schreibe $b=\lfloor sk\rfloor$. Setze in b Bits genau an den Positionen $S_1,\dots,S_k$ eine Eins. Das kodiert das Wort injektiv. Für jedes $j\le b$ sind mindestens $\lfloor j/s\rfloor$ Einsen gesetzt. Die [Dreiteilung](COLLATZ_AUSNAHMEMENGE_RUNDE_22.md) liefert die behauptete obere Schranke.

**Untere Schranke.** Unter allen $\binom{b-1}{k-1}$ positiven Kompositionen von b in k Teile besitzt jede Rotationsklasse einen zulässigen Anfang. Beginne nach einem Maximum der partiellen Summen von $a_i-b/k$. Da die Gesamtsumme null ist, bleiben alle rotierten Teilsummen nichtpositiv, auch über die Naht hinweg. Jede Klasse hat höchstens k Mitglieder. Also gibt es mindestens $\binom{b-1}{k-1}/k$ zulässige Wörter. Mit $\binom{b-1}{k-1}=(k/b)\binom bk$ und Stirling folgt die Untergrenze gleicher Ordnung. Die Abrundung ändert den Exponenten nur um $O_s(1)$.

Jedes Wort lässt sich durch Einsen unbegrenzt innerhalb des Budgets verlängern. Jeder endliche Knoten ist durch unendlich viele positive Starts realisierbar. Der so angehängte unendliche Einsenschwanz selbst ist durch keinen positiven Start realisierbar. Diese Aussagen unterscheiden drei verschiedene Existenzfragen.

## Eine genaue Endlichkeitsprüfung für beschränkte Vertreter

Sei $b_s(k)$ der kleinste Vertreter über alle zulässigen Wörter der Tiefe k. Das Minimum existiert durch die endliche Wortzahl und das Einsenwort. Die Folge ist monoton, weil jedes Kind mindestens den Wert seines Elternknotens besitzt. Für $s=\beta$ gilt
$$
E=\varnothing\iff b_\beta(k)\to\infty .
$$
Ist die Folge beschränkt, liefert das [endliche Auswahlargument](COLLATZ_ZWEIADISCHE_HEBUNGEN_RUNDE_22.md) ein gemeinsames positives Element. Der Start 1 verletzt schon die erste Schranke. Diese äquivalente Wachstumsaussage wird von der Wortzahl nicht entschieden. Selbst eine sehr kleine Anzahl von Klassen könnte immer denselben kleinen Start enthalten.

## Genau welcher Teil der Klassen liegt tief?

Setze $M_k=2^{S_k+1}$. Die zulässigen Klassen einer festen Länge sind disjunkt als Startmengen, auch bei verschiedenen Moduln. Für eine solche Klasse liegen bis X genau
$$
\max(0,1+\lfloor(X-m_k)/M_k\rfloor)
$$
Vertreter. Wenn $X<M_k$ bleibt nur der Test $m_k\le X$. Die Gewichte $1/M_k$ bestimmen das Verhalten bei festem k und großem X. Das Problem der Stabilisierung fragt nach festem X und beliebig großem k. Ein Verteilungssatz über die Lage der kleinsten Vertreter in diesem zweiten Regime wäre zusätzlicher arithmetischer Inhalt.

## Periodische und nichtperiodische Fälle

Für eine periodische Folge ist ihre 2-adische Startzahl $B/(2^A-3^k)$, wie aus der Summation der geometrischen Reihe mit Quotient $2^A/3^k$ folgt. Bei negativem Nenner ist sie negativ, bei positivem Nenner ist sie genau bei vollständiger Teilbarkeit eine positive ganze Zahl. Ein Nullnenner ist durch Primfaktorzerlegung ausgeschlossen. [Der endliche Hebungstest](COLLATZ_ZYKLEN_2N_RUNDE_22.md) erkennt diese zweite Alternative an zwei Vertretern.

Bei einer schließlich periodischen Folge muss der periodische Schwanz von einer positiven ganzen Zahl y getragen werden. Vor dem Schwanz mit endlicher Vorstrecke der Länge l und Daten $S_l,B_l$ muss $(2^{S_l}y-B_l)/3^l$ positiv ganz und ungerade sein. Dies genügt nach `maskIff` auch. Eine nicht schließlich periodische Realisierung durch eine positive Zahl muss injektiv verlaufen, da jede Wiederholung die Bewertungen periodisch fortsetzt. Die [Wippenanalyse](COLLATZ_WIPPE_SYMMETRIEBRUCH_RUNDE_22.md) liefert weitere notwendige Bedingungen für diesen Fall.
