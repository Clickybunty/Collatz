# Lean 4.36.0 · Build und transitive Axiome

**Ausgangslage.** main bei 68d240385c68e40e14f46a2e35ed6debf4d64f0e entsprach origin/main. Vor Integration bestätigte der Live-Lauf von audit39.py 65 Bibliotheksdateien einschließlich Wurzel, 629 benannte Sätze, 20 privat, 28 weitere lokale Sätze und 312 Katalogdatensätze. Die drei Dateien [Pair38](formal/lean/CollatzFormal/Pair38.lean), [Reserve38](formal/lean/CollatzFormal/Reserve38.lean), [Semantic38](formal/lean/CollatzFormal/Semantic38.lean) wurden separat gebaut und mit den [damaligen Hashes](research/round39/local38.txt) nach Normalisierung der Zeilenenden verglichen. 16+4+8 Sätze gehören zum Projekt. Alle drei Dateien sind unverändert in den Hauptimport aufgenommen.

**Endstand A.** Vollständiger Standardbuild mit Lake, 8215 Jobs einschließlich Cache und Abhängigkeiten, erfolgreich. Modulsystem- und Linterwarnungen ohne Fehler. 70 Bibliotheksdateien, 673 benannte eigene Sätze, davon 653 öffentlich und 20 privat. [Phase40](formal/lean/CollatzFormal/Phase40.lean) ergänzt 14 Sätze und [Drop40](formal/lean/CollatzFormal/Drop40.lean) zwei. In den Bibliotheksquellen gibt es keine offenen Beweisplatzhalter oder eigenen Axiomdeklarationen.

|Transitive Axiome|Sätze|
|---|---:|
|propext, Classical.choice, Quot.sound|539|
|propext|65|
|propext, Quot.sound|59|
|Classical.choice|1|
|keine|9|
|andere|0|

propext identifiziert logisch äquivalente Aussagen, Classical.choice wählt aus nichtleeren Typen, Quot.sound identifiziert äquivalente Vertreter im Quotienten. Alle 16 neuen Sätze verwenden die drei Standardaxiome. [Inventory35](formal/lean/Inventory35.lean) ruft collectAxioms auch für private und generierte Deklarationen auf. [Inventar](formal/lean/INVENTORY40.tsv) · [öffentliche Abfragen](formal/lean/Audit40.lean) · [Ausgabe](formal/lean/AXIOMS40.txt) · [Vergleich](audit40.py). Die Quellenzählung umfasst benannte theorem- und lemma-Deklarationen im Projekt, keine Abhängigkeiten oder generierten Hilfssätze.

**Geltung.** reciprocal und quarter sind rationale Formeln. localLoss, turnPos, accum, productPath, telescope, oddLog, phaseZero und floorTurn benutzen reelle Zahlen, natürliche Iteration und exakte Logarithmen. dust arbeitet über ℚ, propagated und reconstruct über ℕ. supportCycle beweist aus den angegebenen Abstands- und Restannahmen die Negation von ClassicalGoal. sound und record beweisen den endlichen Gegenzeugen ohne native_decide. Die H3-Listenübersetzung, die Koeffizientenvariante, die Taylor-Schranke, die Annäherungsfamilie und die Python-Suche sind außerhalb des Lean-Beweises. Kein Satz beweist ClassicalGoal oder seine Negation ohne zusätzliche Voraussetzungen.

## Wiederholung vom Repository-Stamm

Vorausgesetzt sind Python 3.13, Node.js für den Bildvergleich und Lake im Suchpfad mit den gebundenen Abhängigkeiten.

~~~powershell
Set-Location formal/lean
lake build
Set-Location ../..
python -B audit40.py --live
python -B audit40.py
python -B research40.py
node research/round40/compare.cjs
~~~

Der Live-Lauf erzeugt Inventar und Axiomprotokoll neu. Der zweite Lauf gleicht gespeicherte Daten ab. Für den historischen Ausgangsaudit ist der damalige Quellstand maßgeblich. Das neue Prüfprogramm verwendet die gemeinsamen Funktionen aus audit39.py. Die Bildkontrolle führt das Rechen- und Anzeigeprogramm in Node mit ersetzten DOM-Elementen aus und prüft sieben Endindizes sowie ungültige numerische Ausgaben. Sie ist kein visueller Browsertest.
