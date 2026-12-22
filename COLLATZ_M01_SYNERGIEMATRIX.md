# Welche Kombinationen wirklich etwas hinzufügen

Der Vergleich gilt jeweils für dieselben verfügbaren Daten. Eigenständig bedeutet eine neue mögliche Trennung gegenüber dem genannten schwächeren Test. Für vollständig bekannte Wege sind viele Zusatztests redundant.

|ID|Methoden|Beziehung und entscheidender Test|
|---|---|---|
|K1|Integral, Transport, Erhaltung|Die signierte Fläche prüft die Summe. Der Betrag vor der Integration erkennt die 10er-Liste. Volle Schnitterhaltung und W=0 sind äquivalent.|
|K2|W, Reste, Höhen|Ein gemeinsamer 24er-Test erkennt am 10er drei überschüssige Plätze, die 8 und 3 getrennt übersehen. Höhen beschränken die möglichen Vertreter.|
|K3|Graphen, Max-Flow, ganzzahlige Belegung|Hall und Einheitsfluss sind äquivalent. Gemeinsame Reservierung zwischen verschiedenen Endpaarstellen kann einzelne lokale Listen übertreffen.|
|K4|Symmetrische Funktionen, Momente, Bewertungen|Newton ist ein Basiswechsel. Gleiche Primzahlbilanzen implizieren Produktgleichheit, nicht Summengleichheit. Die 10er-Liste verlangt ein weiteres Moment oder einen anderen Schnitt.|
|K5|Fourier, Phasen, Reste|Volles Modulspektrum entspricht Histogramm. Zeitliche Phase setzt zusätzlich die Reihenfolge fest. Eine Messung auf dem Wertekreis liefert sie nicht.|
|K6|Konvexität, Streuung, Exponentialpreis|Untere Varianz bei unabhängig beschränktem Mittel verschärft Jensen. Bei exakter f-Summe keine weitere Abbuchung.|
|K7|Symbolik, De Bruijn, p-adisch|Endliche Masken sind kompatibel, natürliche Stabilisierung ist eine weitere Bedingung. Die tatsächliche Höhe entscheidet Kollisionen.|
|K8|Information, Wiederholungsreserve, Realisierbarkeit|Kurze Beschreibung genügt nicht. M3 verbindet die Zahl kleiner verschiedener Zustände mit nötiger Faktorvielfalt.|
|K9|Automaten, Erweiterung, Graphen|Feste Automatenleistung und Injektivität schließen subexponentielle Flucht aus, sofern der Indexautomat das Paritätswort tatsächlich erzeugt. Eine endliche Quotientenschleife beweist dies nicht.|
|K10|Dynamik, Potential, Wachstumsgrenzen|Die verschobene Energie ist eine Randidentität. Ein unabhängiger Status kommt erst von tatsächlich erzwungenen Häufigkeiten oder der M3-Komplexitätsgrenze.|
|K11|Integral, Differenzen, Euler–Maclaurin|Gerichtete Fehler verbessern kontinuierliche Näherungen. Auf einer exakt summierten Liste liefern sie keinen neuen Defekt.|
|K12|Transport, gerichtete Streuung, Endtiefen|Erst y,z reservieren. Dann verbleibende Kehrwerte und benötigte Plätze gemeinsam optimieren. Keine Addition von W und Varianz in unterschiedlichen Einheiten.|
|K13|Spektren, Transfer, Invarianz|Eigenwert eins und Knotenerhaltung messen bei endlichem Träger denselben Fluss. Ein beschränkter Raum aufgelöster Testfunktionen kann dennoch trennen.|
|K14|Majorisierung, diskrete Extrema, Logkorrektur|Bei gleicher Summe führt strikte Majorisierung zu streng verschiedenen Logprodukten. Gleiches Produkt und gleiche Summe der 10er-Listen verlangen daher Unvergleichbarkeit bei Majorisierung.|
|K15|Präfix, adaptiver Rückweg, Transportdefizit|Stärkste operative Kombination. Die Endpaare bestimmen verschiedene Mittelbudgets und blockieren unterschiedliche Zustände. Ein Preis muss pro Zweig gegen alle Belegungen gelten.|
|K16|Duale Approximation und Momentenerhaltung|Die Subtraktion von Nullsummen verkleinert die Lipschitz-Konstante. M2 gewinnt trotz gleicher erster Summe eine quantitative Schranke.|
|K17|Wechselzahl, Momentensperre, Restklassen|Wenige zulässige Vorzeichenwechsel und ein unabhängig erzwungener Ausschlag können zusammen nicht alle Momente treffen. Ohne Ausschlag bleibt die Nulltreppe.|
|K18|Primexponenten, binäre Optimierung und exakte Nachrechnung|Das Auffinden der 10er-Liste widerlegt die Hinlänglichkeit mehrerer Tests. Der ganzzahlige Zeuge beweist Existenz ohne Vertrauen in Solveroptimalität.|

## Abhängigkeiten

~~~mermaid
flowchart TD
 X[Quellen und wirkliche U-Bilder] --> D[Signierte Schnittfunktion]
 D --> W[W und quadratische Fläche]
 D --> M[Momente und Logprodukt]
 M --> A[Duale Preisverbesserung]
 W --> A
 P[Hinweg und Endpaar] --> H[Freie Listen mit Randbindung]
 H --> Z[Robuste Schnittpreise]
 A --> Z
 Z -. universelle Überdeckung fehlt .-> C[Keine Zusatzzyklen]
 I[Injektive T-Bahn] --> B[Bitmaske und Höhe]
 B --> F[Faktorzahluntergrenze]
 F --> Q[Keine subexponentielle automatische Flucht]
 Q -. übrige Wörter offen .-> U[Keine Flucht]
 C --> T[Konvergenz]
 U --> T
~~~

Die gestrichelten Pfeile markieren fehlende Schritte. Die Kritik an vollständiger Kodierung betrifft auch M und W, wenn sie erst nach Ermittlung des gesamten Pfades ausgewertet werden.
