# Runde 21 · Prüfung der Lean-Aussagen

## Verfahren

Ausgangspunkt war `main` bei `62f178d04e091a50493295ac9980107a39a42c6d`. Im Verzeichnis `formal/lean` mit Lean 4.36.0 und den Projektabhängigkeiten wurden vor der Erweiterung der Build und die Audits 18 bis 20 ausgeführt. Der Ausgangsbuild meldete 8133 Jobs. Nach Einbindung der drei Module in [CollatzFormal.lean](formal/lean/CollatzFormal.lean) wurden folgende Befehle erfolgreich ausgeführt.

```powershell
lake build
lake env lean Audit18.lean
lake env lean Audit19.lean
lake env lean Audit20.lean
lake env lean Audit21.lean
```

Der abschließende inkrementelle Gesamtbuild meldete 8139 Jobs. Die Ausgaben stimmen nach Normalisierung der Zeilenenden und nachgestellten Leerzeichen mit [18](formal/lean/AXIOMS18.txt), [19](formal/lean/AXIOMS19.txt), [20](formal/lean/AXIOMS20.txt) und [21](formal/lean/AXIOMS21.txt) überein. Das [Audit 21](formal/lean/Audit21.lean) enthält `#check` und `#print axioms` für 23 Deklarationen. Der vollständige Wortlaut der Signaturen steht in [AXIOMS21.txt](formal/lean/AXIOMS21.txt).

Der erste Shell-Aufruf fand Lake zunächst nicht im Suchpfad, danach fehlte `ELAN_HOME`. Die installierte Projekt-Toolchain funktionierte nach Setzen von Suchpfad, `ELAN_HOME` und `LEAN_SYSROOT`. Zwischenprüfungen zeigten unter anderem unpassende Modulo-Umschreibungen, einen falschen Fallnamen bei starker Induktion, eine Positivitätsformulierung und eine überflüssige Taktik. Die korrigierten Fassungen bestanden den Build. Lake meldete Hinweise zu Imports aus dem Mathlib-Modulsystem. Es blieb kein fehlgeschlagener Lean-Test. Der fehlende vollständige Zugriff auf das Rhin-Kapitel ist separat im [Quellenaudit](COLLATZ_RHIN_AUDIT_RUNDE_21.md) festgehalten.

## FORMAL VERIFIZIERT

### [Distribution](formal/lean/CollatzFormal/Distribution.lean) · 8

- `halfParity` beweist beide Paritätsäquivalenzen für ungerades n.
- `patternClass` liefert bei positiven Exponenten bis k einen Vertreter $r<2^{S_k}$ mit der Äquivalenz für **alle** Indizes j der Starts $2j+1$. Daraus ergibt sich die eindeutige Klasse. Das umfasst auch das leere Wort.
- `classCount` liefert die exakte Anzahl unter den ersten n ungeraden Starts in multiplizierter Form. `OddDensity P d` ist ausdrücklich `Tendsto` des Quotienten `oddCount P n / n` in den reellen Zahlen für $n\to\infty$ gegen d. `classDensity` beweist diesen Grenzwert für eine vollständige Klasse.
- `patternDensity` beweist für jedes feste positive Wort die Dichte $1/2^{S_k}$. `depthDensity` spezialisiert auf $r>0$. Damit liegt ein Grenzwertsatz vor. Auch Wortverlängerungen mit einer weiteren 1 haben dadurch halbe Masse. Die Quotienten bedingter Dichten sowie die Ausdehnung auf beliebige Teilmengen des abzählbaren Wortraums werden außerhalb von Lean hergeleitet.
- `depthMean` und `depthSecond` beweisen als `HasSum` die beiden Momentensummen 2 und 6. Die Varianz 2 und die Konvergenz der unbeschränkten arithmetischen Stichprobenmomente folgen im [mathematischen Bericht](COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md).

### [BalanceTest](formal/lean/CollatzFormal/BalanceTest.lean) · 9

- `nextBudget` akkumuliert die tatsächlichen Bewertungen. `pullback` überträgt das Erreichen der 1 auf jeden Vorgängerweg, `doubles` auf $2^r n$, `oddParent` auf ungerade x mit $3x+1=n$.
- `oddAt` erhält die Ungeradheit. `oddReach` identifiziert für ungeraden Start das Erreichen der 1 bei C und U.
- `noHitBudget` verlangt $U^i(n)\ne1$ für $i<k$ und liefert $3^k2^{A_k}U^k(n)\le10^kn$. `prefixTest` erzwingt aus $10^kn<3^k2^{A_k}$ einen Treffer vor k. `reachTest` beweist die individuelle Äquivalenz bei Existenz eines solchen k.

### [OrbitDrift](formal/lean/CollatzFormal/OrbitDrift.lean) · 6

- `escape` gilt für jede injektive Folge natürlicher Zahlen. `logBudget` gilt für jeden ungeraden Start in natürlichen Logarithmen. `meanCorrection` beweist die Cesàro-Grenze bei Flucht.
- `divergentBudget` verwendet $U^i(n)\to\infty$. Für jedes reelle $\epsilon>0$ gilt schließlich $A_k/k<\alpha+\epsilon$. Das ist die inhaltliche obere Limes-superior-Schranke.
- `Cycle.narrowBarrier` hat die explizite Hypothese $(2k)^8(A\ln2-k\ln3)\ge1$ sowie die enge Höhenbedingung und globale Extremstellen. Die externe Abschätzung und die gesamte Endlichkeitsaussage wurden nicht in Lean bewiesen.
- `universalBalance` verknüpft die universelle Rückkehr zu 1 für alle positiven natürlichen Zahlen mit der Existenz eines Präfixes $10^k<3^k2^{A_k}$ für jeden ungeraden Start größer eins. Der Typ ist eine Äquivalenz. Keine Richtung behauptet die unbedingte Gültigkeit einer Seite.

## Axiome und offene Aufgaben

`pullback` ist axiomfrei, `doubles` verwendet `propext`. Die übrigen 21 nennen `propext`, `Classical.choice` und `Quot.sound`. Kein `sorryAx`, keine neuen Axiome und keine Beweisplatzhalter. Die Zahl 22 der Ausgaben mit der Zeichenfolge `depends on axioms` ergibt zusammen mit der axiomfreien Deklaration 23.

Die quantitative Ausnahmemenge, die Phasengleichverteilung, die Rückwärtsfortsetzung jeder Maske, die vollständigen Dichteaussagen zu Familien und die startabhängige Schwelle bleiben mathematische Herleitungen außerhalb dieses Audits. Weder der Ausschluss zusätzlicher Perioden noch der Ausschluss divergierender Bahnen wurde formal oder mathematisch bewiesen.
