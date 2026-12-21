# P6 · Zwei Projektionen des Übergangsgraphen

Der exakte Zustand speichert N, den aktuellen ungeraden Wert x, die schon belegten Quellen, die gewählte Gesamtlänge und Summe bei festem Kandidaten, verbrauchte Schritte i, Sᵢ, Bᵢ, Intervall und Masken. Der Rest des Produktbudgets ist aus x,N und den Summen bestimmbar. Die Vorwärtskante berechnet 3x+1, entfernt exakt die Zweier, aktualisiert B auf 3B+2^S und sperrt Wiederholung außer der korrekten Rückkehr. Rückwärts verzweigt dieselbe Relation über positive a mit P ganzzahlig, dreierfrei und in der Höhe. Die Rückkehr setzt die Speicher nach vollständiger Prüfung zurück. Bandkanten fassen jeweils den Abschnitt bis zum nächsten Besuch zusammen. Ohne Längengrenze ist diese Beschreibung ein unendliches Modell.

## Berechnete Obergraphen

graph.py vergisst Wort, Rest und Belegung und behält für x/N abgeschlossene Intervalle [b,b+1]/40000 mit 40000≤b<42000. Gemeinsame Grenzen dürfen doppelt vorkommen. Für alle L bis zur angegebenen Grenze, 0≤q≤L, setze d=12L+5q, S=19L+8q. Die Kante b→c bleibt genau bei

    b·3^d ≤ (c+1)·2^S,    c·2^S·20000^d ≤ (b+1)·60001^d.

Jeder tatsächliche Übergang der betrachteten Typen erfüllt beide Ungleichungen. Für unbeschränktes L muss man zusätzliche Kanten zulassen. Der endliche Graph ist eine gezielte Lockerung, keine vollständige Aufzählung aller exakten Zustände.

|max L|Kanten|ohne Eingang|ohne Ausgang|ein einziger Paartyp ausgehend|starke Komponenten|nach Löschung|
|---|---|---|---|---|---|---|
|1|20476|122|125|1875|2000 einzelne|0|
|2|58153|0|0|241|eine mit 2000|2000|

Zwei Tiefensuchen in Gegenrichtungen bestimmen die Komponenten. Entferne gleichzeitig Knoten ohne Eingang oder Ausgang im Rest. Induktiv behält jeder projizierte Zyklus seinen Vorgänger und Nachfolger. Nach 13 Runden ist der erste Graph leer. Für einen festen Start darf zusätzlich auf erreichbare Komponenten mit möglicher Rückkehr zum Start beschränkt werden. Beim zweiten Graphen sind alle Knoten erreichbar, sogar von der Minimumzelle. graph.json enthält jede Kante, die Löschzahlen und einen deterministisch gewählten abstrakten Kreis mit k=665,A=1054. Wegen 2^1054<3^665 kann er nie schließen. Mehr Genauigkeit ist also erforderlich, bevor man aus einem verbleibenden Kreis arithmetische Folgerungen zieht.
