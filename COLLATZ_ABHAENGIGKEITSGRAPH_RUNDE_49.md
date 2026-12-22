# Abhängigkeitsgraph · Nachtrag 49

Der historische Graph bleibt in seinem vorgefundenen Zustand. Durchgezogene Pfeile bezeichnen Herleitungen, gestrichelte Pfeile offene Ziele.

~~~mermaid
flowchart TD
  A[U und zyklische Kanten] --> B[Words und openPath]
  B --> C[One49.offsetLoss]
  A --> D[R47 Minimum und Normalisierung]
  D --> E[Phase47.sparse]
  E --> F[Layers49.layers und seventeen]
  E --> G[Rangabschätzung P11]
  A --> H[Logkorrektur K]
  H --> I[Periodenraster P11]
  I --> G
  D --> J[R47 Rangzahl und R48 Fensterlast]
  J --> K[Preisuntergrenze und tangent]
  G --> K
  K --> L[Kapazitätstest F]
  H --> L
  D --> M[Anchor49.lifted und Präfixdecken]
  M --> N[Sieb für r gleich null]
  A --> O[Edge48.masks]
  O --> P[Anchor49.overlap und Blockkosten]
  C -.-> Q[Fehlendes Restwortlemma]
  N -.-> Q
  L -.-> Q
  Q -.-> R[Allgemeiner Zyklusausschluss]
~~~

[Formaler Umfang](COLLATZ_RUNDE49_LEAN_PRUEFUNG.md) · [Offene Kette](COLLATZ_RUNDE49_FEHLENDES_LEMMA.md). Die alternative Richtung über das Periodenraster setzt für die einfache Form Teilerfremdheit voraus. Die historischen hohen Endgrenzen sind keine Knoten der benötigten Beweiskette.
