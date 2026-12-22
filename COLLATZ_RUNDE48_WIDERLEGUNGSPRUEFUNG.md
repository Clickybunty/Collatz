# Versuchte Widerlegungen und Korrekturen

|Prüffrage|Kontrolle und Ergebnis|
|---|---|
|Gleicher Nachfolger im Niedrigband?|Die 7/29-Kollision liegt außerhalb. Die Schwelle $4x+1$ ist exakt.|
|Reicht dasselbe enge Startband auch ohne Boden für d=2?|Nein. 725 und 739 gehen auf 17 und 1109, dann beide auf 13.|
|Kann die Erschöpfung vor 21 einen Präfix übersehen?|Zwei Rekursionen mit unterschiedlichen Endprüfungen, Erweiterbarkeit jedes früheren Paars auf Tiefe 21 und verschiedene letzte Präfixsummen der drei Paare. Die Schranken mit R wurden gegen die exakten Potenzen geprüft.|
|Ist die Restsuche schon ein Existenzbeweis?|Nein. Alle drei Paare sind notwendige Präfixmöglichkeiten. Für Schärfe wird ein vollständiges Zahlenpaar eingesetzt.|
|Könnte der größere Start bei 17 unter die behauptete reduzierte Höhe fallen?|Die Differenz der skalierten Zähler beträgt für jedes Paar exakt 136314880. Die obere Grenze folgt aus $R^{17}<2^{27}$.|
|Darf man die Zusammenführung am 21. Schritt als zwei gleichzeitige Zykluszustände abrechnen?|Nein. Sie verbietet die gemeinsame Wahl. Ein Preis für eine verworfene Wahl ist unzulässig.|
|Helfen freie Bilder aller Tiefen zusätzlich zur tiefsten?|Nein, solange derselbe deterministische Nachfolger und nur gleichzeitige Verschiedenheit geprüft werden.|
|Ist jede lokale Maskenerfüllung eine Kante?|Nein. Defekt −12 bei 7 und 17. Gleichheit der Betragsgrenze reicht nicht.|
|Ist das Defizit in jedem Fenster positiv?|Die in [Lokale Grenze](COLLATZ_RUNDE48_LOKALE_GRENZE.md) definierte Lockerung hat für jedes feste H Gegenbeispiele. Für vollständige Kandidaten offen.|
|Erzwingt jede größere Höhe mehr Verlust?|Nein. Innerhalb einer festen Schale fällt q. Die 33er-Zählung begrenzt genau die billigen Plätze.|
|Gilt die 33er-Schranke auch für jede hohe Quelle?|Nein, sie betrifft nur das Intervall $[2.9N,3N)$. Andere Höhen werden separat bepreist.|
|Ist ein positiver Einzelverlust ein globaler Fehler?|Alle rationalen Modelle schließen exakt. Die akkumulative Normierung hat verschiedene Randfaktoren.|
|Beweisen viele verletzende Paare viele unabhängige Ursachen?|Nein. Die erneute Rechnung trennt konfliktfreie Indexauswahl von einer logischen Unabhängigkeit.|
|Ist R47 an beiden Vergleichshöhen wortgleich reproduziert?|In den alten Daten stehen 1968 und 1967. Die Abweichung des zweiten Textwerts ändert die Hochquote nicht.|
|Ist die neue Schwelle auch eine verbesserte absolute Periode?|Nein. Der Abstiegstest deckte die Region schon ab.|
|Sind alle alten Grenzen im Kernel?|Nein. Abdeckung und analytische Kehrwertbrücke sind weiterhin getrennte Aufgaben.|

**Technisches Protokoll.** Ein anfänglicher Lake-Aufruf im eingeschränkten Kontext scheiterte. Der genehmigte isolierte Neuaufbau gelang. Beim parallelen Aufbau war ein altes Importmodul für Edge noch nicht verfügbar, die benötigte Mathlib-Abhängigkeit wurde direkt angegeben. Fehler beim Umschreiben modularer Indizes, Vereinfachen von Zählsummen und in einer zu engen Darstellungsgrenze der Grafik wurden behoben. Lean meldete veraltete Namen für bedingte Umschreibungen, keine unbewiesenen Ziele im Endstand. Alle neuen Module wurden am Ende gegen den temporären Quellbestand abgeglichen. Der erste Zwischenexport mit 19 Sätzen wurde durch den vollständigen Export ersetzt.
