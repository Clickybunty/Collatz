# Was die neuen Tests an früheren Bedingungen ändern

## D · Kontrollversuch gegen ein einfacheres Verfahren

Für eine Rotation an Stelle i und die t unmittelbar vorhergehenden Tiefen bilde S als deren Summe und B durch $B_0=0,\ B_{j+1}=3B_j+2^{S_j}$. Dann ist
$$x_i\equiv 2^{-S}B\pmod {3^t}.$$
Die [Kontrollrechnung](prefix39.py) läuft zyklisch über alle 33 Wörter und alle Positionen. Bei t=1 und t=2 bleiben in jeder Liste mögliche Vertreter. Bei t=3 und t=4 verliert jedes Wort mindestens eine ganze Liste. [Alle fehlenden Klassen](research/round39/history.json).

Damit genügt auf diesen Wörtern bereits der geordnete Test modulo 27. Das ungeordnete Potential modulo 81 hat den Vorteil eines gemeinsamen ganzzahligen Zertifikats ohne Festlegung von Vorgängerwerten. Seine strikte zusätzliche Ausschlusskraft gegenüber dem geordneten Test ist hier nicht belegt.

## B · Redundanz bei vollständiger Vorgeschichte

Erfüllt jede gewählte Zelle die korrekte t-stellige Vorgängerphase, dann hat ihr U-Bild automatisch die vorgeschriebene nächste Phase modulo $3^t$. Denn Multiplikation mit 3 löscht die älteste Ziffer und die Division durch $2^{a_i}$ ist invertierbar. Der neue Rest hängt nur von den letzten t Tiefen einschließlich $a_i$ ab. Alle Potentiale auf diesem Modul teleskopieren bereits auf den Resten. Der Einwand gilt auch für Summen über sämtliche Klassen desselben Moduls. Für andere Primzahlen ist die Multiplikation mit 3 invertierbar und dieser Vergessenseffekt fehlt.

## Bezug zu M1 bis M5

* **M1.** Ein gemeinsamer Tiefensuffix kann verschiedene freie Produkthüllen zulassen. Der neue eindeutige Randvertreter setzt zusätzlich die Größen- und Echtheitsbedingungen eines Cycle am Minimum voraus. Das Gegenbeispiel bei 29 bleibt gültig.
* **M2.** Bei der Vereinigung von Produkthüllen darf man einen fehlenden Schnitt mit der Obermenge als Ausschluss verwenden. Ein Treffer verlangt einen eigenen Zeugen. Siehe die unabhängige Prüfung und das Wort bei 46.
* **M3.** Schon drei aufeinanderfolgende Fehler reichen bei den letzten Endstücken bei 58 zur Trennung. Gleichheit wiederholter Tiefen und Nullsumme müssen in derselben Belegung gelten.
* **M4.** Für $T(n)=n/2$ bei geradem n und $(3n+1)/2$ sonst bleiben bei $N+m2^j$ die ersten j Paritäten gleich. Nach i Schritten beträgt der Unterschied $m2^{j-i}3^{a_i}$ mit der bis dahin aufgetretenen Zahl ungerader Schritte $a_i$. Das folgt induktiv durch Halbierung bzw. vorherige Multiplikation mit 3. Nach j Schritten bleibt $m3^{a_j}$. Für einen gegebenen Tiefenblock gilt entsprechend die affine Differenzformel. Ein Wechsel von Zweierklassen darf nicht stillschweigend über einen Listenwechsel hinweg fortgesetzt werden.
* **M5.** Für einen natürlichen Start stabilisieren sich die kleinsten nichtnegativen Vertreter seiner binären Präfixe, sobald der Modul den Start übersteigt. logBarrier liefert für Zyklusminima einen solchen Zeitpunkt vor Ende des exakten Randes. Unendlich viele echte Sprünge schließen einen natürlichen Vertreter aus. Endlich viele Sprünge oder ein stabiler Start beweisen keine Rückkehr.

## Getrennter Nebenauftrag

Eine unbeschränkte positive Bahn kann wegen Determinismus keinen Wert zweimal besuchen. Sie verlässt deshalb jedes endliche Intervall dauerhaft. In der logarithmischen Bilanz verschwinden die mittleren Korrekturen bei Flucht. Damit muss $\limsup S_j/j\le\log_2 3$ gelten, da $\log(x_j/x_0)$ schließlich positiv ist. Die periodische Summenidentität für F ist dort durch einen Endterm zu ersetzen. Der Ausschluss divergierender Bahnen bleibt offen.
