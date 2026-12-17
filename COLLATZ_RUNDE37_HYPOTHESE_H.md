# H · Endliche Prüfung für 2 bis 50

Es gilt unverändert die [Definition mit allen Quantoren aus Runde 36](COLLATZ_RUNDE36_HYPOTHESE_H.md). H fordert eine leere bereinigte Liste oder einen zulässigen Abschnitt ohne injektive Nullbelegung. Hier reichen Abschnitte von höchstens drei Kanten. Bei k<8 und h=0 sind die Anker N. Das Prüfen einer Einzelkante ist für alle k≥2 zulässig. Da der erste Nachfolger mindestens N+2 sein muss, bleibt nur Tiefe eins, also N gleich 3 modulo 4. Nach Dreierfreiheit beginnt die Suche bei 7. Bei h>0 gilt dies schon im exakten Präfix. Eine natürliche obere Grenze für A folgt aus $2^A\le(3+1/N)^k< (16/5)^k$ für N≥7. Der Test $(3N+1)^k\ge2^A N^k$ ist in N nach Division durch $N^k$ monoton. Die Schleifen in anchors und die unabhängige Kontrolle mit A<2k erfassen somit alle Eingaben. Auch nichtprimitive Wörter dürfen zum Ausschluss mitgeprüft werden.

## Wie die Prüfung H überdeckt

Angenommen, eine Eingabe umgeht H. Dann hat jede innere Kante ein exaktes Paar und jedes zulässige gleichartige Zweierfenster einen gemeinsamen exakten Weg. Die Endstücke selbst sind exakt. Jede wahre Listenwahl liegt in den Vorwärtshüllen aus dem ersten Endstück. Auch die hinteren exakten Stellen liegen in diesen Hüllen, sofern der reine Produkttest überlebt. Denn bei festen Enden p und z und innerer Summe S muss das Produkt der 23 inneren Faktoren bei 29, allgemein der k−2h Faktoren, den Wert $2^S z/p$ im Intervall enthalten. Andernfalls schließt ein reiner Preis alle Fixierungen aus. Damit liegen z und nach exakter Fortsetzung alle hinteren Werte in der Vorwärtshülle. Dieselbe Argumentation sichert die rückwärtige Prüfung bei p. Für die freien inneren Stellen gelten die V2-Hüllen direkt.

Der erste Durchgang lässt bei gleichen Schlüsseln sämtliche Vorgänger zu. Eine leere Schicht schließt damit auch den echten Fall aus. Fehlende Produktschnitte auf der Obermenge sind reine K6-Preise. Ein fester Suffix wird nur aus exakten ganzzahligen Rückwärtsschritten mit verschiedenen, dreierfreien Randwerten gebildet. Die genaueren [M2-Intervalle](COLLATZ_RUNDE37_M2_PRODUKTSCHNITT.md) schließen weitere Zweige aus. M3 prüft gemeinsame Belegung durch zwei lineare Kongruenzen für den Mittelwert. Bei einer Rückwärtsverzweigung dürfen die anderen Kanten weiterhin andere Zeugen wählen.

## Tabelle 29

Die [alte Rechnung](research/round36/dynamic.json) wird durch memory37.py vollständig reproduziert. Das unabhängige pruefe_h36.py meldet bis 41 wieder 471 Eingaben und 1236045 Rückwärtszweige. Bei 29 bleiben von 66 Eingaben 33 vordere Endstücke, neun grob unterstützte Fälle und ein mehrdeutiger Anker. [M1](COLLATZ_RUNDE37_M1_GEDAECHTNIS.md) löst ihn auf.

Die zusätzliche [Lean-Tabelle](formal/lean/CollatzFormal/HTable37.lean) hat einen anderen Beweisweg. allRows begrenzt N auf 7,11,…,383 und A auf 46 oder 47. rows prüft alle 190 Zellen samt Eingangstests. Der Tiefenzähler hat 48 Schritte, größer als die Gesamtsumme. dead verzweigt für jeden möglichen Quellwert nach seinem exakten Bild y. Bei neuer Tiefe b sind sämtliche anderen Werte derselben Stelle in der Klasse von y modulo $6\cdot2^b$, weil auch die Eingangstiefe fest ist. Diese Liste wird **vollständig neu geöffnet**. Sie erhält wechselnde Zeugen. Bei gleicher vorheriger Tiefe muss zusätzlich eine gemeinsame Zweierverbindung existieren. Nicht ausreichendes Tiefenbudget und leere Intervalle scheiden aus. Rekursionstiefe null gibt ausdrücklich keinen Ausschluss.

Zuerst werden bis zu 18 Übergänge ohne hintere Hülle geprüft. Sonst enumeriert back alle drei hinteren Tiefen, lässt mindestens 23 Tiefeneinheiten im Inneren und prüft das obige Produktband. Der zweite Aufruf prüft bis zu 22 Übergänge ab Stelle 3. Frühzeitiger Stillstand genügt. Die letzte innere Kante muss dafür nicht rekonstruiert werden. controls belegt am kritischen Anker, dass die erste Prüfung offen bleibt, während die Verankerung (3893,32 innere Tiefeneinheiten) schließt. Die Korrektheitsargumentation vom H-Modell zu diesem Programm ist hier mathematisch gegeben. Die boolesche Tabelle, die Parametergrenzen und zusätzlich der direkte Cycle-Ausschluss sind maschinengeprüft.

## Pilot mit einem Python-Thread

|k|Eingaben|Vorwärtszustände|gezählte Übergänge|ms|Spitze in Byte|
|---|---:|---:|---:|---:|---:|
|42|10|5052|30404|1024|3423840|
|43|7|0|0|0|2072|
|44|16|14784|89848|3107|4214904|
|45|8|6572|42613|1484|4630728|
|46|44|46126|480695|22263|13196935|
|47|10|7735|52578|1843|5561800|
|48|7|0|0|0|2072|
|49|14|17883|127171|4505|6648396|
|50|8|9683|70505|2503|7235704|

[Referenzlauf](research/round37/pilot.json). tick zählt vorwärts angebotene Gitterübergänge, besuchte rückwärtige Suffixknoten, erneute V2-Kantenprüfungen und Rückwärtsschnitte. Interne Schleifen über Zahlen, Schlüsselvergleiche und nachgelagerte Zertifikatsprüfung sind keine zusätzlichen Graphübergänge dieser Messung. Je k und Lauf gelten eine Million und 1800 Sekunden, bei Abbruch würde pending den ganzen angefangenen Anker und alle folgenden zur Wiederaufnahme enthalten. Kein Abbruch. Die alte Dynamik wurde vorab ohne diesen Zähler zur Orientierung ausgeführt. Der gezählte Lauf wurde nach Korrektur einer doppelten Tiefenausgabe wiederholt. Die Grenzen sind je Lauf belegt, keine kumulative Ressourcenangabe über Entwicklung und Wiederholungen.

Nur bei 46 bleiben 33 verschiedene primitive Wörter, 22 bei 31 und 11 bei 47. Die Prüfung bestätigte M3 auf den ursprünglichen Listen und ein Matching. Für jede Fixierung werden die übrigen **ursprünglichen** Listenextreme verwendet. Die beiden reinen Preise entfernen Werte, wenn das Restprodukt zu klein oder zu groß ist. Die übrigen Listen sind Obermengen von Y. Zehn Fälle verlieren eine Kante, acht eine Zweierbelegung und 15 eine Dreierbelegung. Die erste unlösbare Zeile genügt, kein Kandidat erfordert M4. [rest37.py](rest37.py) löst mit ganzzahliger Elimination. [verify37.py](verify37.py) baut alle 33 Fälle separat auf und prüft die ausgewählten Abschnitte mit 3386 Tupeln direkt. Das zweite Programm kontrolliert die Restzertifikate und Ankerzahlen, es wiederholt nicht den gesamten Suchgraphen oberhalb 41 unabhängig. H bleibt für unbeschränkte Längen offen.
