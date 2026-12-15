# Runde 23 · Lean-Prüfung und Reichweite

Der bestätigte Ausgangsbranch war `main` bei `b1addc03b3b2aef94bff90efe027e26cae0f1402`. Im bestehenden Projekt `formal/lean` mit Lean 4.36.0 wurden zunächst `lake build`, `Audit.lean` und die Audits 18 bis 22 ausgeführt. Der Ausgangsbuild meldete 8145 Jobs. Die Ausgaben stimmten mit den hinterlegten Protokollen überein.

Die neuen Module sind über [CollatzFormal.lean](formal/lean/CollatzFormal.lean) eingebunden. Für die Schlussprüfung wurden folgende Befehle verwendet.

```powershell
lake build
lake env lean Audit.lean
lake env lean Audit18.lean
lake env lean Audit19.lean
lake env lean Audit20.lean
lake env lean Audit21.lean
lake env lean Audit22.lean
lake env lean Audit23.lean
```

Der vollständige inkrementelle Projektbuild meldete 8151 Jobs. Die Protokolle [Basis](formal/lean/AXIOMS.txt), [18](formal/lean/AXIOMS18.txt), [19](formal/lean/AXIOMS19.txt), [20](formal/lean/AXIOMS20.txt), [21](formal/lean/AXIOMS21.txt), [22](formal/lean/AXIOMS22.txt) und [23](formal/lean/AXIOMS23.txt) dokumentieren die geprüften Aussagen. Beim Textvergleich werden Zeilenenden vereinheitlicht und nachgestellte Leerzeichen entfernt.

## Formaler Umfang

[Audit23.lean](formal/lean/Audit23.lean) prüft 26 Deklarationen mit `#check` und `#print axioms`. **Die vollständigen Signaturen und Voraussetzungen stehen in [AXIOMS23.txt](formal/lean/AXIOMS23.txt).** Die folgenden Hinweise erklären die Zuordnung zum Modell.

### [EscapeTest](formal/lean/CollatzFormal/EscapeTest.lean) · 9

- `gain` ist $k\ln3-A_k\ln2$ in natürlichen Logarithmen, also $g_k\ln2$. `gainAdd` beweist die Abschnittszerlegung. `rising` gibt bei nichtnegativem Hauptgewinn $n\le U^k(n)$.
- `returnLoss` verlangt einen ungeraden Zustand und eine Rückkehr nach positiver Länge. `repeatedLoss` addiert den Hauptgewinn eines wiederholten Blocks. `boundedFree` schließt für ungerades n jede Wiederholung bei fester unterer Schranke des Hauptgewinns aus.
- `Critical n` verlangt nichtnegativen Hauptgewinn für alle k, `Free n` ist die Injektivität der gesamten U-Folge. `criticalEscape` beweist aus Ungeradheit und `Critical` die drei Aussagen `Ground`, `Free` und Flucht gegen unendlich. `tailGround` erzeugt bei `Free` nach jeder vorgegebenen Anfangsschranke ein striktes Schwanzminimum.
- `gainEscape` verlangt Ungeradheit, Injektivität und eine reelle obere Schranke für sämtliche Korrekturpartialsummen. `tailCritical` verlangt das Wachstum des Hauptgewinns gegen unendlich und liefert kritische Stellen nach jeder vorgegebenen Schranke.

### [VisitCover](formal/lean/CollatzFormal/VisitCover.lean) · 8

- `shortHalf`, `shortOdd` und `shortClock` identifizieren die U-Zeitpunkte im verkürzten System T. `shortExact` verwendet die Eingangsparität.
- `shortBound` liefert bei einer unteren Schranke L für alle b Eingangswerte die ganzzahlige Ungleichung $2^b L^b T^b(n)\le3^{s_b}(L+1)^b n$. `shortClass` beweist bei identischen b Paritäten die Kongruenz modulo $2^b$. `freeShort` überträgt für ungeraden Start die U-Injektivität auf T.
- `visitCover` zählt eine endliche Menge V für beliebige f, Länge b und Schnittgrößen. Für jedes $j\le b$ muss $f^j$ auf V injektiv sein und jedes unter dem Schnitt liegende Bild zur angegebenen Zielmenge $W_j$ gehören. Dann ist die Startzahl höchstens die Zahl der oberhalb aller Schnitte bleibenden Starts plus die Summe der Zielanzahlen. Im Bericht wird dafür das endliche Höhenstück einer vorwärts abgeschlossenen Menge verwendet.

### [GrowthMasks](formal/lean/CollatzFormal/GrowthMasks.lean) · 9

- `Schedule.Light` ist $\forall k,\ 2^{S_k}\le3^k$. `lightIff` setzt die tatsächliche Realisierung der Bewertungen voraus. `lightStable` liefert aus der Wortschranke und Stabilisierung einen ungeraden kritischen Mindeststart mit injektiver Bahn.
- `Cap n` bedeutet Existenz einer endlichen oberen Schranke der Korrekturpartialsummen. `criticalTails` und `growthJumps` haben diese Hypothese ausdrücklich im Typ. Bei `growthJumps` wird sie für alle ungeraden injektiven Bahnen verlangt. Die Folgerung ist eine Äquivalenz zwischen dem Fehlen solcher Bahnen und unendlich vielen Hebungen für jedes kritische Wort.
- `repeatGap` liefert für zwei verschiedene geordnete ungerade Starts mit gleicher tatsächlicher Maske die beiden Abstände. `longRise` und `riseClass` liefern Identität und Teilbarkeiten für beliebige endliche Einsenläufe. `depthLedger` bilanziert Einsen und Tiefenüberschüsse mit natürlicher abgeschnittener Subtraktion. `heightWindow` vergleicht den Logarithmus der Höhe mit dem Hauptgewinn unter einer angegebenen Schranke der Korrektur bis k.

## Axiome und Fehlerprotokoll

`shortHalf` verwendet `propext`, `shortExact` zusätzlich `Quot.sound`. Die übrigen 24 Deklarationen verwenden `propext`, `Classical.choice` und `Quot.sound`. Keine neue Axiomdeklaration und kein `sorryAx`. Die Zwischenprüfungen meldeten eine zu weit reichende Filterumschreibung, eine nicht auflösbare bzw. inkonsistente Entscheidbarkeitsinstanz für die endliche Überdeckung und eine unvollständig eingesetzte Induktionshypothese im Einsenlauf. Diese Probleme wurden korrigiert. Der Build enthielt Hinweise zum Mathlib-Modulsystem. Es blieb kein Fehler im Lean-Build oder den Audits.

**Außerhalb des Audits** liegen die kombinatorische Analyse der gekrümmten Wortbarriere, die asymptotische Induktion über X, die dyadischen Summen, der universelle Nachweis von `Cap`, die daraus folgenden unbedingten analytischen Aussagen und die zeitliche E-Besuchsabschätzung. Hierfür enthalten die Berichte mathematische Beweise. Weder der Flucht- noch der Zyklusausschluss wurde in Lean bewiesen.
