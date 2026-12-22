# Der vorgeschlagene Abstieg im Test

**Versuch.** Verpaare jede ungerade T-Quelle mit einer verschiedenen geraden Quelle im selben Fenster. Außerhalb des bekannten Zyklus, solange 2 vermieden wird, hat jede solche Paarung negativen Nettogewinn. Bei mindestens einer Paarung und keinen übrigen ungeraden Quellen folgt Abstieg. Dieser Schluss ist korrekt und unabhängig von der Reihenfolge.

**Erste Lücke.** Es fehlt die Existenz eines solchen Fensters für jeden Start. Für ein vorgegebenes Fenster der Länge j liefert $2^{j+1}-1$ ausschließlich Wachstum. Für eine Zusatzperiode erzwingt die Bilanz sogar mehr Wachstumsquellen als gerade Quellen. Auch eine zeitlich verschobene Paarung über mehrere volle Umläufe löst diesen Fehlbestand nicht.

**Zweiter Versuch.** Als Reserve diene die Anzahl weiterer gleichartiger Rückkehrblöcke, die die Zweierbewertung noch trägt. Während eines festen Typs nimmt sie schrittweise ab. Beim Wechsel misst sie ein anderes Polynom. Die [Wechselgleichung](COLLATZ_RUNDE50_WIEDERHOLUNGSRESERVE.md) zeigt den arithmetischen Preis, lässt aber beliebige endliche neue Reserven zu. Injektivität verhindert Wiederverwendung desselben Zustands, erlaubt jedoch neue Zustände mit derselben Bewertung. Eine globale monoton verbrauchte Größe ist offen.
