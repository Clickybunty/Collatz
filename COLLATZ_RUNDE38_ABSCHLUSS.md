# Runde 38 · Gemeinsame Reservierung und minimale Primkonflikte

Für die 17 Kontrollwörter der Länge 46 reichen jeweils zwei bis vier gemeinsam geprüfte Primzahlen aus, um die Produktgleichung auszuschließen. Bei zwei Wörtern scheitert jeder Versuch mit höchstens drei Primzahlen. Die Aussage gilt für die ursprünglichen V2-Listen ohne weitere Abschnittsbedingungen. Die Auswahl der Wörter stammt aus Runde 37 und erlaubt keine allgemeine Schranke.

## Wie viele Primzahlen braucht man?

Für eine Wahl t aus den 46 Listen sei die Bilanz einer Primzahl p die Summe der Bewertungen von 3tᵢ+1 abzüglich der Bewertungen von tᵢ. Für p ≥ 5 muss sie bei Produktgleichheit null sein. Nur Primteiler der auftretenden Zähler und Nenner können etwas beitragen. Die disjunkten Listen garantieren Injektivität. Jede der 2035 Kombinationen aus Wort und einzelner relevanter Primzahl hat einen eigenen Nullzeugen.

|Minimum|Zeilen aus checks.json, ab null gezählt|Beispiel eines kleinsten Konflikts|
|---:|---|---|
|2|12, 13, 14, 16, 17, 19, 20, 21, 22, 26, 32|Zeile 21 mit 907 und 4933|
|3|8, 10, 25, 27|Zeile 8 mit 311, 1301 und 3373|
|4|9, 11|Zeile 9 mit 29, 157, 229 und 2393. Zeile 11 mit 97, 211, 347 und 1619|

[minimum38.py](minimum38.py) sucht nach steigender Kardinalität. Jede konkrete Wahl liefert die Menge ihrer verletzten Primbedingungen. Ein Konflikt muss jede solche Menge treffen, denn sonst erfüllt diese Wahl sämtliche ausgewählten Bedingungen. Bei einem Treffer aller bisher bekannten Mengen sucht eine dynamische Rechnung einen weiteren Nullzeugen. Findet sie keinen, liegt ein Konflikt vor.

Die [Zertifikate](research/round38/minimum.json) enthalten 1172 Belegungen. [verify38.py](verify38.py) prüft für jedes Wort den Konflikt durch vollständige Kombination der verschiedenen Bewertungsvektoren pro Position. Für die Untergrenze bildet der Prüfer je Primzahl eine Bitmaske der passenden Belegungen. Bei Minimum m muss jede Auswahl von m−1 Primzahlen eine nichtleere Schnittmenge besitzen. Das deckt alle kleineren Auswahlen durch Erweiterung ab. Der Nachweis ist unabhängig von der Suchreihenfolge. Der Unterschied zur [Streichmethode](research/round38/propagation.json) ist in Zeile 17 sichtbar. Dort ist ein Fünferkonflikt inklusionsminimal, obwohl 2467 und 3701 bereits gemeinsam genügen.

## Lokaler Gewinn und Grenzen

In Zeile 21 bleiben zwischen Position 25 und 26 genau die Kanten (1583, 2375) und (1607, 2411). Für 1607 und 2411 einzeln gibt es jeweils zwei vollständige injektive Wahlen mit Masse null und Produktquotienten auf entgegengesetzten Seiten von eins. Damit überstehen beide jeden in NoPrice definierten Einzelpreis. Bei gemeinsamer Fixierung liegt schon die untere Produktgrenze strikt über eins. Auch die andere Kante scheitert gemeinsam. Das entfernt einen Weg und leert das Fenster nach den Einzelpreisen. Bereits die Einzelwerte scheitern aber an diskreten Primbedingungen. Überdies erzwingt Position 38 entweder 4837 mit dem Zählerteiler 907 oder 4933 mit dem Nennerteiler 4933. Der jeweilige Gegenteiler fehlt.

Die [Vergleichsdaten](research/round38/comparison.json) enthalten je Zeile das Tupel, den H-Blocktest, reine und gemischte Einzelpreise, reine und gemischte gemeinsame Preise, die Einzelunterstützung für alle Primzahlen, eine gemeinsam ausschließende Primzahl, exakte Kanten und beidseitigen lokalen Anschluss. Die Preisspalten geben jeweils das Überleben an. Gemischte Tests schließen die reinen ein.

Von 3328 Rohbelegungen überstehen 33 die Einzelprüfung aller Primzahlen. Jede der 3328 scheitert nach gemeinsamer Fixierung schon an einer Primzahl. Alle 33 scheitern auch am H-Blocktest. Dies ist eine Negativkontrolle. Die 15 Dreierabschnitte haben keinen H-Blockzeugen. Bei den zwei Zweierabschnitten bleiben nur (1991, 2987, 4481) und (1055, 1583, 2375), die bereits an Einzelpreisen scheitern. **Kein Ausschluss einer zuvor vollständig H-überlebenden Eingabe ist nachgewiesen.**

## Pilot mit festem Budget

Der [Hauptlauf](research/round38/pilot.json) folgt dem [Protokoll](COLLATZ_RUNDE38_PROTOKOLL.md) und verwendet den Vergleichsfilter aus [Runde 37](COLLATZ_RUNDE37_HYPOTHESE_H.md). Insgesamt wurden 3 453 523 Übergänge gezählt. Ein separater Wiederholungslauf ergab bis auf die Zeitmessung identische Daten.

|k|Eingaben|Übergänge|Offen|
|---:|---:|---:|---:|
|51|30|1000000|23|
|52|9|84772|0|
|53|7|0|0|
|54|14|201017|0|
|55|8|110230|0|
|56|24|511865|0|
|57|10|129116|0|
|58|71|1000000|64|
|59|14|252962|0|
|60|9|163561|0|

109 von 196 Eingaben sind vollständig bearbeitet. Kein vollständiger Restpfad erreichte die Zusatzprüfung. Die Felder open und survivors beschreiben Zwischenstufen. Für beide Abbrüche enthält pending auch den angefangenen Anker, bei 51 das Paar (47, 81), bei 58 das Paar (47, 92). Damit bleibt die lückenlose Bestätigung von H bei k ≤ 50. Ein allgemeiner Zyklus- oder Wachstumsbeweis folgt daraus nicht.

## Reproduktion

Im Projektstamm mit Python und aktivierten Assertions der Reihe nach matching38.py, reserve38.py, phases38.py, compare38.py, minimum38.py, pilot38.py und verify38.py ausführen. Die Generatoren schreiben nach research/round38. Der Prüfer liest die gespeicherten Daten und kontrolliert auch die Ankerzählung. Der Graph selbst wurde mit demselben Algorithmus wiederholt. Die 13 950 Matchingtests betreffen freie kleine Listenmodelle. [Formale Reichweite](COLLATZ_RUNDE38_LEAN_PRUEFUNG.md).
