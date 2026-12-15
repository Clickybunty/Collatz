# Runde 20 · Formale Prüfung und Reichweite

## Reproduktion

Im Verzeichnis `formal/lean` mit der im Projekt festgelegten Toolchain wurden folgende Befehle erfolgreich ausgeführt.

```powershell
lake build
lake env lean Audit18.lean
lake env lean Audit19.lean
lake env lean Audit20.lean
```

Der vollständige inkrementelle Projektbuild meldete 8133 Jobs. Die drei Ausgaben stimmen nach Entfernen nachgestellter Leerzeichen und Vereinheitlichen der Zeilenenden mit [AXIOMS18](formal/lean/AXIOMS18.txt), [AXIOMS19](formal/lean/AXIOMS19.txt) und [AXIOMS20](formal/lean/AXIOMS20.txt) überein. [Audit20](formal/lean/Audit20.lean) enthält `#check` und `#print axioms`. Die fünf Module sind über [CollatzFormal](formal/lean/CollatzFormal.lean) eingebunden.

Beim ersten Test waren zwei Maskensätze im damals gebauten Modul noch unbekannt. Zwischenstände hatten außerdem Fehler bei Iterationsrichtung, Logarithmusvoraussetzungen, Typumwandlungen und Betragsungleichungen. Nach Korrektur und Neubau bestanden alle drei Prüfungen. Warnungen aus bestehenden Imports verhinderten den Build nicht.

## Bestand und Modell

G03 betrifft die Wortschließung. J06 benutzt die ungeraden Extrema einer zusätzlichen Periode. R06 und T01 begrenzen Fenster und Länge unter ihren jeweiligen Größenannahmen. T02 betrifft Familien, T03 liefert die absolute Lücke. `firstReturnStrongerGap` überträgt die verstärkte Schranke auf die erste Rückkehr. `residueJump` betrifft die volle rationale Schleife. `extendedClasses` braucht die enge Höhenannahme und `innerClass` die innere. Die genauen Parameter stehen in den beiden älteren Protokollen. Die erneute Prüfung hat keine dieser Voraussetzungen entfernt.

`Cycle` enthält bereits die zyklische Schließung und die Trennung der Stellen innerhalb einer Periode. Die gewöhnliche Abbildung `C` führt den ungeraden Schritt ohne gleichzeitige Halbierung aus. Beim Einsatz von `hitUnique` wird die Periode so gelesen, dass `x 0` der betrachtete Start ist. Erst bei Anwendung am globalen Minimum wird dieser Start mit N identifiziert. Ein Treffer unter dieser Voraussetzung ist eine notwendige Folge der angenommenen Periode.

## FORMAL VERIFIZIERT · 21 geprüfte Deklarationen

- [Hit](formal/lean/CollatzFormal/Hit.lean) liefert `offsetStep` über ganzen Zahlen in verdoppelter Form, `hitNext` und `hitTime` für ungerades N sowie `halvings` und `clockNext`. `Cycle.oddSlot` und `Cycle.evenSlot` berechnen die gewöhnlichen Zustände. `Cycle.hitSlot` und `Cycle.hitUnique` lokalisieren die Nullstelle bis ausschließlich $T=k+A$. `Cycle.evenSeparation` verlangt zusätzlich Minimalität und ergibt an geraden Stellen $d=0$ oder $d\ge4$.
- [Mask](formal/lean/CollatzFormal/Mask.lean) beweist `maskIff` für ungerade n und y und positive Exponenten bis k. `timedMask` braucht $k>0$. Rechts stehen gemeinsam der Treffer $2y$ zur Zeit $k+A-1$ und die tatsächlichen Bewertungen. Ein isolierter Treffer bestimmt das vorgelegte Wort nicht.
- [LocalJump](formal/lean/CollatzFormal/LocalJump.lean) beweist `Word.noJumpBound` bei $D>0$ und ausbleibendem positiven Fehler. `Word.localJump` verlangt $n\le k$, $2^{S_n}>3^n$ und $r_0\le r_n$. `Word.maskClearance` benötigt die tatsächliche Maske, ungeraden Start, $D>0$ und $|B-Dn|<2^{A+1}$. Die Schließung und $q=1$ folgen gemeinsam.
- [InnerMask](formal/lean/CollatzFormal/InnerMask.lean) liefert `Cycle.elevenSteps` und `Cycle.innerGrid` für beide globalen Extrema unter $243M+557<512N$. Geprüft sind die zwei affinen Gleichungen, beide Restklassen für $\delta,N$ und $N\ge996301819$.
- [LengthTest](formal/lean/CollatzFormal/LengthTest.lean) beweist `Cycle.narrowLength` bei $4M<9N+5$ und $N\ge C_{4096}$ sowie `Cycle.innerLength` bei $243M+557<512N$ und $N\ge C_{512}$. Die Konstanten sind `cut` aus dem Projekt. `Cycle.narrowResonance` braucht zusätzlich $\ln N\ge36000$ und ergibt $(2k)^8 E<1$. `Cycle.innerResonance` braucht entsprechend $\ln N\ge8000$ und ergibt $(2k)^{14}E<1$. Hier ist $E=A-k\log_2 3$. [Die Herleitung](COLLATZ_BEKANNTE_THEOREME_RUNDE_20.md) erklärt die Schwellen.

## Vertrauensgrenze

`halvings` verwendet nur `propext`, `offsetStep` außerdem `Quot.sound`. Bei den übrigen 19 steht zusätzlich `Classical.choice`. Kein `sorryAx` und kein neues Fachaxiom erscheinen. Die Quellen enthalten keine Beweisplatzhalter.

Die externe Abschätzung von Rhin, die daraus abgeleitete Endlichkeit und obere N-Grenze, der spektrale Test und die Auswahl der Rotation mit minimalem Rest wurden mathematisch behandelt. Für sie wird keine Lean-Verifikation beansprucht. **OFFEN** bleibt der allgemeine Ausschluss. Insbesondere gibt es keinen Lean-Beweis eines Widerspruchs aus `Cycle` allein.
