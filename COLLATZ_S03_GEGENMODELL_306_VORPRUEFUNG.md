# Beratung S03 · C und I · Exakte Befunde

## Die zwei Treffer bei U=1048576

Direkte Rekonstruktion aus s02/combined306.json bestätigt 306 verschiedene Zähler über D, ggT(B₀,D)=1 und 46665 verschiedene eingeschränkte Paarsummen. Es gibt genau zwei benachbarte positive Abstände unter UD innerhalb gleicher Reste. Die beiden betreffenden Klassen haben je zwei Elemente.

|positive Summe minus negative Summe|v₂|v₃|Betrag/(UD) ungefähr|
|---|---:|---:|---:|
|(16,19)−(2,4)|28|0|0,5082273860607257|
|(17,20)−(3,5)|27|1|0,7623410790910886|

Die exakten Zähler der Verhältnisse sind die beiden Einträge am Anfang der jeweiligen near-Zeile in [model.json](beratung03/model.json). Der Nenner ist 1048576 mal das dortige D. Die glatten Faktoren sind 268435456 und 402653184. Der gemeinsame Kern ist der erste core im Datensatz. Damit sind C1 und C2 bestätigt. Dagegen hat valley306 trotz ebenfalls 46665 verschiedener Summen keinen solchen Nachbarabstand bei diesem U. Das schließt andere U nicht aus.

## C3–C8 · Herkunft der 28 Bits

Vom ersten Zeugen ist genau ein Schritt vorwärts gemeinsam, Tiefe eins, rückwärts keiner. Vom zweiten ist es umgekehrt. Bei t=−1 lauten die Tiefen (1,1,1,2), bei t=1 (2,1,2,1). Deshalb 2L₁=3L₀. Gewöhnliche gemeinsame Synchronisation erzwingt am Anfang nur zwei Zweierfaktoren. Die Bewertungen v₂ für t=−1 bis 2 sind 1,28,27,11. Auf den Sprung von 3 auf 16 bei t=10→11 folgt ein weiterer Wechsel von 3 auf 12 bei 13→14. Der Kern kann nach einem Verlust zurückkehren.

Eine zweite Zerlegung liefert v₂(B₁₆−B₂)=v₂(B₁₉−B₄)=14. Die Quotienten nach Division durch 2^14 haben modulo 2^15 die Reste 1327 und 15057. Zusammen ergeben sie 16384. Somit kommen genau 14 weitere Bits durch Addition hinzu.

Die Erklärung ganz ohne Zählerhöhen liefert der [Spaltenbeweis](COLLATZ_S03_SYNCHRONISATION_VORPRUEFUNG.md). Bis einschließlich Spalte 25 stimmen die beiden Multimengen der Tiefensummen überein. Bei j=13 stehen (14,15) gegen (15,14), die Zuordnung wechselt. Bei j=26 lauten die vier Summen (29,28,29,29). Genau eine Minimalstelle liefert v₂=28. Die Auslöschung ist daher stärker als gewöhnlicher Gleichlauf, aber vollständig aus den Tiefen erklärbar. Gleiche Endhöhen treten vor der Abweichung bei (j,s)=(0,0),(1,1),(11,12),(12,13),(14,16),(15,17) auf. Alle sechs Verschiebungen besitzen denselben Kern.

## C9–C11 · Drei Bedeutungen von unabhängig

Gezählt wird jede Zerlegung von vier verschiedenen Stellen in zwei ungeordnete Paare genau einmal, bis auf globales Vorzeichen. Von 3·binom(306,4)=1074601620 möglichen Vergleichen sind genau **44** erfolgreich. Es gibt **14** Zusammenhangskomponenten unter simultanem Einerschritt mit vier gleichen Tiefen, **12** verschiedene positive Kerne und Rang **32** der 44 Koeffizientenvektoren über ℚ. Der Rang misst lineare Unabhängigkeit der Formen, keine logische Unabhängigkeit von Ausschlüssen. Bei zusätzlicher Identifikation über den bewiesenen Spaltentransport bleiben genau 12 Komponenten. Die sechs besten Treffer vereinigen drei bisher getrennte Komponenten und unterschiedliche Kerne können nicht verbunden werden. Es gibt keinen kleineren positiven Kern für dieses Wort im vorgegebenen Test. Das Minimum beträgt rund 0,0019852632268D.

Die Vollständigkeit benötigt keinen Milliardenlauf. Für zwei geordnete Summen mit Abstand z und a=v₂(z), b=v₃(z) ist Erfolg exakt z<2^a3^bD. model.py gruppiert zunächst für jede Dreierpotenz, solange nichttriviale Gruppen bestehen. Innerhalb jeder Gruppe verzweigt das Programm nach den Zweierbits. Am Knoten U=3^b2^a prüft es alle Abstände unter UD, auch nicht benachbarte. Kleine Gruppen werden direkt vollständig geprüft. Ein erfolgreicher Abstand erreicht entweder seinen exakten Knoten oder eine frühere vollständige Prüfung. Mehrfachfunde werden über die Indizes entfernt. check.py vertauscht die Primzahlen und rekonstruiert die Zähler durch direkte Summation. Beide Verfahren liefern dieselben 44 Indextupel und Kerne. Der Rang wurde separat mit rationaler Elimination bestätigt.

## C12 und I6 · Lokale Störungen

Tausch der benachbarten Tiefen ab 3,14,17,29 hält k,A,D fest und alle Zähler über D. Die ursprüngliche Form hat danach v₂=1,11,2,11 und versagt jeweils. Unter den 32 kleinsten Zählern dieser vier Varianten finden sich dennoch 41,133,26,20 erfolgreiche Vergleiche. Auch sechs weitere getestete Nachbartausche besitzen Zeugen. Das ist keine Aussage über alle Mutationen. Siehe [windows.json](beratung03/windows.json), Felder probes und profiles. Jede Profilzeile enthält Indizes, erste abweichende Spalte, vier Summen, gemeinsame Endpunkte, minimale Summe und tatsächliches v₂. Die minimale Summe trifft v₂ bei 25 der 44 Formen.

## I · Kleinstes Gegenmodell zur Viererhypothese

**Das primitive Wort (1,1,1,1,4) hat k=5, A=8, D=13 und Zähler 211,323,491,743,1121.** Alle liegen über D. Je ausgelassener Stelle ergeben sich folgende drei positive Kerne.

|ausgelassen|min bis max|
|---|---|
|0|35,91,175|
|1|49,329,581|
|2|133,245,665|
|3|259,371,539|
|4|35,91,175|

Damit ist kein Kern kleiner als 13. Die Paarprüfung gelingt mit C(323−211)=7. Die genaue Zuordnung aller 15 Rechnungen steht in [checks.json](beratung03/checks.json). Die Blockstruktur erklärt das Scheitern. Allgemein gilt für (1^(k−1),a) die Formel Bᵢ+D=(2^(a−1)−1)2^(k−i)3^i, 0≤i<k. Sie folgt aus B₀=3^k−2^k und den ersten k−1 Kanten. Nach Herausziehen des gemeinsamen Faktors und der kleinsten Zweier- und Dreierpotenzen aus vier Termen bleibt eine ungerade dreierfreie Zahl, da beide extremen Indizes eindeutig sind. Bei k=5 und a=4 bleibt mindestens 5 mal 7. Insbesondere gibt es hier keine Paarsummenkollision.

**Minimalität nach k.** Aus xᵢ=Bᵢ/D>1 folgt 2^A=∏(3+1/xᵢ)<4^k. Bei k=4 und D>0 ist A daher genau 7. Die fünf Klassen 1114,1123,1132,1213,1222 haben kleinste Viererkerne 35,1,7,5,7, jeweils unter D=47. Die Liste ist vollständig durch binom(6,3)/4=5. Somit ist 5 minimal im geforderten Bereich. Die kleine Kontrolle bis k=10 in windows.py umfasst sonst jeweils nur die kleinste zulässige Summe mit D>0. Keine Aussage über alle größeren Längen.

Das Beispiel widerlegt I in seiner exakten Form, weder die Vereinigung mit dem Paartest noch alle Verfahren fester Dimension. Eine unendliche Gegenfamilie ist nicht nachgewiesen. Für spätere gezielte Vergleiche eignen sich (41,65),(306,485),(971,1539) und erst nach Kostenabschätzung (47468,75235).
