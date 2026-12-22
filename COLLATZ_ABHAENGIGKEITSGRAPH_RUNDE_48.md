# Abhängigkeitsgraph · Nachtrag 48

Die bereits lokal gelöschte historische Graphdatei bleibt unangetastet. Dieser Graph gibt mathematische Abhängigkeiten an. Die exakten formalen Verwendungen stehen im [transitiven Inventar](research/round48/inventory.tsv).

~~~mermaid
flowchart TD
  C[Cycle und Minimum] --> L[Layer47 und Split47]
  L --> D[Occupy48 und Defizitsumme]
  L --> H[Gaps48 und Hochlaufgrenzen]
  C --> U[Band48 und Einzelschritt]
  U --> P[P4 Boden und Offsetprüfung]
  P --> J[Erste Kollision 21 und Stufe sechs bei 17]
  J --> D
  M[M01 und offene Wege] --> F[Edge48 und Defekt]
  F --> A[Adaptive Kanten]
  X[Matveev und rationale Einschließung] --> A
  L --> T[Phase47 und topCount]
  R[Rank47] --> Q[Load48 und Preis]
  T --> Q
  Q --> B[Vergleich mit strikter Kapazität]
  Y[Dreierverfeinerung und Logintervall] --> B
  D --> O[Offene globale Belegung]
  H --> O
  A --> O
  B --> O
~~~

P4 und der Vergleich B enthalten endliche Rechnungen außerhalb des Kernels. Die Anwendung von D braucht P4 nur zur Beurteilung der Schärfe. Das allgemeine Summenlemma hängt nicht von der Erschöpfung ab. Das [Register](COLLATZ_GEGEBENHEITEN_REGISTER.md) und der [Stand](FORSCHUNGSSTATUS.md) enthalten den Verweis auf diese Runde.
