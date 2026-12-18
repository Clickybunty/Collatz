# Abhängigkeiten nach Runde 40

[Transitive Verwendung](research/round40/dependencies.json) · [direkte lokale Abhängigkeiten](formal/lean/INVENTORY40.tsv) · [Prüfprogramm](audit40.py)

~~~mermaid
flowchart TD
  C[ClassicalGoal] <--> O[OddGoal]
  O <--> W[WordGoal]
  O <--> D[Positive Nullphasendistanz für N über eins und j positiv]
  X[Exakte Schritte] --> P[Produktform]
  P --> T[Teleskopform]
  T --> D
  X --> F[Gewichtete Verluste]
  X --> Z[Abstieg bei Schritt 559]
  Z --> K[Schranke S kleiner K widerlegt]
  L[logBarrier] --> H[Höhen unter 2 hoch b]
  V[V2 und nichtleere Listen] --> H
  H --> R[Rekonstruktion]
  A[Gemeinsame Bildreste] --> R
  G[kgV-Schranke] --> R
  R --> U[Endliche abgeschlossene Menge]
  U --> N[Existenz eines Zusatzzyklus]
  C <--> J[Universeller H3-Ausschluss]
  B[H] --> B2[H2]
  B2 --> J
~~~

Die Grafik mischt mathematische Folgerungen und Beweiszutaten. Für die Distanz gilt die Quantifikation über ungerade N. H3 bezeichnet die Ablehnung aller Eingaben, die abgeschlossene Menge deren möglichen Gegenzeugen. Die vollständige H3-Äquivalenz ist B. Der Lean-Graph misst ausschließlich Implementierungsabhängigkeiten. Er enthält 3579 erreichbare geordnete Paare unter 673 benannten Sätzen. 273 Matchingkanten liefern 400 Ketten. Eine geprüfte Antikette derselben Größe belegt die Breite, keine logische Unabhängigkeit. Die schon vor dem Auftrag im Arbeitsbaum fehlende historische Graphdatei bleibt unangetastet.
