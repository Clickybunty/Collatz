# S02 · Nachweisstufen

|Stufe|Stand|
|---|---|
|A|Diff.pair, L6a–g, More.parityTest und Prefix.four aus Tape, mit echten Folgerungen für Ganzzahligkeit|
|B|Example.data17, calc17, result17 sowie Batch.allPairs|
|C|Batch.sound und 428 reduzierte Einzelprüfungen, keine formale Bijektion zur externen Restmenge|
|D|Vollständigkeit der 312455 Klassen durch Zählung und Programme, kein Lean-Gesamtsatz|
|E|Unabhängiger Ausschluss durch Hercher Satz 23, kein neuer Lean-Import dieses Satzes|

Mehrfach verwendete Definitionen stehen in s01/Grain.lean. More.family verlangt die tatsächlichen Tiefen vor 3m+1, keinen vorgegebenen Zähler. Prefix.singleG fordert genau eine Präfixerhöhung und Gleichheit der übrigen Präfixe. Die Herleitung aus Böden, die allgemeine Tausch- und Zweipräfixkombinatorik und die vollständige Blockzerlegung sind nicht durchgängig formalisiert. More.swap ist eine Ausklammerung.

Neuaufbau mit Python aus dem Repository-Stamm, lokalen externen Bibliotheken auf den Manifestrevisionen sowie leanexport und nanoda_bin im Lean-bin-Verzeichnis. Die erste Zeile von build.py liefert das frische Verzeichnis DIR. Auf Windows in PowerShell ausführen.

    python -B -X utf8 s02/build.py
    python -B -X utf8 s02/check.py DIR Grain+ Diff+ Example+ Batch+ More+ Prefix+

Die Basismodule werden ohne bestehende Projekt-Oleans kompiliert. Externe Paket-Oleans werden wiederverwendet. Für Stufe D wäre eine reflektierte Prüfung in Teilbäumen der Kompositionen mit bewiesener Rotationsnormalisierung günstiger als 5,3 Millionen lineare Wortbeweise. Die bisherige Batch-Datei hat 428 einzelne Wurzeln für Fälle. Dieselbe Darstellung hätte für die gesamte Umlaufmenge rund 730-mal so viele Fälle. Speicher und Laufzeit einer Vollprüfung sind nicht gemessen. Eine native Entscheidung ohne unabhängige Prüfung würde das Vertrauensmodell ändern.
