# Synergien der Runde 9

[Katalog](COLLATZ_BEDINGUNGSKATALOG.md) · [Beweise K01–M05](COLLATZ_NEUE_VORAUSSETZUNGEN_RUNDE_9.md) · [Graph](COLLATZ_ABHAENGIGKEITSGRAPH.md)

## Vorgehen und geprüfte Grundlagen

Die Auswahl beginnt jeweils mit Daten aus verschiedenen Darstellungen. Aus ihnen wird eine gemeinsame Größe gebildet, die unter denselben Modellannahmen wiederverwendet werden kann. Nach dem Beweis wird geprüft, ob das Ergebnis eine strengere Grenze, eine neue lokale Entscheidung oder nur eine andere Schreibweise liefert. Die vollständigen Rechnungen stehen unter den angegebenen IDs in der Beweisdatei. Die Pfeile hier sind Verwendungen in diesen Beweisen.

Die [Übergabe aus Runde 8](UEBERGABE_AN_CHATGPT_BEDINGUNGSFORSCHUNG.md) nennt Rangprofile, Überschneidungen der Ranggruppen, gemeinsame Fenster und Grenzlagen. Dazu wurden insbesondere [V2, V4–V7](COLLATZ_NEUE_HYPOTHETISCHE_BEDINGUNGEN.md) und die [Differenzrechnung aus Runde 7, §3](FORSCHUNG_GLOBALE_ZYKLUSDIFFERENZEN.md) nachgeprüft.

* Bei gemeinsamer Zukunft wird die Differenz mit $3^l/2^H$ multipliziert. Am ersten abweichenden Exponenten bleibt nach Ausklammern der kleineren Zweierpotenz eine ungerade Differenz. Die Vergangenheit liefert nur eine Mindestbewertung bei 3. Diese Asymmetrie trägt L03.
* Der Austausch in V4 zählt die Vorgänger der unteren Zielgruppe. Die $c_h$ zu- und abgehenden Werte können unterschiedlich weit vom Schnitt liegen. Nur die nächstgelegenen Gruppen liefern die universelle Untergrenze.
* Die Schranke J06 verwendet wesentlich die Wortprimitivität und Ganzzahligkeit. Unter $M\le2N$ gibt es nur Exponenten 1 und 2 und beide Rangtrennungen aus V5. Die resultierende Rangrotation hat Fenstersummen mit Schwankung höchstens eins. Bei gemeinsamem Teiler von $A,k$ folgt eine echte Wortperiode, sonst erzwingt $tA\equiv1\bmod k$ die Differenz zweier Rotationszähler mit ausschließlich Zweier- und Dreierfaktoren. Diese kann der zu 6 teilerfremde Rückkehrteiler $D>1$ nicht teilen. K02 und M04 übernehmen J06 mit genau diesen Voraussetzungen.

## A – Beide Extremwerte und ihre Nachbarn

**BEWIESEN.** A01 + A05 + C01 ergeben K01. Die Klasse des Minimums bestimmt die Parität des letzten Exponenten. Im Zweig mit ungeradem Eingang liefert schon das ausgeschlossene Präfix eine stärkere Höhenforderung. Im anderen Zweig erzwingen B01 + J06 einen diskreten Abstand von zwölf zwischen den Kandidaten für $M-2N$. Bei der ersten Lage erhalten die beiden Vorgänger die Differenz 2 und der kleinere muss ein Abstiegsziel sein. Die Dreierklasse seines Nachbarn ist unmöglich. Das ist der Übergang zu K02.

**Weiterführung.** Die einmalige Vorgängerbetrachtung wird in M04 bis zur ersten Abweichung fortgesetzt. Die neue Größe ist $\delta=M-2N$. Der erste Rückwärtsschritt bringt die Zustände auf Abstand $2\delta/3$. Jeder folgende gleichartige Schritt erhält die Form „Zweierpotenz mal $\delta$ geteilt durch eine weitere Dreierpotenz“. Ganzzahligkeit begrenzt diese Dauer von oben. L05 begrenzt sie von unten, weil die beiden unterschiedlichen Eingänge an der Grenze zwischen Anstiegs- und Abstiegszielen liegen müssen. Die Rechnung mit dem gemeinsamen additiven Fehler in M04 ergibt $N\le4\delta\,3^{v_3(\delta)}$.

**Gegenprüfung.** Die beiden Rückwärtsbahnen dürfen einander zeitlich überlappen. Der Beweis subtrahiert stets Zustände gleicher Rückwärtstiefe. Sie sind verschieden, weil die interne Abbildung eine Permutation ist. Die Zuordnung des ersten ungleichen Exponenten zum kleineren Wert bleibt frei. Beide Möglichkeiten sind durch die beiden einseitigen Schranken abgedeckt.

## B – Wege, lokale Extrema und Schwellen

**BEWIESEN.** K03 trennt Hin- und Rückzeit. Jede zusätzliche Abwärtsbewegung auf dem Weg zum Maximum erhöht den notwendigen Anstiegsbedarf, da $\lambda<1$. Jeder Anstieg zurück zum Minimum erhöht den Bedarf an Abstiegsexponenten. Die Summen beider Wege müssen D02 erfüllen. Der Hinweg beginnt und endet mit einem Anstieg, der Rückweg beginnt und endet mit einem Abstieg. Das folgt direkt aus A01, A04 und B01 und gilt auch bei nur einer Kante im jeweiligen Weg.

K04 + L01 + L05 verbinden die zeitliche Alternation der Extrema mit ihrer numerischen Verteilung. Jeder neue Rang in der unteren Extremzone fügt eine Aufwärtsquerung hinzu. In der oberen Zone fällt je eine weg. In der Mitte ist der Verlauf durch die Differenz zwischen Tal- und Gipfelzahlen bestimmt. Für einen Anstieg der Länge $l$ liegt der Gewinn $( (3/2)^l-1)(v+1)$ zwischen den Grenzen mit $v=N$ und $v=(M+1)(2/3)^l-1$. Ein Abstieg mit Faktor $T=(4/3)^h2^e$ verliert mindestens $(T-1)(N-1)$ und höchstens $M-N$ nach K04. Verschiedene Gipfel teilen sich denselben Höhenbereich, weshalb die Einzelgrenzen nicht beliebig oft gleichzeitig scharf sein können.

## C – Durchschnitt, Phasenlängen und Verteilung der Zusatzhalbierungen

**BEWIESEN.** K04 zählt verfügbare Gipfel und Täler. K05 multipliziert deren Höhenverhältnisse vor dem Sortieren. Die zyklische Paarung fällt aus dem Produkt heraus, die Abstandsverluste bleiben erhalten. D02 setzt $r=2k-A+E$ und $d=A-k-E$ ein. So ergibt K06 eine untere Grenze für $s$, während die Packung eine obere Grenze gibt. Für die längste Anstiegsphase gilt weiterhin $\lfloor\log_{3/2}L_+\rfloor$ als Obergrenze. Für eine Abstiegsphase mit $e$ Zusatzhalbierungen sinkt die Obergrenze auf $\lfloor\log_{4/3}L_- -\gamma e\rfloor$ nach K04.

**Weiterführung.** M03 behält den in D04 weggelassenen positiven Verlust. F07 ordnet ihn nach Position. Bei festem Ziel und Budget minimiert die früheste Lage den benötigten Startwert. Die konvexe Mittelwertschranke in M03 gilt auch bei ungleichmäßiger Verteilung. Zum Beispiel darf in der addierten Grenze $k+\gamma E\le\sum(U_j+D_j)$ aus K06 links der gesamte Verlust aus M03 ergänzt werden. Die Gleichverteilung wird dabei nicht als realisierbar vorausgesetzt.

## D – Fenster, Abstände und sämtliche Ranggruppen

**BEWIESEN.** J02 + D01 machen aus der Schwellenfolge in L01 eine Zählung der Extrema. Bei gegebenem Ausgangsprofil sind die eingehenden Einsen eines unteren Präfixes genau $z_h-c_h$. V4 liefert mit dem Ableitungsminimum des Logarithmus die Zusatzforderung in L02. Für festes $h$ muss daher

$$
e_h\ge\max\left(0,1+\left\lfloor hA/k+3T_h/((3M+1)\log 2)\right\rfloor-2h+z_h-c_h\right)
$$

gelten. Das ist die ganzzahlige Anwendung von L02. Alle diese lokalen Forderungen müssen aus demselben Gesamtvorrat $E$ kommen. Verschachtelte Präfixe dürfen dabei nicht aufsummiert werden.

L03 ersetzt Lücken durch Teilbarkeitsgrenzen. Die Rundung auf ungerade Vielfache ist genau dann eine zusätzliche Verschärfung der gewählten unteren Grenze, wenn diese noch kein solches Vielfaches ist. Die Summation über alle Schwellen in L04 erzeugt eine gemeinsame Vergleichsgröße für zwei verschiedene Momente. Für beliebige Teillisten gilt die Rundungsmethode, die Zahl der Schnittübertritte bezieht sich hingegen auf die vollständige Bahn.

## E – Vergangenheit, Zukunft und feste Einheit

**BEWIESEN.** 02 + 03 + F03 entscheiden die zulässigen Teilwege vor und nach einem Zustand. C01 schließt bei der Hebung zum nächsthöheren Dreiermodul genau eine von drei Klassen aus. M01 schneidet die übrigen Klassen mit sämtlichen Präfix- und Suffixintervallen. Erst diese Beschränkung erlaubt es, in M02 die lokale statt der globalen Spanne einzusetzen. Für eine Gruppe von Gipfeln mit denselben vorangehenden Einsen und nachfolgenden Zweien gelten K04 und M02 gleichzeitig. Man nimmt das Maximum beider Mindestspannen. Eine Addition würde dieselben Abstände mehrfach verwenden.

Die Einheit wirkt hier durch die Zähler beider Teilwörter, in M03 durch die gewichteten Terme $2^{b_j}-4$ und in M04 durch $\epsilon_i$. Dass der relative Beitrag bei großen Zahlen klein ist, erlaubt in keiner der drei Rechnungen seine Streichung.

## F – Grenzlagen

**BEWIESEN unter den genannten Familienannahmen.** Nach H02 wachsen $N,k$ bei paarweise verschiedenen Perioden. Bei beschränktem $L$ sind die Phasenlängen und Exponenten beschränkt und $s$ wächst mindestens linear in $k$. Bei $s/k\to0$ erzwingt K06 dagegen $L\to\infty$ und K03 eine wachsende Hinzeit. Eine Umkehrung dieser letzten Implikation ist nicht hergeleitet.

Im Grenzfall $L\to2$ gelten schließlich die beiden Schwellen von M05. Dann muss $E=0$ sein, die Gipfel sind modulo 36 gleich und der Anteil der doppelten Abstiegsphasen an allen Phasen konvergiert durch Division der Zählformeln gegen $(2\log_2 3-3)/(2-\log_2 3)$. Parallel muss nach M04 für jede feste Potenz von 3 schließlich $\delta$ durch sie teilbar sein. Dichte, Phasenanteil und wachsende Teilbarkeit sind gleichzeitig notwendig. Ihre gemeinsame Erreichbarkeit bleibt **OFFEN**.

## Grenzen der Kombinationen

**WIDERLEGT als abstrakte Folgerung.** J03 allein macht die eingehenden Exponenten nicht paarweise monoton. Die Liste $(3,1,2,1)$ aus V4 erfüllt die strikten Präfixmittel und enthält trotzdem einen Anstieg. Das ist ein Gegenbeispiel zur Listenimplikation, keine Collatz-Periode.

**Keine zusätzliche Einschränkung.** G02, das vollständige Produkt und F05 prüfen denselben Schluss. Das Summieren aller Rangdifferenzen ohne Gewichte ergibt null. Die Größenordnung $k=O(N)$ bei beschränktem $L$ folgt schon aus C03. Die zusätzliche Information in K06 liegt in der expliziten Kopplung an $E$ und $s$. Kein Vergleich der neuen Bedingungen belegt eine logisch unabhängige Basis.

**OFFEN.** Welche Rangprofile erzwingen zugleich hohe Eingangsexponenten und zu wenig Platz für die zugehörigen Kontexte? Kann die erste rückwärtige Abweichung aus M04 mit den isolierten Anstiegen in M05 verbunden werden, um eine feste relative Lücke zu erhalten? Die bisherigen Beweise entscheiden diese Fragen nicht.
