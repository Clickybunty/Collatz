# L3 · Was zwei Momente entscheiden

**A für die Rechenkerne, B für ihre Zusammensetzung.** Bei festem Wort transportiere je Schicht eine endliche rationale Wahrscheinlichkeitsverteilung. Mit $T(x)=rx+s$, $r=3/2^a$, $s=1/2^a$ lauten die Forderungen für Mittelwert m und Rohmoment v

$$m'=rm+s,\quad v'=r^2v+2rsm+s^2,\quad v'-(m')^2=r^2(v-m^2).$$

Über den Umlauf ist die Varianz ihr eigenes Vielfaches mit Faktor $(3^k/2^A)^2<1$. Sie verschwindet. Jede positiv gewichtete Zelle liegt im Mittelwert, da die gewichtete Summe der Quadrate null ist. So ergeben sich bei exakten Listen echte U-Kanten und ein geschlossener Weg. Primitivität und Verschiedenheit separat prüfen. [variance, collapse, atom](formal/lean/CollatzFormal/Cut41.lean) decken die Algebra. Ist die Startschicht schon auf N fixiert, erzwingen die ersten Momente $DN=B$. Bei exakter Realisierung gewinnt die zweite Gleichung dann nichts.

## Gemischte Kontraktionen

Ab dem Minimum schneide jeweils beim ersten kontrahierenden vollständigen U-Block. Jeder verbleibende Rest von einem inneren x nach N hat wegen des positiven Offsets Steigung kleiner als $N/x$. Das Verfahren endet, möglicherweise mit nur einem Block. Für jeden Block setze $\lambda=d/(1+d)$, $z=c/d$, $y=(1-\lambda)x+\lambda z$. Benutze dieselben nichtnegativen Gewichte w für beide Momente. Aus gleicher erster und zweiter Summe an Ein- und Austritten folgt für jedes a

$$\sum w\lambda[(z-a)^2-(x-a)^2]=\sum w\lambda(1-\lambda)(z-x)^2
\ge\sum_{y\ne x}4w(1-\lambda)/\lambda.$$

mixedSum formalisiert die Identität ab der zentrierten Bilanz. Die Ungleichung benutzt $|y-x|\ge2$. Für die linke Seite kann man je Block $z\in[(1-(2/3)^\ell)/d,C_\ell/d]$ einsetzen, das größere Randquadrat nehmen und die kleinste zulässige Distanz von x zu a abziehen. Gemeinsame Listen können diese Abschätzung verbessern. Die Defektzählung mit Start x braucht die dortigen Voraussetzungen, insbesondere Nichtabstieg für die benutzte Längenbarriere. Das globale Minimum gilt nicht an jeder Schnittstelle. Beim einzigen Rückkehrblock ist die rechte Seite null.

Die Gleichung ist eine Linearkombination der beiden Momentengleichungen. Für einen echten Umlauf mit Einheitsgewichten stecken diese in der vollständigen Häufigkeitsbilanz. Eine unabhängige Verbesserung gegenüber vollständigen Preislisten ist damit nicht belegt. Überlappende Fenster dürfen ohne Flussnachweis nicht als Partition dienen.

## Kontrollvergleich auf derselben freien Kantenliste

Nimm als Quellen 7,13,17 mit Bildern 11,5,13. Erlaube Wiederholungen und lösche die Schichten. Die Beispiele prüfen nur diese Lockerung, die auch expansive Kanten enthält.

|Quellmultimenge|Differenz der Summen|Differenz der Quadratsummen|Bildprodukt / Quellprodukt|
|---|---|---|---|
|7,17|0|−48|143/119|
|7,7,13|0|0|605/637|

F für automatische Rückhebung beider Momente im freien Modell. Das exakte Produkt verwirft beide Zeugen. Auf dieser Liste erzwingt die Produktgleichheit sogar leere Belegung, weil die Primzahlen 7 und 17 nur an Quellen vorkommen, danach bleibt 13 allein. Ein strikter Zusatzgewinn der zweiten Bilanz bei schon auferlegtem Produkt ist hier nicht vorhanden. [Rechenkontrolle](controls41.py).
