# M2 · Rückwärts durch Produktintervalle

Seien D>0, $I_p=[l,u]$ für eine Vorgeschichte und $J_{p,f}=[b,c]$ für eine dazu zulässige Ergänzung, alle Grenzen positiv. Trifft eine Belegung das Ziel, liegt ihr Präfixprodukt in $I_p\cap[D/c,D/b]$. Diese Intervalle schneiden sich genau bei $lb\le D\le uc$. Das folgt durch positive Multiplikation. Fehlt für jede zulässige Ergänzung der Schnitt, darf p entfallen. Kontakt am Rand bleibt erhalten. Der Umkehrschluss gilt für freie reelle Intervalle, nicht für die innerhalb davon liegenden diskreten Produkte.

Überlappende geschlossene Komponenten darf man exakt verschmelzen. Bei gleicher Zukunftsrelation darf man ihre Vereinigung fortpflanzen, denn positive Intervallmultiplikation verteilt sich über Vereinigung. Für ungleiche Beziehungen muss der Schlüssel die erlaubten Partner erhalten oder explizit vergrößern. D=10, Präfixwerte 4 und 6, Restwert 2 zeigen den Hüllenfehler. Bei nur erlaubten Paaren (2,3) und (3,2) erfindet die freie Kreuzung zum Ziel 9 einen Treffer. Auch eine perfekte Intervallvereinigung allein hilft dagegen nicht.

## Implementierung und Kosten

[pilot37.py](pilot37.py) speichert zunächst grobe Hüllen pro Position, Tiefensumme, letzter Tiefe und arithmetischer Zustandsliste. Der Schnitt zweier Progressionen wird über ggT, modularen Inversen und das erste Element im überlappenden Bereich geprüft. Rückwärts fixiert das Programm das exakte Endstück. Für jeden Anker vereinigt tighter die Produkte kompatibler Vorgänger und multipliziert mit den neuen Extremfaktoren. split erhält nach Division durch das Suffix das Ziel als Intervall. Beim Entfernen der aktuellen Liste dividiert es links durch den größten, rechts durch den kleinsten Faktor. Es prüft die gemeinsame Kante und bei gleichen Tiefen den Mittelschnitt vor dem rekursiven Abstieg. Die Bindungen werden im zweiten Durchgang überprüft. Die Obergrenze 32 Komponenten hätte nur zur gröberen Hülle zurückgeführt. Der größte tatsächlich beobachtete Wert war 26.

Eine Phase wird hier durch Tiefe und konkrete Progression repräsentiert. Bei rückwärtiger Verfeinerung werden vollständige Restpfade aufgebaut. Der Algorithmus bewahrt keine globale Injektivität in der ersten Schicht. Die 33 vollständigen Restwörter werden explizit gespeichert. Ein Beweis sublinearer Speicherung fehlt.

|Länge|Vorwärtszustände|verbundene Vorwärtskanten|Komponenten kumuliert / Spitze|Zähler für Lücken / M3|max. Zählerbits vorwärts|
|---|---:|---:|---:|---:|---:|
|29|7624|20283|387 / 13|1 / 0|440|
|41|57393|256244|327 / 1|0 / 0|880|
|46|46126|230099|97796 / 26|152 / 594|864|

Die Lückenzahl zählt Aufrufe, in denen die Hülle noch traf. Die M3-Zahl umfasst auch Zweige, die ein späterer Test hätte entfernen können. Bei 29 entfällt die alte Aufspaltung mit vier Teilzuständen. Der frühere Lauf bei 29 benötigte in einer Vergleichsmessung 0,769 s und 924520 Byte, der neue 0,946 s und 1069548 Byte. Gemessen wurden Wandzeit und Spitzenwert der mit tracemalloc verfolgten Python-Allokationen, kein Prozess-RSS. Die direkte exakte Kontrolle aller 595 Anker-Summen-Paare bis 50 brauchte nur 3954 U-Schritte, rund 1,2 ms einschließlich Ankererzeugung ohne Speicherinstrumentierung. Sie prüft reale Rückkehr, keine wechselnden Kantenzeugen. Die Verfahren haben verschiedene Aussagen. Kein Geschwindigkeitsgewinn gegenüber der direkten Fortsetzung.

[Schichtdaten](research/round37/pilot.json) umfassen im Referenzlauf 23209 Byte, [Restzertifikate](research/round37/checks.json) 6489 Byte und die [zwei Produktzeugen](research/round37/pair.json) 973 Byte, jeweils vor etwaiger Zeilenumwandlung. Die Schichtdaten sind Zähler und Restwörter. Zur Kontrolle der Vollständigkeit muss die dynamische Rechnung wiederholt werden.
