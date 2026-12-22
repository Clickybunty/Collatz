# V01 · Verbindliche Sprache vor der Sachprüfung

Grundraum positive ganze Zahlen. T ist hier der volle Schritt n/2 bei geradem n, 3n+1 sonst. S halbiert auch das ungerade Ergebnis sofort. Historisch stehen C oder Collatz für T und oft T oder shortcut für S. Die jeweilige Formel entscheidet. U wirkt ausschließlich auf positiven ungeraden n mit a(n)=v₂(3n+1) und U(n)=(3n+1)/2^a. Ein U-Schritt benötigt a+1 volle oder a verkürzte Schritte. Andere Regeln 3n+c, rationale Fortsetzungen und Wortabbildungen erhalten eigene Domänen. Bei ITERATION unterscheiden wir Schrittzahl, Zahl der ungeraden Eingaben und Anzahl der Halbierungen.

|ID|Objekt und Definition|
|---|---|
|A|Bekannter T-Umlauf 1,4,2. Bei S bleiben 1,2.|
|B|Positiver U-Fixpunkt, also (2^a−3)x=1, eindeutig x=1.|
|C|Positiver periodischer Umlauf außerhalb A, unter Rotation identifiziert.|
|D|C mit kleinster Periode, alle Zustände vor dem Schlusspunkt verschieden.|
|E|Mehrfache Aufzeichnung desselben Umlaufs, kein neuer Träger.|
|F|N ist kleinster Umlaufwert, automatisch ungerade durch Halbierung.|
|G|Maximum H des vollen Umlaufs. Das ungerade Maximum Hₒ ist separat zu zählen.|
|H|Zustandsmenge des T-Umlaufs ohne Wiederholungen.|
|I|Ungerader Teil von H, U permutiert ihn.|
|J|Gebiet B(Z) aller n, für die ein j≥0 mit T^j n in Z existiert.|
|K|M=min B(Z), einschließlich der Seitenäste.|
|L|G=min der positiven Starts ohne Besuch der Eins, falls diese Menge nichtleer ist. Für jedes C gilt G≤M≤N.|
|M|Unbeschränkte positive Bahn. Sie ist injektiv und verlässt jede endliche Menge endgültig, da eine Wiederholung Periodizität erzwingt.|
|N|Endlicher tatsächlicher Präfix mit festem Start und korrekten Übergängen.|
|O|Formales Wort a aus positiven ganzen Tiefen ohne festgelegte ganzzahlige Bahn.|
|P|Wort mit tatsächlichem positivem ungeradem Start und allen exakten Bewertungen. Realisierung am vorgeschriebenen N ist stärker als Existenz irgendeines Starts.|
|Q|Positive rationale Zustände mit vorgegebenen affinen Übergängen. Zweierbewertung verlangt gesondert ungerade Zähler und Nenner nach Kürzen.|
|R|Positive reelle Lösung derselben affinen Gleichungen ohne Paritätsbegriff.|
|S|Gelockerte Auswahl zulässiger Positionen ohne sämtliche Zeit- und Kantenbedingungen.|
|T|Vereinigung aller periodischen Punkte der jeweils genannten Abbildung.|
|U|Deren Teil außerhalb des bekannten Umlaufs.|
|V|Vollständig invariant heißt x∈B genau dann wenn f(x)∈B. Vorwärts allein gilt nur die Hinrichtung, rückwärts allein die Rückrichtung.|
|W|Endliche tatsächliche Quellen mit Bildmultimenge, ohne verlangten Schluss.|
|X|Projektionsmodell mit endlichen Restklassen, Kosten oder aggregierten Merkmalen.|

Buchstaben als Objektcodes stehen nur in Tabellen. In Formeln sind T,S,U Funktionen und A=Σa. N und M dürfen nicht ohne weiteren Beweis vertauscht werden. Eine primitiv notierte U-Periode hat k verschiedene ungerade Werte, A verkürzte und A+k volle Schritte. Bei formalem Indexvergleich wird x_k=x₀ nicht als zusätzliches Paar getestet.

Achtung bei älteren Texten. COLLATZ_BEDINGUNGSKATALOG.md:84 und Runde 9 verwenden M für das ungerade Maximum Hₒ. Die Schreibweise M≥2N+15 darf nie auf das Gebietsminimum übertragen werden.
