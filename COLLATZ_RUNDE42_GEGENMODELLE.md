# Gegenprüfung · Zeugen und Grenzen

Die [neuen Kontrollen](research42.py), die [unabhängige Rückwärtssuche](verify42.py) und [controls41.py](controls41.py) wurden ausgeführt. Die älteren Negativbeispiele dienen der Reichweitenprüfung. Die bisherigen großen Tabellen wurden nicht neu erzeugt.

|Prüfung|Exakte Aussage|Verworfener Schluss|
|---|---|---|
|1 und Wort 22|U(1)=1 bei Tiefe zwei, bei 22 ist B=D=7|Jedes geschlossene Wort sei primitiv.|
|Ziel 7|9,37,149,597,2389 mit Tiefen 2,4,6,8,10|Jeder ungerade Vorgänger habe wiederum einen ungeraden Vorgänger.|
|$27\to41\to31$|Kleinerer Start 27, keine direkte Abnahme von 31 zu 47|Nur direkter Abstieg helfe.|
|$79+128t$|Nach 1113 ist ein kleinerer Einser-Vorgänger verfügbar|Durch drei teilbare Starts wären der Seitensuche entzogen.|
|$7+4096t$ und $3+4096t$|Gleiches Bild $1+486t$ nach fünf U-Schritten gleicher Gesamttiefe|Gleiche Steigung erlaube keine strikte Verkleinerung.|
|113|Rationale Periode 19/5,31/5,49/5|Ein positives lokales Defizit verhindere jede Rückkehr.|
|Abbildung $3x+5$|Ungerade Beschleunigung $1\to1$ und $19\to31\to49\to19$, zusätzlich $11\to19$|Determinismus und Verzweigung allein erzwängen Zusammenhang. Das Komponentenminimum liegt unter 19.|
|7279|Die Randrekonstruktion des 306-Worts gelingt, ab dem vorderen Anker 17063 erzwingt die achte Kante Tiefe drei|Ein gemeinsamer Randvertreter genüge für die binäre Mitte.|
|1008932249296231|Erster vollständiger U-Abstieg 559 statt unter 501|Eine alte Mindestlängenschranke begrenze die Aufenthaltsdauer.|
|2267,3455,755|Die Bilder treffen 13 jeweils bei zwei der drei Primzahlen 5,7,11 und verfehlen die dritte|Getrennte Zeugen seien gemeinsam möglich.|
|[Sechs freie Kanten](COLLATZ_RUNDE39_EIGENE_ANSATZE.md)|Feste Primtests und Endstücke lassen sehr große Sprünge an wenigen Stellen zu|Eine kleine Fehlerzahl kontrolliere die Fehlerhöhe.|
|3 und 13|Beide haben U-Bild 5. Für den Kurzschritt haben 3 und 10 das Bild 5.|Die ganze Komponente erfülle die Injektivitätsannahmen der Schalenrechnung.|
|16767|Sechs anfängliche Einser, durch $3^6$ teilbar|Sechs Schritte in jeder Richtung genügten zur vollständigen Einmündung.|

Die gekoppelten Sperrklassen sind für die ersten 50 Parameter auf ihre Kongruenzen und Einserpräfixe kontrolliert. Der universelle Ausschluss kurzer Zeugen folgt aus Lean, nicht aus dieser Tabelle. Das gleichzeitige Scheitern jeder festen Reichweite bleibt mit einer endlichen, startabhängigen Lösung verträglich.
