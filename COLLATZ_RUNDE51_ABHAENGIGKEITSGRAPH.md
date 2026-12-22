# Nachtrag zum Abhängigkeitsgraphen

```mermaid
flowchart TD
  U[Exakte U-Kanten] --> A[Affine Rekursion]
  A --> P[Endpaar und Summenindex]
  U --> B[Kehrwertlücken]
  B --> C[Kantenformel]
  B --> F[665 Verschiebungen ab Mindesthöhe]
  C --> J[Jensen-Budget]
  F --> J
  R[R47 bis R49 Phasen und Lasten] --> J
  R --> H[Hall mit verschiedenen Zeiten]
  H --> L[Gemeinsame Listen]
  P --> L
  J --> L
  L --> S[Schnittpreise je Zweig]
  S -. universelle Überdeckung offen .-> Z[Keine Zusatzzyklen]
  E[Radikalbasis] --> Q[Exakter Gleichheitstest]
  Q -. Positivität offen .-> Z
  T[T-Paritätsmaske] --> M[M3 und Rekordhöhen]
  M -. allgemeine Wörter offen .-> I[Keine Flucht]
  Z --> V[Zusammen mit I folgt Collatz]
  I --> V
```

Die gestrichelten Pfeile markieren fehlende Aussagen. Die beiden Varianzgrenzen werden als Alternativen genutzt. Die historische, im Arbeitsbaum bereits gelöschte Graphdatei wurde nicht verändert.
