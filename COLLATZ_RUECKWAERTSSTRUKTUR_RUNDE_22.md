# Runde 22 · Wie stark vermehrt sich eine Ausnahme?

## Vollständiger Abschluss und Teilmenge E

Für $\mathcal R=\{n>0:\exists t,\ C^t(n)=1\}$ sind die Vorgänger von y genau $2y$ und, bei $y\equiv4\bmod6$, zusätzlich $(y-1)/3$. Mitgliedschaft in $\mathcal R$ ist entlang jeder Kante äquivalent, da auch 1 auf einer Periode liegt. Dies gilt ebenso für die Nichtmitgliedschaft. E wird ausschließlich für ungerade Starts definiert und ist durch eine Präfixforderung enger gefasst.

Sei $y\in E$. Für eine vorangestellte Maske der Länge l mit Summe S und Zähler B ist
$$
n=(2^S y-B)/3^l .
$$
**NOTWENDIG UND HINREICHEND** für einen Vorgänger dieser Maske in E sind ein positiver ungerader ganzzahliger Wert $n>1$ und die Präfixbedingungen $S_i\le\beta i$ für alle $i\le l$. `maskIff` sichert die tatsächlichen Schritte. Für längere Präfixe addiert sich das Budget von y. Äquivalent zur Teilbarkeit ist $2^S y\equiv B\bmod3^l$. Außerdem $n<(2^\beta/3)^l y=(10/9)^l y$ für $l>0$. Diese Größenbeschränkung allein zählt keine ganzzahligen Vorgänger.

Ein einzelner vorangestellter Exponent muss 1 sein. Somit lässt sich y genau bei $y\equiv2\bmod3$ mit einer U-Kante in E rückwärts fortsetzen. Aufeinanderfolgende solche Rückschritte geben $n+1=2^l(y+1)/3^l$ und enden spätestens bei $l=v_3(y+1)$. Wo $y\in E$ liegt, kann ein ganzzahliger Rückschritt nicht 1 ergeben, da 1 nur sich selbst als U-Bild besitzt. Es entsteht keine unendliche Verzweigung durch solche Einzelschritte. Längere Masken können Zwischenstellen außerhalb von E enthalten.

## Warum die freie Fortsetzung scheitert

Nach [Runde 21](COLLATZ_RUECKKEHRSTRUKTUR_RUNDE_21.md) führt jedes endliche Wort der Länge k mit Daten A,B über einen weiteren Exponenten a zu jedem vorgegebenen ungeraden Ziel y mit $3\nmid y$, wenn a hinreichend groß ist und
$$
2^a y\equiv1+3B\,2^{-A}\pmod{3^{k+1}}.
$$
Die Ordnung von 2 ist $2\cdot3^k$. Eine Lösungsklasse enthält unendlich viele große a, aber für E braucht man $a\le\lfloor\beta(k+1)\rfloor-A$. Die zulässige Länge dieses Intervalls wächst höchstens linear, der Modul exponentiell. Das liefert keine gesicherte Lösung im Intervall und ebenso wenig ein allgemeines Nichttreffen. Bei einem nicht zurückkehrenden Ziel außerhalb E muss zusätzlich dessen späterer maximaler Budgetüberschuss durch die vorher angesammelte Reserve getragen werden.

Jedes Element von E vermeidet den gesamten Rückwärtsabschluss von 1. Jeder feste Präfixknoten enthält trotzdem unendlich viele Rückkehrstarts. Bei einer einzigen Ausnahme wäre auch das Komplement von $\mathcal R$ in jeder solchen Klasse vertreten, indem man einen U-Nachfolger der Ausnahme als Ziel wählt. Es wäre falsch, aus dieser Aussage für das Komplement dieselbe Dichtheit von E abzuleiten. Schon $a_0=2$ schließt E aus.

## Positive untere Häufigkeit auf jeder Ausnahmebahn

**MATHEMATISCH BEWIESEN, bedingt auf eine nicht zurückkehrende Bahn.** Setze $F_i=\beta i-A_i$ mit $F_0=0$ und $\gamma=\log_2(3+1/7)<\beta$. Das kleinste ungerade Glied jeder solchen Bahn liegt in E und ist nach den [ersten beiden Restklassen](COLLATZ_AUSNAHMEMENGE_RUNDE_22.md) mindestens 7. Deshalb ist jeder Zustand $x_i\ge7$. Durch Multiplikation der Übergänge folgt für Start n
$$
F_i\ge(\beta-\gamma)i-\log_2(n/7).
$$
Insbesondere geht $F_i$ gegen unendlich. Definiere $H_i=\min_{j\ge i}F_j$. Jedes Minimum wird erreicht. Weil $\beta$ irrational ist, sind alle $F_i$ verschieden. Es gilt exakt
$$
x_i\in E\iff F_i<F_j\ (j>i)\iff H_{i+1}>H_i.
$$
Die erste Äquivalenz folgt aus $F_{i+l}-F_i=\beta l-(A_{i+l}-A_i)$. Bei einem Sprung ist $H_i=F_i$ und $H_{i+1}\le F_{i+1}\le F_i+\beta-1$. Damit
$$
\#\{0\le i<L:x_i\in E\}\ge
\frac{H_L-H_0}{\beta-1}\ge
\frac{(\beta-\gamma)L-\log_2(n/7)}{\beta-1}.
$$
Für eine Fluchtbahn kann man nach Weglassen eines endlichen Anfangs 7 durch jede feste größere Schranke ersetzen. Der untere Zeitanteil ist daher wenigstens $(\beta-\alpha)/(\beta-1)$. Bei einer Periode vom Mittelwert $\rho=A/k$ gilt exakt $H_{i+k}=H_i+k(\beta-\rho)$. Somit gehören mindestens $\lceil k(\beta-\rho)/(\beta-1)\rceil$ verschiedene Stellen des ersten primitiven Umlaufs zu E.

## Konsequenzen für die Größe

Bei Injektivität sind die zeitlich gezählten Starts verschieden. Mit $X_L=\max_{i<L}x_i$ liefert die [verbesserte Zählung](COLLATZ_AUSNAHMEMENGE_RUNDE_22.md)
$$
X_L\gg L^{1/\theta_\beta}(\ln L)^{3/(2\theta_\beta)}
$$
für große L, da $X_L\ge L$. Bei einer Periode gilt entsprechend $k(\beta-\rho)/(\beta-1)\le\#(E\cap[1,M])$. Die Vorwärtsvermehrung ist damit quantitativ. Sie widerspricht keiner bekannten oberen Größenbegrenzung der Bahn. Eine Periode wiederholt ihre E-Stellen, und eine Fluchtbahn kann ihre neuen E-Stellen bei immer größeren Werten erreichen. Um aus der Vermehrung Leerheit zu gewinnen, müsste man genügend **verschiedene** Elemente in einem hinreichend kleinen gemeinsamen Größenbereich erzwingen.
