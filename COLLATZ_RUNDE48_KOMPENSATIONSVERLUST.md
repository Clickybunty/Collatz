# P14 · Was billige Hochlaufanfänge gemeinsam kosten

**Neue quantitative Schranke.** Für eine primitive Periode mit Mindesthöhe $N\ge4\,000\,000$ bezeichne g die Zahl der Übergänge von unter 2N auf mindestens 2N. Es gebe u hohe Stellen und T Stellen in $[2.9N,3N)$. Sei $P_b$ eine sichere Obergrenze für die Zahl der Fenster aus b Kanten ganz in $[N,2N)$. Dann für $b\ge1$
$$Q\ \ge\ L_b=\frac1{87}\left(\frac{30(k-P_b)}{b+1}-\frac{33k}{665}\right).$$

## Drei Abrechnungen

1. Jedes schlechte Fenster beginnt hoch oder enthält einen Übergang nach oben. Somit $k-P_b\le u+bg$. Das gilt zyklisch auch ohne disjunkte Fenster. [Load48.runCover](formal/lean/CollatzFormal/Load48.lean) verwendet $P_b=b+1+\lfloor(N-1)/(2\cdot3^b)\rfloor$ aus rankPack.
2. Jeder Hochlaufanfang liegt unter 3N, denn der Vorgänger ist höchstens $2N-1$. Sein Beitrag $q=N(2^h-1)/x$ ist mindestens $10/29=30/87$ bis einschließlich $2.9N$, sonst mindestens $1/3=29/87$. Jede andere hohe Stelle kostet mehr als $1/4>21/87$. Daher $87Q\ge21u+9g-T$. Der Abzug aller T ist konservativ, weil auch Nichtanfänge erfasst sein können. Weil $g\le u$ gilt $(b+1)(21u+9g)\ge30(u+bg)$ für $b\ge1$.
3. Sämtliche T liegen in Stufe eins mit $1.45N\le y<1.5N$. Das Verhältnis ist höchstens $30/29$. Wegen $(30\cdot10001)^{665}<2^{33}(29\cdot10000)^{665}$ erlaubt [Phase47.sparse](formal/lean/CollatzFormal/Phase47.lean) höchstens 33 pro Fenster, also $665T\le33k$. Das ist die geometrische Einschränkung der billigsten Plätze. Einsetzen ergibt die Behauptung.

**Formaler Umfang.** topCount und runCover verknüpfen die Fenster mit Cycle. oneCost, charge und scaledCharge prüfen die ganzzahlige Kostenversion für b=11 mit dem einfachen P. Wähle eine positive gemeinsame Skalierung R, etwa das Produkt der k Zielwerte, und $q_i=RN(2^{h_{i+1}}-1)/x_{i+1}$. Die Teilbarkeit ist unmittelbar. Die Lean-Aussage quantifiziert über R und die skalierten Beträge mit expliziter Gleichung. Die Wahl der Skalierung, allgemeines b in der kombinierten Formel, die Dreierverfeinerung und die strikte analytische Obergrenze bleiben Papierübergänge.

## Gemeinsames Minimum und Gegenprüfung

Ein gültiges $Q_{\min}$ ist das Maximum aus null, allen $L_b$, $5u/16$, $U_b/3-1/12$, $u/4+19r/84$, den Bildpreisen aus P6 und jeder geprüften disjunkten Ersatzlast. Dabei $U_b=\max(0,\lceil(k-P_b)/(b+1)\rceil)$. Für unbekannte u,r nur gesicherte Untergrenzen einsetzen. Alternativ die vollständigen binären Variablen aus P1 auf Q minimieren, wobei die Lockerung alle echten Lösungen behalten muss. Keine Addition separater Optima. Aus [P6 der Runde 47](COLLATZ_RUNDE47_KEHRWERTBILANZ.md) folgt $Q<C_{\max}=480k/665-3NK$. Eine größere Spannweite allein zahlt nicht automatisch mehr, denn bei festem h fällt q mit x.

Für $(47468,75235)$ wurde [cost.py](tools48/cost.py) mit einer separaten Logarithmuseinschließung ausgeführt. Die letzte unentschiedene ganze Höhe wird in allen Sprungzellen von $e=\lfloor(N-1)/(2\cdot3^{11})\rfloor$ geprüft. Innerhalb jeder Zelle fällt die Kapazität streng. Oberhalb 1050000000 ist sie bereits negativ. Die Dreierformel nimmt $P=\min(12+e,\lfloor(2e+48)/3\rfloor)$.

|Methode bei b=11|durchgehender Ausschluss ab N|
|---|---:|
|R47 Dreierformel und Paarung|1008755705|
|R47 Dreierformel und Läufe|1006345722|
|R48 einfache Rangzahl und Phasenpreis|1006669564|
|R48 Dreierformel und Phasenpreis|**1005841384**|

Mit demselben P verbessert sich die durchgehende Schwelle um 504338. Die einfache Lean-Variante allein übertrifft die beste alte Papiergrenze nicht. Bei $N=1006100003$ ist $1273.6401<C_{\max}<1273.6403$. Selbst mit exakter offener Zählung ist das stärkste $U_b$ gleich 3799, also beträgt die alte garantierte Laufgrenze 1266.25. Der neue Dreiertest liefert über 1282.12. Damit ist der Preisvergleich strikt. Das Beispiel prüft die Schranken bei identischen Zahlenparametern, ohne zu behaupten, N hätte den separaten Abstiegstest bestanden. Bei den Vergleichshöhen 1044289613 und 1044278632 liefert der neue gleichmäßige Test jeweils über 1280 gegenüber der alten exakten Laufgrenze 1263.9166… . Die exakten P sind **1968 und 1967**, wie schon in [windows.json](research/round47/windows.json). Die historische Textangabe zweimal 1968 wird so berichtigt. Beide ergeben $u\ge3792$.

[Exakte Brüche](research/round48/cost.json) · Die gesamte Vergleichsregion war bereits durch die kombinierte R47-Kette ausgeschlossen. Der Gewinn betrifft die Stärke des analytischen Filters. Eine allgemeine Unvereinbarkeit folgt nicht. Bei wachsendem N kann die aus der Rangzahl erzwungene relative Hochlast gegen null gehen.
