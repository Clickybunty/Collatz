# P9 · Wann gemeinsame Restklassen einen Zyklus erzwingen

**Neues Ergebnis B mit formalem Kern A.** Die [H3-Aussage der Runde 39](COLLATZ_RUNDE39_UEBERDECKUNG.md) ist als universelle Ausschlussaussage **äquivalent** zu ClassicalGoal. Es genügt bereits die gleichzeitige einseitige Abdeckung aller Bildreste auf einer einzigen zulässigen Belegung. Das gilt wegen der dort vorgegebenen Höhengrenzen und der mit k wachsenden Modulmenge. Es entscheidet keine der beiden äquivalenten Aussagen.

## 1. Drei Stärken der Primtests

Schreibe $y_i=U(x_i)$ bei richtiger Tiefe. Für ungerade Primzahlen ist $v_p(Q)=\sum(v_p(y_i)-v_p(x_i))$. Exponentengleichheit für alle p ist äquivalent zum Produktziel. Auf echten Präfixen bleibt nur $v_p(x_j)-v_p(N)$. Der Test einzelner Potenzschichten zählt Teilbarkeit und kann innerhalb eines p verborgene Ausgleiche erkennen. Die Häufigkeit aller Reste modulo $p^e$ impliziert die Teilbarkeitsschicht und fordert insbesondere, dass zu jedem Bild mindestens ein gleichrestiger Zustand existiert. Die Stelle darf vom Modul abhängen. Die gesamte Belegung bleibt fest.

## 2. Rekonstruktion aus wechselnden Zeugen

Seien k,b positiv, $M=bk\ge7$, $|y-x_i|<2^b$ für jedes i. Setze $P_y=\prod_i|y-x_i|$. Für jede ungerade Primzahl $p\le M$ genüge ein Treffer modulo $p^{\lfloor\log_p M\rfloor}$. Außerdem teile $2^{\lfloor\log_2 M\rfloor}$ das Produkt. Dann ist **y einer der Werte**.

Jede maximale Primzahlpotenz bis M teilt das Produkt. Für p>M ist der Exponent null. Folglich teilt $\mathrm{kgV}(1,\ldots,M)$ das Produkt. Mathlib beweist unter Chebyshev.two_pow_le_lcmUpto die Untergrenze $2^M$ für M≥7. Bei durchweg positiven Abständen wäre $0<P_y<2^{bk}=2^M$, ein Widerspruch. [reconstruct](formal/lean/CollatzFormal/Phase40.lean) prüft dies mit natürlichen Abständen. Für ungerade y und $x_i$ liefert jeder Faktor eine Zwei, selbst wenn er null ist. Es genügt also $M<2^{k+1}$.

Wende die Aussage auf **jedes** $y=U(x_i)$ an. Die endliche nichtleere Wertemenge ist vorwärts abgeschlossen. In der Bahn eines ihrer Elemente wiederholt sich ein Wert, ab dort liegt ein Umlauf vor. Wenn alle Elemente ungerade und größer eins sind, widerspricht dies ClassicalGoal. [supportCycle](formal/lean/CollatzFormal/Phase40.lean) formalisiert den Schluss einschließlich der Wiederholung und R39.classicalIff. Es wird keine Rückkehr als Hypothese verwendet. Mit Abdeckung in Gegenrichtung erhält man zusätzlich Surjektivität und damit eine Permutation der verschiedenen Werte. Ein einziger Umlauf in vorgegebener Wortreihenfolge folgt daraus nicht.

## 3. Warum die H3-Höhen reichen

**B.** H3 verlangt N≥7000 und $k>10\,\mathrm{bitlength}(N)$, also k≥131 und $N<2^{k/10}$. Setze $c=(3+1/N)/2$. Die [V2-Obergrenze](COLLATZ_RUNDE38_STRATEGIEVORSCHLAG.md) ergibt $x_i\le NT_i\beta^i\le Nc^i$ an jeder inneren Stelle. Auch für die exakten Endstücke gilt die erste Ungleichung. Am hinteren Ende folgt sie aus
$$N=x_i(T_k/T_i)\prod_{s=i}^{k-1}(1+1/(3x_s)),$$
also zunächst $x_i\le NT_i/T_k$. Hieraus allein folgt die Präfixgrenze nicht. Man muss zusätzlich die Kompatibilität der beiden Hüllen benutzen.

Konkret ist die letzte innere Zeile q−1 vor dem Rückwärtsanker q nichtleer. Dort ist $W/\beta\le NT_{q-1}\beta^{q-1}$, folglich $x_q\le NT_q\beta^q$. Ab q propagiert die Ungleichung durch die exakten Schritte mit $x_i\ge N$. Am vorderen Stück gilt sie direkt durch Induktion. Damit sind auch $y_i\le c x_i\le Nc^k$, unabhängig von der Genauigkeit der inneren Kanten. Da $(21001/14000)^5<8$, gilt $Nc^k<2^{7k/10}$. Setze $b=\lceil7k/10\rceil$. Dann $7\le bk\le k^2<2^k$ (Induktion ab k=5). Alle Voraussetzungen der Rekonstruktion gelten. Für den hinteren Anker ist die Nichtleerheit der Zeile q−1 wesentlich für diese Herleitung.

## 4. Quantoren und Konsequenz

Ein Gegenbeispiel zu H3 übersteht alle Globaltests und hat für jeden Abschnitt eine zulässige Wahl mit Ergänzungen. Es gibt mindestens einen Abschnitt, da k≥131. Nimm eine einzige Ergänzung auf einer Seite. Ihre Resthäufigkeiten liefern sämtliche benötigten Treffer, also einen Zusatzzyklus. Umgekehrt übersteht die echte Minimumsrotation eines Zusatzzyklus jeden H3-Test mit derselben Wahl auf beiden Seiten, wie in Runde 39. Damit folgt die Äquivalenz. H und H2 bleiben hinreichend. Ihre Umkehrung ist damit nicht bewiesen.

Die Anbindung der konkreten Listen, der Zweierabschätzung und der H3-Quantoren ist mathematisch geführt. Lean prüft den abstrakten Teil ab den expliziten Distanz-, Teilbarkeits- und Trefferannahmen. Das Resultat macht die Produktklammer, die additive Masse, die Einzelpreise und die lokalen Fenster für diese globale Implikation entbehrlich. Es zeigt keine universelle Unmöglichkeit der Restabdeckung.
