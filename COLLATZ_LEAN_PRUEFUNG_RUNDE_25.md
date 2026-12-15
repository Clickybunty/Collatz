# Lean 4.36.0 · Reichweite der Prüfung

Der Gesamtbuild im bestehenden Projekt `formal/lean` bestand mit 8159 Jobs. Die neun Audits `Audit.lean` sowie `Audit18.lean` bis `Audit25.lean` lieferten Exitcode 0. Die bisherigen Ausgaben stimmen nach Leerraumnormalisierung mit den gespeicherten AXIOMS-Dateien überein. Im neuen [Prüfprotokoll](formal/lean/AXIOMS25.txt) stehen die Signaturen und Axiome der 28 neuen Sätze. Verwendet wurden höchstens `propext`, `Classical.choice` und `Quot.sound`. Keine offenen Beweise oder neuen Axiome. Bestehende Importwarnungen zum Lean-Modulsystem blieben erhalten.

[Relative.lean](formal/lean/CollatzFormal/Relative.lean) wird über [CollatzFormal.lean](formal/lean/CollatzFormal.lean) eingebunden. [Audit25](formal/lean/Audit25.lean) enthält `#check` und `#print axioms`. Vorhandene Beweisdateien sind inhaltlich unverändert. Die zentrale Importdatei erhält einen weiteren Import.

| Deklarationen | Formal geprüfte Aussage und Voraussetzungen |
|---|---|
| relPath, relSplit | Tatsächliche affine Bahn für natürliche Starts und normiertes Verhältnis für positives n. |
| errScaled, errZero, errGrid | Skalierter Fehler und Rückkehräquivalenz bei positivem n. Mindestabstand $2/n$ bei ungeradem n und verschiedenem Endwert. |
| relLog | Natürlicher Logarithmus von $1+\varepsilon$ für ungerades n. Die Berichte verwenden Division durch $\ln2$. |
| depthTwo, depthOne, deepLoss | Absoluter Verlust bei Tiefe 2 und $n>1$, Zuwachs bei Tiefe 1, strenger Abstieg ab Tiefe 2 und $n>1$. |
| correctionCost, cycleWindow | Kosten eines tatsächlichen Anstiegs und Vergleich des Hauptgewinns eines steigenden echten Präfixes mit dem einer Rückkehr. |
| tiltedSum, tiltedMoment | Die Gewichte $3/4^r$ ab 1 summieren sich zu 1. Erstes Moment $4/3$. Die Momentenreihe beginnt mit einem Nullterm bei 0. |
| switchA, switchB | Unterschiedliche Zweierreste bei 11 gegenüber 12, unterschiedliche Dreierreste nach letzter Tiefe 1 bzw. 2. |
| modelA, modelB | Gleichungen und Eingangsreste bei den Modellschritten unter den expliziten Gleichungen $x+1=4m$, $y+1=4t$ und den geforderten Tiefen. |
| firstTerms, jumpDrop, premiumRise, stablePremium | Untere Schranke für B bei positiven Tiefen. Bei `Schedule.Light` und ab k=2 Sprungverlust und strikte Zunahme genau ohne Sprung. Schließlich strikte Zunahme genau bei Stabilisierung. Ganze Kreuzprodukte. |
| velocity, speedAt | Geschwindigkeit der verschobenen Bahn ab ungeradem n und gemeinsame obere Hülle bis Zeit j. |
| windowDistinct, windowCount | Unter `Free` und $3^j(n+1)\le2^j(2\cdot2^l+1)$ sind die Fenster der Länge l an den Positionen 0 bis j verschieden. Exakte Kardinalität j+1. |
| bernoulliNat, sparseImpossible, sparseJump | Ganzzahlige Hilfsschranke. Bei $l\ge3(n+1)$ und höchstens $l+1$ verschiedenen Fenstern unter den ersten $l+2$ Positionen ist `Free` unmöglich. Für leichte Tiefenpläne mit dieser Vielfaltsschranke bei jeder Länge folgen unbegrenzt späte Hebungen. |

Wiederverwendet werden insbesondere `openPath`, `exactStep`, `logBudget`, `rising`, `repeatGap`, `criticalEscape`, `lightIff`, `Schedule.nested`, `stableIff` und `jumpsIff`. `Free` ist Injektivität der gesamten U-Bahn. `Light` verlangt für alle k die Ungleichung $2^{S_k}\le3^k$. Die Gleichheit bei k=0 ist zugelassen.

**Grenze des formalen Nachweises.** Die Mittelung über Starts, die Fehlerabschätzung des gewichteten Gesetzes, das Austrittsintervall, die Blocklängenverteilung, die asymptotischen Komplexitätsschranken, die konkrete Konstruktion mit irrationaler Steigung und die globalen Fensterkosten sind mathematisch hergeleitet. Die endlichen Datenprüfungen laufen in Python. Keiner der 28 Sätze behauptet einen universellen Ausschluss.

## Wiederholung

```powershell
Set-Location formal/lean
$env:ELAN_HOME="$HOME\.elan"
$env:PATH="$env:ELAN_HOME\bin;$env:PATH"
lake build
if ($LASTEXITCODE) { throw "Build fehlgeschlagen" }
foreach ($a in Get-ChildItem Audit*.lean) {
    lake env lean $a.Name
    if ($LASTEXITCODE) { throw $a.Name }
}
```

Aus dem Repository-Stamm genügt für die Daten `python -B research/visualizations/round25/study.py`. Geprüft mit Python 3.13.6 und Matplotlib 3.10.8. Die drei PNG und vier CSV wurden zweimal neu erzeugt und waren SHA-256-identisch. Bruchvergleiche und quadratische Wurzeln für das Modell verwenden ganze Zahlen. Nur die Zeichnung und die gerundete Konsolenausgabe verwenden Näherungen. Die Bildbytes können bei anderen Schrift- oder Bibliotheksversionen abweichen.

Das Skript prüft alle 3331 Blockeinträge gegen die affinen Faktoren, die Rekursion für die ersten zwölf Blocklängen, die bedingte Austrittsformel bis 512, die exakten Grenzen für den Gewichtsanteil, die Daten der Bahn 27 aus Runde 24, eine endliche Stichprobe der irrationalen Konstruktion und jede protokollierte Fehlerzerlegung. Die Sicherheitsgrenze von 10 000 U-Schritten für die Beispielauswahl wurde nicht erreicht.
