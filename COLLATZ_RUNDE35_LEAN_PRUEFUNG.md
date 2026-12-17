# Formale Prüfung · Runde 35

Geprüft mit Lean 4.36.0 im Verzeichnis formal/lean. Vollständiger Build erfolgreich mit 8181 Jobs. Reproduktion in PowerShell mit elan im Suchpfad

~~~powershell
lake build
lake env lean Audit35.lean | Set-Content -Encoding utf8 AXIOMS35.txt
lake env lean Inventory32.lean | Set-Content -Encoding utf8 INVENTORY35.tsv
lake env lean Inventory35.lean | Set-Content -Encoding utf8 GRAPH35.tsv
Set-Location ../..
python -B -X utf8 audit_runde35.py
~~~

[Modul](formal/lean/CollatzFormal/Capacity.lean) · [Typen und Axiome](formal/lean/AXIOMS35.txt) · [Inventar](formal/lean/INVENTORY35.tsv) · [Scanner](formal/lean/Inventory35.lean)

53 Moduldateien liefern 1 765 Deklarationen einschließlich erzeugter Hilfssätze, davon 1 541 vom Typ thm, 199 def und 25 sonstige. Im eigenen Quellinventar sind 517 Theoreme, davon 20 privat. Der explizite Druck erfasst 497 öffentliche und zusätzlich das externe Matveev.matveev_real. Der transitive Scan umfasst auch private Aussagen. Von den 517 verwenden 458 propext, Classical.choice und Quot.sound, 44 nur propext und Quot.sound, neun nur propext, eines nur Classical.choice und fünf keines. Keine weiteren Axiome, keine Beweislücken in den neuen Sätzen.

| Sätze im Namensraum Collatz.R35 | Geprüfte Reichweite |
|---|---|
| gridPoint, late, sharpLate | rationale Gitterkerne von V1 unter Breitenannahmen |
| anchor | Produktabschätzung ab beliebiger Stelle eines Cycle, zweimal für V2 anwendbar |
| rankSum, assignmentDual | Summation vorgegebener Ranggrenzen und rationaler dualer Schluss für injektive Zuordnungen |
| thread, pathBalance, zeroTrap | gewichtete und einfache Teilbilanz, Nullsumme unter Vorzeichen |
| dust, dustSum, cycleMass | normierter Schritt, Teleskop und Summenbedingung aus Cycle |
| scaleStep, localFive, dustRatio, noCyclicPotential, cDifference, asymm, shiftOperator | lokale Operator-, Skalierungs- und Potentialaussagen unter den gedruckten Voraussetzungen |
| window20A, window20B, noWeight20B | erstes 20A-Fenster und 20Bplus mit Grenze der Gewichtung |
| strict35, gap35 | konkrete Ausschlüsse auf den parametrisierten Gittern, teils mit gelockerten Indexgrenzen |
| dual79, pairGap | arithmetische Kontrollzertifikate |
| commonStrip, stripStable, distinctSlope | Schnitt der Hüllen, stabile Gittergrenzen und verschiedene Steigungen |

Die Gitterparameter der numerischen Sätze müssen von außen geliefert werden. Insbesondere ist window20A nicht der spätere Treffer 20Aplus. Die Lockerung einzelner Grenzen in strict35 und gap35 vergrößert den geprüften Bereich. Die Anwendung auf die Listen ist damit zulässig. Die Rückführung jedes kompletten 306er-Wortes auf diese Parameter erfolgt in Python. Für die allgemeine Zuordnung wird die Schlussregel geprüft, keine Korrektheit des Optimierers vorausgesetzt. Auch CRT, die gesamte logarithmische Abschätzung, der Dichtheitsschritt und die kombinatorische Wortkonstruktion sind nicht als vollständige Lean-Beweiskette enthalten. Kein universeller Ausschluss.
