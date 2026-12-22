# Revision der zurückgenommenen Beweiskette von 2025

Die aktuelle README Zeile 26 nimmt den Vollbeweis bereits zurück, Zeilen 132–140 nennen die frühere Abstandsbehauptung. V01 bestätigt die Rücknahme unabhängig. Die Primärstellen sind 27JanuarCollatzSchrankeDe.TeX:285,447,486,512,527 und 27JanuarCollatzSchrankeEn.TeX:430,469,509,514. Der PDF-Index early.json lokalisiert in beiden Fassungen die Schranke unter anderem auf Seite 14 und die Quantorenformel auf Seite 13 (DE) bzw. 12 (EN).

## V01-06 · Induktion

Die Halbierungszahl ist nicht frei. Für n=4u+3 ist die Folge unmittelbar nach der Verdreifachung nur einmal halbierbar. Der neue ungerade Wert 6u+5 übersteigt n. Bei 3 führt der Block über 10 nach 5. Die Induktionshypothese zu kleineren Starts kann dort nicht eingesetzt werden. Ein späterer Abstieg ist damit weder ausgeschlossen noch für alle gezeigt. Empirische Bestätigung liefert den fehlenden Quantor nicht. Bei n=1 ist strikter Abstieg ohnehin unmöglich.

## V01-07 · Uniforme Zeit

Für jede feste Zahl k voller Schritte ist n=2^(k+3) ein Gegenbeispiel zur wörtlichen Formel ∃k∀n, denn nach k Schritten ist der Wert 8. Die wohlwollende Lesart ∀n∃k ist gerade die offene Vermutung. Eine weitere Verwechslung wäre, aus dem Ausschluss von Rückkehr automatisch Beschränktheit zu schließen.

## V01-08 · Abstand von 2n

Sei d(n) das Minimum der Abstände aller vollen Bahnwerte zu 2n. Wähle j=665, p=1053 und m=2^(p−j). Für jedes positive t mit 3^j t≡1 mod m starte bei n=2^j t−1. Die ersten j verkürzten Schritte haben ungerade Eingabe, da nach i≤j Schritten der Wert 3^i 2^(j−i)t−1 lautet. Danach sind p−j Halbierungen möglich. Das Ergebnis x=(3^j t−1)/m ist auch ein voller Bahnwert. Die Progression von t ist unendlich, weil 3 invertierbar ist. Es folgt

    lim x/n = 3^665 / 2^1053 ∈ (2,2.002).

Beide Vergleiche sind in early.py ganzzahlig geprüft. Daher liminf d(n)/n≤3^665/2^1053−2<0.002. Das widerlegt auch die auf n korrigierte asymptotische Untergrenze 0.00418. Die Simulation dreier Vertreter dient nur zur Kontrolle. Die Widerlegung verwendet keinen Schluss von einem einzelnen kleinen Abstand auf Gleichheit.

Noch allgemeiner erhält man liminf null. Für jedes L liefern die L+1 Bruchteile i log₂3, i=0,…,L zwei im selben von L gleich breiten Fächern. Für ihren positiven Indexabstand j gibt es also ein ganzes q mit 0<|j log₂3−q|<1/L. Null ist wegen 3^j≠2^q unmöglich. Die j sind unbeschränkt, da jede endliche Auswahl einen positiven Mindestabstand hat. Für große j ist p=q−1≥j. Dieselbe Konstruktion macht x/n beliebig nahe an 2. Die Nichtnegativität von d vollendet die Aussage. Das ist keine Aussage über exakte Rückkehr.

## Frühere Notation

Im allgemeinen Katalog Zeile 84 ist M das **ungerade Maximum** Hₒ von V01. Im späteren M02 ist M das Gebietsminimum. R9 K02 lautet daher Hₒ≥2N+15. Diese Formel wäre mit dem Gebietsminimum unvereinbar. Das ist eine Namenskollision, kein gefundener Widerspruch.

Die ersten Klassen A01–A03 folgen aus Tiefe eins am Minimum, Dreierfreiheit und dem zweiten Schritt. Bei N≡3 mod 16 ist x₁≡5 mod 8, also x₂≤(9N+5)/16<N. R9 K01 ergänzt N≢11 mod 64, denn dort liefern die Tiefen 1,2,≥3 den Abstieg bis höchstens (27N+23)/64. Bei Rest 11 mod 12 ergibt das N≥23 und letzte Tiefe mindestens drei. Bei Rest 7 mod 12 hat Hₒ nach B01 Rest 5, also Hₒ−2N Rest 3. Unter der historischen Vorbedingung J06 bleibt für K02 nur der Ausschluss von Gleichheit mit 3. Dann ist 3Hₒ+1<8N, alle Tiefen höchstens zwei. Die Vorgänger von N und Hₒ wären y=(4N−1)/3 und y+2. Der Eingang von y kann wegen y<(3N+1)/2 nur Tiefe zwei haben, daher y≡1 mod 3 und y+2 wäre dreierteilbar. Dieser Anschluss setzt J06 voraus.
