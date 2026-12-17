# V7 · Vier Treffer mit vollständig geprüften Endblöcken

**Ja für h=14 und h=20, jeweils in beiden Trennungsarten.** Beim selben Anker und derselben Rotation existiert im alten Profil ein gemeinsamer exakter Weg. In den neu verankerten Listen gibt es nach wie vor getrennte exakte Hälften und gemeinsam nichtnegative Schritte ohne Bindungen. Mit Bindungen erreicht jede Fehlerkoordinate einen positiven Wert, aber kein gemeinsamer Weg erfüllt beide Vorzeichen. Alle Zahlen sind ganzzahlig.

## Stärkste ausgewählte Wörter

Alle haben k=306, A=485. Der Index i bezeichnet den Beginn der vier Schritte. Die neue Hülle benutzt nur h, auch wenn der Generator acht Reserveschritte eingeplant hat. Spalte P/S zählt tatsächlich bestandene Schritte bis zum ersten unpassenden Vorwärts- bzw. Rückwärtsschritt, einschließlich Reserve.

| Datei | h | N | i | $S_i$ | Tiefen | P/S | Listenlängen neu |
|---|---:|---:|---:|---:|---|---|---|
| [14Achain](research/round35/14Achain.json) |14|81007|96|149|1212|22/25|9,6,9,7,6|
| [14Bplus](research/round35/14Bplus.json) |14|84731|169|263|3113|26/22|5,7,11,4,7|
| [20Aplus](research/round35/20Aplus.json) |20|77039|122|189|2121|30/28|10,14,11,17,3|
| [20Bplus](research/round35/20Bplus.json) |20|25243|106|166|2112|28/28|4,6,9,6,10|

Die vier Wörter sind primitiv, haben positive Bilanz innerhalb der logarithmischen Obergrenze und maximal sechs aufeinanderfolgende Einsen. Modulo 5 und 7 wirkt der Umlauf am jeweiligen N als Fixierung. Die globale zyklische M02-Prüfung umfasst alle wiederholten Kontexte samt aller Aufteilungen in Vergangenheit und Zukunft, wie im [Vergleichsprofil](COLLATZ_RUNDE34_VERGLEICHSGRUNDLAGE.md). D03 gilt bei jedem maximalen Anstieg sowohl in den alten als auch den verankerten Boxen. Dabei muss derselbe Anstiegsstart mit exakter Lauflänge r auch das erlaubte Ende $(3/2)^r(x+1)-1$ erreichen. Die h äußeren Zustände je Seite sind fest. Die Phasenzeugen sind unabhängige Projektionen. Alle V2-Stellengitter sind nichtleer. Sogar ein injektiver, ganzzahliger Weg mit nichtnegativen Schritten über das gesamte Wort und exakten Endblöcken besteht vor der Fehlerbindung. Die D03-Zeugen müssen nicht Teil dieses Weges sein.

## Lokale Beweise

Fehler $e_j=2^{a_j}x_{j+1}-3x_j-1$. Verbinde gleiche Tiefen in Abstand höchstens drei innerhalb des Fensters. In Reihenfolge des ersten Auftretens heißen die Fehler e und g. Die A-Wörter haben Folge e,g,e,g und die B-Wörter e,g,g,e. Der vollständige [Zertifikatsdatensatz](research/round35/certificates.json) enthält für jedes Wort die Listen X, alle alten Nullwege, beide Mengen exakter Hälften, den entkoppelten Pfad, alle gekoppelten Zustands- und Fehlerbelegungen vor dem Vorzeichentest und die Weglasszeugen. Es wird keine Vorzeichenbedingung in die Erzeugung der gekoppelten Liste eingebaut.

| Wort | Tupel | Trennende Rechnung |
|---|---:|---|
|14Achain|15|$\max(2e+g)=-24$. Das Einheitsgewicht versagt schon bei (−216,216). Positive erste Koordinate z. B. bei (120,−264).|
|14Bplus|9|Ein Drittel (96,−72) plus zwei Drittel (−48,96) ergibt (0,40).|
|20Aplus|10|$\max(e+g)=-144$. Einzelzeugen (−336,84) und (96,−240).|
|20Bplus|11|Drei Fünftel (144,−12) plus zwei Fünftel (−216,72) ergibt (0,108/5).|

Bei den B-Wörtern verbietet die konvexe Mischung ein strikt negatives gemeinsames Gewicht. Teile vollständig nach $e<0$ und $e\ge0$. Im zweiten Zweig ist stets $g<0$. In 20Bplus nimmt e die Werte −216,−168,−72,−48,−24,0,24,48,144,192 an. Die vollständige Liste lautet
$$(-216,72),(-168,12),(-72,72),(-48,48),(-24,12),(0,-12),(24,-48),(24,-36),(48,-72),(144,-12),(192,-72).$$

Beispiel 20Bplus. Der alte Nullweg (101513,76135,114203,171305,128479) wird entfernt. Die neuen exakten Hälften sind (101417,76063,114095) und (114107,171161,128371). Der neue gemeinsame Weg (101417,76063,114095,171161,128371) hat getrennte Fehler (0,0,36,0). Der [Lean-Beweis window20B](formal/lean/CollatzFormal/Capacity.lean) schließt beide Vorzeichen auf dem gekoppelten Gitter aus. Die vier Gruppen sind jeweils die Gleichheit der Fehler einer Tiefe und die Nichtnegativität aller Fehler dieser Tiefe. Für alle vier Wörter zeigt drop für jede einzelne entfernte Gruppe einen vollständigen Weg mit den übrigen drei. Das ist Inklusionsminimalität relativ zu den festen Listen und den vier Fehlerdefinitionen.

## Versuchsgeschichte und Kosten

[Protokoll](COLLATZ_RUNDE35_PROTOKOLL.md) und [Generator](suche_runde35.py). Die Erstläufe endeten bei Versuchsindex 5478 bzw. 7540. Die vier Ersttreffer 14A, 14B, 20A, 20B bestanden das ursprünglich geforderte positionsweise B-D03. Bei V2-D03 scheiterten sie an den Startindizes 22, (22,173), 34 bzw. (28,33). Beim erneuten Lauf bis 5478 bzw. 12642 blieb V2-D03 obligatorisch. Auch 14Aplus scheiterte noch, diesmal bei der durchgehenden Vorwärtswahl an Stelle 27. Der ergänzende Lauf 14Achain endete bei 1557. Die Dateien halten getrennte Funde fest. Die nachgeschärften Wiederholungen sind keine unabhängigen Stichproben.

| Wort | alle Fünfer | deterministische Anfangstripel | getrennt nichtnegative Pfade | direkte Schritte alt / neu |
|---|---:|---:|---:|---:|
|14Achain|20412|486|446|34 / 12|
|14Bplus|10780|385|207|62 / 8|
|20Aplus|78540|1540|1131|61 / 15|
|20Bplus|12960|216|195|11 / 7|

Der direkte Test versucht jeden linken Start bis zur ersten Verletzung. Bei gekoppelter Suche bestimmen drei Anfangswerte beide Fehler und damit den Rest. Der [unabhängige Prüfer](pruefe_runde35.py) berechnet dagegen jedes Fünfertupel. Die Suche ist teurer als die direkte exakte Fortsetzung in diesen Beispielen. Das Ergebnis ist ein Gewinn gegenüber dem alten Profil und dem angegebenen Filterbudget. Die acht absichtlich erzeugten Reserveschritte lassen sämtliche Nachtests +1, +2, +4 und +8 bestehen. Ein längeres exaktes Verfahren verwirft alle vier Wörter. Eine unabhängige Bestätigung für beliebig großen Abstand zur ersten Fehlerstelle ergibt sich daraus nicht.

[Unbeschränkt wachsende h](COLLATZ_RUNDE35_UEBERDECKUNG.md) werden mit einer eigenen Konstruktion behandelt. Die dortige Existenzbehauptung verwendet die ursprünglichen Filter und beansprucht nicht alle nachträglichen Verschärfungen dieser Tabelle.
