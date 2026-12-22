# P2 · Was gemeinsame Reste leisten

Für den Rest seien $0=d_0<\cdots<d_t=s$ ganze Summen. In der R49-Lockerung W gelten für $0<i<t$
$$2^{d_i}N^{i+1}\le(3N+1)^i x,\qquad 3^{t-i}<2^{s-d_i}.$$
Die erste Bedingung folgt aus Mindesthöhe und der Schranke $3+1/N$, die zweite aus dem positiven Restoffset ab mindestens N. Die Offsets $B=\sum_{i<t}3^{t-1-i}2^{d_i}$ werden ohne Zielgleichheit gebildet. Für festes M speichert [residue.py](tools50/residue.py) zu Position i, Summe d und Rest des bisherigen Offsets Anzahl und Extrema. Der Übergang $B'=3B+2^d$ ist streng wachsend. Daher sind die Extrema exakt, solange die späteren Übergänge nur vom Tabellenzustand abhängen. Wegabhängige Filter erfordern weitere Zustandsdaten. Die vollständige Enumeration über Kompositionen prüft jede Tabellenzelle am Ende.

## A bis G bei identischen Daten

$N=7,x=113,t=5,s=12,R=1213$. Decken 5,7,8,10. Die Spalten sind Anzahl, Umfang und Urteil des jeweiligen Tests.

|Test|Anzahl|Wertebereich|Folgerung|
|---|---:|---|---|
|A, ohne Reste|180|211 bis 3889|offen|
|B, Modulo 8|50|341 bis 3133|offen|
|C, Modulo 9|20|259 bis 1249|offen|
|D, getrennte Intervalle|zwei Listen|341 bis 1249|offen|
|E, gemeinsame Klasse|6|421 bis 925|ausgeschlossen|
|F, zusätzlich Randketten|6|421 bis 925|ausgeschlossen|
|G, diskret in der Klasse|6|421, 493, 565, 709, 781, 925|Abstand 288|

F prüft die erste exakte Tiefe, den letzten dreierfreien Vorgänger, vier verschiedene Randwerte, Mindesthöhe und eine obere Korrekturschranke für die freien geraden Quellen zwischen den Rändern. Keine vollständige Injektivitätsprüfung des Inneren. G ohne Masken hat Mindestabstand 6. Bei festem x erreicht die tatsächliche Bahn schon nach zwei U-Schritten 1 über 85. Das Beispiel zeigt daher einen Vergleich der **Lockerungen** und keinen Gewinn gegenüber exakter Vorwärtsiteration.

Formal liefern [joint, nested, bracket und cycleBracket](formal/lean/CollatzFormal/Dust50.lean) den Schnitt, die Inklusion der Intervalle und die Notwendigkeit des Einschlusses bei offen ausgewiesener Überdeckung. Die Tabelle ist ein exaktes Python-Zertifikat. [Daten](research/round50/rest.json) · [Schaubild](research/round50/rest.svg).

## Unendliche Trennfamilien

Ersetze $(N,x)$ durch $(N+2916j,x+49152j)$ für $j\ge0$. Damit bleiben R und die Dreierfreiheit erhalten, denn die Verschiebung ist $12j(3^5,2^{12})$. Dieselben vier Decken sind schon durch den Rest erzwungen und die erste Schranke erlaubt sie, weil $x/N\ge113/7$ und $2^{d_i}\le3^i(113/7)$ an diesen Decken. Das gilt auch für die drei weiteren Startpaare der Tabelle. Somit bleiben die Mengen A bis E sowie G über die ganze Familie gleich, einschließlich beliebig großer N. Für F sind nur die expliziten Datenläufe beansprucht.

|N|x|R|Urteil E|Abstand G|
|---:|---:|---:|---|---:|
|7|113|1213|außen|288|
|1051|17713|637|innen|72|
|295|4969|853|innen|72|
|43|721|925|Rand|0|

Die letzten drei Ziele haben denselben Rest modulo 72 wie 1213. Beide Innenlücken überstehen sogar die geprüften F-Intervalle. Dagegen ist $721,541,203,305,229,43$ ein wirklicher offener Weg mit positiven Tiefen 2,3,1,2,4. Die Verschiebung erhält dessen exaktes Wort und die Mindesthöhe, da die Koeffizienten jedes inneren Zustands relativ zur Verschiebung von N strikt über eins liegen. Gleiche Endextrema entscheiden die Nullfrage nicht. Die [allgemeine Konstruktion](COLLATZ_RUNDE50_METHODENGRENZEN.md) lässt auch t und die Prüfpräzision variieren.

**Nachprüfung L5.** Für N=47+2916j und x=791+49152j trifft der Bedarf 299 das alte Intervall. Durch die feste Zuweisung der einzigen mittleren Halbierung steigt die untere Grenze von 227 auf mindestens 731 oder die Liste wird leer. [Beweis und Reichweite](COLLATZ_RUNDE50_KOMPENSATION.md).
