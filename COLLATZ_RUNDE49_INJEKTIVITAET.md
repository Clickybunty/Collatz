# P13 · Was die drei Paare wirklich kosten

Ausgangspunkt ist die [vollständige Präfixliste bis Tiefe 21](COLLATZ_RUNDE48_MEHRSTUFIGE_NACHFOLGER.md) für verschiedene ungerade Starts in $[N,21N/20]$ mit Mindesthöhe auch unterwegs. Bis 20 sind die Bilder verschieden. Bei 21 stehen die Starts im Abstand vier. Setze sie x und x+4. Bei Dreierfreiheit gilt $x\equiv1\bmod3$. Die eingehenden Tiefen sind daher beim kleineren gerade, beim größeren ungerade. Beim größeren ist eingehende Tiefe eins wegen der Mindesthöhe unmöglich.

Die kleineren Präfixe haben $S_{20}=31$, die größeren 27. Gemeinsames S am Ende ist 32 oder 33, Endtiefen also 1 und 5 bzw. 2 und 6. Für jede Zeile ist $B_x-B_{x+4}=4\cdot3^{21}$. Die folgenden Reste für x modulo $2^{S+1}$ sind durch $3^{21}x+B_x\equiv2^S$ bestimmt. Sie bewahren die Präfixe, da die äußere Ungeradheit bei einem positiven Tiefenwort rückwärts alle inneren Teilbarkeiten erzwingt.

|Zeile|S=32|S=33|Q auf dem größeren Weg, Positionen 0 bis 20|
|---|---:|---:|---:|
|1|2833768443|15718670331|>12,2456|
|2|6248561659|1953594363|>12,1961|
|3|6222085883|1927118587|>12,1341|

**Herleitung.** Wegen $S_{17}(x)=27$ muss $x/N>1,039$ gelten, denn $1,039(3+1/4000000)^{17}<2^{27}$. Die größere Quelle hat $S_{17}=21$. Der positive Offsetvergleich aus R48 liefert dort $1\le y/N\le1,05$ auf Stufe sechs. Allein dort kostet Q mindestens $(63/64)(20/21)=15/16$. Für jede weitere Position setze $h^-_i=\lfloor\log_2(1,039\cdot3^i/2^{S_i})\rfloor$. Der Einzelpreis ist mindestens $(2^{h^-_i}-1)2^{S_i}/(1,05R^i)$ mit $R=3+1/4000000$. Bei 17 wird die bewiesene Sechs eingesetzt. [Exakte Rechnung](tools49/prefix.py) und [Stufenlisten](research/round49/prefix.json). Die Positionen 2 bis 20 sind durchgehend hoch. Ein weiterer virtueller Treffer innerhalb dieser 21 Positionen nach 17 ist wegen Mindestabstand 12 unmöglich. Zuvor liegt 12 schon oberhalb der reduzierten Bandkante, und 17 ist der erste Rückkehrtyp. Damit wird hier genau ein erhöhter Treffer nachgewiesen.

Der entsprechende lokale Beitrag zu $3NK$ ist kleiner als $\sum_i 2^{-h_i^-}$. Diese Preise gelten beim Einbau eines solchen größeren Weges unter den beschriebenen Zusatzbedingungen. Beide Wege zugleich scheitern schon an Zyklusinjektivität. Das Budget kann einen einzelnen Weg ausschließen, wenn der Rest weniger als den Tabellenpreis frei lässt. Ein allgemeines Verbot eines einzelnen Präfixes folgt nicht.
