# Runde 32 · Lean-Prüfung

**LEAN-VERIFIZIERT.** Lean 4.36.0 im bestehenden Projekt formal/lean. Vollständiger Build mit 8175 Jobs erfolgreich. Der separate Typ- und Axiomlauf und das projektweite Inventar endeten mit Status 0. [Recovery.lean](formal/lean/CollatzFormal/Recovery.lean) · [Audit32](formal/lean/Audit32.lean) · [alle vollständigen Typen, Voraussetzungen und Axiomlisten](formal/lean/AXIOMS32.txt) · [gesamte importierte Projektumgebung](formal/lean/INVENTORY32.tsv).

Alle 38 neuen Theoreme liegen in Collatz.R32. Jeder in der folgenden Tabelle genannte Name hat im Typenprotokoll einen eigenen vollständigen Eintrag. Keines hängt von anderen Axiomen als höchstens propext, Classical.choice und Quot.sound ab. weakCounter ist axiomfrei. hit31 und hit671 verwenden nur propext. Kein neuer unbegründeter Axiomensatz, keine Platzhalter oder externen Rechenorakel im eigenen Beweiscode. Bestehende Warnungen betreffen unter anderem die Mathlib-Modulschnittstelle. Bei der Entwicklung von lockIntervals wurde die Restklassenzerlegung explizit gemacht und das lokale Taktikbudget vergrößert. Die endgültige Deklaration hat keine offene Verpflichtung.

| Name | Bedeutung und semantische Verbindung |
|---|---|
| half, triple | ggT-Invarianz unter Halbierung eines geraden x bei ungeradem N bzw. unter Verdreifachung bei Teilerfremdheit zu 3 |
| loss, firstLoss | ggT 1 nach Rohschritt bzw. U-Schritt, voller Nenner nach U |
| adjacent, localProduct, cycleNeighbors | Teilerfremdheit für U, Projektion auf Startteiler, Spezialisierung am Cycle mit uniqueStep |
| transport, prefixGcd | affine Gleichung mit ungeradem Modul, danach echte U-Iteration über relPath |
| primePower, full, denStep | alle Potenzen unterhalb der Startvielfachheit, voller Treffer, gekürzter Nenner als Quotient. Die Teileraussage braucht nicht einmal Primzahlstatus. |
| cut, cycleCut | Zwei affine Wege mit ungeraden Enden, dann beliebiger Schnitt eines Cycle einschließlich leerer Seiten |
| noPure | Nichtgleichheit der Potenzen bei positivem Zweierexponenten |
| positive, excess | positiver Offset und strikte Differenz am wirklichen U-Iterat nach mindestens einem Schritt |
| hit31, hit671 | Kernelberechnung von C-Iteraten, erster positiver Teilbarkeitstreffer, ungerader Kern und erste Unterschreitung |
| gapGcd, scaled | Translationsform für nichtnegative Abstände und Transport mit teilerfremdem Zusatz q |
| multiple, internal | notwendige Offsetgleichung für einen Vielfachentreffer und Mindesthöhe 5N bei größerem ungeradem Treffer |
| chain, uniqueLift | Elimination aus vier Dreiecken und Eindeutigkeit in einem Intervall kleiner als die Modulweite |
| lock200, lockIntervals | Unmöglichkeit der lokalen Gleichungen mit diskreten Mengen bzw. mit den zwei rational hergeleiteten ganzzahligen Intervallen, Resten und Teilern |
| chordTest | ggT einer nichtnegativen Sehne bei zwei affinen Darstellungen und einer ganzzahligen Restdarstellung mit Vielfachen auf beiden Seiten |
| pRecover, pLost | äquivalente Teilbarkeit eines ungeraden Moduls nach Halbierungen und Verlust jedes gemeinsamen Teilers über 1 beim nächsten Schritt |
| accumulated, relativeStrict | rationale Rekursion von P durch Zweierpotenz und streng wachsende Korrektur relativ zur multiplikativen Bahn bei positivem N |
| scaledAdjacent | Nachbarteilerfreiheit auch bei teilerfremdem Zusatz q |
| weakCounter | klassische Rückkehr der 4 nach drei Schritten im eigenen Modell |
| defectPin, transfer | Gitter und rationale Hülle erzwingen eine exakte ganzzahlige Schrittgleichung. Die Sehnenrelation überträgt diese Gleichung. |
| partialPath, partial200 | gewichteter Umlauf mit einem beliebigen gemeinsamen Fehler einer Tiefe und ganzzahliger Restwiderspruch unter den drei expliziten Kongruenzhypothesen |

**Grenzen.** Das ursprüngliche Wort mit 200 Stellen ist im Python-Zertifikat fixiert. Parameterermittlung, Komponentenaufteilung, Interpretation der Höhen und Herleitung der Modulhypothesen sind mathematisch begründet und exakt nachgerechnet. Es gibt keinen einzelnen Lean-Satz, der vom 200er-Wort automatisch alle Eingaben für lockIntervals oder partial200 produziert. Der vollständige Komponentensatz enthält graphentheoretische Schritte außerhalb Lean. Der Scan aller 432 Theoreme prüft die tatsächlichen formalen Aussagen und ihre Axiomabhängigkeiten. Die semantische Zuordnung der alten Sätze stützt sich zusätzlich auf die historischen Prüfberichte. Externe Nachläufe sind in [P9](COLLATZ_RUNDE32_P9_EXTERNE_LEAN_ANALYSE.md) getrennt.

## Reproduktion

Mit Lean im Suchpfad ab Repositorywurzel. Im Projektordner die Ausgaben als UTF-8 speichern. PowerShell kann dafür Set-Content -Encoding utf8 verwenden.

~~~text
cd formal/lean
lake build
lake env lean Audit32.lean
lake env lean Inventory32.lean
cd ../..
python -X utf8 audit_runde32.py
python -B pruefe_runde32.py
python -B matrix32.py
~~~

Die beiden Lean-Ausgaben entsprechen AXIOMS32.txt und INVENTORY32.tsv. Das Python-Audit vergleicht die dort gespeicherten Daten. Die drei lokalen Python-Prüfungen laufen mit Standardbibliothek und dem bestehenden Skript pruefe_runde31.py. Für die optionale Netzprüfung gilt python -X utf8 quellen_runde32.py --lean mit curl und optional pdfminer.six. Das Skript liest öffentliche Archive, prüft ausgewählte Lean-Dateien per Standardeingabe und verändert keine externen Repositorys.
