# Eigenständige Rekonstruktion durch ganzzahlige Intervalle

Setze n=2^u k−1. Wähle 3^u k≡−1 mod 2^(I+2) und 2^u k≡2 mod 3^(R+1). Die Koeffizienten sind Einheiten im jeweiligen Ring. CRT liefert genau eine k-Klasse modulo dem Produkt. k ist ungerade und darf beliebig groß sein. Somit gelten beide Bewertungen exakt. Bei Tiefe eins wird x+1 mit 3/2 multipliziert. Bis Index u−1 ergibt dies x_j+1=2^(u−j)3^j k. Die nächste Ausgabe erfüllt x_u+1=(3^u k+1)/2, also ist sie ungerade, die Tiefe genau zwei und es folgen mindestens I Einser. Wegen 3^u≥2·2^u liegt selbst x_u≥n. Alle übrigen Schritte wachsen. Kürzen auf I ist erlaubt.

Beginne bei einem gemeinsamen Bild. Schreibe x_j=U^j(n), w für den aktuellen Wert des anderen Wegs, M eine Zweierpotenz, zunächst 1. Halte

    M x_j ≤ w < M(x_j+d_j),   d_j=2 für j<u, sonst 1.

Beim paarweisen Rückschritt seien f und p die tatsächlichen Zweierpotenzen auf Haupt- und Fremdweg. M'=pM/f ist ganz. Der einzige Risikofall f=4,p=2,M=1 erzwingt w=x_u durch die Breite eins. Das Bild einer Viererkante ist 1 modulo 3, das einer Zweierdivision 2 modulo 3, ein Widerspruch. Mit e=w/M−x_j ergibt der affine Rückschritt

    e'=(f e+1−1/M')/3.

Also e'≥0 und e'<d_(j−1), da f d_j+1≤3d_(j−1). Endet der Fremdweg zuerst, so z≥x_(i−b)≥n. Andernfalls bleiben c=b−i Schritte und X=U^c(z)=D+h mit D=M(n−1), M≤h<3M. h ist ungerade und ganz.

Setze N=n−1. Am Anfang gelten 3^c|D, N≤D, hN<3D. Bei r>0 Restschritten setze D'=pD/3, h'=(ph−1)/3. D' ist gerade und durch 3^(r−1) teilbar. h' ist ganz als Differenz zum echten Vorgänger, positiv wegen ph≥2, ungerade wegen des geraden D'. Die Gleichung 3h'+1=ph mit ungeradem h liefert die exakte Tiefe. Aus hN<3D folgt h'N<3D'. Ist h'≥3, so D'>N. Sonst h'=1 und ph=4, also p=4, D'≥D. Damit bleiben alle Invarianten erhalten. Am Ende z=D+h≥N+1=n.

## Gegenlesung der ursprünglichen Rechnung

Für q=3/2 liefert das feste Präfix bei rationalem Eingang 1 vor der Sonderstelle Y(1)+1=2q^i, danach q^i+q^(i−u)/2. Beide sind strikt größer als q^i. Multiplikation von Y(1) mit 2^A/3^i ergibt 2−q^(−i) bzw. 2+q^(−u)−2q^(−i), jeweils <3. Der Fremdoffset B/2^S startet bei 0 und steigt höchstens nach t↦(3t+1)/2, somit ≤q^b−1. Bei b<i und durchlaufenem Sonderzeichen kosten die letzten i−u erzwungenen Einser im Fall ausschließlich einfacher Halbierungen danach rückwärts mindestens eine weitere Halbierung über den Grundpreis hinaus (Rest 1). Daher z≥2q^(−b)(y+1−q^b)≥q^(i−b)(n+1)−2≥n. Ohne Überschreiten genügt y+1≤q^b(z+1) mit Gleichheit auf dem entsprechenden Hauptsuffix.

Bei b≥i gilt ebenso S≥A für das letzte i-Wort. Das Einsetzen liefert h=(2^S Y(1)−B)/3^i. Positivität folgt aus Y(1)>q^i−1, Ganzzahligkeit erst aus X−M(n−1). Nach der Kopie ist z₀<3λ mit λ=M2^H/3^c. z₀≥3 erzwingt λ>1, z₀=1 erzwingt H=2c. Beide Wege schließen gleich. Die rationale Auswertung an 1 ist keine Behauptung über deren tatsächliche Bahn.
