# Runde 27 · Lean 4.36.0

[Neues Modul](formal/lean/CollatzFormal/PairBound.lean) · [Prüfbefehle](formal/lean/Audit27.lean) · [Exakte Typen und Axiome](formal/lean/AXIOMS27.txt)

Im Verzeichnis formal/lean liefen **lake build** mit 8163 Jobs und **lake env lean Audit27.lean** erfolgreich. Alle folgenden Namen sind relativ zu Collatz. Für jeden Eintrag gilt Status kompiliert und Axiomprüfung bestanden. Die 22 Ausgaben melden ausschließlich propext, Quot.sound und gegebenenfalls Classical.choice. Keine Platzhalter, eigenen Axiome oder stillen Zusatzannahmen in diesen Beweisen. Die Abhängigkeiten unten bezeichnen die wesentlichen mathematischen Eingänge. Alle Parameter und Hypothesen sind im verlinkten Typenprotokoll nachlesbar.

Ein Word hat periodische positive Tiefen und Länge größer eins. Ein Cycle dazu fordert periodische ungerade Zustände größer eins, Schrittgleichungen und Injektivität innerhalb der Periode. Über uniqueStep sind die Tiefen exakt. Die Existenz eines solchen Cycle wird nirgends behauptet.

## Neue Sätze

| Name | Voraussetzung und Ergebnis | Grundlage |
|---|---|---|
| lossIdentity | n > 1, alle Indizes vor k mindestens n. Skalierte Endhöhe plus rekursiver Verlust gleich $4^k n$, Verlust positiv bei k > 0 | loss27, nextBudget, exactStep, Induktion |
| back27 | n ungerade, a positiv, $2^a n=3m+1$. m ungerade, tatsächliche Tiefe und Bild, Folgegleichung für $4m+1$, Äquivalenz der Einheitsbedingung mit den Resten 4 oder 7 modulo 9 | uniqueStep, Ganzzahlarithmetik |
| pairHeight | Natürliche x,y mindestens n, positive Tiefe a, exakte Schrittgleichung. $4n\le3x+1$ oder $4n\le3y+1$ | Monotonie der Potenzen, Fall a=1 |
| Cycle.pairBudget | Cycle mit gemeinsamer Untergrenze n > 1. Quadrat der normierten Zykluspotenz höchstens k-te Potenz der Paargrenze im [Fensterbericht](COLLATZ_FENSTER_RUNDE_27.md) | pairHeight, Cycle.product, periodische Produktverschiebung |
| Cycle.beyondFour | Jeder Cycle hat Länge mindestens 5 | extrema, Cycle.G01, limits, minimum, pred, atMinimum, Word.rotS, endliche Fallunterscheidung |
| excess27 | Zwei beliebige natürliche Folgen und Länge k. Zweiter Offset höchstens doppelter erster plus zweite Summanden an Stellen mit Summenvorsprung mindestens 2 | weighted, Summenmonotonie |
| relaxed27 | Ohne Hypothesen, rationale geordnete Werte 19/5,31/5,49/5 über 1 mit den drei Gleichungen zu 1,1,3 | exakte Bruchrechnung |

## Wiederverwendete und erneut geprüfte Sätze

| Namen | Aussage und Grundlage |
|---|---|
| initialFour, exactStep, uniqueStep | Anfangsdifferenz n−1 und Schritt für jedes natürliche n aus Definition und Zweierbewertung. Ungerades Ziel und Potenzgleichung bestimmen Tiefe und Ziel eindeutig. |
| weighted, openPath, closure, relPath | Induktion über Offsets, affine Formel bei vorgegebenen Schritten, Rückkehräquivalenz unter denselben Schritten, Spezialisierung auf U mittels exactStep. |
| markHit | Für ungeraden Start entspricht Fehler null der angegebenen Tiefe und der Rückkehr im nächsten Schritt, über uniqueStep. |
| Cycle.product, Cycle.G01 | Schrittprodukt durch Periodizität, strikte Extrem- und Potenzgrenzen bei bezeugten Extremstellen innerhalb der Periode mittels Injektivität und Monotonie. |
| Cycle.J06 | Für globale Extremstellen eines Cycle gilt $M\ge2N+3$ durch den ganzzahligen Nachbarschaftsbeweis in Extremes. |
| Word.G03 | Für primitives Word ist Cycle-Existenz äquivalent zu positiver Potenzdifferenz und Teilbarkeit, über closure und normalisierte Rotationen in IntegerClosure. |
| fixed, firstReturn | Ungerader Fixpunkt genau 1 mit Tiefe 2 über directions. Bei ungeradem Start und k > 1 äquivalent sind erste Rückkehr nach k und Existenz eines Cycle dieser Länge mit diesem Start, über Iteration und uniqueStep. |
| matveev23 | Bei $A\le2k$ und $3^k<2^A$ explizite untere Logarithmusschranke aus Matveev.Statement, siehe [Zahlentheorie](COLLATZ_TEILBARKEIT_RUNDE_27.md). |

## Prüfgrenze

Das erste Einlesen scheiterte am Dateikopf, die erste Produktabschätzung am fehlenden Positivitätsargument für den verwendeten Hilfssatz. Eine falsche rationale Zahlenwahl wurde von Lean verworfen. Die endgültige Version nutzt UTF-8 ohne BOM, prod_le_prod₀ und die aus B/G berechneten Brüche. Neben vorhandenen Warnungen meldet der Linter einen entbehrlichen Taktikoperator bei der Fallunterscheidung der Kurzperioden. Kein Beweisfehler.

Die allgemeine Fensterschranke, ihr Grenzwert, die Schärfe, die gezählte Paarvariante, die geschlossene Verlustsumme samt expliziter Untergrenze, die Klassenzählung für allgemeine Dreierpotenzen, die Worttabelle und die quantitative E08-Folgerung über excess27 hinaus sind Handbeweise. Die früheren Auditdateien wurden nicht alle separat ausgeführt. Die Prüfung umfasst den Gesamtbuild und die ausgewählten Signaturen aus Audit27.
