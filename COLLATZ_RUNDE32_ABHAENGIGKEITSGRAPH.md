# Runde 32 · Mathematische Abhängigkeiten

Pfeile bezeichnen benötigte Eingaben oder einen angegebenen Übergang. Erst die gemeinsam eintreffenden Hypothesen reichen aus. Eine gestrichelte Kante bezeichnet eine offene Forschungsrichtung.

```mermaid
flowchart TD
  A["01 · exakte ungerade Schritte"] --> B["02 · affin transportierter Offset"]
  A --> C["Benachbarte Zustände teilerfremd"]
  A --> R["D03 · Anfang und Endklassen"]
  B --> D["ggT am Präfix und am Gegenschnitt"]
  D --> F["Primzahlpotenzen und Sehnen-ggT"]
  D --> S["Erstes Vielfaches und Quotient"]
  B --> L["Reine Multiplikation plus positives Delta"]
  L --> G["G02 · Rückkehr am festen Start"]
  S -->|zusätzlich m gleich 1| G
  G -->|Existenz am primitiven Wort| H["G03 · ganzzahlige Schließung"]
  B --> Q["Primitiver Zählervektor und q"]
  Q -->|q gleich 1| H
  B --> O["HH und Präfixhülle"]
  A --> T["cycleRun und exakte Bewertung"]
  T --> P["Gemeinsames Potential und Dreiecke"]
  P --> K["Komponenten mit gleichem Defekt"]
  P --> W["Lokale Intervallprojektion"]
  F --> W
  R --> W
  O --> W
  W --> X["Zertifikat mit 7 und 23"]
  F -->|gerichtete Reste zusätzlich| Y["Defektgitter"]
  R --> Y
  O --> Z["Enge Defekthülle"]
  Y --> J["defectPin"]
  Z --> J
  J --> U["Übertragung an ganze Komponente"]
  K --> U
  U -->|vollständige Abdeckung rekonstruiert| G
  U -.-> V["Offen · Widerspruch aus partieller Abdeckung"]
  X -.-> V
```

Der [alte Projektgraph](COLLATZ_ABHAENGIGKEITSGRAPH.md) dokumentiert die frühere Katalogstruktur. Das [Register](research/round32/catalog.tsv) enthält zusätzlich die automatisch erkannten alphanumerischen ID-Verweise in den Herleitungsfeldern. Diese Textverweise sind keine vollständige logische Ableitung. Die [Lean-Tabelle](formal/lean/INVENTORY32.tsv) gibt je Zeile Ursprungsmodul, Art, Namen, transitive Axiome und direkte projektinterne Konstanten im Beweisterm beziehungsweise Definitionswert an. Sie umfasst auch generierte Hilfsdeklarationen. Die Typen der neuen Hauptsätze stehen im [gesonderten Audit](formal/lean/AXIOMS32.txt).
