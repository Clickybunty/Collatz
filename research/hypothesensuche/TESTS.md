# Prüfprotokoll · Batch 001

30. Dezember 2026, Windows, Python 3.13.6, Lean 4.36.0. Der geprüfte Basisstand war `8e8a22c85f64f2fedf5ca3f25a28d8e444d9de23`. Die 109 Lean-Projektquellen wurden mit dem vorhandenen Build verglichen. Ein kompletter Neubau aller historischen Projektstände wurde nicht durchgeführt. Der Start ohne Build-Argument ist als Neuaufbau vorgesehen und wurde in diesem Lauf nicht ausgeführt.

## Befehle

Vom Projektstamm mit dem vorhandenen Build. Die langen Paper-Tests liefen parallel zur Entwicklung. Die separaten historischen Prüfungen und die abschließende Reproduktion folgten nach der ersten Lean-Auswertung.

```powershell
$Build = "$env:TEMP/v01lean_0u3ophtm"
python -B -X utf8 research/hypothesensuche/tests.py $Build
python -B -X utf8 research/hypothesensuche/extra_tests.py $Build
python -B -X utf8 research/hypothesensuche/run.py $Build
python -B -X utf8 research/hypothesensuche/validate.py
```

## Tatsächliche Ausgaben

Alle vier Aufrufe endeten mit Code 0. Die ersten zwölf Prüfungen aus `tests.py` protokollieren stdout und stderr je Auftrag in der gleichnamigen Logdatei.

```text
core 0
index 0
pdf 0
factors 0
supplement 0
rounds 0
s03 0
v01 0
historical 0
zip45 0
replay 0
early 0
```

[core](core.log) · [early](early.log) · [rounds](rounds.log) · [historical](historical.log) · [Inventar](index.log) · [PDF](pdf.log) · [Teilersieb](factors.log) · [Ergänzung](supplement.log) · [S03](s03.log) · [V01](v01.log) · [Paket R45](zip45.log) · [Lean-Replay](replay.log)

```text
H=8589934592 classes=93222 skipped=2020204552 checked=127279096 OK
33 criteria, classical orbit of 31 OK
R51 14 roots OK
S03 59 roots OK
fresh export SHA-256 02c0c96929cc918a209e0a4727775da5baacf546ffab238babc21401fedd34a1
stored export SHA-256 02c0c96929cc918a209e0a4727775da5baacf546ffab238babc21401fedd34a1
```

[25 zusätzliche Prüfungen](extra.json) mit Befehl, Exitcode und vollständiger Ausgabe. Dazu gehören die drei `*Test.lean`, alle `pruefe*.py` und `verify*.py` im Stamm, die Visualisierungsprüfung R24, V01b-Kontrollen und die erneute Lean- und Nanoda-Prüfung der Ergänzung. Alle 25 meldeten Code 0. Die internen Negativkontrollen der Archivtests entziehen absichtlich einzelne Standardaxiome. Dort ist eine Ablehnung mit Code 1 das erwartete Ergebnis. Die Zahl 37 zählt die ausgeführten Aufträge, nicht jeden darin gestarteten Unterprozess. Historische Erzeuger und Veröffentlichungsabläufe sind keine eigene Testsuite.

### Neue Tests

```text
Counter({'.md': 909, '.lean': 169, '.txt': 93, '.tex': 21})
PrefixA 0
Search 0
Batch001 0
Nanoda 102 0 b''
Counter({'FORMAL BEWIESEN': 78, 'OFFEN': 14, 'FORMAL WIDERLEGT': 8, 'NUR NUMERISCH GETESTET': 0, 'ZU SCHWACH': 0, 'NICHT FORMALISIERBAR': 0})
100 unique propositions, 64 distinct residues and exact paths, 102 Nanoda roots OK
Counter({'FORMAL BEWIESEN': 78, 'OFFEN': 14, 'FORMAL WIDERLEGT': 8})
```

[Lean-Ausgabe](Batch001.log) · [Nanoda-Konfiguration und Wurzeln](kernel.json). PrefixA und Search lieferten keine Compilerdiagnosen. `validate.py` prüft zusätzlich die Beispielpräfixe mit exakter Ganzzahlarithmetik. Die formalen Aussagen beziehen sich auf die in Lean quantifizierten Voraussetzungen.

Beim erneuten Aufruf über `run.py` stimmten folgende SHA-256-Werte der JSON-Dateien überein.

```text
c8208fc7fa6a8a949e632acabbb477e004cc8920d3a35a6f16cf3953fc61c1e3  candidates.json
7957eb0fdef56e3b2dec38efef1ec3ddce078b49032bd57014e3d567b568876f  results.json
6846a44ceec6dec56b209ac4f41e1adcc49e7003fb16341a228822f525cf4aa0  kernel.json
af0e3be2c9b31d1dc967d5ed708b4728b024705ad91f16fe8e6cdc9f39837071  proofs.ndjson
```

Der Beweisexport wird im temporären Verzeichnis neu erzeugt und nach der Prüfung freigegeben.
