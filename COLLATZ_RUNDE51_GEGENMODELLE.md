# Kleine Mengen mit echten Bildern

|Menge|A|Δ₁|Δ₂|W|∫D²|
|---|---:|---:|---:|---:|---:|
|X17|27|652|1631232|1092|2204|
|X10|16|0|150912|420|528|
|X5a|8|0|−1695744|1576|1576|
|X5b|8|0|−380736|560|560|

X5a={7,65,1801,2123,2401} hat Bilder 11,49,1351,3185,1801. X5b={7,73,737,1027,1265} hat Bilder 11,55,553,1541,949. Alle vier Produkte stimmen mit den jeweiligen Bildprodukten überein. Bei X10 sind beide Summen 1666, beide Produkte 8989960472935166725. Die Listen und Differenzen bis Grad vier stehen in [models.json](research/round51/models.json). X5a erhält sogar die Restverteilung modulo 24, X10 modulo 8. Ein einziger Zusatztest Δ₂ oder die Verteilung modulo fünf verwirft alle vier. Ohne Zusatztest bestehen alle den Produkttest. Unter diesen vier hat X10 die kleinste Distanz, keine globale Optimalitätsbehauptung.

**Klassifikation für 1≤k≤9.** Produktgleichheit verlangt Dreierfreiheit, da kein Bild durch drei teilbar ist. Für das tatsächliche A gilt 3^k<2^A<4^k. Für jede solche Potenz durchläuft [small.py](tools51/small.py) streng aufsteigende dreierfreie ungerade Quellen ab fünf. Sei p/q das noch erforderliche Produkt der Faktoren (3x+1)/(3x), anfangs 2^A/3^k. Bei r freien Stellen ist p>q notwendig und q(3x+1)^r≥p(3x)^r für den nächsten Wert x. Da die Faktoren streng fallen, endet die Suche endlich. Bei k≥6 wird zusätzlich das Produkt der nächsten r zulässigen Ränge benutzt. Nach Auswahl geht (p,q) in (3xp,(3x+1)q) über. Bei einer offenen Stelle ist nur x=q/[3(p−q)] möglich. Eine exakte Prüfung der Summe tatsächlicher U-Bilder schließt ab. Da alle x ungerade sind, liefert die Zweierbewertung von ∏(3x+1)=2^A∏x genau A=Σv₂(3x+1). Zusätzlich wird der Produktvergleich für beide Treffer in check.py separat nachgerechnet. Kein echter Treffer kann durch den Vorfilter verloren gehen.

[Protokoll](research/round51/small.json) zählt für k=5,A=8 genau 7426771 Aufrufe mit einer verbleibenden Stelle. Es bleiben ausschließlich X5a und X5b. Damit ist fünf minimal, und bis neun ist zusätzliches zweites Moment unmöglich. Die heuristische ganzzahlige Optimierung in moment.py fand X5b. Das Zeitlimit von 50 Sekunden bei zusätzlichem zweiten Moment lieferte keinen Schluss. Die Klassifikation ist davon unabhängig.

![Siebzehn Quellen](research/round51/X17.png)
![Zehn Quellen](research/round51/X10.png)
![Erster Fünfer](research/round51/X5a.png)
![Zweiter Fünfer](research/round51/X5b.png)
