# K5 · Drei Fenster mit paarweise exakten Wegen

Im [Wort 14Achain](research/round35/14Achain.json) bei N=81007 und Start 17 zerlegen wir 121211 in 12, 12, 11. Jedes Zweierstück erfüllt eine eigene Nullsumme. Gleiche Tiefen bis Abstand drei müssen auch über die Naht hinweg gleiche Fehler haben. Alle verwendeten Positionen sind verschieden und die Listen stammen aus dem h=14-Modell.

Die drei Einzelrelationen besitzen 8, 23 und 4 Wege. Im linken Paar bleiben drei Wege, im rechten einer. Jedes Paar besitzt sogar einen exakten Weg. Die linken Paarwege sind
$$ (4988411,7482617,5611963,8417945,6313459)+24t(1,1,1,1,1),\quad t=0,1,2.$$
Der einzige rechte Weg ist $(5612059,8418089,6313567,9470351,14205527)$. Sein Anfang 5612059 ist größer als jeder mögliche Wert an der entsprechenden Stelle im linken Paar. Es gibt keinen Gesamtweg. Damit scheitert bereits eine offene Kette. Das ist kein Beweis, dass jede geschlossene Kette scheitert.

[Alle Daten mit Nahtbindungen](research/round36/cross.json) · [Kontrolle mit nur internen Bindungen ab 95](research/round36/chain.json) · [Suche](kette_runde36.py) · [Prüfung der Fünfertupel](pruefe_kernel36.py). Im zweiten Beispiel wären die vier bzw. zwei Paarwege kein Nachweis mit zusätzlichen Nahtbindungen. Die Modelle werden getrennt geführt.

## Was an einem Schnitt gespeichert werden muss

Ordne jeder Schicht die Menge aller erreichbaren Signaturen zu. Eine Signatur enthält die noch gelesenen tatsächlichen Zustände, offene Fehlerwerte, bereits benutzte Werte aus der Vereinigung künftiger Listen und bei einem Ring die anfänglichen Randdaten. Wiederholt gelesene Positionen werden identifiziert. Für globale Summen und Produkte müssen die Teilsummen und Teilprodukte oder sichere äußere Schranken erhalten bleiben. Jede Kante nur einmal zählen.

Zwei gültige Präfixe mit identischer Signatur erlauben dieselben Fortsetzungen. Alle noch zu prüfenden Bedingungen hängen von früheren Variablen ausschließlich über diese Daten ab. Induktion über die verbleibenden Fenster beweist die Behauptung. Bei einem Ring muss der zusammengesetzte Übergang denselben Startzustand samt allen offenen Verpflichtungen wiederherstellen. Die Wiederholung der Startposition gilt nicht als Kollision. Ein Graphzyklus über mehrere Umläufe reicht nicht. Als Gegenmodell erhalten zwei von drei Zweipunktrelationen das Bit und die dritte invertiert es. Das Produkt hat keinen Fixpunkt.

Die [positive Nahtprüfung](schnitt_runde36.py) zeigt den Effekt unmittelbar. Bei 25535 schrumpfen sechs gemeinsame Zahlen auf zwei Werte nach Erhaltung der aktiven Fehler. Die begrenzte Vorwärtssuche hatte keinen gefunden. Bei 25727 schrumpfen elf auf vier. Übergänge mit vollen genauen Einzelgleichungen und festem Anfang wären einfach die ursprüngliche Rekursion. Für [H](COLLATZ_RUNDE36_HYPOTHESE_H.md) verwenden wir dagegen Einzelkantensupport mit wechselnden Zeugen und extremalen Produktkosten. Das spart die vollständige Wegliste. Der Lean-Satz chainCut prüft die Schlussregel für drei Relationen. Die konkreten Listen und die allgemeine Kompression sind nicht vollständig formalisiert.
