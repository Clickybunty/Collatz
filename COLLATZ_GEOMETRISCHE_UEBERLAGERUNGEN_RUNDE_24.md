# Registrierung und Überlagerung

Im [Atlas](research/visualizations/round24/index.html) sind 13 Ansichten für jede der Grenzen 1000, 10 000 und 100 000 wählbar. Jede Zahl behält innerhalb einer Anordnung ihren Ort. Hellgrau zeigt die Grundmenge, dunkle Linien alle im Fenster bleibenden Kanten, Grün den sichtbaren Anteil der Bahn ab 27. Aus- und Wiedereintritt werden nicht überbrückt. Kanten sind ohne Pfeil gerendert. Die Richtung ergibt sich aus C beziehungsweise U. Überdruck hängt von Strichbreite und Deckkraft ab.

[G01](research/visualizations/round24/G01-10000.png) zeigt Fibonacci-Werte, [G02](research/visualizations/round24/G02-10000.png) Primzahlen, [G03](research/visualizations/round24/G03-10000.png) die Schnittmenge. [G04C](research/visualizations/round24/G04C-10000.png) verbindet gerade n mit n/2 und ungerade n mit $3n+1$. [G04U](research/visualizations/round24/G04U-10000.png) verwendet ausschließlich ungerade Starts und U. Alle V-Bilder verwenden U.

| Beispiel bis 10 000 | Sichtbarer Befund | Einordnung |
|---|---|---|
| [V01](research/visualizations/round24/V01-10000.png) | Rote Rauten ordnen sich achsennah an. Die Bahn trifft 233. | A für Winkelidentität und konkreten Treffer. Gerade Fibonacci-Werte können keine U-Knoten sein. |
| [V02](research/visualizations/round24/V02-10000.png) | Blaue Punkte liegen häufig auf Zielknoten. | A für Ausschluss der Vielfachen von 3, S für mittleren Eingangsgrad. |
| [V03](research/visualizations/round24/V03-10000.png) | Die Sterne bilden eine dünne Auswahl des Fibonacci-Arms. | A für Teilmenge, keine kritische Fibonacci-Primzahl. |
| [V04](research/visualizations/round24/V04-10000.png) | Sacks ordnet Quadrate auf einer Achse an. | A für Quadrate, O für ähnliche Linienbündel. |
| [V05](research/visualizations/round24/V05-10000.png) | Eckige Schalen und Primzahldiagonalen verändern die sichtbaren Richtungen. | A für die Eckpolynome, O für Kantenkreuzungen. |
| [V06](research/visualizations/round24/V06-10000.png) | Sterne überdecken die gemeinsamen roten und blauen Marken. | A für die Schnittmenge. Die dunkle Mitte hängt vom Überdruck ab. |

Für V04 und V05 ist die Registrierung eine diskrete Zuordnung über die Zahl n. Beide Enden jeder U-Kante und alle Primmarken werden **neu** durch dieselbe Sacks- oder Ulam-Funktion gezeichnet. Die Goldscheibe wird weder gedreht noch auf ein fremdes Bild gelegt. [Sacks allein](research/visualizations/round24/Sacks-10000.png) und [Ulam allein](research/visualizations/round24/Ulam-10000.png) sind die Kontrollen. Bei hoher Dichte können getrennte Punkte dasselbe Pixel belegen. Als Treffer zählt nur gleiche Zahl.
