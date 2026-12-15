# Messprotokoll und Evidenzgrenzen

[Interaktiver Atlas](research/visualizations/round24/index.html) · [Geometrie](research/visualizations/round24/geometry.csv) · [Bahnen](research/visualizations/round24/metrics.csv)

## Reproduktion

Im Repository mit Python 3.13.6, NumPy 2.3.2 und Matplotlib 3.10.8 ausführen.

```powershell
python -B research/visualizations/round24/verify.py
```

`study.py` erzeugt Sieb, Bahnen, Kontrollmengen, Atlas und Blockkatalog. `figures.py` zeichnet die übrigen fünf Bilder. `verify.py` zählt zusätzlich die Fibonacci-Reste, vergleicht den Blockkatalog mit allen Kompositionen, prüft die maximalen gewöhnlichen Höhen und Zeiten der ungeraden Starts separat durch Einzelschritte und erzeugt alles zweimal. 44 PNG und sieben CSV waren auf demselben System per SHA-256 identisch. Andere Schrift- und Bibliotheksversionen können andere Bildbytes ergeben. Die HTML-Datei nutzt lokale Bilder. Ein Skripttest der Auswahl fand für jede Grenze alle 13 Dateien.

N ist 1000, 10 000 oder 100 000 inklusive. Das Sieb reicht bis 2N für unmittelbare Ziele, längere Primketten nutzen darüber Teilertests. Bahnen laufen bis zum ersten Erreichen der 1 ohne Höhenbeschnitt. Die Prüfschranke von 10 000 C-Schritten wurde nie erreicht. C zählt $3n+1$ und jede Halbierung getrennt. U zählt nur ungerade Übergänge, bei geradem Start nach Entfernen aller Zweierfaktoren. Die jeweilige Höhe enthält den Start der betreffenden Bahn. Die Tiefenzählung nutzt nur ungerade Originalstarts einschließlich 1, wo vorhanden.

## Kontrollen

odd sind alle ungeraden Zahlen, P alle Primzahlen, Po die ungeraden Primzahlen, C hier die ungeraden zusammengesetzten Werte, F verschiedene positive Fibonacci-Werte und FP die Schnittmenge. P32 beginnt bei 32, weil in kleineren Klassen teilweise zu wenige zusammengesetzte Werte vorliegen. Cmatch zieht je Intervall $[2^j,2^{j+1})$ aus C genau so viele Werte wie P32. Fmatch zieht passend zu F aus allen Zahlen, FPmatch passend zu FP aus P. Ziehung ohne Zurücklegen innerhalb der Gruppe, Überschneidungen mit der Zielgruppe bei F und FP möglich. NumPy default_rng mit Startwerten N, N+1, N+2. Es handelt sich jeweils um eine Kontrolle, keinen Signifikanztest.

| N | Gruppe | mittlere C-Schritte | größte C-Höhe | längste C-Zeit | größte U-Höhe | längste U-Zeit |
|---:|---|---:|---:|---:|---:|---:|
|1000|Po|63,731|250504|173|83501|63|
|1000|C|67,036|250504|178|83501|65|
|10000|Po|88,473|8153620|259|2717873|95|
|10000|C|92,297|27114424|261|9038141|96|
|100000|Po|111,468|593279152|337|197759717|124|
|100000|C|114,077|1570824736|350|523608245|129|
|100000|P32|111,562|593279152|337|197759717|124|
|100000|Cmatch|112,786|139841152|324|46613717|119|
|100000|F|59,333|225076|161|75025|57|
|100000|FP|45,000|85972|122|28657|43|

Die Maxima sind spaltenweise und müssen nicht demselben Start gehören. Die längste C-Zeit wechselt beim Größenabgleich die Rangfolge. Auch der Mittelwert der C-Höhen liegt bei Po unter C, bei P32 über Cmatch. Extreme Einzelbahnen, ungleiche Gruppengrößen und gemeinsame Endstücke verbieten eine kausale Interpretation.

## Merkmale und Bewertung

`geometry.csv` enthält zwölf Winkelsektoren ab 0 gegen den Uhrzeigersinn, fünf gleich breite Radiusklassen in $r/\sqrt N$, maximale Besetzung einer Zelle im 16×16-Gitter auf $[-\sqrt N,\sqrt N]^2$, mittleren U-Eingangsgrad im Fenster und die acht Resthäufigkeiten modulo 8. Resultierende ist $|\sum e^{i\theta}|/m$ für m Punkte. Sie misst die erste Harmonische und kann mehrarmige Muster übersehen.

| Befund | Status | Kontrolle oder Erklärung |
|---|---|---|
| Spiralkrümmung und scheinbare Selbstähnlichkeit | O | Darstellung und Schrittwinkel wechseln. |
| Fibonacci-Winkelkonzentration | S und A | Resultierende 0,780 / 0,827 / 0,863 gegenüber 0,234 / 0,304 / 0,136 bei Fmatch. Exakte Rotationsidentität. |
| Primzahlen und Achse | S | Bei N=100000 ist die Resultierende 0,0084 gegenüber 0,000028 bei odd. Keine Folgerung für Grenzwerte. |
| Radiale Verdichtung | A für Grundmenge, S für Teilmengen | odd zählt 2000, 6000, 10000, 14000, 18000 gemäß Ringfläche. Bei P sind es 550, 1312, 1962, 2589, 3179. |
| Lokale Häufung | S | Maximal 7 F gegenüber 5 Fmatch pro Zelle. Für Po 78 gegenüber 85 bei Cmatch. Gitterabhängig. |
| Rückwärtsverzweigung | A und S | Dreierfilter exakt. Bei N=100000 mittlerer Eingangsgrad 1,337 bei Po, 0,714 bei C. Fenster und Größenunterschied wirken mit. |
| Wiederkehrende Abstände und Skalierung | A | Fibonacci-Schritte, Vorgänger $4x+1$, verschobene Einsenläufe. |
| Blockgrenzen im Bild | S für die Bahn, A für die Maske | Horizont 32 ist ausgewählt. Die spätere 1 widerlegt eine globale Deutung. |
| Anschluss 121, Hebung, Fibonacci-Reste und Fünferüberdeckung | F für die dokumentierten Teilsätze | [Lean-Protokoll](COLLATZ_LEAN_PRUEFUNG_RUNDE_24.md) |

O bedeutet rein optisch, S reproduzierbar deskriptiv, A rechnerisch oder mathematisch bewiesen, F zusätzlich in Lean nachgewiesen. Keine Bildähnlichkeit allein trägt einen Beweis.
