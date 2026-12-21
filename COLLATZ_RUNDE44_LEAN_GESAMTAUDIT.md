# Formale Nachprüfung des festgeschriebenen Quellstands

**Ergebnis des erneuten Laufs.** Alle 79 eigenen Bibliotheksmodule wurden in ein leeres temporäres Verzeichnis aus Git exportiert und in Importreihenfolge mit maximal drei gleichzeitigen Prozessen übersetzt. Der Projektpfad .lake/build wurde aus LEAN_PATH entfernt. Der Prozess verwarf Suchpfade mit alten CollatzFormal-Verzeichnissen. Das Wurzelmodul wurde zuletzt übersetzt. 28 weitere Lean-Dateien im Baum sind außerhalb dieser Bibliotheksmenge, unter anderem frühere Prüf- und Inventurtreiber. Sie erzeugen keine zusätzlichen Forschungssätze in der importierten Umgebung.

[Build und alle Module](audit_44/data/build.json) · [Inventar](audit_44/data/inventory.tsv) · [Namen, Typen und Zeilen](audit_44/data/catalog.json) · [Axiomausgaben](audit_44/data/axioms.txt) · [Suchtreffer](audit_44/data/trust.json)

Lean 4.36.0, x86_64-w64-windows-gnu, Compiler 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842, Matveev 4ecdc9f1dc6bac40a7f61ca41f620b176704e550. Die weiteren Pakete plausible, LeanSearchClient, importGraph, proofwidgets, aesop, Qq, batteries und Cli sind mit vollständiger Revision im Buildprotokoll aufgeführt. Die zehn HEADs wurden mit dem [Manifest](formal/lean/lake-manifest.json) verglichen. Externe bereits gebaute Bibliotheken wurden verwendet. Ein Rebuild der Toolchain und der externen Pakete sowie eine Prüfung auf lokale Änderungen jeder externen Quelldatei stehen außerhalb dieses Tests.

## Zählung und Vertrauen

Der Lean-Treiber liest die importierte Umgebung aus und erfasst 3 144 lokale Deklarationen einschließlich generierter Hilfsobjekte. Die Quellzuordnung prüft Modul, Art, Namensende, Privatheit und Eindeutigkeit. 1 048 benannte Deklarationen bestehen aus 784 Sätzen, 254 Definitionen, acht Strukturen und zwei weiteren induktiven Typen. Die 2 275 verschiedenen externen Referenzen umfassen auch Grundtypen, Operationen und Taktikprodukte. Sie sind keine Zahl fremder Theoreme. Insbesondere ruft [matveev23](formal/lean/CollatzFormal/Logarithms.lean) Matveev.matveev_real auf.

Für jeden Namen wurden die transitiven Axiome über collectAxioms ermittelt. Ein zweiter Lauf erzeugte explizite #print axioms für 764 öffentliche Namen im Sammelimport und 20 private Namen direkt in Kopien ihres Moduls. Der Abgleich verglich die Multimengen einschließlich der voll qualifizierten Namen.

| Axiommenge | Zahl |
|---|---:|
| leer | 11 |
| propext | 65 |
| Classical.choice | 1 |
| propext und Quot.sound | 66 |
| alle drei | 641 |

propext identifiziert äquivalente Propositionen, Classical.choice wählt aus bewohnten Typen und Quot.sound identifiziert äquivalente Repräsentanten im Quotienten. Die Axiomlisten enthalten weder sorryAx noch eine weitere Annahme. Der Quellscan findet nach Ausblenden der Druckkommandos drei Kommentare und zwei Zeichenketten der Inventur. Keine aktive Verwendung von sorry, admit, eigenen Axiomen, native_decide, decide +native oder den untersuchten Compilerbrücken wurde gefunden. Kernelentscheidungen durch decide sind von nativer Auswertung zu trennen. Beide Axiomprüfungen benutzen Lean. Sie sind keine voneinander unabhängigen Kernelimplementierungen. Vertrauen bleibt in Kernel, installierte Binärdateien, externe oleans, Export- und Auswertungssoftware erforderlich.

## Semantische Gegenkontrollen

| Fundstelle | Geltungsbereich | Unzulässiger Schluss |
|---|---|---|
| Definitions.Cycle und Bridge39.target | Werte >1, ungerade, periodisch, injektiv innerhalb einer Periode. Die Brücke reduziert auf primitive Wörter. | Jede periodische Liste dürfe als erster Umlauf gezählt werden. |
| Mask.maskIff | Ungerade Enden und positive vorgegebene Tiefen | Eine beliebige rationale affine Lösung sei eine U-Bahn. |
| OrbitDrift.Cycle.narrowBarrier | Zusätzliche Enge und explizite logarithmische Untergrenze als Parameter | Leere zusätzliche Axiommenge beweise die Hypothesen des Satzes. |
| Cut41.firstLength | Erster positiver Schnitt, N≥7000, Rest ≥0 | Jede Bahn besitze einen solchen Schnitt mit Rest ≥0. |
| Shell42.finitePath und Synthesis42.uniquePower | Injektivität eines Abschnitts bzw. Masse ≤2 und kein Abstieg am positiven Schnitt | Die endliche optimierte Massenschranke sei bereits Bestandteil dieses Lean-Satzes. |
| R42.unbounded | Für jedes Fenster ein gegebenenfalls anderer Start | Ein einziger Start entkomme für immer. |
| R43.classC | C sendet Rest 2 auf 1 modulo 3 | Dasselbe gelte ohne Änderung für U. |
| R43.countClasses | Endliche Filter modulo 36 und 144 | Der Siebenerzähler sei in Lean formalisiert. |
| R42.jumps und inverseSplit | Äquivalenzen mit expliziter Allquantifikation über Light-Pläne | Die Hebungseigenschaft sei bewiesen. |

Die [40 Kernzuordnungen](COLLATZ_RUNDE44_SATZINDEX.md) verweisen auf die einschlägigen Beweisteile. Die Vollständigkeit des Typinventars ersetzt keine menschliche Satz-für-Satz-Begutachtung aller 784 Übersetzungen. Insbesondere sind Kommentare zu optimalen Konstanten nicht automatisch formalisiert.

## Zusatz außerhalb des Stichtags

[Escape44](audit_44/Escape44.lean) wurde gegen die frischen Module separat geprüft. stageUnbounded liefert unbeschränkte Kandidaten auf jeder endlichen Stufe. escapeIff bündelt über endliche Induktion alle Ausschlüsse bis zu einer Schranke. [Beide Axiomlisten](audit_44/data/extra.txt) enthalten nur die drei Standardaxiome. Diese Sätze dokumentieren den Quantorenunterschied. Sie werden nicht in die 784 zurückgerechnet.
