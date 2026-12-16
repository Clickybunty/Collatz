# Runde 30 · Was der gemeinsame Test über den Nenner aussagt

## Übertragung

**MATHEMATISCH BEWIESEN.** Für ein primitives positives Tiefenwort mit $G=2^A-3^k>0$ sei $B_i$ der affine Offset einer vollen Rotation ab i. Wegen $2^{a_i}B_{i+1}=3B_i+G$ und $\gcd(6,G)=1$ bleibt $g=\gcd(G,B_i)$ invariant. Also sind $q=G/g$ und $Z_i=B_i/g$ ungerade und $2^{a_i}Z_{i+1}=3Z_i+q$. Gleiche Werte würden über die eindeutige Zweierbewertung eine echte Wortperiode erzwingen. Hier sind N,M,W die rationalen Extrema bzw. deren Differenz.

Beim Subtrahieren zweier Schritte fällt q heraus. [Die P1-Rechnung](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md) ergibt
$$
Z_{u+b+i+s}-Z_{u+b+i}=C_{R,i}n_R,\qquad n_R\in2\mathbb Z+1,\qquad
|n_R|\max_i C_{R,i}\le qW .
$$
Die Bahnsummen verschwinden. Gehe vom kleineren zum größeren Startzähler X,Y in $t_R$ Schritten mit Summe $H_R$. Aus $2^{H_R}Y=3^{t_R}X+qB_{\rm seg}$ folgt
$$F_R=\gcd(q,|2^{H_R}-3^{t_R}|)\mid Y-X.$$
Da $C_{R,0}$ eine Zweierpotenz und $F_R$ ungerade ist, gilt $F_R\mid n_R$. Die umgekehrte Verbindungsrichtung gibt denselben ggT, denn $2^A\equiv3^k\bmod q$ und beide Basen sind Einheiten. Das erweitert die [Verbindungsrechnung](COLLATZ_RUNDE29_P4_TEILBARKEIT.md) um die exakte Endbewertung und die gemeinsamen Zeilen.

## Untergrenze ohne Suche nach Primzahlen

**MATHEMATISCH BEWIESEN.** Sei B die kleinste Breite $\max_{R,i}|C_{R,i}n_R|$ unter ungeraden Faktoren mit den geforderten Zeilen und den für das rationale Modell gesicherten Vorzeichen, vorerst ohne Verbindungsfaktoren oder Anker. Diese Menge ist durch die Zähler nichtleer. Dann $qW\ge B$. Die Abschätzung ist unabhängig davon, ob die rationalen Differenzen selbst ganzzahlig sind. Die größte durch die Matrix benötigte Breite kann erheblich über dem größten Einzelfaktor liegen.

Für eine nichtleere Auswahl von Bahnzeilen O und die Menge I der **an diesen Zeilen beteiligten** Läufe setze $F=\gcd_{R\in I} F_R$. Teile sämtliche betreffenden Faktoren durch F. Sie bleiben ungerade und erfüllen dieselben homogenen Zeilen. Bezeichnet $B_O$ das Minimum mit genau diesen Zeilen und allen zugehörigen Laufgrenzen, gilt
$$\boxed{q/F\ge B_O/W.}$$
Bei $B_O>W$ hat ein Primteiler p von q eine höhere Bewertung in q als im gemeinsamen F. Daher ist für mindestens einen beteiligten Lauf
$$v_p(G)-\min(v_p(G),v_p(B_0))>v_p(|2^{H_R}-3^{t_R}|).$$
Man darf nicht für jeden Lauf denselben Überschuss behaupten. Mit bekannten einzelnen $F_R$ kann man zusätzlich die Spalten durch $A_{O,R}F_R$ und die lokalen Größen durch $C_{R,i}F_R$ ersetzen.

## Gegenprüfung und Rückkopplung

Für das Zehnerwort aus P1 folgt $q\ge88\cdot6487/444046>1$, somit als zu 6 teilerfremder Nenner mindestens 5. Erst danach ergibt die konkrete Rechnung $\gcd(87049,6487)=1$ und $q=6487=13\cdot499$ (für 499 genügt Prüfung der Primzahlen bis 22). Bei Schrittweite zwei sind die möglichen Summen an den fünf Laufstarts 2,3,4,5,3. Die Beträge $|2^H-9|$ sind 5,1,7,23,1 und alle teilerfremd zu 6487. Die einzelnen Verbindungsfaktoren verstärken hier nichts. Die Kopplung erkennt den Nennerzwang trotz $F_R=1$. Für die [unendliche Familie](COLLATZ_RUNDE30_FAMILIE.md) folgt dieselbe qualitative Grenze $q>1$ durch Ersetzen von W durch qW im Ausgleich der drei negativen Kanten.

**WIDERLEGT.** Die Hoffnung auf ein Hindernis allein aus dem homogenen System mit ungeraden Faktoren, ohne Anker und Breiten, scheitert an der Zählerlösung für jedes solche Wort. Werden dagegen alle tatsächlichen affinen Schritte mit ganzzahligen Zuständen wieder eingesetzt, erhält man durch Iteration genau $Gx_u=B_u$. Die Rückrichtung ist die vorhandene [G03-Charakterisierung](formal/lean/CollatzFormal/IntegerClosure.lean). Zusätzliche Reichweite muss vor dieser vollständigen Rekonstruktion entstehen.
