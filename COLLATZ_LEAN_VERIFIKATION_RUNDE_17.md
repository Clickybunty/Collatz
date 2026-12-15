# Runde 17 · Was Lean tatsächlich geprüft hat

**Ergebnis vom 15. Dezember 2026.** Die zentrale Kette ist formal verifiziert. Für jede erste Rückkehr eines ungeraden natürlichen Wertes unter $U$ mit Länge $k>1$ folgt für die ungeraden Extremwerte
$$
 M>(2+c)N,\qquad c>0.
$$
Die Konstante ist explizit und unabhängig von der Folge. Die Existenzfrage bleibt offen. Der Satz bedarf keiner Startwertgrenze. Der [Axiomauszug](formal/lean/AXIOMS.txt) enthält den genauen Typ von `Collatz.firstReturnGap`. Das [Register](COLLATZ_LEAN_STATUS_156.md) weist 19 von 156 ganzen Katalogzeilen als geprüft aus. Die [Abweichungen](COLLATZ_LEAN_ABWEICHUNGEN_RUNDE_17.md) unterscheiden überprüfte Aussagen von den jeweils gewählten Beweisen.

## Prüfstand

| Bestandteil | Tatsächlicher Stand |
|---|---|
| Ausgang | main bei `f7138c61394d730d56d4662614cd393ad02e60af` |
| Plattform | Windows x86_64-w64-windows-gnu, PowerShell |
| Lean | 4.36.0 Release, `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` |
| Lake | 5.0.0-src+611c117 |
| Mathlib | v4.36.0, `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` |
| Matveev | `4ecdc9f1dc6bac40a7f61ca41f620b176704e550` |
| Paketauflösung | Zehn festgeschriebene Pakete im [Manifest](formal/lean/lake-manifest.json) |

[Reproduktion und Einstieg](formal/lean/README.md) · [Quellmodule](formal/lean/CollatzFormal) · [Audit](formal/lean/Audit.lean)

## Modell und Rückkehr

1. **Definitions und ModelCheck.** $C$ verwendet die Parität. $v$ ist die Multiplizität von 2 in $3x+1$. Für $U$ beweist `exactStep` die exakte Division, `oddU` und `posU` den Wertebereich, `posV` den positiven Exponenten bei ungeradem Eingang und `uniqueStep` die Eindeutigkeit. `ordinary` zeigt $C^{v(x)+1}(x)=U(x)$. Die natürliche Null wird durch Ungeradheit ausgeschlossen.
2. **Wörter und Perioden.** $a:\mathbb N\to\mathbb N$ mit Präfixlänge beschreibt beliebige endliche Wörter. `Word` speichert für die Zyklusfrage eine positive periodische Fortsetzung mit $k>1$. `Primitive` fordert verschiedene Rotationen. `Loop` hat positive rationale Zustände, `Cycle` ungerade natürliche Zustände größer als 1 mit erster Periode und exakten Kanten. Wortprimitivität folgt in `Cycle.primitive`. `extrema` liefert Zeugen im ersten Umlauf und `Cycle.limits` globale Zeugen. `Cycle.uniquePred` beweist interne Eindeutigkeit. `Cycle.ordinaryReturn` beweist die Rückkehr unter $C$ nach $k+A$ Schritten.
3. **Nichtvakuositätskontrolle.** `firstReturn` zeigt in beiden Richtungen die Äquivalenz mit $U^k(n)=n$ ohne früheren Rücklauf für ungerades $n$, $k>1$. Auch der Ausschluss einer späteren Eins wird dort hergeleitet. Die Aussage behauptet keine Existenz. Die Schlussform `firstReturnGap` hat weder Rangdaten noch Wort oder Extremwertschranken als Eingaben.
4. **Words.** `weighted` verknüpft Rekursion und Summe. `openPath` verwendet nur Übergänge bis zur angefragten Länge. `closure` beweist G02 in beiden Richtungen mit $D$ in $\mathbb Z$.
5. **IntegerClosure und Rational.** `Word.shift` liefert die Rotationsgleichung. Die Teilerfortpflanzung verwendet die Ungeradheit des positiven Nenners. `canonical` beweist für jede positive rationale Schleife $D>0$ und $x_i=z_i/q$. `Word.rational` konstruiert sie bei positiver Differenz. `oddZ`, `coprime`, `denominator` und `q_one` prüfen ungerade Zähler, Kürzung, tatsächlichen Lean-Nenner und den Teilbarkeitstest. `Word.G03` und `wordRealization` liefern die notwendige und hinreichende Aussage bis hin zu den tatsächlichen Exponenten aller Iterierten.
6. **Balances und Extremes.** Fenstersummen und Produkt mit strikten Grenzen sind geprüft. `Cycle.J06` zeigt $2N+3\le M$ durch lokale Rangnachbarschaft und Arithmetik.

## Weg zur relativen Lücke

| Schritt | Formales Ergebnis und verwendete Information |
|---|---|
| R06 | Windows, Counting, Entropy und Width. Gleiche Fenster erzwingen mindestens $2\cdot3^l$ Abstand am normierten Ende. Injektion und endliche geometrische Gewichte liefern die logarithmische Grenze. `R06` enthält den Faktor $2/3$, $q$ und $1/\theta$. |
| T01 | Locations, Grid, Groups, PhaseBound. Periodische Fehler haben Breite höchstens $E$. Jede Doppelwahl wird in einer Gitterzählung mit Vielfachheit erfasst. `groupCount` verwendet die tatsächlichen Gruppengrößen. `T01` hat beide Breitenvoraussetzungen. |
| Logarithmische Längenschranke | Budget, Logarithms und Near. Für $0<E\le1$ liefert `lengthBound` exakt die logarithmische Form $\ln N<\kappa(1+\ln2)+K\ln k$. |
| T02 | Families. Für Folgen von Zyklen mit $N\to\infty$ oder $k\to\infty$ beweist `T02` in den erweiterten reellen Zahlen $\liminf M/N\ge2\cdot3^{1/K}>2$. |
| T03 | Threshold, Near und RelativeGap. `gap_pos`, `T03` und `universalGap` geben die explizite Schranke und die Existenzform mit der Konstante vor dem Allquantor. T02 ist keine Voraussetzung. |

## Matveev als geprüfter Bestandteil

Die Quelltextsuche im festgeschriebenen Mathlib fand keinen passenden Matveev-Satz. Die externe Lean-Bibliothek enthält [Matveev.matveev_real](https://github.com/jcobosmeta/lean-matveev-theorem/blob/4ecdc9f1dc6bac40a7f61ca41f620b176704e550/Matveev/Statement.lean). Verglichen wurde die reelle Produktfassung mit [Ddamulira, Gómez und Luca, Theorem 2, S. 4–5](https://arxiv.org/pdf/1707.07519#page=4). Der Bibliothekssatz verwendet die relative logarithmische Höhe und verlangt positive Bilder der Basen, Höhenobergrenzen einschließlich Betrag des Logarithmus und 0,16, einen Exponentenbetragsschätzer und ein Produkt verschieden von eins. Die Fassung lässt auch Nullkoeffizienten zu. Im Zyklusfall sind beide ungleich null.

`matveev23` instanziiert $\mathbb Q$ mit reeller Einbettung, Grad eins, Basen $2,3$, Exponenten $A,-k$ und $B_*=2k$. Die rationalen Höhen folgen aus `Rat.logHeight₁_natCast`. Die unteren Logarithmusgrenzen werden bewiesen. $3^k<2^A$ sichert die Nichtgleichheit und erlaubt die Entfernung des Betrags. Die Konstante ist
$$
 \kappa=1.4\cdot30^5\cdot2^{4.5}\ln2\ln3,\qquad K=1+\kappa.
$$
Die Anwendung ergibt $-\kappa(1+\ln(2k))<\ln(2^A/3^k-1)$. Der Beweis der Bibliothek wird importiert und seine transitive Axiommenge geprüft. Keine Matveev-Hypothese bleibt als Parameter stehen.

## Ausführungsprotokoll

- `lake update` erzeugte das Manifest. Mathlib meldete 9117 entpackte Cache-Dateien. `lake build Matveev.Statement` endete erfolgreich mit 8069 Jobs.
- Abschließendes `lake build` im Projektverzeichnis, Exitcode 0, Ausgabe `Build completed successfully (8115 jobs).` Die Jobzahl enthält Abhängigkeiten und wiederverwendete Ergebnisse.
- Direkte Prüfung mit `lake env lean` für PhaseBound, RelativeGap, Families und Audit, jeweils Exitcode 0. Die drei Fachmodule wurden zusätzlich zum Lake-Build direkt geprüft.
- Die letzte Lake-Ausgabe enthielt 1090 Warnzeilen einschließlich Wiederholungen. 34 betrafen eigene Importe von Mathlib-Modulen im klassischen Dateiformat. Weitere Meldungen stammen aus den Abhängigkeiten, etwa Stil- und Linterhinweise. Keine fehlgeschlagenen Module im Abschlusslauf. Der Erstaufbau benötigte Zugriff auf die installierte Toolchain außerhalb des eingeschränkten Arbeitsverzeichnisses. Die Zugriffsfehler und zwischenzeitlichen Lean-Fehler sind behoben.
- [AXIOMS.txt](formal/lean/AXIOMS.txt) enthält die tatsächliche Prüfausgabe mit 98 Axiomabfragen. 95 nennen `propext`, `Classical.choice`, `Quot.sound`. Zwei verwenden nur `propext` und `Quot.sound`, eine nur `propext`. Das sind Aussagenextensionalität, klassische Auswahl und Quotientengleichheit. Kein Projektaxiom, kein Beweisplatzhalter und keine zusätzliche externe Annahme. Der Quellscan der eigenen Lean-Dateien fand auch keine Verwendung von `native_decide`.
- Die Registerzahl zählt vollständige Aussagen. Keine formale Widerlegung wird gemeldet. Die übrigen 137 Katalogzeilen bleiben ohne vollständige formale Beurteilung. Die historischen Statusvermerke bleiben erhalten.
