# Übergabe · Runde 21 · Die mathematische Wippe

**Das Startgesetz ist exakt. Eine universelle Rückkehr folgt daraus bisher nicht.** Der wichtigste formale Schritt ist ein gemeinsames Äquivalenzkriterium für beide Ausnahmetypen. Schreibe $x_i=U^i(n)$, $a_i=v_2(3x_i+1)$, $A_k=\sum_{i<k}a_i$, $\alpha=\log_2 3$ und $\beta=\log_2(10/3)$. Dann gilt

$$
\boxed{\mathcal R=\mathbb N_{>0}
\iff \forall n>1\ \text{ungerade}\ \exists k\ge1:\ A_k(n)>\beta k.}
$$

Für einen einzelnen ungeraden Start gilt sogar $n\in\mathcal R\iff\exists k:\ A_k(n)>\beta k+\log_2 n$. Lean prüft beide Äquivalenzen mit ganzen Potenzen. Die schwierigere Richtung der Forschung bleibt der Nachweis, dass jeder Start die geforderte Schwelle überschreitet.

## Antworten auf die 22 Fragen

1. **50:50 für beliebig viele feste Runden.** Ja. Nach h ungeraden Ausgängen hat die überlebende Startklasse relative Masse $2^{-h}$. Die beiden nächsten Hebungen teilen die Masse hälftig.
2. **Restklassen.** Überleben bedeutet $n\equiv-1\bmod2^{h+1}$. Die [allgemeine Paritätskodierung](COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md) bestimmt für ein U-Wort die einzige ungerade Klasse modulo $2^{A_k+1}$.
3. **Geometrisches Gesetz.** Ja, `depthDensity` beweist die natürliche Dichte $2^{-r}$ für jedes $r\ge1$ als reellen Grenzwert.
4. **Mittelwert.** Genau 2. Die formal geprüfte zweite Momentensumme ist 6. Die Varianz ist 2. Der [Momentenbericht](COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md) behandelt auch höhere Momente und die Grenzwerte der endlichen Startmittel.
5. **Unabhängigkeit.** Ja, bei festem k ist die gemeinsame Masse $2^{-A_k}=\prod_i2^{-a_i}$. Beliebige feste Koordinaten folgen durch Summation. Die Summe hat Masse $\binom{s-1}{k-1}2^{-s}$ für $s\ge k$, Mittel $2k$ und Varianz $2k$.
6. **Grenzen.** Das Gesetz betrifft Startzahlen. Bedingung auf eine Summe, periodische Schließung oder die Wahl einer bestimmten Bahn kann Abhängigkeiten erzeugen. Das Haar-Nullmengenproblem bleibt bestehen.
7. **Negative Hauptbilanz.** $\alpha-2\approx-0{,}4150375$ ist der Grenzwert der mittleren logarithmischen Hauptänderung pro U-Schritt über Starts bei festem k. Ein vorgegebenes Wort hat den Wert $\alpha-A_k/k$.
8. **Term $+1$.** Er liefert $c(x)=\log_2(1+1/(3x))>0$. Beim Fixpunkt 1 kompensiert er exakt die Hauptabnahme. Bei Flucht geht sein Zeitmittel gegen null. Siehe [logarithmische Wippe](COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md).
9. **Divergenz.** Eine positive Bahn ohne Wiederholung geht gegen unendlich. Es gilt $\limsup A_k/k\le\alpha$. Zusätzlich ergibt Injektivität $A_k-k\alpha-(\ln k)/(9\ln2)\to-\infty$. Die logarithmischen Phasen müssen modulo eins gleichverteilt sein. [Beweise](COLLATZ_UNENDLICHES_WACHSTUM_RUNDE_21.md).
10. **Dauerhafte Abweichung.** Sie wäre für eine Fluchtbahn zwingend. Ihre Realisierung durch eine positive ganze Startzahl ist offen. Die Forderung $\liminf A_k/k>\alpha$ für alle ungeraden Starts wäre bereits äquivalent zum Ausschluss von Flucht.
11. **Zusätzlicher Zyklus.** Er verlangt $\alpha<A/k<\log_2(3+1/N)<2$, ein primitives Wort und $D=2^A-3^k>0$ mit $D\mid B$. Die genaue Häufigkeit von Tiefe 1 folgt aus dem gesamten Tiefenüberschuss ab 3. Im engen Bereich sind nur 1 und 2 erlaubt.
12. **Treffer von $2N$.** Kein Ausschluss. Im ersten Umlauf gilt zwingend $t=k+A-1$. Die [Zyklusbilanz](COLLATZ_ZYKLEN_UND_DRIFT_RUNDE_21.md) verlangt dort k ungerade Operationen und $A-1$ Halbierungen. Die Endmaske allein legt den Zielwert für einen offenen Start nicht auf $2N$ fest.
13. **Rückkehrfamilien.** Verdopplungen, zulässige ungerade Vorgänger und beliebige endliche Kombinationen sind gesichert. Jede feste U-Maske lässt sich von unendlich vielen Starts zur 1 fortsetzen. Die [Quellen- und Rückwärtsprüfung](COLLATZ_RUECKKEHRSTRUKTUR_RUNDE_21.md) dokumentiert Barinas bestätigten Bereich unter $2075\cdot2^{60}$.
14. **Dichte.** Endlich viele Verdopplungsfamilien und auch beschränkt viele inverse ungerade Stufen über endlich vielen Zielen besitzen natürliche und logarithmische Dichte null. Die vollständige Rückkehrmenge ist 2-adisch dicht. Ihre arithmetischen Dichten werden dadurch nicht bestimmt.
15. **Runde 20.** `maskIff` ermöglicht die endliche Klassenrechnung. `timedMask`, `clockNext`, `offsetStep` und `hitUnique` liefern den zeitlichen Bezug. `Word.maskClearance`, `Word.residueJump` und `Word.localJump` betreffen die zusätzliche Fixpunkt- und Nennerfrage.
16. **Rhin.** Nur teilweise unabhängig überprüft. Zwei Wiedergaben bestätigen Exponenten, Normierung und Anwendbarkeit. Der Originalvolltext war nicht zugänglich. Die [Endlichkeitsaussage](COLLATZ_RHIN_AUDIT_RUNDE_21.md) bleibt ausdrücklich **BEDINGT BEWIESEN**. Eine Folgerung unter sichtbarer Linearformhypothese ist formal geprüft.
17. **Neue gemeinsame Bedingungen.** Setze $E=\{n>1\text{ ungerade}:\forall k\ge1,\ A_k(n)\le\beta k\}$. Jedes Minimum einer Ausnahmebahn liegt in E. Mit $I(s)=s\ln2+(s-1)\ln(s-1)-s\ln s$ gilt $\#(E\cap[1,X])=O(X^{1-I(\beta)/(\beta\ln2)})$ und $\sum_{n\in E}1/n<\infty$. Eine Fluchtbahn hätte unendlich viele streng wachsende Minima ihrer verbleibenden Abschnitte in dieser Menge.
18. **Gemeinsame Erfüllbarkeit.** Endliche Präfixe unter der Schwelle existieren in jeder Länge und sind zur 1 fortsetzbar. Wäre das Komplement von $\mathcal R$ nichtleer, träfe es ebenfalls jede feste Startmaske. Die [Synergieprüfung](COLLATZ_SYNERGIEN_RUNDE_21.md) lässt die volle gemeinsame Erfüllbarkeit beider Bedingungssysteme jeweils offen.
19. **Universeller Zyklusausschluss.** Nein. Es fehlt weiterhin der Nachweis $q>1$ für alle geeigneten primitiven Wörter.
20. **Universeller Fluchtausschluss.** Nein. Auch Gleichverteilung der logarithmischen Phasen erzwingt keine geometrischen zeitlichen Zweierbewertungen.
21. **Präzise Lücke.** Zu beweisen bleibt $E=\varnothing$. Für alle $n>1$ ungerade genügte sogar ein einziges k mit $A_k(n)>k\log_2(3+1/n)$. Bei einem kleinsten Gegenbeispiel scheitert dies für jedes k. Dichte null und endliche Kehrwertsumme schließen ein einzelnes solches n nicht aus.
22. **Lean.** Der [Prüfbericht](COLLATZ_LEAN_PRUEFUNG_RUNDE_21.md) und die [exakten Signaturen](formal/lean/AXIOMS21.txt) dokumentieren 23 Deklarationen zu Parität, Wortklassen, Zählung, Dichte, Momentensummen, Rückwärtsabschluss, Präfixschranken, individueller und universeller Äquivalenz, logarithmischer Bilanz, Flucht und bedingter Rhin-Anwendung. Gesamtbuild und Audits 18–21 bestanden.

## Nächster mathematischer Ansatz

Zu untersuchen ist die Kopplung der kleinsten positiven Vertreter verschachtelter Zweierklassen mit den laufenden Summen. Für ein unendliches positives Exponentenwort sind diese Vertreter monoton nicht fallend, weil jede Hebung den alten Vertreter beibehält oder ein positives Vielfaches des alten Moduls addiert. Ein positiver ganzzahliger Start existiert genau bei schließlicher Konstanz. Ein gemeinsames Ausschlussziel ist daher der Beweis unendlich vieler echter Hebungen für jedes Wort mit $A_k\le\beta k$ für alle k. Das ist eine äquivalente offene Aufgabe. Die Anzahl der Klassen kontrolliert die Stabilisierung eines einzelnen Vertreters bisher nicht.

## Git-Nachweis

Der [Forschungscommit 2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50](https://github.com/Clickybunty/Collatz/commit/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50) umfasst 16 Dateien. `git diff --check` und `git diff --cached --check` bestanden. Nach dem Push auf `origin/main` gaben `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` denselben vollständigen Hash aus. Die drei unversionierten historischen Forschungsdateien blieben außerhalb des Commits. Dieser Nachweis folgt in einem separaten Dokumentationscommit.
