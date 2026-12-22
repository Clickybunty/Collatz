# Gegenprüfung · Wo die Beweiskette scheitern könnte

|Angriff|Ergebnis|
|---|---|
|Stufe verliert die additive Eins|Im Produkt bleibt 1/x, auch bei y≠x. Lean skaliert alle y gemeinsam.|
|24 als vierter Ersttyp|Bei 24 war entweder 12 schon ein Besuch oder 24 liegt oberhalb der Bandgrenze.|
|Überlauf an der Naht, k<665 oder b≥k|Periodische Fortsetzung in der Phasensumme, obere statt exakter Multiplizität bei der Fensterdeckung.|
|Gleiche Präfixsumme genügt|Nur die Summe aller geordneten Präfixsummen erzwingt Gleichheit. Eine einzelne Endsumme genügt nicht.|
|Direktvergleich für 18|Numerisch falsch. Fünf Suffixschnitte reparieren den Beweis.|
|Beliebig breites Ordnungsintervall|Gegenbeispiel P4. Die Stufenfolge ist zu fixieren.|
|Dreierfreiheit des Starts vergessen|Getrennte Rückwärtszählung modulo 6 reproduziert alle 40 Tabelleneinträge.|
|Taylorrest oder Rundungsfehler|Gerichtete rationale Schranken durch atanh und alternierende Reihe, kein binärer Gleitkommatest.|
|Zwei hohe Quellen als zwei volle Hochläufe|Ein zusätzlicher Punkt kann nur ein neues Fenster beitragen. Rundungskorrektur 1/12 berücksichtigt.|
|Preis je Fenster mehrfach belasten|Hochläufe, Paarung und Phasenabzug werden über Maximum kombiniert.|
|Alle hohen Zustände erzwingen erhöhte virtuelle Treffer|Rationales Modell mit u=19462, r=0. Für ganze Perioden bleibt die Frage offen.|
|Abstiegstest mit Maschinenüberlauf|20 Kurzschritte ab Resten <2^20 bleiben unter 3^20·2^20, die affine Anhebung ist kleiner als 3^20·(2^20+1024). Danach Umschaltung vor 2^62. Größter protokollierter aktiver Wert 707118223359971240.|
|Nichtleere Scheinannahme|Alle Hauptaussagen sind Implikationen. Die Existenz einer Zusatzperiode wird weder belegt noch als Hilfsaxiom verwendet.|
|Erzwungene Abweichung aus ρ>0|Lokalisiert nur bereits vorhandenen Fehler. Der Nullfall verlangt eine unabhängige Bedingung.|

Die Kehrwertbilanz darf am offenen Pfad nur mit Restblock verwendet werden. Die Negativkontrollen des Kernels prüfen die Axiomsperre. Sie ersetzen weder den Vergleich mit der beabsichtigten Mathematik noch externe Begutachtung.
