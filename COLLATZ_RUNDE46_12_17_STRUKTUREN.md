# P3 · Endliche und zyklische Folgen elementarer Abstände

Bezeichne (12,19) mit A₁ und (17,27) mit B₁, in bounds.json kurz A und B. L=1 ist äquivalent zu einem dieser Paare. Wären alle Abstände elementar, wären ihre Anzahlen P=27k−17A und Q=12A−19k. Die vollständige Produktprüfung verlangt 3^k<2^A≤R^k mit R=60001/20000. Reine A₁ steigen, reine B₁ sinken strikt. Vier A₁ überschreiten wegen 20·3^48>21·2^76 das Band. Zwei B₁ oder B₁A₁B₁ unterschreiten es wegen 21R^34<20·2^54 und 21R^46<20·2^73. Zwischen zwei B₁ bleiben zunächst zwei bis drei A₁.

## Der entscheidende Konflikt

Für beliebige Bandenden bei gesamtem L=4 bleiben d=48+5q, S=76+8q. q=0 scheitert wie vier A₁. Für q≥2 folgt 21R^58<20·2^92 und R^5<2^8. Also exakt q=1 und (53,84). Insbesondere wächst der Endwert strikt um mindestens den Faktor G=3^53/2^84>1. Plus eins verstärkt diese Richtung. Der Abschnitt kann über mehrere Perioden gehen.

Jeder Viererblock elementarer Abstände enthält genau ein B₁. Überlappung erzwingt Wiederholung nach vier Stellen und zyklisch P=3Q. Das verletzt 3^k<2^A. Gleichwertig überschreiten vier Nachfolger des größten Besuchs diesen größten Wert. Damit sind sämtliche zyklischen Verkettungen ausgeschlossen, einschließlich m<4. Dieser Konflikt liegt schon vor der Prüfung einzelner Wortmasken. Beispiel für den Zusatzgewinn gegenüber dem Produktintervall bei N=20000 sind P=17,Q=6 mit (k,A)=(306,485). Die Produktgrenzen allein lassen das Paar zu. Keine zyklische Reihenfolge besteht den Bandtest.

## Höchstens 21 am Stück

In 22 aufeinanderfolgenden elementaren Abständen prüfe die vier Teilstücke der Länge 19. Jedes umfasst vier vollständige Viererblöcke und drei weitere Buchstaben. Bei drei A₁ wäre d=248,S=393, doch 20·3^248>21·2^393. Die vier möglichen Phasen enthalten zwingend einmal diese drei A₁. Widerspruch. Formal verwendet no22 die äquivalente Summe der vier überlappenden Dreierlängen, die mindestens 164 und zugleich 159 sein müsste.

Die erschöpfende Rekursion runs verwirft bei jedem Anhängen alle neuen Suffixe mit verletzter Produktgrenze. Jedes längere Wort enthält sein kürzeres Präfix, der Abbruch ist bewiesen. 76 Wörter einschließlich leer bestehen diese notwendigen Tests, ein einziges erreicht 21. Das besagt keine maximale realisierte Länge. Für jedes solche Wort entscheidet die affine Prüfung des konkreten Tiefenworts samt Zwischenwerten die lokale Realisierung. Ein endliches Tiefenwort allein hat immer positive ganzzahlige Vertreter, da sein binärer Rest realisierbar ist.

## Positive Überschüsse

Bei h nicht elementaren Abständen ist h≤E. Auf dem Kreis trennen sie höchstens h Läufe mit je höchstens 21 elementaren Abständen, daher m≤22h≤22E und 23E≥T. Für jeden einzelnen längeren Abstand gilt sogar L−1≤E−ceil(m/22)+1. Aus R^200<2^317 folgt T>3k/40. Der 665-Satz verschärft die relative Grenze weiter. Längere Abstände können den Anstieg zurücksetzen. Eine Induktion, die sie durch elementare Abstände mit neuen Bandbesuchen ersetzt, würde die Existenz dieser Besuche voraussetzen.
