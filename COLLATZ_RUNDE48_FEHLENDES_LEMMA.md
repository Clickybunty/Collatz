# Was für einen allgemeinen Ausschluss noch fehlt

**Hinreichender, offener Satz.** Für jedes $k\ge7621$, jede zyklische positive Tiefenfolge mit $k\le A<2k$, $K=A\ln2-k\ln3>0$ und jedes ungerade $4\,000\,000\le N<k/(3K)$ mit $3\nmid N$, $N\equiv3\bmod4$, konstruiere folgende Lockerung.

1. Wähle $x_0=N$ und verschiedene ungerade dreierfreie $x_i\ge N$ unter der Vorwärtshülle $x_i+1\le(3/2)^i(N+1)$. Schalen und Treffer sind durch die Wahl bestimmt.
2. Verlange an jeder Position exakte offene Vor- und Rückwege der Länge $l=\lfloor k/8\rfloor$ gemäß P5 mit dem gegebenen Wort. Alle dort errechneten Werte erfüllen die jeweiligen Höhenhüllen, die Stufen und die virtuellen Trefferentscheidungen der entsprechenden Zeitposition. Jede Kopie des Minimums hat Wert N. Bei festem Versatz sind die Werte paarweise verschieden. Verschiedene Kopien außerhalb des Minimums werden nicht generell gleichgesetzt.
3. Verlange die 665er-Schranken, normierten Erstpaare, die zwei highGaps-Schranken und die nach P9 vom Minimum aus erlaubten Phasenintervalle. Als zusätzliche Kopplung verlange für jede Teilstrecke das Intervall der Summenkorrektur aus den tatsächlichen Stufenenden. Benutze dazu pro Stufe h die Grenzen $\delta(2^{h+1}N)$ und $\delta(2^hN)$, bilde die Summe und vergleiche mit $\log_2(x_j/x_i)+S_{i,j}-(j-i)\log_2 3$ im periodischen Lift, $0<j-i\le k$.

**Behauptung, bislang nicht bewiesen.** Jede so zugelassene Belegung erfüllt
$$\sum_i N(1/y_i-1/x_i)\ \ge\ 480k/665-3NK.$$
Eine leere Lockerung genügt. Jede echte Periode bezeugt alle Voraussetzungen und verletzt die Folgerung strikt. Die untere Längengrenze folgt aus der R47-Sektorrechnung bei vier Millionen. Alternativ kann der Satz bei der kombinierten Grenze ab 79335 mit expliziter separater Behandlung der kleineren k verwendet werden.

**Warum diese Fassung?** Die Entscheidung zu $k/8$ ist ein Forschungsvorschlag. Die uniforme Viertelperiodenabschätzung aus P7 reicht dort allein nicht. Sie kann dennoch an einzelnen Kanten oder sogar einem ganzen Zweig greifen. Die Kopplung der Stufenintervalle bei Länge eins ist stark. Für den kleinsten möglichen Fehler ein Gittervielfaches mit dem aus der logarithmischen Streuung zulässigen Fehler vergleichen. Bei sehr hohen Quellen ist die Streuung klein, kann aber durch den Exponenten oder die Zielhöhe anders skaliert werden.

**Wichtige Selbstkontrolle.** Schon die Einzelschrittauflage in Punkt 3 impliziert $2^{a_i}x_{i+1}-3x_i\in[1/2,2)$, da $x_i\in[2^hN,2^{h+1}N)$. Die Differenz ist ganz und damit eins. In der starken Fassung ist der Satz folglich äquivalent zum vollen Problem. Für einen unabhängigen Fortschritt ist genau diese Rückführung zu vermeiden. Die **eigentliche schwächere Voraussetzung** für die nächste Prüfung lautet daher, in Punkt 3 die Teilstreckenauflage nur für $j-i=k$ zu nehmen, also $K/\ln2$ durch die Summen der Stufenenden einzuschließen. Die kürzeren exakten Verhältnisprüfungen entfallen. Auch diese stärkere Behauptung über die größere Lockerung ist hinreichend und offen. Die [lokale Gegenfamilie](COLLATZ_RUNDE48_LOKALE_GRENZE.md) scheitert bereits an der geforderten globalen Untergrenze der Korrekturen.

Vorrangig ist ein Trennbeispiel zur schwächeren Voraussetzung oder ein Beweis, dass selbst nach diesem Weglassen die exakten Kanten folgen. Eine positive r-Quote allein reichte ohne Vergleich zum verfügbaren K-Budget nicht.
