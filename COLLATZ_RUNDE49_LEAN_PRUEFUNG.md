# Formale Reichweite und Wiederholung

[Neuaufbau](research/round49/build.json) ab 2822d766ffba4aaf590abddd9164271aad8da9ad mit Lean 4.36.0 im neuen temporären Verzeichnis. 100 versionierte Teilmodule der Basis, drei neue und Wurzel, keine alten Projekt-Oleans. Abhängigkeiten aus dem Manifest wurden wiederverwendet und auf Revision geprüft. Das fremde unversionierte Escape44.lean blieb außen vor.

[Inventar](research/round49/inventory.tsv) mit 3881 Zeilen, [1258 Deklarationen](research/round49/declarations.json), [transitive Prüfung](research/round49/axioms.txt) aller 937 öffentlichen und 20 privaten Theoreme. Zulässig sind propext, Classical.choice, Quot.sound. [Nanoda](research/round49/kernel.json) akzeptierte die acht neuen Wurzeln samt Abhängigkeiten mit Code 0. Ohne propext scheiterte die Kontrolle ausdrücklich an diesem Axiom. Keine unabhängige Wiederholung aller historischen Wurzeln in Nanoda.

|Collatz.R49|Geprüfte Aussage|
|---|---|
|[scaleGap, scaleRigid](formal/lean/CollatzFormal/One49.lean)|Identische offene Tiefen, Startskalierung und Starrheit bei Endskalierung nach positiver Länge|
|offsetLoss|Exakte ganzzahlige Verlustgleichung unter expliziter Rückkehr und Präfixdecken|
|tangent|Rationaler Eliminationsschritt unter angenommener Preisgerade und Fensterlast|
|[layers, seventeen](formal/lean/CollatzFormal/Layers49.lean)|Cycle, Minimumschranke und expliziter Potenztest, zyklische Häufigkeit einschließlich Spezialfall|
|[overlap, lifted](formal/lean/CollatzFormal/Anchor49.lean)|Maskengleichungen und Schalenbreite bzw. Folgerung aus einer strikten Tiefenunterschreitung im normierten Band|

**Grenze.** Rangintegration, vollständige logarithmische Verknüpfung, Überlappungsblock, Tiefen-21-Kosten, Restklassenabdeckung und Schwellenrechnung bleiben Papierbeweise oder ausführbare Zertifikate. Die Brücke von der Aussage über einen tatsächlichen Zyklus zur offenen Kandidatenmenge ist jeweils im Text angegeben. Compiler, Export, Prüfer und Interpretation bleiben Vertrauensgrenzen.

Zur Wiederholung im Git-Projekt mit Basisrevision und eingerichteter Lean-Umgebung aus dem Stammverzeichnis python -B tools49/base.py ausführen. Den ausgegebenen neuen Pfad jeweils als Argument an tools49/try.py, finish.py und kernel.py übergeben. leanexport und nanoda_bin werden neben lean erwartet. Die Programme lesen aktuelle Quellen, der Basisbaum bestimmt die historische Modulliste. Für die Rechnungen bounds.py, prefix.py, sieve.py mit NumPy, dann recheck.py aus tools49 ausführen, Python ohne Optimierung. Das Archiv enthält die eigenen Lean-Quellen, keine externen Pakete oder Git-Historie.

**Unverändert offen** gemäß [R48-Verifikationsplan](COLLATZ_RUNDE48_VERIFIKATIONSPLAN.md) sind die Abdeckung bis 1008755705, die Kopplung an Cycle und die vollständige Entladung des Einzelpaares. historical setzt 206178386 und k über 20000 voraus. intervalQuota liefert bei der größeren Mindesthöhe 214 und entweder das Einzelpaar oder k mindestens 79335 und E mindestens 358. Somit bleibt auch 141 ohne Zusatzannahmen formal offen. Für die neuen Sätze werden diese drei Endwerte nicht benutzt.
