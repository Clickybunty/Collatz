# CollatzFormal · Runde 17

**[Stand Runde 39](../../COLLATZ_RUNDE39_LEAN_PRUEFUNG.md)** · 629 benannte Sätze im versionierten Build. [Zieläquivalenz](CollatzFormal/Bridge39.lean), [Länge](CollatzFormal/Length39.lean), [Konflikte](CollatzFormal/Conflict39.lean), [Potenzial](CollatzFormal/Flow39.lean), [Tabellen](CollatzFormal/Tables39.lean), [Potenzschicht](CollatzFormal/Square39.lean). [Inventar](INVENTORY39.tsv) · [Transitive Axiome](AXIOMS39.txt) · [Reproduktion](../../COLLATZ_RUNDE39_REPRODUKTION.md).

**Runde 28** · [OffsetMass](CollatzFormal/OffsetMass.lean) · [Audit](Audit28.lean) · [Prüfbericht](../../COLLATZ_RUNDE28_LEAN_PRUEFUNG.md)

**Runde 27** · [Paargrenze und Kurzperioden](CollatzFormal/PairBound.lean) · [Audit](Audit27.lean) · [Prüfbericht](../../COLLATZ_LEAN_PRUEFUNG_RUNDE_27.md)

Ausgangspunkt ist [der Bericht](../../COLLATZ_LEAN_VERIFIKATION_RUNDE_17.md). Das Lake-Projekt liegt in diesem Verzeichnis. Ein installiertes [Elan](https://github.com/leanprover/elan) mit erreichbaren Befehlen `lean` und `lake`, Git und Internetzugang für den Erstbezug werden benötigt. Die erste Kompilierung der Matveev-Bibliothek kann erheblich länger dauern als der inkrementelle Build. Unter Windows einen kurzen Checkout-Pfad verwenden.

```sh
cd formal/lean
lean --version
lake --version
lake exe cache get
lake build
lake env lean Audit.lean
lake env lean CollatzFormal/PhaseBound.lean
lake env lean CollatzFormal/RelativeGap.lean
lake env lean CollatzFormal/Families.lean
```

Der Cache-Befehl beschafft Mathlib-Artefakte. Die Paketstände sind in [lake-manifest.json](lake-manifest.json) festgeschrieben. Ein Update ist zur Reproduktion unnötig. Die geprüfte Konfiguration steht in [lean-toolchain](lean-toolchain) und [lakefile.toml](lakefile.toml). Der Erstaufbau verwendete `lake update` zum Erzeugen des Manifests und den Cache-Hook von Mathlib. Die Quellen der beiden Hauptpakete liegen [bei Mathlib](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) und [bei Matveev](https://github.com/jcobosmeta/lean-matveev-theorem/tree/4ecdc9f1dc6bac40a7f61ca41f620b176704e550).

## Nachprüfung

[CollatzFormal.lean](CollatzFormal.lean) importiert die gesamte Bibliothek. Für die strengste Kontrolle des Geltungsbereichs dort mit `firstReturnGap` beginnen. [Audit.lean](Audit.lean) ist ein gesonderter Leser des gebauten Projekts. Vergleiche seine Ausgabe mit [AXIOMS.txt](AXIOMS.txt). Bei anderen Terminaleinstellungen können Zeilenenden und Umbrüche abweichen. Ein Fehler im Audit oder ein zusätzlicher Axiomname erfordert Untersuchung. Die Namen allein prüfen keine Aussagegleichheit. Daher werden auch Strukturfelder, Definitionen und Signaturen ausgegeben.

Die Kernmodule stehen in [CollatzFormal](CollatzFormal). Für die elementaren Fensterargumente genügt `lake build CollatzFormal.PhaseBound`. Dieser Zweig verwendet keinen Satz von Matveev. Der externe mathematische Beweis wird in `Logarithms` eingebunden. Für T02 und T03 sind beide Zweige nötig. Weder generierte Paketverzeichnisse noch Compilerartefakte gehören in Git.
