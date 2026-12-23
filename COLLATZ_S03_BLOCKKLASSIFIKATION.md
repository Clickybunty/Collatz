# S03 · Kurze kontrahierende Blöcke bei beliebigen Tiefen

**Satz mit endlichem Rechenschritt.** Besitzt ein zyklisches Wort eine Zerlegung in strikt kontrahierende Abschnitte von je 1 bis 10 Schritten, so gilt q≥11 außer bei Rotationen und Potenzen der folgenden primitiven Wörter.

q | primitive Wörter
---|---
1 | (2)
5 | (3), (1,1,3), (1,2,2)
7 | (1,3)

Die Aussage schränkt weder die Gesamtzahl der Schritte noch die einzelnen Tiefen ein. Sie folgt aus der folgenden Reduktion und der vollständigen endlichen Prüfung in bounded.py. Die Ausnahmen haben unmittelbar aus B und D die angegebenen Nenner und sind selbst kontrahierende Blöcke.

## Unabhängige Höhe

Für Länge n, Summe A gilt Sᵢ≤A−n+i für i≥1. Alle oberen Schranken werden gleichzeitig erreicht, wenn man den Überschuss in die erste Tiefe legt. Der größte Fixpunkt ist daher

    [3^(n−1)+2^(A−n+1)(3^(n−1)−2^(n−1))] / (2^A−3^n).

Als Funktion von 2ᴬ ist dieser Quotient im positiven Bereich strikt fallend (durch Kreuzmultiplikation). Man setzt A gleich der Bitlänge von 3ⁿ. Das Maximum der zehn rationalen Werte ist 2473571/6487 bei n=10. Durch die zyklische Hülle in UNENDLICHE_FAMILIEN liegen alle Blockränder höchstens so hoch. Das gilt auch bei nur einem Block.

## Zwei endliche Graphen

Schreibe x=Bᵢ/g. Für q=1,5,7 ist x ungerade und teilerfremd zu 3q. Von jedem dieser x bis zur jeweiligen Grenze 381,1906,2669 wird der erste Wiedereintritt unter dieselbe Schranke innerhalb von zehn ungeraden Schritten gespeichert. Die Tiefe ist exakt v₂(3x+q). Auf einem gesuchten Umlauf kann es von keinem niedrigen Zustand länger dauern, denn spätestens am folgenden Blockrand ist die Grenze erfüllt. Deshalb muss der Umlauf einen gerichteten Kreis im partiellen Erstwiederkehrgraphen erzeugen. Das Aneinanderlesen der Kantentiefen ergibt die primitive Folge bis Rotation, da der erste wiederholte niedrige Zustand die Rückkehr bestimmt.

Die Gegenprüfung verfolgt alle ungeraden zulässigen Zustände direkt bis zum Verlassen einer größeren Box oder Wiederholung. Aus x′+q≤3(x+q)/2 folgt als sichere Obergrenze für sämtliche Zwischenzustände floor((Grenze+q)3¹⁰/2¹⁰). Hier werden die Zweierfaktoren durch einzelne Halbierungen entfernt.

In beiden Listen prüft ein dritter Graph auf den Positionen des jeweiligen zyklischen Wortes alle kontrahierenden Abschnitte der Längen 1 bis 10 als gerichtete Kanten. Wiederholtes Entfernen von Stellen ohne verbleibenden Ausgang lässt genau dann einen nichtleeren Rest, wenn es einen gerichteten Kreis gibt. Ein solcher Kreis kann mehrere Umläufe abdecken. Diese Lockerung ist für den Ausschluss sicher. Die fünf Überlebenden besitzen sogar jeweils eine Zerlegung innerhalb einer Periode. Zwei weitere 17er-Wörter für q=5 im ersten Graphen scheitern an dieser Prüfung. Die beiden gefilterten Listen werden exakt verglichen. Daten in bounded.json, Feld qualified.

## Weitere, unabhängige Schnittprüfung

cuts.py prüft für alle 687 kontrahierenden Wörter über {1,2} der Länge 1 bis 10 jeweils zwei verschiedene Typen mit gemeinsamer Fixpunkthülle. Bei jedem gemischten zyklischen Produkt treten beide Übergänge auf. Die CRT-Prüfung aus FEHLENDES_LEMMA findet für 235596 von 235641 Paaren an beiden Übergängen leere Schnitte für q=1. Genau die 45 Paare zweier reiner Zweierblöcke lassen beide Übergänge zu. Die Daten in cuts.csv geben pro Richtung 1 für leer an. Dieses zweite Ergebnis verwendet keine Rückkehrgraphen. Beide Rechnungen sind extern verifiziert, eine internationale Priorität ist ungeklärt.
