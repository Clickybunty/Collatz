# P0 · Übertragbarkeit und verbleibende Pfade

C halbiert gerade Zahlen und bildet ungerade auf 3x+1 ab. Der Kurzschritt S halbiert nach der ungeraden Operation einmal. U entfernt dort alle Zweier. Eine U-Periode mit k Quellen und Summe A entspricht k+A klassischen Schritten. Der einzige positive ungerade Fixpunkt ist 1, denn (2^a−3)x=1. Jede zusätzliche Periode lässt sich zum kleinsten ungeraden Zustand rotieren und auf die erste Rückkehr kürzen.

K1 ist der kleinste positive Start ohne Eintritt in 1. K2 ist das Minimum einer anderen schwachen Zusammenhangskomponente im vollständigen Funktionsgraphen. Zwei Punkte liegen genau dann zusammen, wenn ihre Vorwärtsbahnen sich treffen. Diese Relation ist transitiv durch Determinismus und enthält jede Kante. K3 ist das Minimum einer zusätzlichen primitiven Periode, K4 ein Mitglied, K5 ein echter externer Vorläufer und K6 ein Start einer unbeschränkten Bahn. In der Matrix geht es um ungerade Quellen >1. Gerade Starts zuerst bis zur ungeraden Quelle halbieren. Die Eigenschaft, Minimum zu sein, verlangt bereits Ungeradheit.

|Notwendige Regel am bezeichneten Start|K1|K2|K3|K4|K5|K6|
|---|---|---|---|---|---|---|
|Exakte Wortformel, Bewertungen, CRT für vorgegebene Wörter|ja|ja|ja|ja|ja|ja|
|Keine kleinere Quelle mit gemeinsamer Zukunft, insbesondere Fⱼ|ja|ja|offen|offen|offen|offen|
|Kein Bild unter Start, Anfangstiefe 1, Start 3 mod 4|ja|ja|ja|ab Minimum|nein|nein|
|Dreierfreiheit des Starts und interner Vorgänger|bedingt|bedingt|ja|ja|nein|nein|
|Keine Wiederholung vor erster Rückkehr|bei Periode|bei Periode|ja|ja|bis Eintritt|immer|
|Schließung, Rotation, Drittelbilanz, Schalen mit injektiven Bildern, gemeinsamer Schnitt|auf Zyklus|auf Zyklus|ja|ja|ab Eintritt|nein|
|Z, Besuchsgrenze, Rückkehrtiefen relativ zum Zyklusminimum|auf Zyklus|auf Zyklus|ja|im Band|ab Eintritt|nein|
|Unendliche Injektivität, freie Kapazität aus Shell42|falls K6|falls K6|nein|nein|nein|ja|

„Nein“ sperrt die automatische Übertragung. Jede positive U-Bahn ist ab dem ersten Bild dreierfrei. K1 impliziert K2, K2 kann vor einer Periode liegen. K3∩K2 muss beide Filter bestehen. Auf dem F7-Modul bleiben dafür 71 604 statt 329 508 Zellen. Die 257 904 weiteren Zellen dürfen bei K3 allein nicht gestrichen werden. Ein K5-Zeuge unterhalb von K3 wäre genau der Grund für diese Trennung. K6 kann keine Wiederholung enthalten, denn jede Wiederholung bindet die weitere Bahn an eine endliche Menge.

## Quellen und Freigabe der Regeln

Die Matrix bündelt Regeln nach Voraussetzungen. Verbindlich bleiben jeweils die vollständigen Typen in research/round46/inventory.tsv, die 395 historischen Einträge in audit_44/data/historical.json und der Satzindex von Runde 44. Die 826 Dokumenteinträge im damaligen Korpus, die Klassifikation A–V, der Abhängigkeitsgraph aus audit_44/data/graph.json und die drei Beratungsdokumente bilden den Projektindex. Kein pauschaler Transfer aus einem Modulnamen. Ältere negative Modelle gelten unter ihren eigenen Voraussetzungen weiter. Die Altbestände wurden über Register, einschlägige Beweise und den Neuaufbau einbezogen. Es gab keine neue Einzelbegutachtung aller historischen Manuskripte oder aller Kombinationen von 395 Einträgen.

Für K3 verbleiben als Suchraum positive Tiefenwörter mit verschiedenen Quellen, exakter Startmaske, Minimum, Produkt- und Höhenbedingungen, sämtlichen Schnittgleichungen und den neuen Bandgrenzen. Ob irgendeines die letzte Gleichheit erfüllt, bleibt offen. Der Begriff „verbleibend“ bezeichnet notwendige Filter ohne Existenzbehauptung.
