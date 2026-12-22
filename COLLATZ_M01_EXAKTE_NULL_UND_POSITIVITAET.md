# Wann ist ein Rest wirklich null?

Für n = 2^73−1 ist der Nenner 3n = 28334198897217871282173. Der Abstand von 3n+1 zu 3n ist als Ganzzahl eins. Mit x = 1/(3n) folgt durch Integration der fallenden Funktion 1/(1+t)
$$0<\frac{1}{3n+1}<\ln(1+x)<\frac1{3n}.$$
Das ist das Vorzeichenzertifikat. Die binäre Näherung 3,529303946892918·10⁻²³ ist problemlos darstellbar. Bei Rundung zum nächsten Wert ist sie kleiner als die halbe Schrittweite 2⁻⁵³ oberhalb von 1. Deshalb wird **die Eingabe des Logarithmus** zu 1 gerundet. log1p(x) bewahrt hier die Größenordnung. Die Bibliotheksausgabe hat keine zugesicherte Richtung.

|Prüfgröße|Exakte Entscheidung|Gefahr und Behandlung|
|---|---|---|
|exp(x)−1, 1−exp(−x), 0<x<1|x < exp(x)−1 < x/(1−x) aus Potenzreihe, x/(1+x) < 1−exp(−x) < x aus exp(x)>1+x und der Tangente bei −x|Für die Anzeige expm1(x), −expm1(−x). Beide naiven Ergebnisse werden bei obigem x null.|
|1−(3n+1)/(4n)|Vergleiche n−1 mit 0. Abstand zu 1/4 genau 1/(4n).|Bei 73 Bit erscheint das Ergebnis als 1/4. Die strikte obere Grenze geht verloren.|
|A ln 2−k ln 3|Vergleiche 2^A mit 3^k oder umschließe beide Logarithmen rational.|Getrennte Rundung kann sogar das Vorzeichen unentscheidbar machen.|
|Rückkehr|Δ=B−(2^A−3^k)N als Ganzzahl, bei tatsächlichem Endpunkt gleich 2^A(x_k−N).|Erst subtrahieren, dann für die Anzeige normieren. Bei verschiedenen ungeraden Endpunkten gilt bedingt \|Δ\|≥2^(A+1). Das beweist keine Verschiedenheit.|
|Streuung|V=k⁻¹ Σ über i<j von (1/x_i−1/x_j)² als Bruch. Für n,n+2 genau 2/[n²(n+2)²].|Selbst die Paarform scheitert, wenn bereits beide Reziproken gleich gerundet sind.|
|Fläche und W|Sortiere ganzzahlige Sprungstellen. Addiere Intervalllänge mal Betrag der ganzzahligen Zähldifferenz.|Zwei einzelne Massen bei n,n+2 haben W=2, nach Rundung der Koordinaten hier W=0.|
|Kapazität|Bei K in [l,h] liegt c−3NK für N>0 in [c−3Nh,c−3Nl]. Eine untere Preisschranke mindestens am oberen Ende widerlegt eine strikte Kapazitätsgrenze.|Bei Überlappung bleibt der Test offen. Keine Entscheidung durch Toleranz.|

## Große lineare Form

Für m=2,3 sei v=(m−1)/(m+1). Integration der geometrischen Reihe für 2/(1−v²) liefert
$$L_m=2\sum_{j=0}^{119}\frac{v^{2j+1}}{2j+1},\qquad 0<\ln m-L_m<\frac{2v^{241}}{241(1-v^2)}.$$
Für A=123139092617126647266, k=77692117359936589403 liefert die Subtraktion mit nach außen gerichteten Grenzen
$$34044390980673233025 < 10^{40} K < 34044390980673233026.$$
Die direkte binary64-Auswertung ergab 0. Die exakten Vergleichspaare (84,53) und (75235,47468) haben negatives bzw. positives K, kontrolliert zusätzlich über ganzzahlige Potenzen. Ein positives K ist mit einer Rückkehr vereinbar und unterscheidet sich vom Rückkehrfehler.

## Grenzen des Zahlenbereichs

Die Tests verwenden n=2^b−1. Bei b=1024 überschreitet n den Bereich einer endlichen binary64-Konversion. Der Quotient 1/(3n) ist als subnormaler Wert noch darstellbar. Bei b=1073 liegt er knapp oberhalb der halben kleinsten positiven Einheit, bei b=1074 darunter. Dann erhält selbst log1p bereits die Eingabe null. Bei b=64 ist schon 3n+1 für uint64 zu groß. Die Simulation modulo 2^64 zeigt den Informationsverlust. Das sind Beobachtungen zu Rechenwegen, keine Gegenbeispiele zu mathematischen Identitäten.

[Audit und Wiederholungen](COLLATZ_M01_NUMERISCHES_INTEGRITAETSAUDIT.md) · [Daten](methodM01/numeric.json)
