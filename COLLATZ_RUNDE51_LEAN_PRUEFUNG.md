# Abdeckung der formalen Prüfung

[Balance51.lean](formal/lean/CollatzFormal/Balance51.lean) im Namensraum Collatz.R51. Lean 4.36.0, eigenes Projekt in leerem temporärem Verzeichnis. Basis a6fe88952054ca133b6b7b5661adaf9211cd7649. Die 106 bisherigen Module wurden aus den versionierten Projektpfaden neu gebaut, danach Balance51 und die importierende Projektwurzel. Keine fremden unversionierten Module übernommen. Externe Paketrevisionen mit dem Lake-Manifest verglichen, deren vorhandene Buildprodukte verwendet.

|Wurzeln|Genaue Aussage|
|---|---|
|pair, split|Algebra der zwei letzten echten Kanten und ganzzahliger Restbedarf|
|shift, cyclePrice|Zyklische Summenverschiebung und Verschwinden jedes ganzzahligen Preises für Cycle unter U|
|oddCost|Geradheit jeder Paarung zweier ungerader Listen, daher bei Positivität mindestens zwei|
|area, modulus, sortedArea|Anzahl belegter Zellen, gleichgerichtete Summe und sortierte diskrete Wasserstein-Identität|
|hallLoss|Kardinalität einer injektiven Bildauswahl unter einer Kapazitätsgrenze|
|edge, spread, cycleSpread|Rationale Kantenlücke, quadratische Summierung und Spezialisierung auf Cycle mit unterer Höhe N und angegebenem Mittel|
|tangent, jensen|Strikte reelle Tangentenschranke für ln und endliche quantitative Summenform|

[Build](research/round51/build.json) · [Inventar](research/round51/inventory.tsv) · [Deklarationen](research/round51/declarations.json) · [Axiome](research/round51/axioms.txt) · [Nanoda](research/round51/kernel.json)

4042 Inventareinträge und 1311 zugeordnete Quelldeklarationen. 980 öffentliche und 20 private Sätze wurden transitiv geprüft. Alle 14 neuen Wurzeln verwenden propext, Classical.choice und Quot.sound. Der Export mit Abhängigkeiten über 152672435 Bytes wurde von Nanoda angenommen. Ohne Freigabe von propext wurde er mit Rückgabecode 1 und der erwarteten Axiomdiagnose abgewiesen. Kein unbenutztes Altmodul wird dadurch als separat durch Nanoda geprüft ausgewiesen.

Die Aussagen über zusammengesetzte Hall-Listen, die 665 Verschiebungen, die Erschöpfung bis neun, die Euler-Funktion, analytische Integrale und den Fluchtgrenzwert sind nicht vollständig formalisiert. Cycle enthält die periodische Kantenrelation, Ungeradheit, Verschiedenheit und >1. uniqueStep identifiziert die wirkliche U-Abbildung. Die Projektwurzel zeigt die Einbettung in C. Kein neuer Satz leitet die allgemeine Collatz-Aussage her. Die historischen Entladungen E≥141, k≥79335 und E≥358 einschließlich des Restfalls 47468/75235 bleiben offen.
