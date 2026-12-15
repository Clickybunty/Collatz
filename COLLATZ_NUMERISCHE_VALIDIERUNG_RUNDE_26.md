# Rechenprotokoll · Vierfachmarke

## Acht Bahnen bis zum ersten Erreichen der 1 [D]

[Einzeltabellen für 7, 9, 11, 19, 23, 25, 27 und 37](research/visualizations/round26/tables.md) · [239 Roh- und Zwischenwerte als CSV](research/visualizations/round26/steps.csv) · [Detailvergleich 52, 26, 13](COLLATZ_VIERFACHABSTAND_RUNDE_26.md)

Jede Tabellenzeile enthält k, ungerades x, bisherige Halbierungssumme, nächste Tiefe, Rohwert Y, erste Hälfte H, ungeraden Folgewert U sowie D, d und L für Y. Die CSV führt zusätzlich jede Halbierung j mit $z=Y/2^j$ und allen Abständen auf. Dabei gilt $Q=x/N$ am Eingang des Schritts. Ganze Zahlen und gekürzte Brüche sind exakt. Der Logarithmus steht als Ausdruck und separat auf neun Nachkommastellen gerundet.

![Direkte Abstände und Prozentskalen](research/visualizations/round26/distance.png)

Die rechte Achse läuft abwärts, da $100Y/(4N)=100(1-D/(4N))$. Die horizontale Linie liegt bei 100 %. Verbundene Punkte sind diskrete Beobachtungen. Die Skalen variieren, besonders für 27.

## Vorhersage im Testbereich [D]

[Scan je k](research/visualizations/round26/scan.csv) für alle 4 999 ungeraden N von 3 bis 9 999 und $k=1,\ldots,12$, auch nach Erreichen der 1. Die vor der Bahnberechnung bestimmte [Schranke](COLLATZ_VORHERSAGEFORMEL_RUNDE_26.md) war in 59 612 von 59 988 Paaren positiv, mit Gitterkorrektur in 59 912. Die separate Hülle mit tatsächlicher Summe ohne Gitter lieferte 59 895 positive Untergrenzen. Kein getesteter Betrag unterschritt die garantierte Schranke. Ein positives Ergebnis bedeutet nur den Ausschluss eines direkten Treffers an dieser Stelle.

## Über alle ungeraden N größer als 1 für festes k [A + exakte endliche Rechnung]

Die bewiesene Prüfgrenze für $h=8$ reduziert die 20 unendlichen Suchräume auf zusammen 12 550 Paare einschließlich des Mindesttests bei 3. Alle anderen Starts haben Abstand über 8. Das Skript berechnet den wahren Wert im Restbereich durch Ganzzahlarithmetik. Die [vollständige Grenz- und Zeugenliste](research/visualizations/round26/minima.csv) ergibt

| k | Minimum von $\lvert D_k\rvert$ | Zeuge N | D |
|---|---:|---:|---:|
| 1 | 4 | 3 | −4 |
| 2 | 2 | 9 | 2 |
| 3 | 8 | 3 | 8 |
| 4 | 4 | 9 | −4 |
| 5 bis 15 | 8 | 3 | 8 |
| 16 | 2 | 125 | −2 |
| 17 bis 20 | 8 | 3 | 8 |

Beim Zeugen 125 lauten die ungeraden Zustände 125, 47, 71, 107, 161, 121, 91, 137, 103, 155, 233, 175, 263, 395, 593, 445, 167. Also $500-502=-2$. Die Vollständigkeit für diese k hängt an der analytischen Reduktion und der korrekten Ausführung der endlichen Rechnung. Sie ist nicht als Lean-Zertifikat hinterlegt.

## Reproduktion

Aus dem Repository mit Python 3.13.6 und Matplotlib 3.10.8 im Agg-Backend ausführen.

```powershell
python research/visualizations/round26/study.py
python research/visualizations/round26/study.py --check
```

[Quellcode mit Parametern](research/visualizations/round26/study.py). Der zweite Aufruf erzeugt alle sechs Ergebnisse im Speicher neu und vergleicht jedes Byte. Matplotlib, Schriftarten und Plattform können die PNG-Bytes beeinflussen. Die Rechnungen prüfen zusätzlich affine und gewichtete Identität, beide Offsetgrenzen, Modulo 18 und den Summenschnitt. Die Prüfläufe erfordern aktivierte Python-Assertions.
