# Abhängigkeitsgraph · Stand 39

Die historische Graphdatei fehlte bereits im Arbeitsbaum. Diese Fortschreibung ist separat versioniert. Die maschinenlesbare [transitive Relation](research/round39/dependencies.json) enthält für jeden der 629 Namen alle erreichbaren anderen eigenen Satznamen. Direkte lokale Verwendungen stehen in der letzten Spalte des [Inventars](formal/lean/INVENTORY39.tsv).

~~~mermaid
flowchart TD
  C[Klassische Rückkehr] <--> U[U-Rückkehr]
  U <--> W[Primitiver Cycle]
  W --> E[Minimum und exakte Schritte]
  E --> A[Additive Masse und Produkt]
  E --> R[Restklassen und Bewertungen]
  E --> B[Affine Ränder]
  A --> L[Logarithmische Schranken]
  M[Matveev und Farey-Nachbarn] --> L
  D[Abstieg unter 7000] --> L
  L --> S[Minimum kleiner als beide Randmoduln]
  B --> J[Eindeutige Randvertreter]
  S --> J
  J --> O[Kompatibilität der Mitte offen]
  R --> P[Potential modulo 81]
  B --> V[V2-Listen]
  V --> P
  P --> F[33 endliche Ausschlüsse]
  A --> H[H und H2 als hinreichende Ziele]
  V --> H
  H --> O
~~~

Die Doppelpfeile auf der obersten Ebene bezeichnen äquivalente Existenzfragen im zusätzlichen positiven Fall. Die Pfeile nach unten ordnen Beweiszutaten zu. Bei H wird die Gültigkeit notwendiger Tests verwendet. Ihre universelle Vollständigkeit folgt aus keinem Pfeil.

Die 3469 erreichbaren Paare erzeugen eine strikte partielle Ordnung. [audit39.py](audit39.py) prüft Zyklenfreiheit zwischen verschiedenen benannten Sätzen. Ein Matching verbindet zwei Kopien dieser Ordnung. Aus 253 Verbindungen entstehen 376 Ketten. Eine explizite Antikette derselben Größe beweist die Optimalität durch direktes Abzählen. Diese Breite misst fehlende Verwendungspfade, keine logische Unabhängigkeit.
