# Prüfprotokoll · Batch 002

30. Dezember 2026 unter Windows mit Python 3.13.6, Lean 4.36.0, leanexport und Nanoda. Grundlage war das Repository bei `6e7b3b6265f12c3a54b8b1b0e35c647d5e5dca62`. Das ZIP enthält nur Batch 002. Für die Wiederholung sind das vorhandene Repository und die gebauten Abhängigkeiten aus `formal/lean/lake-manifest.json` erforderlich.

## Reproduktion

Vom Repository-Stamm. `$Build` bezeichnet einen vorhandenen Build mit `env.json` und den 109 Modulen gemäß `research/ausschluss/build.json`. Der Prüfpfad vergleicht alle 109 Quellen byteweise. Die neuen Module und die direkten Abhängigkeiten PrefixA, Search und Batch001 werden im temporären Verzeichnis übersetzt.

```powershell
$Build = "$env:TEMP/v01lean_0u3ophtm"
python -B -X utf8 research/batch002/regression.py $Build
python -B -X utf8 research/batch002/run.py $Build
python -B -X utf8 research/batch002/validate.py
```

Die Prüfungen liefen mit diesem vorhandenen Projektbuild. Ohne Argument kann `run.py` die Projektmodule über `v01/base.py` neu bauen. Diese Alternative wurde in Batch 002 nicht ausgeführt. Die Prüfer verlangen aktive Python-Assertions. Der Repository-Treiber verwendet die bestehenden Testskripte aus `research/hypothesensuche` in einem temporären Verzeichnis. Die ältere Testsammlung verwendet ihre festgelegte Basis `8e8a22c`. Für die neuen Sätze werden die tatsächlichen Quellen des nachfolgenden Batch-001-Commits importiert.

## Ergebnisse der abgeschlossenen Läufe

Alle drei Befehle endeten mit Exitcode 0. Die 12 Aufträge des ersten Testtreibers und die 25 des zweiten bestanden. Dazu gehören die vier Paper-Suiten, die historischen Prüfer, die drei Lean-Testmodule, die Prüfungen der Ergänzung und die Lean-/Nanoda-Wiederholung für R51 und S03. Die Laufprotokolle stehen in [tests.py.log](tests.py.log), [extra_tests.py.log](extra_tests.py.log) und [regression.json](regression.json). Der temporäre Buildpfad ist dort teilweise durch `<BUILD>` ersetzt.

```text
PrefixA.lean 0
Search.lean 0
General002.lean 0
Batch001.lean 0
Batch002.lean 0
Nanoda 142 None 0 b''
Nanoda 142 propext 1 b'Error: export file declares unpermitted axiom "propext"\n\nrun with `-h` or `--help` for help\n'
Nanoda 142 Classical.choice 1 b'Error: export file declares unpermitted axiom "Classical.choice"\n\nrun with `-h` or `--help` for help\n'
Nanoda 142 Quot.sound 1 b'Error: export file declares unpermitted axiom "Quot.sound"\n\nrun with `-h` or `--help` for help\n'
Counter({'FORMAL BEWIESEN': 62, 'OFFEN': 28, 'FORMAL WIDERLEGT': 6, 'ZU SCHWACH': 4})
100 distinct new statements, 14 prior goals, 18 mixed paths, 142 roots, 37 repository checks OK
Counter({'FORMAL BEWIESEN': 62, 'OFFEN': 28, 'FORMAL WIDERLEGT': 6, 'ZU SCHWACH': 4})
```

Die drei absichtlich eingeschränkten Kontrollen müssen jeweils genau das entfernte Axiom melden. Der positive Lauf erlaubt ausschließlich `propext`, `Classical.choice` und `Quot.sound`. [lean.log](lean.log) enthält die Zieltypen und Axiomberichte, [kernel.json](kernel.json) die Exportwurzeln, Konfigurationen und Rückgabecodes. Der temporäre Export wird nach der Prüfung freigegeben.

Die 142 Wurzeln umfassen 62 erfolgreiche Kandidaten, sechs Negationen, vier zu schwache Aussagen, 28 Beweise zu den Grenzen der Beweisversuche, 14 direkte Rückprüfungen, 24 eingeschränkte Lastsätze und vier Erreichbarkeitszeugen. Die 28 offenen Aussagen sind als Propositionen typgeprüft. `fail_if_success` kontrolliert das Scheitern des jeweiligen Versuchs. Für diese Ziele wird nur die bewiesene arithmetische Grenze exportiert, kein Beweis des offenen Ziels.

In der Entwicklung scheiterten zunächst die zu starke ungerundete Budgetformel und die direkte Lastableitung. Das Größenbudget verwendet nun die strikte Grenze $D(H+1)$. Die 24 ursprünglichen variablen Lastziele bleiben offen und sind von ihren eingeschränkten Fassungen getrennt. Auch überflüssige Taktikschritte wurden entfernt. Die beiden erfolgreichen Durchläufe vor und nach der Präzisierung des Kleinminimum-Falls ergaben identische Kandidaten- und Ergebnisdateien. Der Exporthash bezieht sich auf die abschließende Fassung.

```text
17b1b5b63cf1a96ee01893409478e01f6b26d8f9d2f4e58bacc90e06d0a3e443  candidates.json
91c642171663dc36e00be7f77bd912c0560719d2649fca5b845c5fed2d2cea46  results.json
2fba0d6656258f80426eb6d8bc4680b326b8b2a32b7fed0afefa03b009472ae3  proofs.ndjson
```

## Archiv

`python -B -X utf8 research/batch002/archive.py <Ergebnis-Commit>` liest ausschließlich Git-Objekte unter `research/batch002/`, legt die Commit-SHA und ein internes SHA-256-Verzeichnis bei und kontrolliert Dateiliste, CRC und jedes Byte. Der Archiv-Commit folgt separat.
