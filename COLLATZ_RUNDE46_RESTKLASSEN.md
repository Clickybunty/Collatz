# P1 · Das Quadrat Fⱼ für Komponentenminima

Fⱼ bedeutet, dass es keine ungerade Quelle 0<z<n mit U^b(z)=U^i(n), 0≤i,b≤j gibt. Für n≥7000 arbeitet cells.py mit D=2^bit(3^j), T=3^j. Alle Dateien in research/round46. Die korrespondierenden Quadrate sind im adaptiven Fenster mit I=R=j enthalten.

|j|D|T|Wörter ohne Abstieg|offene Wörter|binäre Reste|nichtleere Profilgrößen|offene Zellen|davon 3∣n|
|---|---|---|---|---|---|---|---|---|
|7|4096|2187|85|46|162|1141,1168|188244|116640|
|8|8192|6561|173|101|260|3396,3477|895110|553470|
|9|32768|19683|476|242|855|10079,10160,10403|8756541|5410071|

## Beweis der Zellenkonstanz

Beim ersten Abstiegstest waren alle vorigen Quellen ≥n. Für h≤j gilt (3+1/7000)^h<2^bit(3^h), daher ist eine Präfixsumme ≥bit(3^h) genau beim ersten solchen Ereignis ein Abstieg. Kleinere Summen garantieren Wachstum gegenüber n. Damit sind b=0 und alle direkten Ausfälle erfasst. Bei kleinerer Konkurrenzquelle genügt die Suche über Summen s<bit(3^b), denn das Endbild ist höchstens 3^b z/2^s+(3/2)^b−1. Die zweite Potenzprüfung im Skript macht dies bei größerem s strikt kleiner als n. Dies beschränkt keine einzelne Tiefe willkürlich.

Sei 2^a y=3^i n+c, 2^s y=3^b z+t. Dann Qz=Pn+e mit P=2^s3^i, Q=2^a3^b, e=2^s c−2^a t. Die Zweierbedingung ist automatisch erfüllt. Nach Kürzen von 3^min(i,b) bleibt höchstens eine Startklasse modulo 3^max(b−i,0), sofern der konstante Term teilbar ist. Ganzzahligkeit des Rückstarts erzwingt schrittweise alle Zwischenkongruenzen modulo 3, denn alle Zweier sind Einheiten. Rückrechnung aus dem positiven ungeraden Ende gibt positive ungerade Quellen. Die Vergleiche bei 7000 und das Vorzeichen von P−Q entscheiden 0<z<n auf dem ganzen Strahl. Dies umfasst i=0 und b=i.

Fj.json ordnet jedem Wort die binären Reste und einen Index in profiles zu. witnesses enthält sukzessiv wirksame Paare. independent.py prüft pro Wort und ternärer Spalte mit echten Rückbäumen, anschließend alle binären Hebungen und jede F7-Kindmaske. Die inverse Folge steigt über x↦4x+1. Nach r verbleibenden Schritten ist ein kleiner Start nur möglich, wenn (x+1)2^r≤n3^r. Dieser Abbruch lässt beliebige Tiefen zu.

## Ursache und Gegenprobe

Unter den offenen Wörtern hat F7 147168 Zellen mit 11 und 41076 mit 12. Gegenüber dem größten Profil fehlt bei 12 genau 60 mod 81. In F8 fehlt dieselbe Klasse bei 12 und 112. In F9 fehlt sie bei 12,112,1112 und zusätzlich fehlen bei 12 die Reste 45,159,330 mod 729. Für das Präfix 121 sind die jeweiligen Konkurrenzwörter 111122113, 111212113, 112112113. Damit scheitert die permanente Zweiprofilhypothese.

**Unendliche Ausschlussfamilie.** Sei n=162t+141, t≥0. Dann z=128t+111<n und vier Schritte 1112 liefern 2n+1 über 192t+167, 288t+251, 432t+377. Bei Tiefe eins transportiert U die Relation x↦2x+1. Bei Tiefe zwei wird das Vergleichsbild 4U(x)+1, das im nächsten Schritt dasselbe Bild wie U(x) hat. Also genügen h anfängliche Einsen gefolgt von genau einer Tiefe zwei an der nächsten Position für i=h+2,b=h+6. CRT gibt für jedes h unendlich viele Starts. Der Mechanismus erklärt die Verschiebung der Profilgrenze. Er liefert keine Fenstergrenze für alle n.

## Verfeinerung

Für jede F7-Zelle mit kleinstem Rest r codiert Bit l in children.csv die Hebung r+l·8957952 für 0≤l<6. 17281 Eltern verschwinden, 43556 haben drei und 127407 sechs Kinder. Der kleinste zulässige Vertreter ab 7000 bleibt 149194-mal und steigt 21769-mal. children.py r liefert beide Reste, kleinsten gültigen Vertreter, sein Wort, ersten Abstieg oder bei Abstiegslosigkeit alle kleineren Wortzeugen innerhalb der geprüften Summengrenzen. Bei frühem Abstieg ist das spätere Wort nur das des ausgegebenen Vertreters. least.json prüft die kleinen Werte separat durch Bahnvergleich. Von F8 nach F9 ergeben sich für 0,4,6,8,9,12 Kinder die Häufigkeiten 49818,1120,137014,4312,179557,523289. Der kleinste Rest 27 liegt unter der Schwelle.

Für beliebige j sind endliche Vorwärts- und inverse Baumtests für jeden festen Start entscheidbar. Für neue uniforme Module sind Schwellen erneut zu beweisen. Entlang verschachtelter Klassen bei fester Schwelle sind die kleinsten Vertreter monoton und genau bei schließlicher Konstanz existiert ein gemeinsamer natürlicher Vertreter, sofern die Moduln unbegrenzt wachsen. Unendlich viele Einsen erzwingen n≡−1 modulo beliebig hohen Zweierpotenzen und damit keinen positiven Start. Konkret liefern n≡−1 mod 2^(j+1), n≡1 mod 3^j für j≥1 und n≥7000 verschachtelte Fⱼ-Klassen. Der Beweis von Runde 45 gilt mit u>j, I=R=j. Beim paarweisen Rücklesen kommen nur Einsen vor, für den Kopierschritt genügt 3^j∣n−1. Ein fester natürlicher Überlebender aller Quadratfenster wäre dagegen ein Komponentenminimum. Die Existenz eines solchen Wertes >1 ist offen.
