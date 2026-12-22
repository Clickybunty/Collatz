# V01 · Sonderprüfung 5

## Was für einen Zustand gilt

Für jedes ganze n ist 3n+1≡1 modulo drei. Für gerades n=2q gilt 3|n genau dann wenn 3|q. Also bleibt der Ausgang eines ungeraden T-Schritts samt allen späteren Zuständen dreierfrei. Der Eingang darf selbst durch drei teilbar sein. Bei S wird eine sichere Halbierung vorgezogen. Bei U ergibt 2^a U(n)=3n+1 sofort 3∤U(n).

**Periodizität.** Auf einer positiven T-Periode muss eine ungerade Stelle liegen, sonst fiele der Wert strikt. Von deren Ausgang erreicht man jede Stelle, auch die ursprüngliche. Alternativ impliziert 3|T^j(n) rückwärts n=2^j T^j(n). Für j>0 und positives n ist das mit T^j(n)=n unvereinbar. Dasselbe Argument gilt für S. Für U ist jeder periodische Punkt Bild. Also sind sowohl N als auch alle übrigen ungeraden und geraden Periodenwerte dreierfrei, für bekannte und hypothetische, primitive und wiederholte Umläufe. Positivität ist nötig, denn die Erweiterung T(0)=0 verletzt den Satz. Lean Revision.back, chain, noThree und oddImage.

## Was für das ganze Gebiet gilt

Sei N positiv, **ungerade** und dreierfrei. Für a>0 erfüllt x=(2^a N−1)/3 die Bedingungen genau dann, wenn 2^a N≡1 mod 9 und (2^a−3)N>1. Die Kongruenz macht den Zähler durch neun teilbar. Sein Quotient durch drei ist positiv und ungerade. Wegen N ungerade hat 3x+1 exakt Tiefe a. Die Potenzfolge modulo neun ist 2,4,8,7,5,1. Da alle sechs Einheiten vorkommen, gibt es genau eine Klasse pro N.

|N mod 9|kleinstes a≥1 für die Kongruenz|sicheres a für x>N, danach jeweils +6|
|---|---:|---:|
|1|6|6|
|2|5|5|
|4|4|4|
|5|1|7|
|7|2|2|
|8|3|3|

Die letzte Spalte gilt für alle positiven ungeraden Vertreter. Exponent eins liefert bei Rest fünf einen kleineren positiven Vorfahren. Die Rekursion x↦64x+21 ist streng wachsend, erhält Dreierteilbarkeit und erhöht a genau um sechs (Revision.newPredecessor). Damit hat jedes positive periodische Gebiet unendlich viele durch drei teilbare, nichtperiodische Vorgänger oberhalb N. Niemand davon kann die letzte ungerade **Zyklus**quelle sein. In jedem solchen Gebiet liegen sogar unendlich viele gerade Dreiermultipla durch Verdopplung.

**Korrektur des Quantors in 5.7.** Für jedes dreierfreie N ohne Paritätsbedingung ist die Behauptung falsch. Bei N=2 existiert die Kongruenzlösung a=5 und x=21, aber U(21)=1. Allgemein ist U(x) der ungerade Kern von N. Der volle Weg trifft das gerade N trotzdem. Als Zyklusminimum ist N automatisch ungerade.

**3n oder 3N.** Die Konstruktion liefert für fixes N unendlich viele variable Vielfache 3n. Für x=3N müsste bei direkter Rückkehr (2^a−9)N=1 gelten. Bei N>1 ist das unmöglich, auch N=1 ergäbe die falsche Zweierpotenz 10. Das sagt nichts über eine spätere Einmündung von 3N aus. Im bekannten Gebiet liegt 3, obwohl U(3)=5. Für Zusatzgebiete ist hier keine allgemeine Entscheidung über 3N bewiesen. Die Bedingung 3∤N darf nicht als 3∤M geschrieben werden.

## Historische Zuordnung

R44, cores.tsv T11 betrifft periodische Punkte. R47 ZERLEGUNG Zeile 3 begründet die Aussage für die ungeraden Quellen mit ihrer Bildeigenschaft. M02 MINIMA Zeilen 3–7 und VORGAENGERFAMILIEN unterscheiden ausdrücklich die beiden Objekte. R47 KOMPENSATIONSKAPAZITAET Zeile 11 verwendet 3N als Intervallgrenze. Das ist keine Zugehörigkeitsbehauptung. In diesen geprüften Stellen liegt keine Übertragung auf die konkrete Zahl 3N vor. Die Trefferliste v01/passages.csv ist ein Fundstellenindex, keine semantische Freigabe sämtlicher Texte.
