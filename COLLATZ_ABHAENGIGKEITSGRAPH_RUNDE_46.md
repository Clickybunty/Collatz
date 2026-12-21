# Abhängigkeitsgraph · Nachtrag 46

Die historische Graphdatei fehlte bei Arbeitsbeginn im Arbeitsbaum. Dieser Nachtrag ergänzt den versionierten Graphen aus f0257b8 und audit_44/data/graph.json, ohne die lokale Löschung zu überschreiben. Die direkten Lean-Abhängigkeiten stehen in research/round46/inventory.tsv, Spalte fünf.

|Quelle|Ziel|Übergang|
|---|---|---|
|Definitions, Cycle.step|Band46.path|Produktgrenzen für echte Quellen|
|small, Minimum, klassischer C-Schritt|minBound|Ausschluss kleiner Minima|
|limits, cone, price|bill|Budget in der Zeitreihenfolge|
|Leg.append, four|extension|Maximum eines endlichen Bandsets|
|bill, extension, minBound|cycleBudget|striktes Budget am Minimum|
|fourLength, offset, Leg|no22|Vierer- und Neunzehnerfenster|
|no22, zyklische Aufteilung|m≤22E|Papierbrücke|
|H-Test, 1054/665, Produkt|665m≤47k, Kehrwertgrenze|Rangargument und Potenzzertifikate|
|665m≤47k, 11025/6956|E≥35|Determinante und Mindestlänge|
|R41, zusätzliche Potenzlücke|E≥141|historische Rechenabhängigkeit|
|Phasenfenster, Injektion|quantitativer Rand|Zerlegung in Wege und Kreise|
|Z, Cut41|innere Schnittlücke|nur bei striktem innerem Schnitt|
|R43 Wortmasken, affine Tests|F7–F9|K1/K2, keine Voraussetzung für cycleBudget|
|R45 Fenstersperre|Methodengrenze|wechselnde Startwerte|

Kein Pfeil führt vom lokalen Randsatz zum allgemeinen Zyklusausschluss. Die Wurzel CollatzFormal importiert Run46 und Link45 parallel.
