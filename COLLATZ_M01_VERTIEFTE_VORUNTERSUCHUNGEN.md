# Fünf Prüfungen mit These und Gegenprobe

Die Kürzel M1–M5 bezeichnen Teilresultate dieses Berichts. Für alle Gittertests sind X und Y gleich schwere endliche Multimengen. Die asymptotische Untersuchung M3 ist davon unabhängig.

## M1 · Das Produkt verschärft die Summenschranke

These und Beweis stehen in [Optimaltransport](COLLATZ_M01_OPTIMALTRANSPORT.md). Unter gleichem Produkt und gemeinsamer Reststütze in [a,b] mit 0<a<b erhöht sich der Faktor vor dem Betrag der Summendifferenz von eins auf $(a+b)/(b-a)$. Beim 17er erreicht man 732 statt 652, bei tatsächlichem W=1092. Der Test lässt sich auf alle endlichen Längen übertragen. Ein zulässiger enger Träger muss vorab nachgewiesen sein. Der Zehnerfall hat trotz nichtverschwindendem W die untere Grenze null. Erste Lücke einer universellen Anwendung ist ein erzwungener von null verschiedener Summenunterschied. Lean prüft den linearen Übergang nach den beiden Flächenungleichungen. Für das Integral genügt künftig eine endliche gewichtete Zellenfassung.

## M2 · Testfunktion nach Beseitigung zweier erhaltener Größen

Bei gleichem Produkt und gleicher Summe bringt der Test mit $x^2$ zunächst die Lipschitz-Konstante 2b. Nach Zentrierung mit x genügt b−a. Nach weiterer Subtraktion eines geeigneten Vielfachen von ln x genügt $(\sqrt b-\sqrt a)^2$. Der Beweis über $t+ab/t$ gilt unabhängig von der Anzahl der Punkte. Beim 10er beträgt die Grenze mit bloßer Zentrierung $150912/696$, nach Gitterrundung 218, mit beiden Erhaltungen 298. Die freie Prouhet-Konstruktion mit h=3 löscht auch den Zähler dieses Tests. Es fehlt ein unabweisbarer Momentenunterschied bei echten Kanten. Für Lean ist eine rationale Majorante des Koeffizienten mit ganzzahliger Quadratkontrolle günstiger als eine Optimierung über Funktionen.

## M3 · Höhenbeschränkte Wortvielfalt

Unter Injektivität der T-Bahn liefern alle Starts unter $2^L$ verschiedene Paritätsblöcke. Der [Beweis](COLLATZ_M01_DETERMINISTISCHE_MUSTER.md) gibt bei subexponentieller Flucht $p(L)/L\to\infty$. Für die Längen 1 bis 11 prüft das Programm sämtliche $2^L$ Startklassen je Länge. Der periodische Start eins widerlegt die Anwendung ohne Injektivität. Das frühere einzelne Wiederholungsverbot wird zu einer gesamten Komplexitätsbedingung. Die Klasse gleichlanger Substitutionen ist im subexponentiellen Zweig ausgeschlossen. Hochkomplexe berechenbare Wörter und Flucht mit positiver oberer Exponentialrate sind die erste verbleibende Lücke. Lean prüft den endlichen Kern. Die Grenzwerte und Automatenschranke sind Papierargumente.

## M4 · Oszillationssperre

Bei gleicher Masse, gleichem Produkt und gleichen Momenten eins bis r gibt es nur die Nulltreppe oder mindestens r+1 Vorzeichenwechsel. Das [trennende Polynom](COLLATZ_M01_POLYNOME_UND_MOMENTE.md) erzeugt unter jeder zu kleinen Wechselzahl ein Integral mit festem Vorzeichen. Beim 10er sind zwei Wechsel tatsächlich nötig und vorhanden. Der 17er hat fünf. Damit versagt der Versuch, die Wechselzahl allein aus den echten Einzelkanten auf eins zu beschränken. Die nächste Teilfrage ist, ob ein vorgegebenes Endpaar eine bestimmte Folge von Vorzeichenbereichen verbietet. Erforderlich ist zugleich ein nichtleerer Defekt. Im endlichen Fall könnte Lean die Variation einer Liste von Vorzeichen und die diskrete Summation gegen ein trennendes Gewicht prüfen. Keine globale Wechselgrenze bewiesen.

## M5 · Ein robuster Test für mehrere mögliche Wege

Fixiere eine nichtleere endliche Menge zulässiger offener Auswahlen, einschließlich aller möglichen geschlossenen Kandidaten des Asts. Für feste Schwellen $t_1,\ldots,t_s$ sei $v(P)=(D_P(t_j))_j$. Dann existiert ein rationaler Preisvektor c mit $c\cdot v(P)\ge1$ für alle P genau dann, wenn null außerhalb der konvexen Hülle der Vektoren liegt.

**Beweis.** Die Vorwärtsrichtung folgt durch Mittelung. Für die Rückrichtung wähle den Punkt minimaler euklidischer Norm z in der kompakten Hülle. Bei Abstand zu null ist z ungleich null. Die Ableitung des Normquadrats auf jeder Strecke von z zu v zeigt $z\cdot v\ge\|z\|^2$. Wegen der endlichen Liste bleibt die Positivität bei hinreichend genauer rationaler Approximation erhalten. Skalieren gibt die Behauptung. Bei nur einer Schwelle entspricht dies einer einheitlich gerichteten Verletzung. Als Lipschitz-Test auf dem ganzen Zahlengitter kann eine endliche Linearkombination von Schwellen durch ihre maximale benachbarte Differenz normiert werden.

**Strikte Trennung bei gleichen Daten.** Erlaubt seien als Alternativen die wirklichen Einzelkanten $7\to11$ oder $19\to29$. Kein einzelnes t wird von beiden überquert. Bei 7 und 19 sind die Schnittvektoren (1,0) und (0,1). c=(1,1) trennt. Diese Spielzeugliste wird ebenfalls durch den bloßen Summenvergleich erledigt. Der Zugewinn ist nur gegenüber einem einzigen gemeinsamen Schnitt beansprucht.

**Antithese.** Bei Schwelle 7 liefern $7\to11$ und $13\to5$ die Vektoren +1 und −1. Kein gemeinsamer Preis trennt, obwohl kein Weg die Schwelle erhält. Sogar bei vollständigen Höhenrastern kann die konvexe Relaxation künstliche Mischungen freier Transportlisten zulassen, etwa zwei gegensinnig vertauschte freie Paare. Für vollständige **echte** Kanten ist der Fall anders. Ein konvexer Nullfluss auf allen Schwellen erzeugt eine invariante positive Masse auf dem endlichen vereinigten Träger, somit mindestens einen echten Zyklus, aber nicht unbedingt eine vorgelegte primitive Auswahl. Das setzt genau denselben deterministischen Operator auf allen Kanten voraus.

Gegenüber dem R51-Vorschlag präzisiert M5, wann ein gemeinsamer Preis überhaupt existieren kann. Eine universelle Vorhersage weniger wirksamer Schwellen fehlt. Der rationale Zertifikatscheck durch Multiplikation und Summation ist in Lean erheblich einfacher als der Trennungssatz. Für eine adaptive Verzweigung ist zu sichern, dass keine zulässige Auswahl verloren geht.
