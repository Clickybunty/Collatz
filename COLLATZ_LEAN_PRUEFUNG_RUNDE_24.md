# Lean 4.36.0 · Prüfbericht

Ausgang auf main und origin/main war `021f7d5202951435ae61d088b82808c8fb2dcf62c`. In `formal/lean` lief zuerst der vorhandene Gesamtbuild mit 8151 Jobs, dann Audit und 18 bis 23. Alle sieben Ausgaben stimmten nach Normalisierung der Leerzeichen mit den archivierten Protokollen überein. Nach Einbindung von [Blocks.lean](formal/lean/CollatzFormal/Blocks.lean) bestand der Gesamtbuild mit 8157 Jobs. Alle acht Audits endeten erfolgreich.

```powershell
Set-Location formal/lean
$env:ELAN_HOME="$HOME\.elan"
$env:PATH="$env:ELAN_HOME\bin;$env:PATH"
lake build
foreach ($file in Get-ChildItem Audit*.lean) {
    lake env lean $file.Name
    if ($LASTEXITCODE) { throw $file.Name }
}
```

[Audit24](formal/lean/Audit24.lean) gibt die Typen und Axiome aller 15 neuen Sätze aus. [AXIOMS24](formal/lean/AXIOMS24.txt) protokolliert das Ergebnis. Die verwendeten Standardaxiome sind höchstens `propext`, `Classical.choice` und `Quot.sound`. Keine offenen Beweise und keine zusätzlichen Axiome. Lake meldete Warnungen zum Modulsystem bei Importen, darunter `Mathlib.Data.Nat.Fib.Basic`.

| Satz | Reichweite und Voraussetzungen |
|---|---|
| fibSix, fibFive | Für alle natürlichen k die Werte an 6k, 6k+1 und 6k+5 modulo 4. Rekursion aus `Nat.fib_add_two`. |
| firstMask, primeFirst | Tiefe 1 genau bei Rest 3 modulo 4. Der zweite Satz spezialisiert auf Primzahlen, die Primalität ist dafür entbehrlich. |
| fibBarrier | Tiefe 1 scheitert in den beiden Indexklassen 1,5 modulo 6. |
| criticalFirst | Ungerade, größer als 1 und kritisch erzwingt Tiefe 1 über `rising`. |
| joined12 | Drei tatsächliche Tiefen 1,2,1 erzwingen 27 modulo 32. |
| blockBound | Aus $2^s<3^l$ und $2\cdot3^l\le3\cdot2^s$ folgen obere Potenzschranke und $l\ne3$. |
| blockStay, blockJump | Für Schedule mit positiven Tiefen bleibt der kleinste Vertreter über l weitere Stellen genau bei passender Fortsetzung. Ein Fehler an einer Stelle j kleiner l erzwingt mindestens das alte Modul als Zuwachs. Verschachtelung und Realisierbarkeit aus Lifts. |
| fibShift, fibGate | Verschiebung um 24 erhält den Wert modulo 48. Die Klassen 10,22 modulo 24 liefern 7,47 modulo 48. |
| criticalSeven, fifteen | Kritisch und 7 modulo 16 erzwingt 112 und 7 modulo 32. Rest 15 modulo 16 allein erzwingt 111. |
| fiveCover | Für jedes natürliche t ist eine von fünf expliziten affinen Formen durch 5 teilbar. |

Die Verbindung der fünf Formen mit dem Blockpaar ist in der [Übergangstabelle](COLLATZ_PRIMZAHL_VERGLEICH_RUNDE_24.md) arithmetisch nachgerechnet. Ebenso bleiben der vollständige Indexschluss, die allgemeinen Pisano-Formeln, der Primzahlsatz, die Winkelabschätzung, die Klassifikation aller Längen, die analytische Summierbarkeit und der Dreierrest-Test außerhalb dieses Lean-Audits. Die Python-Enumeration ist keine zusätzliche Lean-Instanz.
