# Was der Vergleich tatsächlich trennt

**Regression.** N=47, j=7, Präfix 47,71,107,161,121,91,137,103, S=10. Mit t=10,s=17 ergeben sich 2127 Wörter unter den beiden Decken, davon 102 mit B≡78337 mod 216. Bei (1,3) sind es 101 im Intervall [98857,242929], bei (5,3) eines mit 74665. Der Vorwärtsschritt allein lässt alle 102. y=125, z=83 bzw. 1333 sind ungerade, dreierfrei, ohne Kollision und erfüllen beide Kanten. q=8 und (d,R_M)=(13,4153),(9,6713). Im ersten Fall fehlt schon das Minimum 6305. Im zweiten ist der notwendige Zuwachs 408 keine der möglichen Suffixsummen 0,128,320,608,1040,1688,2660,4118. Diese entstehen durch die einzige verdoppelte Tiefe. Die allgemeinen Decken sind notwendige, keine hinreichenden Höhenprüfungen.

**Gleiche Daten für A bis H.** N=31, k=17,A=27,j=4. Der Hinweg 31,47,71,107,161 hat S=4. t=13,s=23,R=3360845. Alle Angaben mit Modulus 216.

|Test|Befund|
|---|---|
|A Gesamt|1995 von 138335, Intervall [2702261,18737021]|
|B Endpaar| (1,8) und (2,6) überleben, (5,2) und (3,2) scheitern|
|C nächster Schritt|161→121 mit Tiefe 2, alle 1995 bleiben|
|D C plus fünf inverse Schritte|148 Wörter in sechs Gruppen. (1,3,1,2,6) und (2,1,1,2,6) überleben|
|E vollständiges Matching der gelockerten Listen|Die unten angegebene Auswahl belegt alle Quellen und alle Bilder jeweils injektiv|
|F Standardschnitte|Dieselbe Auswahl gleicht alle vorab benannten Schnitte aus. Das volle Raster entdeckt ihren Fehler|
|G exakte Offsets|Kein Treffer. Deterministische Simulation entscheidet ebenfalls|
|H D plus zwei Teiltiefen als Summe|Kein Intervall trifft R. Damit scheitert auch die gemeinsame Verschärfung mit E und F|

E verwendet pro Position alle ungeraden dreierfreien Quellen über N im Wachstumsbereich mit richtiger Bewertung des gewählten Wortes, U-Bild ≥N, den fixierten Präfix- und Suffixkanten und einmaliger Nutzung je Liste. Der konkrete Zeuge in [joint.json](research/round51/joint.json) genügt zum Beweis der vollen Matchinggröße. Der Test erzwingt keine Gleichheit aller Ziel- und Quellwerte. Verlangt E bereits U(xᵢ)=xᵢ₊₁ an jeder Stelle einschließlich Naht, fällt er mit G zusammen. Eine exakte Methode kann keine negative Instanz übersehen.

E und F liefern hier einen Zeugen im gleichen Grundraum, nicht für jedes Extremum. Der strikte Gewinn betrifft bedingte Intervalle gegenüber D und Einzelstatistiken. Keine neue absolute Periodenschranke. Schon unabhängige ältere Kleinbereichstests reichen aus.
