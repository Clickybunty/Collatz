# S03 · Vollständige Klasse (17,27)

Die 16 Schnitte in 26 Lücken liefern 5 311 735 Wörter. Jede nichttriviale Wiederholungszahl müsste 17 und 27 teilen. Also genau 312 455 Klassen. small.py prüft Positivität, Summe, Länge, hexadezimale kanonische Rotation und Eindeutigkeit aller Vertreter in s02/classes.csv. Der Anzahlvergleich beweist Vollständigkeit ohne Zusatzbedingung an die Höhen.

Maske P1 P5 T1 T5 Q1 Q5 | Anzahl
---|---:
111111 |312027
011111 |428

Jede positive Zelle wird durch erneute Auswertung des S02-Zeugen bestätigt. Für die 428 negativen P1-Zellen werden alle 136 Paare nochmals minimiert. Alle fallen durch P5. s03/matrix.csv speichert die Maske und je ein neues bzw. wiederverwendetes Paarzertifikat. Beide Vereinigungen treffen alle Klassen. Nur beim isolierten Paartest steigt die Zahl ausgeschlossener Klassen. Die Reihenfolge mit T1 oder Q1 zuerst lässt keinen Zusatzgewinn mehr zu. Die formale Korrektheit einer geprüften Liste deckt die externe Aufzählung noch nicht ab.
