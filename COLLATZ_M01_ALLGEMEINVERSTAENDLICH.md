# Was verraten zwei gleich schwere Listen?

Für die Eins funktioniert die Rechnung genau. Dreimal eins plus eins ergibt vier. Nach zwei Halbierungen ist man wieder bei eins. Bei sieben ergibt dieselbe erste Rechnung 22. Nach nur einer Halbierung kommt schon die nächste ungerade Zahl, die Elf. Darum sagt die fehlende Ergänzung zu 28 noch wenig über den ganzen Weg.

Stevan Menicanin hat vorgeschlagen, an verschiedenen Höhen zu zählen, wie oft eine Bahn nach oben und nach unten kreuzt. Bei einer Runde, die wirklich zum Ausgangspunkt zurückkehrt, müssen diese Zahlen an jeder Höhe stimmen. Man kann dazu die Liste aller ungeraden Starts neben die Liste ihrer Nachfolger schreiben.

Im ersten Beispiel mit 17 Zahlen haben beide Listen genau dasselbe Produkt. Trotzdem fehlt beim Vergleich schon die 73. Sortieren wir beide Listen und zählen alle Abstände der nebeneinanderliegenden Zahlen zusammen, erhalten wir 1092. Ein solcher Abstand kann nicht durch einen Abstand in Gegenrichtung gelöscht werden.

Im zweiten Beispiel mit zehn Zahlen stimmen sogar das Produkt, die Summe und mehrere Teilbarkeitsstatistiken. Der Gesamtabstand beträgt immer noch 420. Das zeigt, was eine einzelne aufsummierte Kennzahl übersehen kann.

![Zwei verschiedene Arten der Auslöschung](methodM01/cuts.svg)

Warum ist das noch keine Lösung? Wenn eine weitere geschlossene Bahn existierte, wäre ihre sortierte Nachfolgerliste genau dieselbe Liste. Der Abstand wäre null. Wir brauchen deshalb einen Grund, der schon vor dem Schließen des Weges mindestens einen fehlenden Platz erzwingt. Dafür empfehlen wir, die letzten beiden Teilungstiefen getrennt zu prüfen und die schon besetzten Plätze im Hinweg einzubeziehen.

Ein zweites Ergebnis betrifft dauerhaftes Wachstum. Eine Zahl unter einer Zweierpotenz ist durch eine entsprechende Folge gerader und ungerader Schritte eindeutig zu unterscheiden. Eine sehr langsam entweichende Bahn müsste darum immer mehr verschiedene Muster hervorbringen. Das schließt einige besonders regelmäßige Muster aus, aber noch nicht jede denkbare Bahn.

Projektleitung Stevan Menicanin. KI-gestützte wissenschaftliche Zusammenarbeit mit ChatGPT und AG Codex. Keine externe Begutachtung oder wissenschaftliche Einreichung.
