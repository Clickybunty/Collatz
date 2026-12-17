# Übergabe an ChatGPT · Runde 31

17. Dezember 2026 · Stevan Menicanin · [Abschluss und Einzelberichte](COLLATZ_RUNDE31_ABSCHLUSS.md)

## 1. Was ist neu bewiesen?

[Lemma A](COLLATZ_RUNDE31_P1_POTENTIALE.md) bestimmt die rationale Dimension der gemeinsamen Sehnen durch c(D)−1. Für aufeinanderfolgende Verschiebungen lässt sich c direkt aus den Lücken jeder Tiefe ablesen. Bei gleichem Rang können exakte Bewertungen trotzdem Belegungen streichen. [Lemma B](COLLATZ_RUNDE31_P2_EXTERNE_METHODEN.md) gilt mit richtiger Orientierung und ganzzahliger Abrundung. Das Rotationsargument gilt auch am rationalen HH-Maximierer. Damit dominiert die HH-Grenze die 665-Grenze für die hier untersuchte Minimumsfrage.

## 2. Welche Kandidaten entfallen zusätzlich?

Gegenüber den getrennten Matrizen bestehen bei 17, 29 und 41 Stellen sogar geordnete, injektive Einzelpotentiale mit denselben Grenzen und Dreierklassen. Erst die gemeinsame Sehnengleichung liefert im Vergleich dieser Modelle einen Widerspruch. Bei 29 und 41 bestehen auch die lokalen Lauf- und M02-Kosten. Alle drei fallen unter min900. Die [Familie](COLLATZ_RUNDE31_P5_FAMILIEN.md) aus n−1 Blöcken 12113 und einem Block 12115 trennt die Matrizen für jedes n ab 301 mit h=5n−1 und 2n Minima. Ihre getrennten Zeugen erfüllen die Bahnbedingungen, aber keine globale Injektivität. M02 schließt diese Familie ebenfalls aus. **Kein nachgewiesener neuer Ausschluss gegenüber dem Gesamtbestand.**

## 3. Welcher externe Gewinn ist messbar?

Auf dem 29er sinkt die Summe der Laufdomänengrößen durch HH von 1961 auf 1547 und die Dreiecksprojektion erkennt den Widerspruch. Auf dem 5055er Klassenwort verkleinert Alick allein die erste ungerade Obergrenze von 43013 auf 37155, HH auf 31029. Die Kombination bleibt bei 31029. Das sind Projektionsergebnisse. Ein entsprechender Gesamtzyklusgewinn ist nicht belegt.

## 4. Was leisten 100 Prozent?

Die [Normierung](COLLATZ_RUNDE31_P4_100_PROZENT.md) zeigt den gemeinsamen Gitterabstand und trennt den konstanten Beitrag 1/N von den homogenen Differenzen. Jede innere Stelle hat Abstand mindestens 4/N bei N ab 13, der letzte Vorgänger mindestens (1−1/N)/3. Vollständige normierte Rekursion mit ganzzahligem N ist G03-äquivalent.

## 5. Was verhindert den universellen Schluss?

Die [skalierten Zähler](COLLATZ_RUNDE31_P3_GANZZAHLIGE_MATRIX.md) lösen alle homogenen Gleichungen. Endlich viele Dreierklassen können bei freier Skala nachgebildet werden. Es fehlt eine einheitliche quantitative Verbindung zwischen lokaler Kapazität, Zahl der Komponenten und der kleinsten ganzzahligen Spanne. Auch ein Zyklusausschluss würde die Frage unbeschränkter nichtperiodischer Bahnen offenlassen.

## 6. Nächstes fehlendes Lemma

**Offen, zuerst auf Gegenbeispiele prüfen.** Für primitive Wörter mit mindestens drei Komponenten, bestandenen Altfiltern und geordneten Einzelzeugen sei I die Menge der Dreiecke, in denen nach lokaler Projektion genau ein Wert einer Laufvariablen verbleibt. Kann man aus der Verteilung der Einser- und Abstiegsblöcke eine zusammenhängende Kette solcher Festlegungen beweisen, deren Folgeintervall leer ist? Konkreter erster Teilfall sind zwei benachbarte Zweiergruppen von Einsen nach einem längeren Anstieg wie beim 17er. Dort erzwingt bereits die Parität aus zwei Möglichkeiten einen einzigen Faktor, der über die nächste Gruppe die Breite sprengt. Ziel wäre eine hinreichende Bedingung an die umliegenden Tiefen und Kapazitäten, die auch bei N über 900 und bestandener M02-Packung greift. Gibt es gar keine engen Faktoren, muss ein anderer Mechanismus die breiten Domänen kontrollieren.

[Lean-Reichweite und Reproduktion](COLLATZ_RUNDE31_LEAN_PRUEFUNG.md) · [Rückkopplungen](COLLATZ_RUNDE31_RUECKKOPPLUNGEN.md)

## Git-Nachweis

Der [Forschungscommit 9bc82923a0d20122540354f94702b9ec776b72e0](https://github.com/Clickybunty/Collatz/commit/9bc82923a0d20122540354f94702b9ec776b72e0) wurde am 17. Dezember 2026 auf main erstellt und erfolgreich auf origin/main gepusht. git rev-parse HEAD und git ls-remote origin refs/heads/main lieferten dieselbe vollständige SHA. Keine Pushfehler. Die erste lokale Indexsperre der Sandbox wurde durch die freigegebene Git-Ausführung behoben. Die drei bereits unversionierten Forschungsdateien blieben unangetastet. Dieser Nachweis folgt im separaten Dokumentationscommit.
