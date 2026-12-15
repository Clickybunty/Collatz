# Runde 18 · Geltungsbereich und Lean-Prüfung

Ausgang auf main war `edd6233d3384a7bde1ecb8c6ff29c3860ad26f3d`. Verwendet wurden die [Toolchain](formal/lean/lean-toolchain) aus Runde 17 mit Lean 4.36.0, Mathlib und dem unveränderten [Manifest](formal/lean/lake-manifest.json). Der [ursprüngliche Audit](formal/lean/Audit.lean) wurde am Ausgangsstand ausgeführt. Die abschließende Prüfung verwendet [Audit18](formal/lean/Audit18.lean) und gibt die tatsächlichen [Typen und Axiome](formal/lean/AXIOMS18.txt) aus.

## Abgleich vor der Anwendung

| Satz | Tatsächlicher Geltungsbereich |
|---|---|
| `Word.G03` | Für primitives `Word` genau `Nonempty (Cycle w) ↔ 0 < D ∧ D ∣ B`, mit ganzzahligem D. `wordRealization` verbindet dies mit echten U-Iterierten. |
| `Cycle.J06` | Für globale Extremstellen einer ganzzahligen Periode gilt $2N+3\le M$. |
| `R06` | Primitive rationale Schleife mit Extrema, $(2/3)k^{1/\theta(\rho)}\le q(M-N)$. |
| `T01` | Primitive rationale Schleife, positives J und $1\le H+1/J+E<2$. Die logarithmische Zählgrenze enthält $1/t$. |
| `T02` | Folge von Samples mit $N\to\infty$ oder $k\to\infty$. Der Limes inferior ist mindestens $2\cdot3^{1/K}>2$. |
| `T03`, `gap_pos` | Jede ganzzahlige Periode mit globalen Extremstellen erfüllt $(2+\mathrm{gap})N<M$. Positivität ist separat bewiesen. |

[`firstReturnGap`](formal/lean/CollatzFormal.lean) nimmt natürliche n und k, $1<k$, `Odd n`, $U^k(n)=n$ und $U^j(n)\ne n$ für alle $0<j<k$. Es liefert Indizes u und v mit $U^u(n)\le U^i(n)\le U^v(n)$ für alle natürlichen i und $(2+\mathrm{gap})U^u(n)<U^v(n)$. Der Start muss kein Minimum sein. Es gibt keine mitgelieferte Höhen- oder Wortannahme. Die Iteration betrifft U. Die Gleichung für C am Ende eines Blocks erfordert einen eigenen Nachweis.

[Definitions](formal/lean/CollatzFormal/Definitions.lean) verlangt in `Cycle` ungerade natürliche Werte größer als eins, die Kanten, Periodizität und Injektivität im ersten Umlauf. [ModelCheck](formal/lean/CollatzFormal/ModelCheck.lean) liefert `firstReturn` in beiden Richtungen. Die Ungeradheit des Nachfolgers sichert die exakte Zweierbewertung. `Cycle.limits` und `Cycle.pred` liefern die in den neuen Sätzen verwendeten Stellen. Die gewöhnliche Periode zerfällt in ungerade Blöcke mit je genau einem Schritt $3x+1$ und den anschließenden Halbierungen. Die Reduktion einer beliebigen gewöhnlichen Periode auf eine erste ungerade Periode ist hier mathematisch begründet. Ein neuer Lean-Äquivalenzsatz über beliebige C-Perioden wurde nicht erstellt.

## Neue Beweise

Alle folgenden Namen liegen in `Collatz.Cycle` in [Return.lean](formal/lean/CollatzFormal/Return.lean). u und m bezeichnen Stellen von N und M.

| Name | FORMAL VERIFIZIERT |
|---|---|
| `viaDouble` | Für jede Kante von y nach N sind $a\ge2$, $y>N$, $2^aN=3y+1$, $C^a(y)=2N$ und $C(2N)=N$ bewiesen. Zusammen mit `pred` und `uniqueStep` deckt dies A04 ab. |
| `sourceGap` | Bei letzter 2 existiert der Vorgänger p von M mit Eingangsexponent 1 zu M, $3p+4N=3y+2M$ und $3y+2cN<3p$. |
| `suffixGap` | Für jedes h mit $x_{m+h}=N$ gilt $3^h((2+c)N)+B_-<2^{H_-}N$. Die Exponenten sind die tatsächlichen ab m. |
| `binaryOfLow`, `terminalClass` | Bei $27M+37<64N$ sind alle Exponenten binär, die letzten drei vor N lauten 1,2,2 und $N\bmod108=91$. |
| `lowerSource`, `upperSource` | Die Gleichungen $128N=81t+119$ bzw. $64M=81t+119$ mit jeweils eigenem natürlichen Zeugen. Die zweite verwendet zusätzlich $4M<9N+5$. |
| `lowOfTight` | $4M<9N+5$ impliziert $27M+37<64N$ unter den Zyklusannahmen. |
| `narrowResidue`, `narrowMinimum` | Unter $4M<9N+5$ allein zusätzlich zum Zyklus und den Extremstellen folgen $(M-2N)\bmod5184=4779$ und $19115\le N$. J06 verhindert abgeschnittene natürliche Subtraktion. |
| `narrowMinimumClass` | Bei derselben engen Höhenannahme gelten $N\bmod2592=1819$ und $19963\le N$. Der Hilfssatz `minimumCRT` benutzt $4096\cdot118-729\cdot663=1$. |

`sourceGap` und `suffixGap` verwenden T03 direkt. Die modulare Kette benötigt weder Matveev noch T03 als mathematische Prämisse. Sie benutzt die lokalen Kanten, Extremalität und J06. Die privaten Hilfssätze `fourthSource`, `nextTwo` und `combine` sind über ihre Verwendung mitgeprüft. Insbesondere stellt `combine` die Teilbarkeit durch 81 mittels $81\cdot49-64\cdot62=1$ her.

## Reproduktion und Grenzen

Im Verzeichnis `formal/lean` mit der festgeschriebenen Toolchain ausführen.

```sh
lake build
lake env lean Audit18.lean
```

Der abschließende inkrementelle Build meldete `Build completed successfully (8117 jobs).` Der Audit endete mit Code 0. Es gab Hinweise zur Verwendung des Lean-Modulsystems in importierten Dateien. Die gespeicherte Ausgabe ist UTF-8 mit bereinigten Zeilenenden. Für `binaryOfLow` wurden `[propext, Quot.sound]` ausgegeben, für alle übrigen in Audit18 abgefragten Sätze `[propext, Classical.choice, Quot.sound]`. Kein `sorryAx` und kein zusätzliches Fachaxiom. Frühere Entwicklungsfehler in den ganzzahligen Hilfsrechnungen sind im geprüften Stand behoben.

**Offene Formalisierung.** Die rationalen ggT-Tests dieser Runde und die lokale Gegenfamilie sind in den Berichten mathematisch hergeleitet. Sie werden nicht als eigene Lean-Sätze ausgewiesen. Das [Register der Runde 17](COLLATZ_LEAN_STATUS_156.md) bleibt historisch unverändert. Ein Beweis von `False` aus den ursprünglichen Zyklusannahmen liegt nicht vor.
