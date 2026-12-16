# Runde 30 · Welche Wiederholungen lassen sich tatsächlich einbetten?

**MATHEMATISCH BEWIESEN.** Für vorgegebene paarweise schrittdisjunkte Kanten auf dem abgewickelten Kreis ist jede nichtleere Restlücke als Ganzes auf $2^H>3^l$ zu testen. Das ist bei variablen Summen für die reine Ergänzbarkeit notwendig und hinreichend. Die Faktoren $3^l/2^H$ multiplizieren sich. Umgekehrt genügt je Restlücke eine Kante. Überlappungen dürfen nur nach Kürzung auf eine disjunkte Länge benutzt werden, wonach die Kontraktion neu zu prüfen ist. Bei gleichem H verlangt [cycleBlocks](formal/lean/CollatzFormal/OffsetMass.lean) tatsächliche Schnitte an allen Vielfachen, verschiedene Randpositionen und lokale Kontraktion. Der kleinste Randwert kann als Start gewählt werden.

**Rückprüfung des Zehnerworts.** Für $1111212232$ liefern die Verschiebungsläufe aus [P1](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md) bei s=2 die gemeinsamen Stücke 11, 12 und 2. Die ersten beiden expandieren ($9>4,8$). Das letzte ist kontrahierend. Bei allen Verschiebungen sind die einzigen disjunkten gleichen kontrahierenden Stücke einzelne Zweien. Das sieht man auch direkt. Die mehrfach vorhandenen Paare sind 11, 12 und 21. Die beiden Kopien von 12 haben verschiedene nächste Buchstaben (1 und 2), ebenso die Kopien von 21 (2 und 1). Die einzigen längeren wiederholten Wörter sind reine Einsen. Alle wiederholten Wörter ab Länge zwei enthalten somit höchstens eine 2. Ihre Summe ist höchstens Länge plus eins, bei Länge ab zwei also expandierend. Zur Kontrolle listet [das Programm](pruefe_runde30.py) alle disjunkten Paare auf.

| Starts ab 0 | eine expandierende Restlücke | $2^H-3^l$ |
|---|---|---:|
| 4,6 | 1 | −1 |
| 4,7 | 12 | −1 |
| 4,9 | 1111 | −65 |
| 6,7 | 32111121 | −2465 |
| 6,9 | 111121 | −601 |
| 7,9 | 1111212 | −1675 |

Damit existiert keine vollständige kontrahierende Zerlegung mit einer Wiederholung. Eine feinere Unterteilung der negativen Lücke kann das nicht reparieren. Beim [unendlichen Beispiel](COLLATZ_RUNDE30_FAMILIE.md) bestehen gemeinsame Stücke ausschließlich aus Einsen und expandieren immer. Die Kostenprüfung hat dort und beim Zehnerwort keine zulässige Überdeckung als Eingang. Für das Achterwort $11132122$ gibt es als kontrahierende Wiederholung ebenfalls nur die einzelne 2 an zwei der Stellen 4,6,7. Die Paare 4,6 und 4,7 lassen die Lücken 1 bzw. 12. Beim Paar 6,7 hat der Rest 111321 Länge sechs und Summe neun, also $512<729$.

**Positive Gegenkontrolle.** Beim [Runde-28-Beispiel](COLLATZ_RUNDE28_P1_BLOCKMUSTER.md) $113|122|113|131$ sind die vier Kanten tatsächlich vorhanden, $H=5$, $P=32>27$. Die Restschnitte zwischen den beiden Kopien von 113 geben 122 und 131. Der variable Kostentest liefert $(19+23+31)/32<2\cdot32$ über den verschiedenen Wörtern. Hier greift bereits cycleBlocks. Das bekannte Gegenbeispiel 2123 mit expandierender Lücke 1 bleibt gültig.

**OFFEN.** Expansion allein über die Höhe zu kompensieren verlangt eine gesicherte obere Grenze für den Startwert oder die anschließende Kontraktion. Für eine expandierende Kante gilt aus $2^Hx'=3^lx+B$ zwar $x<2^HM/3^l$. Daraus folgt keine lokale Kontraktion. Der Schnittgraph verschärft die P1-Beispiele daher nicht. Umgekehrt erreicht der gekoppelte Test Wörter außerhalb der Reichweite der vollständigen kontrahierenden Wiederholungszerlegung.
