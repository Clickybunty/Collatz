# Abhängigkeitsgraph · Nachtrag 47

Eigenständige Ergänzung wegen der bei Arbeitsbeginn lokal gelöschten historischen Graphdatei.

```mermaid
flowchart TD
  C[Cycle und Minimum] --> B[Band46 und Visits46]
  B --> L[Layer47]
  L --> S[Split47]
  S --> P[Phase47]
  P --> Q[Quota47]
  B --> K[Small47]
  K --> F[ThirtyFive47]
  Q --> F
  Q --> I[Interval47]
  P --> J[Jump47]
  R[Run46] --> J
  C --> H[Height47]
  H --> A[Rank47]
  A --> G[Dreierfreiheit und Fensterdeckung]
  P --> Y[Phasensortierung mit eigenen Potenztests]
  G --> U[Hochlaufpreis]
  Y --> M[Kapazität]
  U --> M
  M --> T[Ausschluss des Einzelpaars ab Schwelle]
  D[coverage.py] --> Z[Mindesthöhe 1008755705]
  Z --> I
  I --> E[Gesamtschluss ab 79335]
  T --> E
```

Die Kanten beschreiben mathematische Abhängigkeiten einschließlich Anwendungen. Die Zuleitung der Mindesthöhe zu Interval47 betrifft dessen Anwendung auf Papier. Die Quelldatei importiert allein Quota47. Die Bibliotheksabhängigkeiten und Axiome sind separat in research/round47 erfasst. P1 und die Phasenmethode erzwingen keine positive Zahl ausgelassener Besuche. Die allgemeine Belegungsfrage bleibt offen.
