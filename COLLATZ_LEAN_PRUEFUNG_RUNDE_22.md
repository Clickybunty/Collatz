# Runde 22 · Lean 4 und Axiomprüfung

Ausgangspunkt war `main` bei `a5a1dcf37adb348204058a3a7a324e87c5785b5c`. Im Verzeichnis `formal/lean` wurde die vorhandene Projektumgebung mit Lean 4.36.0 verwendet. Der Ausgangsbuild meldete 8139 Jobs und die Audits 18 bis 21 stimmten mit ihren Protokollen überein. Nach Einbindung der drei Module in [CollatzFormal.lean](formal/lean/CollatzFormal.lean) wurden folgende Befehle erfolgreich ausgeführt.

```powershell
lake build
lake env lean Audit18.lean
lake env lean Audit19.lean
lake env lean Audit20.lean
lake env lean Audit21.lean
lake env lean Audit22.lean
```

Der vollständige inkrementelle Build meldete 8145 Jobs. Die Ausgaben wurden nach Vereinheitlichung der Zeilenenden und Entfernen nachgestellter Leerzeichen mit den Protokollen [18](formal/lean/AXIOMS18.txt), [19](formal/lean/AXIOMS19.txt), [20](formal/lean/AXIOMS20.txt), [21](formal/lean/AXIOMS21.txt) und [22](formal/lean/AXIOMS22.txt) abgeglichen. [Audit22.lean](formal/lean/Audit22.lean) enthält `#check` und `#print axioms`. **Alle 25** geprüften Deklarationen nennen genau `propext`, `Classical.choice` und `Quot.sound`. Kein `sorryAx` und kein neues Fachaxiom. Die drei neuen Module enthalten keine Beweisplatzhalter.

Bei den Zwischenprüfungen benötigte `omega` eine einheitliche Darstellung von `k+1` in der Hebungsziffer. Außerdem war der zunächst gewählte Name für die Kürzung einer strikten Multiplikationsungleichung nicht verfügbar. Beide Fehler wurden behoben. Lake zeigte Hinweise zum Mathlib-Modulsystem bei bestehenden Imports. Es blieb kein Fehler im Gesamtbuild oder den Audits.

## Geprüfte Aussagen und tatsächliche Voraussetzungen

Die [vollständigen Typen](formal/lean/AXIOMS22.txt) sind für die exakten Quantoren maßgeblich. Alle Indizes und Exponenten in diesen Modulen sind natürliche Zahlen. `Schedule` enthält eine Funktion a und den Nachweis positiver Exponenten. Die Aussagen über beliebige Folgen brauchen keine Periodizität.

### [Lifts](formal/lean/CollatzFormal/Lifts.lean) · 13

- `Schedule.size` beweist $k\le S_k$. `repSpec` liefert Ungeradheit, Modulschranke und tatsächliches Präfix des Vertreters. `classIff` beschreibt bei ungeradem n exakt die gesamte Klasse durch einen nichtnegativen Zusatzparameter. `leastRep` liefert Minimalität.
- `nested` und `increasing` zeigen Verschachtelung und Monotonie. `digit` liefert den beschränkten Multiplikator $t<2^{a_k}$ und die Gleichung für den Sprung. `stay` charakterisiert Gleichheit durch die nächste tatsächliche Bewertung.
- `eventualRep` verlangt einen ungeraden Realisierer aller Exponenten und einen Modul größer als dieser Start. `stableIff` zeigt die Äquivalenz mit schließlicher Konstanz. `jumpsIff` zeigt die Äquivalenz unendlich vieler strikter Anstiege mit dem Fehlen schließlicher Konstanz.
- `emptyExceptional` und `lowJumps` verknüpfen die universelle Rückkehr zu 1 mit Leerheit bzw. unendlich vielen Sprüngen auf allen niedrigen Wörtern. `Low` und `Exceptional` benutzen $3^k2^{S_k}\le10^k$ bzw. die tatsächliche Summe `budgetAt` einschließlich des trivialen Falls $k=0$. `Exceptional` verlangt zusätzlich einen ungeraden Start über 1.

### [PeriodicLift](formal/lean/CollatzFormal/PeriodicLift.lean) · 4

- `Schedule.boundB` zeigt $B_k<2^{S_k}2^{S_k}$.
- `Word.blockClose` verlangt das periodische Projektwort, $D>0$, $j\ge k$ und $m_{j+k}=m_j$. Es liefert $U^k(m_j)=m_j$ und $q=1$. `Word.flatHit` liefert unter denselben Annahmen $C^{k+A-1}(m_j)=2m_j$. Keiner der beiden Sätze verlangt die globale Minimumseigenschaft.
- `Word.flatIff` braucht zusätzlich Primitivität und $j\ge2k$. Die Gleichheit ist dann äquivalent zu $q=1$. Der Typ `Word` hat bereits $k>1$ und positive, k-periodische Exponenten. `w.d` ist die natürliche Differenz, deren strikte Positivität den Fall einer abgeschnittenen negativen Differenz ausschließt.

### [MinimumBudget](formal/lean/CollatzFormal/MinimumBudget.lean) · 8

- `affineGround` ist der exakte Vergleich eines einzelnen Endwerts mit dem Start. `Ground` verlangt $n\le U^i(n)$ für alle i. `groundProduct` erhält in der Produktungleichung den Endwert, `groundBudget` kürzt bei $n>0$.
- `globalToLocal` überträgt für $n\ge3$ eine globale Überschreitung auf die lokale Schwelle. `groundExceptional` benötigt ungerades $n>1$ und `Ground`. `localBalance` liefert die universelle Äquivalenz in ganzen Potenzen.
- `Cycle.atMinimum` verwendet den ursprünglichen Zyklustyp und eine globale Minimalstelle u. Die Folgerung betrifft E und jedes Präfix der Rotation ab u. `exceptionalFirst` ergibt Tiefe 1 und $n\equiv3\bmod4$.

## Grenze des Audits

Die explizite inverse Hebungsziffer, die 2-adische Reihe, die Konstruktion langer Pausen, die analytischen Wort- und Startschranken, die zeitliche Besuchszählung und die unteren Höhenabschätzungen sind mathematische Herleitungen außerhalb des Lean-Audits. Die formalen Äquivalenzen enthalten weder einen unbedingten Beweis der Leerheit noch die Konstruktion einer positiven Ausnahmebahn.
