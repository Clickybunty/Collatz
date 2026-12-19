# Die beiden Anfangsbewertungen genügen nicht

**Satz (Papierbeweis).** Fixiere beliebige ganze u ≥ 2, I ≥ u, R ≥ 1. Es gibt eine unendliche Progression mit v₂(n+1)=u und v₃(n)=0, auf der für jedes 0 ≤ i ≤ I und 0 ≤ b ≤ i+R gilt

    U^b(z) = U^i(n), z positiv ungerade  ⇒  z ≥ n.

Das widerlegt die vorgeschlagene Konstante C schon bei u=2, r=0 durch I=2+C, R=max(1,C). Aufrunden genügt für reelle Konstanten. Sogar beliebige endliche Fensterfunktionen allein dieser beiden Bewertungen scheitern. Die Konvention u aus dem Auftrag ist um eins größer als die Lauflänge in Runde 42.

## Konstruktion

Schreibe q=3/2. Erzwinge die exakten U-Tiefen

    1^(u−1), 2, 1^(I−u)

und n ≡ 1 modulo 3^R. Das Wort bestimmt eine ungerade Klasse modulo 2^(I+2) nach [der Wortformel](COLLATZ_RUNDE43_EINMUENDUNG.md). Der chinesische Restsatz liefert beliebig große Lösungen. Bei Tiefe eins gilt U(x)+1=q(x+1). Genau u−1 solche Schritte vor der ersten höheren Tiefe bedeuten v₂(n+1)=u. Somit sind beide Lauflängen unabhängig vorgebbar. Jeder feste Start dieser Familie hat nur endliche Läufe.

Fixiere i und schreibe y=U^i(n), A für die Vorwärtssumme und Y(t) für die affine Auswertung des **festen** Präfixes bei t. Auch Y(1) ist nur eine rationale Auswertung. Es wird keine falsche Bahn der Eins angenommen. Vor dem Sonderzeichen (i<u) gilt A=i und Y(t)+1=q^i(t+1). Ab i=u gilt A=i+1 und

    Y(t)+1 = q^i(t+1)/2 + q^(i−u)/2.

Das folgt aus U(x)+1=q(x+1)/2+1/2 bei Tiefe zwei. Insbesondere

    Y(1)+1 > q^i,       2^A Y(1)/3^i < 3.

Im zweiten Fall ist der linke Quotient 2+q^(−u)−2q^(−i), im ersten 2−q^(−i).

## Zwei Hilfsbeobachtungen

Für ein beliebiges echtes Wort von Länge h, Summe S und Offset B gilt B/2^S ≤ q^h−1. Die Rekursion c'=(3c+1)/2^a mit c=B/2^S startet bei null und wird durch lauter Einsen maximiert. Dieselbe Abschätzung gilt für das leere Wort.

Wird von y über mindestens i−u+1 Kanten zurückgegangen (i≥u), können diese Kanten nicht sämtlich Tiefe eins haben. Die letzten i−u Einser sind rückwärts eindeutig. Danach liegt das Bild einer Zweierkante vor, also Rest 1 modulo 3. Es erlaubt keine Einserkante rückwärts. Damit kostet jedes solche Wort mindestens eine zusätzliche Halbierung.

## Fall b < i

Ohne Sonderzeichen oder bei b ≤ i−u nach dem Sonderzeichen gilt y+1=q^b(U^(i−b)(n)+1). Wegen U(x)+1 ≤ q(x+1) auf ungeraden Quellen ist z ≥ U^(i−b)(n) ≥ n. Die letzte Ungleichung folgt für alle Präfixe aus den Formeln und q^u>2.

Sonst ist S ≥ b+1. Die positive Klammer in

    z = (2^S/3^b)(y−B/2^S) ≥ 2q^(−b)(y+1−q^b)
      ≥ q^(i−b)(n+1)−2 ≥ n

ist durch i>b und n>1 gesichert.

## Fall b = i+c mit 0 ≤ c ≤ R

Sei x=U^c(z). Betrachte nur die letzten i Schritte von x nach y, mit Summe S und Offset B. Es gilt S ≥ A nach der zweiten Beobachtung oder trivial. Setze m=2^(S−A). Dann

    x = m(n−1)+x₀,      x₀ = (2^S Y(1)−B)/3^i.

Hier ist x₀ ganz und ungerade durch die erste Gleichung. Die erste Hilfsbeobachtung und Y(1)+1>q^i liefern x₀>0. Wegen B≥0 und der oberen Schranke für Y(1) gilt x₀<3m.

Trage nun die übrigen c echten Rückkanten von x aus parallel ab x₀ zurück. Nach j Schritten mit bisheriger Summe H_j ist die Differenz genau

    m 2^H_j (n−1)/3^j.

Für j<c ist die Differenz durch drei teilbar. Der nächste inverse Schritt (2^a t−1)/3 ist deshalb auch auf der Kopie ganzzahlig, positiv und ungerade. Positivität folgt aus positivem Zähler und Ganzzahligkeit. Damit hat die Kopie in Vorwärtsrichtung wirklich die gleichen exakten Tiefen. Sei z₀ ihr Start, H=H_c und λ=m 2^H/3^c. Dann

    z=z₀+λ(n−1),     0<z₀≤(2^H/3^c)x₀<3λ.

Falls z₀≥3, folgt λ>1. Falls z₀=1, erzwingt die **echte** kopierte Bahn U(1)=1 überall Tiefe zwei, also λ=m(4/3)^c≥1. In beiden Fällen z≥n. Das schließt auch i=0 und c=0 ein. Es wurde keine obere Schranke für einzelne Tiefen verwendet.

## Folgerungen und nächster Parameter

Für u=2, I=R=h≥2 liegt der kleinste positive Vertreter unter 4·6^h. Jeder Zeuge braucht max(i,b)>h. Die logarithmische Untergrenze gilt somit selbst bei konstanten Anfangsbewertungen. Für festes u und unbeschränkt wachsendes I,R entsteht kein natürlicher Grenzstart. Alle ternären Bedingungen zusammen erzwingen n=1, unvereinbar mit u≥2.

Bei erster höherer Tiefe genau zwei setze L=v₂(U^u(n)+1)−1 und s=v₃(n−1). Für s≥1 muss i>u+L oder b>i+s gelten. L ist aus v₂(3^u(n+1)+2^u)−u−2 berechenbar. Die Parameter messen die zweite Lauflänge und die Nähe zur Eins modulo Dreierpotenzen. Sie liefern eine notwendige Alternative, keine hinreichende obere Grenze. Für zwei oder mehr Zweierkanten ist Y(1)+1>q^i nicht automatisch gesichert. Eine Iteration dieses Beweises ohne neue Kontrolle wäre unzulässig.

[Kontrollen](research/round43/results.json) prüfen 210 Tripel mit u=2…6, I=u…10 und R=1…6 durch rekursive Rückwärtssuche. Der Satz stützt sich auf die Ungleichungen, nicht auf diese Stichprobe.
