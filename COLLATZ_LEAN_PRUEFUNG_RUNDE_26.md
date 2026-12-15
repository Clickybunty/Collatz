# Lean 4 · Prüfgrenzen der Runde 26

[Modul FourMark](formal/lean/CollatzFormal/FourMark.lean) · [Audit](formal/lean/Audit26.lean) · [Signaturen und Axiome](formal/lean/AXIOMS26.txt)

Lean 4.36.0, importiert über `CollatzFormal.lean`. Der Gesamtbuild endete erfolgreich mit 8 161 Jobs. Alle zehn Prüfdateien (Grundprüfung und 18 bis 26) endeten mit Status 0. Die bisherigen Ausgaben stimmen nach Normalisierung der Leerzeichen mit den neun gespeicherten Protokollen überein. Alle 20 neuen Sätze melden ausschließlich `propext`, `Classical.choice` und `Quot.sound`. Keine Beweislücken und keine eigenen neuen Axiome.

## Formale Reichweite [C]

| Sätze im Namensraum Collatz | Gegenstand |
|---|---|
| initialFour, initialRate | Anfangsdifferenz als ganze Zahl und normiert in den reellen Zahlen. Die Interpretation als Verhältnis setzt N positiv voraus. |
| burstPath, missScaled, fourFormula | Natürliche Rohwertgleichung, vorzeichenbehaftete ganzzahlige allgemeine Marke und exakte rationale Vierfachformel. |
| markHit, markChain | Für ungerades N Äquivalenz zwischen Treffer und Rückkehr mit angegebener Tiefe. Gewöhnliche Halbierungskette bei bekannter Aufteilung der Tiefe. |
| logFour | Natürlicher Logarithmus der Rohwertquote für ungerades N. Division durch ln 2 liefert die dargestellte Basis 2. |
| twoRises, runMark | Notwendige Klasse und Wert nach zwei Anstiegen sowie skalierte Rohwertformel für eine beliebig lange Einsenfolge. |
| markResidue, markNine, markGap | Modulo 6, Bildklassen modulo 18 ab dem ersten Schritt und Mindestbetrag 2 bzw. 6 bei Verfehlung. |
| nearBack, nearFront, nearCRT, Cycle.tightGap | Rückwärts- und Vorwärtszwang, Kongruenzkombination und vollständiger bedingter Zyklussatz mit den Extremalannahmen im [Zyklusbericht](COLLATZ_ZYKLENFILTER_RUNDE_26.md). |
| offsetBounds | $k\le S$, $3^k\le B_k+2^k$ und $2^k(B_k+2^S)\le3^k2^S$. |
| splitForecast, twoPointForecast | Aus zwei Bereichen für S bzw. nur zwei ganzzahligen Tests folgt $T+h\le Y_k$ oder $Y_k+h\le T$. |

Die letzte Version braucht nur $N,k,T,h,j$ und die beiden Tests
$$
(T+h)2^j\le3^{k+1}N,\qquad
2^k(3^{k+1}N+h2^{j+1})+3\cdot3^k2^{j+1}\le2^k(T+2)2^{j+1}.
$$
Sie verwendet die gröbere obere Korrektur $3(3/2)^k-2$. Die schärfere Hülle bei fester Summe, der daraus berechnete optimale Schnitt der unteren Hülle, die konkreten endlichen Minima, die gewichtete Verlustsumme und asymptotische Folgerungen sind in dieser Runde außerhalb von Lean hergeleitet oder berechnet.

## Ablauf

```powershell
Set-Location formal/lean
lake build
if ($LASTEXITCODE) { throw 'Build' }
foreach ($file in Get-ChildItem Audit*.lean) {
  lake env lean $file.Name
  if ($LASTEXITCODE) { throw $file.Name }
}
```

Ein erster Versuch stieß im Rückwärtsbeweis an das Taktiklimit. Die explizite lineare Elimination löste dies. Beim später ergänzten Zweipunkttest scheiterte zunächst die automatische Ungleichungsprüfung. Ein expliziter linearer Schluss behob den Fehler. Der abschließende Build enthält Warnungen aus bestehenden Modulen und Abhängigkeiten, unter anderem zu Mathlibs Modulsystem. Das neue Modul wurde erfolgreich gebaut.
