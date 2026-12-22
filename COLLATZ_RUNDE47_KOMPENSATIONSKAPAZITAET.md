# P5 · Gemeinsame Kapazität

Für [P1](COLLATZ_RUNDE47_ZERLEGUNG.md) mit N≥4000000 sei K=A ln 2−k ln 3. Multiplikation der Schritte liefert K=∑ln(1+1/(3xᵢ))>0. Sei Q=∑N(1/yᵢ−1/xᵢ). Nach [P6](COLLATZ_RUNDE47_KEHRWERTBILANZ.md) gilt

    Q < Cmax = 480k/665−3NK.

Jede hohe Quelle kostet (1−2^(−h))N/y>1/4, jeder erhöhte virtuelle Treffer mindestens 10/21. Also u/4+19r/84≤Q. Eine unabhängige Untergrenze der linken Seite ist max_b U_b/4 nach [P3](COLLATZ_RUNDE47_HOEHENBEDARF.md). Die folgenden stärkeren Tests beziehen sich direkt auf Q.

## Paarung

Bei 2N≤x≤3N ist der Preis ≥1/3, ab 4N mindestens 3/8. Nur 3N<x<4N ist kritisch. Sein unmittelbarer Vorgänger p=(2^a x−1)/3 liegt bei a=1 zwischen 2N und 8N/3, sonst über 4N. Er kostet mindestens 3/8. Kritische Quellen sind daher isoliert und jeder solche Vorgänger wird nur einmal verwendet. Paare kosten zusammen mindestens 5/8. Folglich Q≥5u/16.

## Läufe statt Einzelpunkte

Seien g die Anzahlen maximaler zyklischer Hochläufe und t=u−g. Ein Minimum unter 2N trennt sie. Ihre ersten Quellen sind kleiner als 3N, da der Vorgänger höchstens 2N−1 ist. Daher Q≥g/3+t/4. Sie treffen höchstens (b+1)g+t Fenster, auch bei Überlappungen. Für b≥1 folgt U_b≤g+⌈t/(b+1)⌉. Für t≥2 gilt 3t/4≥⌈t/2⌉, für t=1 fehlt höchstens 1/4. Damit

    Q ≥ U_b/3−1/12.

Die Rundungskorrektur verhindert eine unbewiesene Aufrundung beim einzelnen zusätzlichen Hochpunkt. Für u=0 bleibt die Formel unschädlich. Man nimmt das Maximum aller Untergrenzen, da sie dieselben Quellen verwenden. Gleichheit mit Cmax genügt zum Ausschluss.
