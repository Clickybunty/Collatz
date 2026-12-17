# Beweisbeziehungen und gemeinsame Zustände

```mermaid
flowchart TD
  A[Wort, Anker und Minimum] --> B[Vorwärtsintervalle]
  A --> C[Ausgangsbewertung und kurze Vergangenheit]
  A --> P[gerichtete Präfixreste]
  P --> Q[ggT-Projektion]
  B --> D[gemeinsame Zustandsdomänen]
  C --> D
  D --> K{Schnitt 40}
  E[Sehnentransport] --> K
  D --> J{Schnitt 134}
  E --> J
  P --> J
  D --> T{Schnitt 77}
  E --> T
  F[positive relative Zunahme] --> T
  E --> W[Komponentengewichte]
  W --> M{Linkskern K3}
  D --> M
  W --> R[geometrische Summe]
  R --> H[K4 modulo 5]
  H --> I[Hebung modulo 25]
  E --> U{gemeinsamer Anstieg}
  A --> V[Schranke für X und Y]
  V --> U
  A -. gesonderter Vergleich .-> G[G02 und G03]
```

Eine Raute benötigt alle eingehenden Daten. Die gestrichelte Referenz wird nicht zurückgespeist. K1 betrifft den Variablenschnitt vor jeder Kombination. In K2 teilen die Wege y und e. In K3 teilen die zwei Wegzeilen e und f, die Enden bleiben verschieden. K4 teilt den Fehler nur innerhalb einer Vierergruppe. Die Referenz M0 darf ein früheres Scheitern nachweisen, ohne als Prämisse der Trennung verwendet zu werden.

[core.json](research/round33/core.json) enthält für jede Regel eine Liste unmittelbar verwendeter Regeln als gemeinsame Hyperkante und deren Rückverweise. Diese Listen beschreiben mathematische Bausteine und keine vollständige Beweistaktik. Die konkreten Lean-Abhängigkeiten stehen in der letzten Spalte des [Inventars](formal/lean/INVENTORY33.tsv). Die [alten Referenzen](research/round33/legacy.json) sind aus den Katalogtexten gelesene Verweise. Insbesondere belegt das bloße gemeinsame Auftreten zweier IDs keinen Implikationssatz.
