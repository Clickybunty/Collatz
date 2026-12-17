# Welche Produktbehauptungen scheitern?

Die [ursprüngliche Fragestellung](COLLATZ_RUNDE36_FEHLENDES_LEMMA.md) verwendet die [H-Eingaben](COLLATZ_RUNDE36_HYPOTHESE_H.md) mit individuellen V2-Listen X vor der Preisbereinigung. Fixiert sind k, Gesamttiefe A, ungerades dreierfreies Minimum N>1, beide exakten Endstücke der Länge h=floor(k/8), Position und bisherige Tiefensumme, beide angrenzenden Tiefen und die letzten L Tiefen. Bei Position k folgt wieder die Anfangstiefe. Gefordert sind ein primitives positives Tiefenwort, die Produktgrenzen $3^k<2^A\le(3+1/N)^k$, innere Randwerte mindestens N+2, Randinjektivität und auf jeder Kante ein exaktes Paar. Kantenzeugen dürfen wechseln.

Schreibe $r(x)=3+1/x$. Das Wortintervall $I=[\prod r(\max X_i),\prod r(\min X_i)]$ enthält alle Produkte freier Listenwahlen. Die über verschiedene Wörter gebildete Vereinigung kann Lücken haben. Die gemeinsame Hülle füllt diese auf. In einer endlichen Klasse verfehlt die Hülle das Ziel genau dann, wenn jedes Paar einschließlich gleicher Wörter strikt auf derselben Seite liegt. Das ist die in [Lean](formal/lean/CollatzFormal/Memory37.lean) verwendete Form von M. Identische numerische Listen als zusätzlicher Schlüssel legen wegen der Ausgangstiefe das Wort selbst fest.

## 29 · Ein Fehler beim Zusammenfassen

Bei N=103, A=46, h=3, L=6 verlaufen die Endstücke über 103,155,233,175 und 3893,365,137,103. Beide nichtkonstanten Wörter haben Primlänge 29. Sie tauschen nur die Tiefen an 19 und 20 ab null. Dort ändern 12 und 21 den additiven Zähler des Gesamtwortes um $2^{26}3^8$. Am Ende stimmen die letzten acht Tiefen überein.

|Wort|Boden von $10^9 I_{\min}/2^{46}$|Boden von $10^9 I_{\max}/2^{46}$|
|---|---:|---:|
|11211123112121111111211123532|999949871|999959945|
|11211123112121111112111123532|1000010933|1000022133|

[Exakte Brüche und Kantenzeugen](research/round37/pair.json). Die Lücke enthält das Ziel. Weder ein Min-Max-Speicher noch getrennt gespeicherte Extremalhistorien ohne Zuordnung können das erkennen. Ein Mittelwert wäre sogar als Außenabschätzung unsicher.

Beide scheitern in H auf [16,18]. Die Listen sind (1067,1079), (1607,1619), (2399,2411,2423). Die einzige linke Kante ist 1079→1619, die einzige rechte 1607→2411. Die zweimalige Tiefe eins erzwingt mit der Zweiersumme exakte Schritte. Auch jedes kleinere Y scheitert. Separat genügen reine Produktpreise mit Exponent +1 bzw. −1.

## 46 · Ein Fehler innerhalb eines Wortintervalls

Die Einzelwortbehauptung aus der Beratung ist nun ebenfalls widerlegt. Im [vierten Restfall](research/round37/checks.json) gelten N=31, A=73, h=5 und

~~~text
1111221211211123112121111112132122112321113126
~~~

Die Enden sind (31,47,71,107,161,121) und (1043,1565,587,881,661,31). Die beiden Böden nach Normierung durch $2^{73}$ und Skalierung um $10^{12}$ sind 999941017172 und 1000027770110. Lean prüft unmittelbar die Seitenvergleiche, Primitivität, Enden, V2 und Kantenunterstützung. Ein Zusammenfassen von Wörtern ist für diesen Fehlschluss gar nicht nötig. Auch die Vereinigung der Wortintervalle enthält das Ziel. Das behauptet keine diskrete Produktrealisierung.

Auf [35,37] liegen die Werte $x=1427+12a,\ y=2129+24b,\ z=1597+48c$ mit Indizes 0…3, 0…2, 0…1. Tiefen 1,2 und Nullsumme verlangen $4z-3x-y-2=0$, also $16c-2b-3a=2$. Für c=0 ist links höchstens null, für c=1 mindestens drei. Das ist ein H-Ausschluss ohne Injektivität oder Preisverengung. Damit versagt jede reine Suffixstrategie für die Einzelintervallforderung, auch mit L=k. [Formaler Umfang](COLLATZ_RUNDE37_LEAN_PRUEFUNG.md).
