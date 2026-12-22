# Vergleich der Sprachfassungen

papers.py liest sechs deutsche und sechs englische PDF-Dateien einschließlich des R45-Pakets sowie die zugehörigen TeX-Quellen. Der automatisierte Vergleich umfasst 83 abgesetzte Formelblöcke je Sprache in den erkannten Umgebungen. Inline-Formeln, ausgerichtete Spezialumgebungen, Übersetzungen im Fließtext und historische Blobvarianten bleiben davon getrennt. Das Protokoll enthält Seitengrößen in Textzeichen und ausgewählte Zahlentoken. Die folgenden zwölf Seitenausschnitte wurden zusätzlich visuell verglichen. Die Bildränder der Ausschnitte sind keine Beschnittfehler im PDF.

|Paar|Seite|Formelblöcke je Sprache|Visueller Befund|
|---|---:|---:|---|
|[Alte Schranke](v01b/pair0.png)|14|30|Beide Fassungen behaupten die zurückgenommene Schranke und eine allgemeine Konvergenz. Zwei Blockabweichungen betreffen Bezeichnung der Folge und Satzpunkt.|
|[Paradoxon](v01b/pair1.png)|4|23|Volle Regel, U, Existenzzeit je Start und lokaler Defekt stimmen überein. Zwei Unterschiede sind übersetzte Textbestandteile.|
|[R45](v01b/pair2.png)|3|10|Lemma 2 zeigt in beiden Fassungen zwei simultane Kongruenzen. Die Stelle u hat Tiefe zwei nur wenn sie im Abschnitt vorkommt.|
|[R49](v01b/pair3.png)|2|5|Die strikte Grenze 3NK+Q und die beiden Phasenraster unterscheiden q=665 von q=k mit Teilerfremdheit.|
|[R50](v01b/pair4.png)|2|6|Das Beispiel mit R=1213, sechs erreichbaren Werten und Abstand 288 ist in beiden Ausschnitten gleich. Ein Formelblock wechselt den Index Rest zu tail.|
|[R51](v01b/pair5.png)|2|9|Satz 2 hat denselben Boden 4000000 und strikte Streuung. Die rote Linie im endlichen Beispiel bezeichnet die Forderung, keinen realen Treffer.|

Damit ist für die fünf textlich unterschiedlichen abgesetzten Blöcke keine mathematische Änderung festgestellt. Die Seitenverschiebungen im zweisprachigen Satz machen eine rein zeilennummerngleiche Zuordnung unzuverlässig. [Protokoll](v01b/papers.json).

## Öffentliche Darstellung

Die direkte Abfrage von [GitHub Pages](https://clickybunty.github.io/Collatz/) ergab den Titel The Paradox of One / Das Paradoxon der Eins und einen Rücknahmehinweis. Der Suchindex lieferte zusätzlich eine ältere Titelansicht. Die direkt geladene Fassung ist für den Prüfzeitpunkt maßgeblich. README:26,132–145 und FORSCHUNGSSTATUS:183 behandeln die Altbehauptung als zurückgenommen. Ein PDF-Direktlink zeigt diesen Kontext nicht. Empfehlung für die Linkumgebung in beiden Sprachen in ERRATA. Keine Originaldatei wurde umgeschrieben.
