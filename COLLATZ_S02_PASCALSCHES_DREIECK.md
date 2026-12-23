# S02 · Garantierte Faktoren

Wegen 3Bᵢ≡−D modulo 2^min(a) sind alle positiven Differenzenordnungen durch 2^min(a) teilbar. Bei gleichen folgenden Tiefen der Gesamtsumme A₀ folgt durch Subtraktion zweier Fenster sogar 2^(A₀+1) als Faktor ihrer Anfangsdifferenz. Gleiche vergangene Fenster der Länge l geben entsprechend 3^l als Faktor der Enddifferenz. Diese Aussagen verwenden die ungeraden Ziele bzw. die Invertierbarkeit von zwei modulo drei.

Keine pauschale weitere Zwei oder Drei folgt allein aus höherer Ordnung. Für jede feste Ordnung r≥1 wähle r+1 Zweien und eine Eins zyklisch (bei r=1 ist D=5). Modulo vier liegen alle B an Zweien in derselben Klasse, der an der Eins um zwei versetzt. Ein Fenster mit der Eins am Rand hat daher Bewertung genau eins. Modulo drei ist Bᵢ durch die vorherige Tiefe bestimmt, da 2^aᵢ₋₁ Bᵢ≡D. Auch hier gibt es genau eine Ausnahme und ein Fenster mit Ausnahme am Rand. Die Randkoeffizienten sind Einheiten. Die beiden Fenster dürfen verschieden sein.

Bei r=p^e verschwinden die inneren Binomialkoeffizienten modulo p durch Frobenius. Das reduziert den Test auf die Randdifferenz modulo p, erzwingt deren Verschwinden aber nicht. Die Pascal-Rekursion liefert effiziente Berechnung in quadratischer Zeit für alle Ordnungen bis k−1.
