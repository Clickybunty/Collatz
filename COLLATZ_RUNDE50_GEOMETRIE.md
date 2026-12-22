# Phasen und diskrete Belegung

Die logarithmische Höhe relativ zu N hat eine ganzzahlige Stufe und die Phase $\theta_i=\{\log_2(x_i/N)\}$. Auf dem Kreis bleibt die Verschiebung um $\log_2 3+\log_2(1+1/(3x_i))$ modulo eins übrig. Eine ideale Rotation unterschlägt dabei die positive Korrektur. Die exakte Lage besitzt für ungerade x bei festem N höchstens einen ungeraden Vertreter, da zwei solche Werte im Verhältnis einer Zweierpotenz stehen müssten. Ein Phasenintervall kann dagegen viele Vertreter haben.

![Zwei wachsende Wiederbesuche](research/round50/gate.svg)

Im Diagramm ist die Ordinate $\log_2((n_i+1)/13008)$ ohne Reduktion modulo eins. Bei 0, 6 und 12 liegen die markierten Besuche. Die geraden Abschnitte zwischen Messpunkten dienen der Lesbarkeit. Ein Übergang durch die relative Ausgangshöhe null bedeutet exakt 100 Prozent. Wellen entstehen hier durch die Blockfolge, eine Spirale durch freie Wahl eines Polarradius. Keine davon liefert einen zusätzlichen Ausschluss.

![Offsetwerte und Ziellücken](research/round50/rest.svg)

Das zweite Bild trennt eine arithmetische Lücke im Inneren vom Ausschluss am äußeren Rand. Die Daten stammen aus der vollständigen endlichen Liste. Beide Abbildungen erzeugt [plot.py](tools50/plot.py). Die gerundeten Pixelwerte gehen in keine Entscheidung ein.
