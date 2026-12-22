# P3 · Was bei 18 Schritten wirklich genügt

Bei b≥1 ist 2^S X_b=3^b X+B mit B>0. Daher 2^S>3^b/2 und S≥⌊log₂(3^b)⌋. Bei gleichem Wort gilt 2^S(Y_b−X_b)=3^b(Y−X). Teilerfremdheit liefert 2^S | Y−X. Die geraden Enddifferenzen liefern sogar 2^(S+1) | Y−X und Y_b−X_b≥2·3^b bei verschiedenen Starts. Schon 2^S≥N genügt wegen der offenen oberen Grenze. Die Bedingungen 3^b≥2N und mit voller Maske 3^b≥N genügen ebenfalls.

Der direkte Endtest lautet 2·3^b≥N. Er funktioniert bei b=19 mit S≥30, versagt aber für b=18, da 774840978 kleiner als beide Vergleichshöhen ist. Das widerlegt nur die konkrete Zahlenbegründung.

## Fünf Endschranken

Seien X',Y' die Endwerte gleicher Wörter mit X'<Y', b≥5 und N≥20000. Für jedes Suffix der Länge t=1,…,5 und f=⌊log₂ 3^t⌋ gilt bei Summe ≤f die Schranke X'/N≥3^t/2^f. Bei Summe ≥f+1 gilt Y'/N<(3+1/20000)^t/2^f≤3^t/2^f+1/1000. Sortiere die Schnitte

    1, 9/8, 81/64, 3/2, 27/16, 243/128, 2.

Die größte Lücke ist 15/64. Einschließlich Fehlertoleranz folgt 128(Y'−X')≤31N. Folglich reicht **31N<256·3^b**. Height47.fiveCuts und heightBound beweisen diese Variante. Sie gilt hier schon für b=17 und damit auch 18. Bei Gleichheit in diesem letzten Test wird keine Folgerung beansprucht.

|b|garantiertes u über G≤b+1|exakte obere Fensterzahl beider Testintervalle|
|---|---:|---:|
|31|1483|0 durch Präfix|
|19|2373|0|
|18|2498|1|
|17|2637|3|
|16|2792 durch Einzelprüfung G≤17|9|

Korrektur zur Tabelleninterpretation bei b=16 ergibt die Formel mit G≤17 genau ⌈47468/17⌉−1=2792. Die Kontrolle inverse.json zeigt pro Wort höchstens einen Start bei 16, aber noch zwei bei 15. Nur die Gitterabstände, nicht der jeweilige empirische Grenzwert, übertragen sich ohne neue Rechnung. Der Schritt 1483 auf 2373 gewinnt 890, rund 60 Prozent.
