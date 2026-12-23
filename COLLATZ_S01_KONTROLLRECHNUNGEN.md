# Exakte Daten und Suchgrenzen

|w|A|D|Bᵢ in Reihenfolge|Reste|g|q|Zustände|
|---|---:|---:|---|---|---:|---:|---|
|(2)|2|1|1|0|1|1|1|
|(2,2,2)|6|37|37,37,37|0,0,0|37|1|1,1,1|
|(1,3)|4|7|5,11|5,4|1|7|5/7,11/7|
|(1,1,3)|5|5|19,31,49|4,1,4|1|5|19/5,31/5,49/5|

Die gedrehten Wörter entstehen durch Abschneiden des ersten Buchstabens und Anhängen rechts. Bei (1,3) ist die zweite Markierung (3,1). Bei (1,1,3) sind es (1,3,1) und (3,1,1). In der zweiten Markierung ist B>D und σ=1. Daher wäre eins die bestmögliche universelle absolute Schranke, falls T3 stimmt.

## Enumeration

verify.py zerlegt jede Summe A in k positive Teile durch Wahl von k−1 Schnitten unter A−1 Lücken. Für 1≤k≤9 und k≤A≤2k ergibt das je k genau binom(2k,k) lineare Wörter. Keine Aussage über größere k. Für eine nichttriviale positive ganzzahlige Rückkehr ist A<2k notwendig, da jeder Faktor 3+1/x kleiner vier wäre. Die zusätzliche Randzeile A=2k dient als Kontrolle.

Gezählt wird die kleinste lexikographische Rotation. Das Gewicht pro Vertreter ist seine kleinste Periode. Die Gewichte summieren sich zur obigen Binomialzahl. Potenzen werden separat mit ihrer Grundperiode verglichen. counts.json enthält je Zeile k, lineare Wörter, Rotationsklassen, primitive Klassen, davon D>0, davon mindestens eine Markierung B>D, davon g>1. Gesamt 66196 Wörter, 7766 Klassen, 7716 primitive, 7364 positive primitive, 7363 mit irgendeiner Markierung über eins, 622 mit zusätzlicher Teilkürzung. Keine zusätzliche integrale Rückkehr. words.json enthält die primitiven Vertreter. Die beiden relativen Größen beziehen sich auf die gespeicherte Markierung. Alle Rotationen sind aus den Zählern rekonstruierbar.

## Große rationale Kontrollen

Mit k=47468, A=75235, Sᵢ=⌊iA/k⌋−δᵢ wurden dieselben drei Eingaben wie in tools47/models.py und tools48/models.py verwendet. Der neue Durchlauf berechnet den Rohzähler rekursiv und durchläuft die Kanten vorwärts. Die frühere R48-Kontrolle arbeitet rückwärts. large.json enthält die großen Zahlen als dezimale Ganzzahlen. Kein Import in Gleitkomma.

|δᵢ|⌊Minimum⌋|⌊Maximum⌋|g|q|
|---|---:|---:|---:|---|
|0|1044289613|2088548728|1|D|
|Indikator i=35|1044278632|2900284118|1|D|
|Indikator 13k≤100(iA mod k)≤54k|808216230|2350223666|7|D/7|

Der Digest umfasst jedes Bᵢ vor der Kante als vorzeichenlose Big-Endian-Zahl mit (A+64) div 8 Bytes. Die Tiefen sind die Differenzen der angegebenen Sᵢ. Da ggT(k,A)=1, sind die Wörter primitiv. Sie zeigen, wie wenig selbst hohe Minima die Integrität erzwingen. Es werden keine gesamten historischen Modellbestände als neu überprüft ausgegeben.

## Zusätzliche Kontrollmengen

verify.py prüft 23400 Determinantenfälle mit Blocklängen 1–4 und 1–3, Tiefen 1–3, Wiederholungen 1–5. blocks.py untersucht je zwei verschiedene Blöcke gleicher Länge l=2…5, Summe von der kleinsten mit 2^A>3^l bis 2l, in einer Orientierung und mit beiden Laufzahlen 1…4. 11733 Paare und 187728 Fälle. mosaic.py prüft 181048 geordnete Folgen von drei bis fünf Blöcken mit gleichem Anfangspaar und mindestens zwei Typen für (l,A)=(2,4),(3,5),(3,6),(4,7). Gewichtungen, rationale Zahlen und Differenzen sind exakt.

## Gegenprobe zur Schnittmethode

Sortiert man die ganzzahligen Anteile aller 47468 Zustände, betragen die kleinsten Nachbarabstände 15249, 15249 und 11802 in der obigen Reihenfolge. Diese Werte wurden durch Ganzzahldivision und Sortieren bestimmt (large.json, min_floor_gap). Wegen y−x>⌊y⌋−⌊x⌋−1 sind alle tatsächlichen Abstände größer als 11801. Der Ansatz |K|<2D scheitert damit bei jedem Schnitt dieser drei Wörter, obwohl q>1 gilt.

extra.py prüft für alle 7363 primitiven Klassen mit D>0 und einer Markierung über eins je einen Schnitt direkt nach Tiefe eins und insgesamt 55781 echte Schnitte ab der gewählten Eins. Geprüft werden beide Ausdrücke für K, der Mindestabstand 2g und für den Einzelschnitt der ggT. Drei weitere Familien werden bis m=256 kontrolliert, die fehlende Viertelung für n=5,9,13 durch alle zyklischen Startstellen. Die Formel für die kleinen relativen Reste wurde im Manuskriptentwurf von 5·3^n auf 2·3^n berichtigt. Maßgeblich ist B−D, wie auch der direkte Test in extra.py bestätigt.
