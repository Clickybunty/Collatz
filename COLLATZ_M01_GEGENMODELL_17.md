# Zwei offene Mengen mit echter Collatz-Abbildung

Alle Daten sind in [data.json](methodM01/data.json) mit Vielfachheiten, Intervallen und dualen Zeugen gespeichert. [check.py](methodM01/check.py) prüft sie durch ganze Zahlen und Brüche. Für eine sortierte Liste X schreibe Y für die Multimenge der tatsächlichen U-Bilder, A für die Summe der Bewertungen von 3x+1 und $p_j=\sum_X x^j-\sum_Y y^j$. Die Zeilen darunter sind **kantentreu** angeordnet.

~~~text
X  47  55  71  73  83 107 125 169 343 499 535 665  667 889 1133 1241 1265
Y  71  83 107  55 125 161  47 127 515 749 803 499 1001 667  425  931  949

X   7 11 37 49  95 107 143 215 289 713
Y  11 17  7 37 143 161 215 323 217 535
~~~

|exakter Test|17er|10er|
|---|---:|---:|
|Minimum beider Listen|47|7|
|A|27|16|
|gemeinsames Produkt|161432230973492175155860199644824963359375|8989960472935166725|
|Summen X und Y|7967 und 7315|1666 und 1666|
|$p_1$|652|0|
|$p_2$|1631232|150912|
|$W=\int\lvert D\rvert$|1092|420|
|quadratische sortierte Kosten|218080|43792|
|$\int D^2$|2204|528|
|Summe der tatsächlichen Kantenlängen|3068|584|
|Vorzeichenwechsel ohne Nullstücke|5|2|
|gleiche Histogramme für Moduli 2 bis 32|2|2,3,4,6,8|

Alle vier Listen sind jeweils injektiv, positiv, ungerade und dreierfrei. Die Streuung der Kehrwerte ist strikt positiv, der exakte Bruch steht im Datensatz. Wegen $\prod(3x+1)=2^A\prod Y$ gilt jeweils $\sum\ln(1+1/(3x))=A\ln2-k\ln3$. Das gilt ohne numerische Logarithmen.

Beim 17er bleiben nach Kürzung links 73,169,343,535,665,889,1133,1241,1265 und rechts 127,161,425,515,749,803,931,949,1001. Schon die Schwelle 73 ergibt D=1. Beim 10er bleiben links 49,95,107,289,713 und rechts 17,161,217,323,535. D(17)=−1. Die getrennten Histogramme modulo 8 und 3 stimmen, das gemeinsame modulo 24 unterscheidet sich um drei überschüssige Einheiten.

![Signierte Differenzen beider Zustandsverteilungen](methodM01/cuts.svg)

Die waagerechten Skalen sind je Panel verschieden. D zählt Quellen minus Bilder. Gleiche positive und negative **ungewichtete** Fläche im unteren Panel täuscht die Summenprüfung. Beide Beispiele täuschen die logarithmische Prüfung. Die Zusatzanforderung gleicher Minima ist hier erfüllt. Es handelt sich um kleine Mengen mit offenen Ketten, keine Kandidaten oberhalb der historischen Mindestlängen.
