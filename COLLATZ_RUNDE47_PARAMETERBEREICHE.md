# P5/P10 · Ausschlussbereiche und Testpaar

Für ein ganzzahliges k>0 und A muss 0<K=A ln 2−k ln 3 gelten. Für jede unabhängige untere Schranke L(N,k) für Q ist notwendig

    N_min ≤ N < (480k/665−L(N,k))/(3K).

N_min kann aus einem gesonderten Abstiegstest stammen. Zusätzlich sind N≡3 mod 4 und 3∤N nötig. Für eine konstante Last auf einem Intervall [a,b] genügt zum Ausschluss 3aK+L≥480k/665. Bei fester Fensterlänge sind die Sprünge der Rangformel an Vielfachen von 2·3^b zu berücksichtigen. Ein leeres Intervall in jeder Zelle schließt das Paar aus. Dual gilt k>665(3NK+L)/480 und A<k log₂3+(480k/665−L)/(3N ln 2). Eine endliche allgemeine Höchstlänge folgt nicht. Mit b in der Größenordnung log₃ N ist die garantierte relative Fensterlast nur von der Größenordnung 1/log N, während bei kleinem NK/k eine positive konstante relative Kapazität bleibt.

## k=47468, A=75235

Mit z=(2^A−3^k)/(2^A+3^k) ist K=2∑ z^(2i+1)/(2i+1) für i≥0. Nach vier Termen beträgt der Rest höchstens 2z^9/(9(1−z²)). check.py rechnet rational, replay.py kontrolliert mit alternierender Reihe für ln(1+D/3^k). Es gilt 10929654522855<10^18 K<10929654522856. Die Werte für Cmax liegen in den geschlossenen Intervallen

|N|unten|oben|
|---:|---:|---:|
|1044289613|21,442465662540|21,442465662541|
|1044278632|21,802521271486|21,802521271487|

1483/4=370,75, 2373/4=593,25 und 2498/4=624,5 übersteigen beide Grenzen.

|Test|Ausschluss ab N einschließlich|
|---|---:|
|Phasen allein|1044943567|
|b=31|1033636409|
|b=19|1026850589|
|b=18|1025897525|
|b=17|1024837717|
|Rang mit Dreierfreiheit b=11|1016000902|
|zusätzlich Paarung|1008755705|
|alternativ Hochläufe|1006345722|

Die festen Fenstertests gelten bis zur ersten Grenze, darüber greift die erste Zeile. Für b=11 werden alle e-Zellen bis dorthin separat mit gerichteten Grenzen geprüft. Die Verwendung von U_b am oberen Zellende ist sicher, da die Selbstunterscheidung beim Übergang zu größerem N nur schwächer wird.

## Restbereich

coverage.py prüft unabhängig alle Minima unter 1008755705. Bei 1 mod 4 fällt der erste ungerade Schritt. Für 4i+3 genügen 20 Kurzschritte (gerade halbieren, sonst (3x+1)/2) zur Vorfilterung modulo 2^20. Jede Anhebung um 2^20 verändert das j-te Bild um 2^(20−j)3^o bei o ungeraden Quellen. Bei frühem Abstieg ist der Koeffizient kleiner als der Startzuwachs. Es bleiben 27328 Klassen und 26290183 einzelne Vertreter. Alle fallen spätestens nach 395 Kurzschritten. Vor jedem kritischen Vektorschritt wird auf Überlauf geprüft. Ein gerades kleineres Bild fällt durch weitere Halbierungen auf einen kleineren ungeraden Wert. Damit ist das Paar vollständig ausgeschlossen.

Das ist eine strengere Grenze des projektinternen Phasentests. Die kleine Vergleichsregion ist international durch viel größere Rechenbereiche abgedeckt. Kein Rekord und keine Aussage über unbeschränkte Bahnen.

## Rückschluss auf sämtliche Perioden

Setze H=1008755705 aus dem Abstiegstest. Aus 2^50508<3^31867 und (3H+1)^63069<2^99962 H^63069 folgt

    50508/31867 < A/k < 99962/63069.

Die Zwischenzahl 75235/47468 hat zu beiden Nachbarn Determinante eins. Zwischen Brüchen a/b<c/d mit bc−ad=1 gilt k=d(bA−ak)+b(ck−dA)≥b+d. Links der Zwischenzahl folgt k≥79335, rechts k≥110537. Bei Gleichheit mit der Zwischenzahl ist k ein Vielfaches von 47468. Damit bleibt unter 79335 einzig das ausgeschlossene Paar. Über 4625740E>20863k folgt **E≥358** und auf dem Papier sogar c≥358. Interval47.intervalQuota beweist die Alternative und E≥214 unter N≥H. Die Umwandlung zur absoluten Aussage benutzt den separaten Rechenbeweis und die Kapazitätsgrenze. Die Ausschlussbereiche beider Tests überlappen sich.
