# Nachtrag zum Abhängigkeitsgraphen

~~~mermaid
flowchart TD
 E[Exakte U-Kanten] --> B[Offene Offsetformel]
 B --> R[Restbudget am Schnitt]
 R --> M[Gemeinsame Restextrema]
 M --> D[Notwendiger Einschluss]
 B --> A[Abtragung durch Zweierbewertung]
 A --> I[Innenlücken]
 E --> K[Produkt und Logarithmus]
 K --> Q[Kosten über Mittelwerte]
 H[Höhenraster und Ketten] --> Q
 Q --> F[Auswahl der Halbwege]
 D --> F
 F -. offener Schritt .-> Z[Ausschluss aller Zusatzperioden]
 T[T-Blöcke] --> W[Determinante und Reserven]
 T --> G[Grenze der Besuchsränge]
 V[W23 und Injektivität] --> S[Summierbarkeit]
 S --> P[Kritische Präfixe]
 P -. fehlende Maskenschranke .-> U[Keine Flucht]
 Z --> C[Collatz]
 U --> C
~~~

Die gestrichelten Übergänge sind unbewiesen. Die Ranggrenze beschränkt die Anwendbarkeit eines Verfahrens und ist kein Pfeil zum universellen Abstieg. Der [Katalog](COLLATZ_BEDINGUNGSKATALOG_RUNDE_50.md) verzeichnet die Voraussetzungen.
