# Exakte Kontrollen

## Abstieg mit fester Breite

[height.py](v01b/height.py) verwendet keine Ausgaben des adaptiven V01-Baums. Für die verkürzte Abbildung S und n=r+2^20 q ist nach 20 Schritten der Wert y+p q mit y=S^20(r), p=3^j und j der Zahl ungerader Eingaben des Präfixes. Nach i Schritten ist die Differenz zum Vertreter 2^(20−i)3^j q. Solange i<20 ist sie gerade, womit die gleiche nächste Operation gesichert ist. Zusätzlich wird q=1 je Klasse kontrolliert.

Bei H=1500000000, r=3,7,…,2^20−1 liegt q zwischen null und floor((H−1−r)/2^20). Die Differenz zum Start ist affin. Liegen beide Endwerte strikt unter null, ist die ganze Klasse entschieden. Sonst wird für jedes q ab Zeit 20 bis zum ersten dort festgestellten Abstieg fortgesetzt. Ein früherer, inzwischen verlassener Abstieg würde nur zusätzliche Arbeit kosten. Das Limit 5000 bricht mit Fehler ab, es wird nie als Erfolg gezählt.

284872128 Starts wurden gemeinsam und 90127872 einzeln behandelt. Jede Zahl 3 modulo vier unter H kommt genau einmal vor. Die maximale im zweiten Teil verbrauchte Zeit einschließlich Präfix war 398. Die größte dort vor einem Schritt erfasste Zahl war 3562942561397226080. Das ist keine Obergrenze aller klassischen Zwischenwerte. Python-Ganzzahlen wachsen bedarfsgerecht. Gerade Starts fallen sofort. Für 4k+1 mit k>0 ist S²=3k+1 kleiner. Start 1 erfüllt das Ziel zur Zeit null. Starke Induktion über den Startwert liefert die universelle Aussage auf dem endlichen Intervall. Der identische Endwertbereich beider Verfahren stützt die Berechnung, nicht die unendliche Fortsetzung.

## V01-05 und eigenständige Minimalitätsprüfung

Bei k=5,A=8 zählt das Original nach dem positiven Resttest 7426771 Aufrufe. v01/count.py berechnet davor 13046834, davon 5620063 sofort zurückgewiesen. Der unabhängige Test [controls.py](v01b/controls.py) ändert den Suchraum bewusst. Er behält sogar Vielfache von drei, beginnt bei drei und arbeitet mit Faktoren 3+1/x statt 1+1/(3x). Für eine streng steigende Liste positiver ungerader Quellen >1 gilt Produktgleichheit genau bei ∏(3+1/x)=2^A. Die Zweierbewertung beider Seiten nach Beseitigung der ungeraden Nenner erzwingt A als wirkliche Summe der Tiefen. Es genügen k≤A<2k und 2^A>3^k.

Restziel p/q, m freie Plätze. Wenn p≤3^m q ist keine Vervollständigung möglich. Sonst ist q(3z+1)^m≥p z^m notwendig, die linke relative Seite fällt mit z gegen 3^m. Verdoppeln bis zur ersten sicheren Überschreitung und dann ganzzahlige Bisektion finden die letzte erlaubte Grenze. Die nächste Untergrenze z+2 erzwingt Verschiedenheit ohne Permutationsduplikate. Bei m=1 ist nur q/(p−3q) möglich. Danach werden Summe und Produkt der wirklichen Bilder geprüft. Diese Variante zählt für (5,8) 39343304 letzte Aufrufe, weil der Dreierfilter fehlt. Die Menge der Lösungen ist identisch. Für 1≤k≤5 sind genau X5a und X5b erfolgreich. Das beweist Minimalität der Kardinalität in dieser Klasse, weder für Multimengen noch für minimale Transportkosten.

## Messdaten von 2025

Für jede der 29806 verschiedenen Quellen in filtered_collatz_results.csv wurde die volle Bahn bis eins einschließlich des Abstands zu allen besuchten Werten verglichen. Für die spätere kleine Periode wurde zusätzlich der Abstand zu 4 geprüft. Alle gespeicherten nächsten Werte waren tatsächliche Treffer. 29788 Treffer haben Schrittzahlen 53 und 83. Sieben Werte unterschreiten die behauptete Grenze. Minimum 2/4617. Die Auswahl der CSV ist keine vollständige Population aller Starts unter 50 Millionen.
