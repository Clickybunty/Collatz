# Gemeinsame Überdeckung

Für N>1 sind auf Modul 36 die geraden Reste durch A, die ungeraden Reste 1,5,9,13,17,21,25,29,33 durch B, zusätzlich 11,23,35 durch C und 31 durch D ausgeschlossen. BC trifft 5,17,29 und BD trifft 13. Übrig bleiben **3,7,15,19,27**. Somit 31/36 = 86,111… %.

Auf Modul 144 besteht die disjunkte Aufteilung nach allen zutreffenden Regeln aus

|genau diese Regeln|Anzahl|Reste bei Mehrfachtreffern|
|---|---:|---|
|A|72||
|B|20||
|C|9||
|D|3||
|E|5||
|BC|12|5+12j für 0≤j<12|
|BD|4|13,49,85,121|
|CE|3|35,83,131|
|DE|1|67|
|keine|15|7,15,27,39,43,55,63,75,79,87,91,111,123,127,135|

E erfasst neun Reste. Nur 3,19,51,99,115 sind neu. In Reihenfolge A bis E betragen die Zuwächse 72,36,12,4,5. Es gibt keine Dreifachtreffer und keine vollständig redundante Regel. Das ergibt **129/144 = 89,58333… %**. [Vollständige Listen](research/round43/results.json) und [Lean-Zählung](formal/lean/CollatzFormal/Elimination43.lean).

## Erweiterung der stärkeren Rechnung

Ausgangspunkt ist [Runde 42](COLLATZ_RUNDE42_BIDIREKTIONAL.md) für ungerade n≥7000. Gemeinsamer Modul jetzt 2^12·3^7=8 957 952. Jede alte Klasse besitzt genau zwölf Hebungen. Die Zeilen zeigen den ersten erfolgreichen Test bei i,b≤6, die Spalten bei i,b≤7. Zuerst wird direkter Abstieg geprüft, dann rein invers, dann seitlich.

|alt / neu|direkt|invers|seitlich|offen|
|---|---:|---:|---:|---:|
|direkt|3 919 104|0|0|0|
|invers|30 150|227 130|0|0|
|seitlich|11 820|336|49 308|0|
|offen|23 640|1 472|27 772|188 244|
|Summe|3 984 714|228 938|77 080|188 244|

Die alten 20 094 von 373 248 offenen Klassen werden zu 241 128 Hebungen. **52 884 echte zusätzliche Ausschlüsse** ergeben sich nur aus der letzten Datenzeile. Im neuen Fenster verbleiben von 4 478 976 ungeraden Klassen in den Resten 0,3,6,7,1 modulo 9 jeweils 39 366, 38 880, 38 394, 38 718, 32 886. Die Verteilung nach einzelnen Zeugenpaaren ist in results.json hinterlegt.

## Vollständigkeit des endlichen Fensters

1. Ohne Abstieg bis j ist 2^A ≤ (3+1/n)^j. Für j=1…7 prüft [research43.py](research43.py) durch ganzzahlige Potenzen, dass die rechte Seite ab H=7000 unter der nächsten Zweierpotenz über 3^j bleibt. Umgekehrt bedeutet 2^A<3^j strikten Anstieg relativ zum Start. Die maximale Summe ist elf.
2. Für y≥n und z<n folgt aus 2^S y=3^b z+B und B/2^S≤(3/2)^b−1 die Grenze 2^S<3^b n/(n+1−(3/2)^b). Der rechte Ausdruck fällt für b≥1. Die nächste Zweierpotenz ist bereits bei H ausgeschlossen. Alle positiven Kompositionen bis zur resultierenden Summengrenze werden erfasst.
3. Der Generator prüft für jedes kompatible Paar den affinen Vergleich am unteren Rand und die Steigungsrichtung. Damit gelten die Treffer oder Fehlschläge auf der gesamten Klasse. Die binären Präfixklassen sind disjunkt durch Determinismus. Die ternären Informationen verlangen höchstens sieben Stellen.
4. [verify43.py](verify43.py) berechnet unabhängig die beiden Fenster an einem vollen ungeraden Vertreterbereich. Rückwärts gilt p+1≥2(y+1)/3. Falls dies auch nach allen verbleibenden Schritten kein z<n erlaubt, entfallen der Ast und alle größeren Geschwister. Die Rechnung bestätigt die Kreuztabelle und die offenen Reste. Die Fortsetzung auf unendliche Progressionen beruht auf Schritt 1–3.

Kleine Starts unter H sind von dieser Tabelle ausgenommen. Die elementaren Beweise gelten weiterhin. Weder H noch ein offener Tabellenrest ist eine Aussage über das tatsächliche Minimum von F.
