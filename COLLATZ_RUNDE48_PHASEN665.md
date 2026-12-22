# P10 · Mehrere Skalen der Kreisbewegung

**Papierbeweis mit exakten Zahlenvergleichen.** Setze $R=3+1/4000000$, $N\ge4000000$. Für teilerfremde p,q ist die korrigierte Steigung pro Schritt zwischen $\log_2 3$ und $\log_2 R$. Die Abweichung zur rationalen Steigung $p/q$ kann beide Vorzeichen haben. In einem q-Fenster ist der Quotient zweier multiplikativer Abweichungsfaktoren höchstens
$$w=\max(1,R^q/2^p)/\min(1,3^q/2^p).$$
Die ganzzahligen Marken $pj-qS_j^{\rm eff}$ sind modulo q verschieden, da die Stufen in der effektiven Summe ganze Exponenten ändern. Sind die reduzierten Höhen in einem Bereich vom Verhältnis H, so ist die Markenspanne kleiner als n, sobald $(Hw)^q<2^n$. Das begrenzt die Anzahl auf n. Mit $H=21/20$ erhält man die obere, mit $H=40/21$ über das Komplement die untere Schranke. [phase.py](tools48/phase.py) entscheidet die Vergleiche ganzzahlig.

|p/q|virtuelle Treffer in q Quellen|
|---|---|
|19/12|0 bis 2|
|84/53|3 bis 4|
|485/306|21 bis 22|
|1054/665|46 bis 47|

Die letzte Zeile ist bereits durch R47 formalisiert. Die neuen Kosten verwenden in gleicher Weise $H=30/29$ für Hochlaufanfänge und erhalten höchstens 33 Plätze im billigsten Bereich. Das ist der zusätzliche quantitative Nutzen. Ein voller oberer Trefferstand erlaubt bei austretendem Nichttreffer keinen neuen Treffer. Am unteren Rand gilt die umgekehrte Regel. Für mehrere Fenstergrößen die Indikatoren derselben Positionen gemeinsam führen und das Gewicht aus P2 benutzen.

**53er-Schritt.** $3^{53}/2^{84}\approx1.002090314$ ist größer als eins. Mit $R^{53}/2^{84}$ als oberer Grenze entsteht eine kleine positive Vorwärtsverschiebung vor Reduktion. Auf der Kreisskala ist sie zwischen $\log_2(3^{53}/2^{84})$ und $\log_2(R^{53}/2^{84})$. Die Identitäten $(53,84)=3(12,19)+(17,27)=2(12,19)+(29,46)$ erklären die Resonanz zweier Typenfolgen. Sie erzwingen keine bestimmte Besuchsreihenfolge. Ein Start nahe der oberen Bandkante kann nach 53 das Band verlassen, ein Start nahe dem Oktavende über die Naht eintreten. Eine Folge von Wiederholungen mit stets derselben effektiven Summe 84 und sämtlichen Blockgrenzen im Band hat Länge höchstens $\lfloor\ln(21/20)/\ln(3^{53}/2^{84})\rfloor$. Das folgt durch Multiplikation der unteren Faktoren. Daraus allein folgt keine positive Zahl erhöhter Treffer. Bei Wechsel der effektiven Summe entfällt das Argument.
