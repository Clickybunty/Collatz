# Rechenwege und Vertrauensgrenzen

replay.json führt 39 Aufrufe im extrahierten Basisstand. Bei audit_44/checks fehlte der Git-Kontext. extra.py stellt ihn im temporären Arbeitsbaum bereit. extra.json enthält diesen erfolgreichen Wiederholungslauf und fünf weitere erfolgreiche Läufe. Gleichheit erzeugter JSON-Werte und Exitcode sind getrennt zu lesen. Die M01-Kontrollen wurden erneut aufgerufen. risks.csv markiert statische Fundstellen, keine bestätigten Fehler. Insbesondere wird aus dem Lauf einer Kontrollroutine nicht die erneute Ausführung aller darin besprochenen Programme gefolgert.

## Eigener Abstieg

Für S genügt es, 3 mod 4 zu behandeln. Positive gerade Werte fallen sofort, 1 mod 4 oberhalb eins nach zwei Schritten. Für r+mt, t≥0, führt der aktuelle Zweig auf y+pt. Am Anfang S²(3+4t)=8+9t. Bei y<r und p<m fällt die ganze Klasse. Sonst zerlege t in 2u oder 2u+1. p bleibt ungerade, die Parität bestimmt den nächsten Schritt und die neue Steigung p oder 3p. Beide Teilklassen sind disjunkt und vollständig. Bei m≥H gibt es höchstens einen Vertreter unter H. Dann wird bis zum strikten Abstieg direkt iteriert. Jeder Pfad endet im Protokoll ohne ausgelöste Abbruchsicherung.

H=1500000000 exklusiv. 375000000 Vertreter sind abgedeckt, davon 16513822 direkt nach der Zerlegung, maximale protokollierte Schrittlänge 398. Die größte im Einzelteil vor einem Schritt erfasste Zahl ist 3562942561397226080. Es gibt keine feste Wortbreite in diesen Python-Rechnungen. Starke Induktion liefert Erreichen der Eins für jeden positiven Start unter H. Ein Zusatzminimum kann dort nicht liegen. R47 coverage und replay liefern einen methodisch anderen Vergleich bis 1008755705. Der Zusatzbereich ist nicht unabhängig vollständig doppelt berechnet.

## Falsche Null

Bei n=2^73−1 gilt 0<1/(3n+1)<ln(1+1/(3n))<1/(3n). Trotzdem wird 1+1/(3n) zu 1 gerundet, n und n+2 haben dieselbe binary64-Darstellung und 2^(−1075) rundet zu null. Für A=123139092617126647266, k=77692117359936589403 ergibt die Maschine A ln2−k ln3=0. Mit z=(n−1)/(n+1) für n=2,3 liefert die Summe der ersten 120 Terme 2z^(2j+1)/(2j+1) eine Untergrenze und 2z^241/(241(1−z²)) eine Restschranke. Beide rationalen Grenzen für den mit 10^40 skalierten Unterschied liegen strikt zwischen 34044390980673233025 und dessen Nachfolger. Diese Kontrollfälle belegen den Fehler naiver Entscheidungen. Sie belegen für sich keine falsche historische Satzentscheidung. Für D dient −expm1(−ln(n)/n) allenfalls zur Anzeige.
