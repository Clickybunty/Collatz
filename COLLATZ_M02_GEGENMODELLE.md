# Gegenproben mit identischen Eingaben

|Quellen|Produkt|Δ₁|Δ₂|W|gleiche Histogramme unter 3,5,8,24|Vorzeichen ΣD(X)−ΣD(Y)|
|---|---|---:|---:|---:|---|---|
|X17|gleich|652|1631232|1092|keine|+|
|X10|gleich|0|150912|420|3,8|−|
|X5a|gleich|0|−1695744|1576|3,8,24|+|
|X5b|gleich|0|−380736|560|3|+|

Alle Listen und echten Bilder stehen in results.json. V2 und V8 erkennen keinen der vier Defekte über Mehrfachheit, da alle Bilder verschieden sind. V6 und V7 erkennen sämtliche vier. Modulo fünf reicht hier ebenfalls. V3 verwirft 47 als Gebietsminimum wegen Rest 2 modulo 3. Die übrigen beginnen bei 7 und erreichen über 11,17,13 die kleinere 5. Der unmittelbare inverse Zweischritttest allein verwirft 7 nicht. Das sind hypothetische Minimumtests, keine Annahme eines gesamten Gebiets aus der Liste.

|Kontrolle|Übersteht|Widerlegt oder begrenzt|
|---|---|---|
|1 als Fixpunkt|V6,V7 ergeben null, V8 Kosten null|V9 ohne Injektivität einer unendlichen Bahn|
|7,29,117,469|gleicher Nachfolger 11|V2 verletzt, V8 mindestens acht, V6 und V7 erkennen Defekt|
|7,11,17,13 mit Endwert 5|interne Verkettung|W=2, V6 und V7 sehen nur Enden|
|(19,31,49)/5 und (227,347,527,797,601)/13|rationale geschlossene Kanten und jede definierte Teleskopbilanz|V1–V5 und V7 benötigen ihre ganzzahligen Domänen, CO in der angegebenen Indexform und das Gitter von V8 ebenfalls|
|3n+5 ab 3|deterministische abgeschlossene Komponente|V3 zeigt M<N, 3 teilt M. Die Konstanten für 3n+1 gelten nicht.|
|Präfix 2^(L+1)Mt−1|L korrekte Steigungen, beliebig lang|V5 widerlegt feste Restklassenränge. V9 ist eine Aussage über den ganzen injektiven Lauf.|
|R51, 4173263 und 4015387 mit Abstand 12|gleiche Verschiebungen bis 25|20 und 3 treffen 6775967, aber verschiedene Zielzeiten für k≥665. Gemeinsame Kapazität verwirft das Paar.|
|R50, offene Wörter mit gleichem Rest und verschiedenen Anschlüssen|gepoolte Extrema|V1 braucht ein ganzes Gebiet, V4 echte Belegung, reine Histogramme erzwingen keine Zeitordnung.|
|Vierstellenüberträge|Gleichheit eines Basiswerts bei k=q+1|V7 ohne Quellenbedingung. V6 unterscheidet bei Verschiebung auf ungerade Indizes ≥3.|

V1, V4, V5 und V9 lassen sich auf den vier ungeordneten Produktlisten nicht als vollständige Tests auswerten. Sie brauchen Invarianz, Injektivität über längere Zeiten, eine Rangvorschrift oder eine unendliche Bahn. Eine endliche Kette wie T ab 27 liefert eine Kontrollrechnung für V9, keinen Grenzwerttest. V1 übersteht auch zwei disjunkte dichte Mengen im Restklassensinn. Wähle dazu abwechselnd je einen frischen Vertreter aus jeder Progression für jede Farbe und wiederhole alle Anforderungen. Dies modelliert Resttreffer, keine Invarianz. Die stärkere Dichteversion lässt sich durch Färben immer längerer aufeinanderfolgender Blöcke der Längen 1,2,3,… in zwei Farben modellieren. Die Abweichung in jeder festen Progression ist bis zum Block n höchstens O(n) gegen Θ(n²) Stellen. Beide Farben haben dort relativen Anteil 1/2.
