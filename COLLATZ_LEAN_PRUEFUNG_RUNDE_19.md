# Runde 19 · Prüfprotokoll Lean 4

**Ergebnis.** Der Gesamtbuild und die Axiomabfragen waren erfolgreich. [Audit19](formal/lean/Audit19.lean) prüft 19 neue öffentliche Sätze. Die [Ausgabe](formal/lean/AXIOMS19.txt) enthält die vollständigen Signaturen. Kein Satz behauptet den universellen Ausschluss.

## Ausgangsprüfung

Arbeitsbranch main bei `4c302b8f6b60e95cdbba851da74521a71e8e38f1`. Die Umgebung aus Runde 18 mit [Lean 4.36.0](formal/lean/lean-toolchain), Mathlib und Matveev gemäß [Manifest](formal/lean/lake-manifest.json) blieb unverändert. Vor der Erweiterung liefen `lake build` und `lake env lean Audit18.lean` erfolgreich. [Signaturen aus Runde 18](formal/lean/AXIOMS18.txt) und [Rückkehrmodul](formal/lean/CollatzFormal/Return.lean) legen die Voraussetzungen fest.

| Bestand | Verwendeter Aussageumfang |
|---|---|
| `Word.G03` | Primitives positives Wort, Länge größer eins. Nichtleerer Zyklustyp genau bei positiver Differenz und Teilbarkeit. |
| `Cycle.J06` | Globale ungerade Extrema einer ganzzahligen Periode, $2N+3\le M$. |
| `R06`, `T01` | Primitive rationale Schleife mit Extrema. Bei R06 steht q auf der Breitenseite. T01 verlangt beide Breitenbedingungen und positive Gruppenzahl. |
| `T02` | Limes inferior für Folgen mit wachsendem Minimum oder wachsender Länge. Kein endlicher Ersatz für T03. |
| `T03`, `gap_pos`, `firstReturnGap` | Strikte positive relative Schranke für Zyklen bzw. für eine erste ungerade Rückkehr ohne vorgegebenes Wort. |
| `Cycle.viaDouble`, `sourceGap`, `suffixGap` im selben Namensraum | Gewöhnliche Rückkehr an einer Minimumkante, Abstand der Quellen bei letzter 2 und Suffixschranke für einen Weg vom Maximum zum Minimum. |
| `Cycle.narrowResidue`, `Cycle.narrowMinimumClass` | Bei $4M<9N+5$ gelten $\delta\bmod5184=4779$, $N\bmod2592=1819$ und $N\ge19963$. |

## Neue formale Ergebnisse

Alle Namen sind relativ zu `Collatz`. Die Einträge mit Zusatzannahmen sind **bedingt bewiesen und formal verifiziert**.

| Modul und Namen | Signatur in mathematischer Kurzform |
|---|---|
| [Deviation](formal/lean/CollatzFormal/Deviation.lean) · `Word.defect`, `Word.residueJump` | Für $D>0$ ist $q>1$ äquivalent zu einem positiven ganzzahligen Abrundungsfehler bzw. zu einem Restsprung von mindestens D nach Gewichtung. |
| `Word.denominatorBase` | $D>0\Rightarrow D>1$ bei `Word` mit $k>1$. |
| `Word.transfer` | Bei gleicher Länge $n+2$, gleichem affinen Präfixzähler bis $n+1$ und um eins erhöhter Präfixsumme dort steigt B um $2^{S_{n+1}}$. |
| `Word.cover`, `Word.neighborObstruction` | Bei gleicher positiver Differenz D und $B'=B+2^s$ gilt $D\mid qq'$. Ist $q'<D$, folgt $q>1$. |
| `Cycle.adjacentBarrier`, `Cycle.suffixResidual` | $4N\le3\max(x_i,x_{i+1})+1$ sowie der genaue affine Suffixrest $3^h(x_i-N)$ für jeden Weg von i zu N. |
| [Longer](formal/lean/CollatzFormal/Longer.lean) · `Cycle.fourFromMax` | Bei $27M+37<64N$ gilt $128U^4(M)=81M+143$ in der zeitlichen Zyklusdarstellung. |
| `Cycle.sixFromMin`, `Cycle.extendedClasses` | Bei $4M<9N+5$ gelten $512U^6(N)=729N+1085$ und alle drei engen Klassen aus dem [Bericht](COLLATZ_RESTKLASSEN_RUNDE_19.md). |
| `Cycle.innerTight`, `Cycle.fifthSources`, `Cycle.sixFromMax` | $243M+557<512N$ impliziert die enge Bedingung, zwei Gleichungen mit existierenden Zyklusstellen und $1024U^6(M)=729M+1927$. Die Signatur der Quellen nennt ihre Werte, die Beweiskonstruktion geht fünfmal rückwärts. |
| `Cycle.innerClass` | Unter derselben inneren Annahme $\delta\bmod497664=336555$ und $N\ge3145517$. |
| [Stronger](formal/lean/CollatzFormal/Stronger.lean) · `cutoffScale`, `scaleBound` | $336555J<N_*$ und $336555c\le1/J$. |
| `strongerGap`, `firstReturnStrongerGap` | $M>(2+336555c)N$ für globale Extrema eines `Cycle` bzw. mit Existenz der Extremstellen für eine erste U-Rückkehr. |

`firstReturnStrongerGap` hat genau die Eingaben $1<k$, ungerades natürliches n, $U^k(n)=n$ und $U^j(n)\ne n$ für $0<j<k$. Weder Höhenannahme noch Wort, Rang, numerische Mindestgröße oder Primitiveigenschaft sind zusätzliche Eingaben. Die Positivität von `gap` bleibt unverändert. Die Übersetzung zwischen `Cycle` und U folgt über `firstReturn` und `uniqueStep`. C und U sind weiterhin verschiedene Abbildungen. `Word.d` rechnet mit natürlicher Subtraktion, unter $0<\mathrm d$ stimmt sie mit der positiven ganzzahligen Differenz überein.

## Kontrolle

Im Verzeichnis `formal/lean` sind die Prüfungen reproduzierbar.

```sh
lake build
lake env lean Audit18.lean
lake env lean Audit19.lean
```

Der abschließende Gesamtbuild meldete `Build completed successfully (8123 jobs).` Lake verwendete vorhandene Artefakte. Die Hinweise zum Lean-Modulsystem in bestehenden Imports blieben erhalten. Audit19 endete mit Code 0. Die gespeicherte Ausgabe ist UTF-8 mit bereinigten Zeilenenden. Für `Cycle.adjacentBarrier` wurden `[propext, Quot.sound]`, für die übrigen 18 Sätze `[propext, Classical.choice, Quot.sound]` ausgegeben. Keine zusätzlichen Axiome oder Platzhalter. Private Hilfsbeweise gehen über die abhängigen Sätze in diese Prüfung ein.

**Nicht als Lean-Ergebnisse beansprucht** werden der neue Zählsatz mit Ausnahmen, seine Produktfolgen, die einzelnen weiterführenden CRT-Klassen im inneren Bereich mit $N\ge3213307$, die kgV-Verstärkung, der Test modulo 5 und der Robin-Vergleich. Die Rollenprüfung des Katalogs ist keine Vollformalisierung seiner 156 Einträge. Offen ist insbesondere der Existenzquantor für einen Sprung bei jedem primitiven zulässigen Wort ohne Voraussetzung $q>1$.
