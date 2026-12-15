# Runde 20 · Welche Operationsfolgen sind realisierbar?

## 1. Drei Darstellungen

Im gewöhnlichen Wort bedeutet O die Operation $3x+1$, H eine Halbierung. Nach O ist H zwingend, sofern ein weiterer Schritt angegeben ist. Die Abbildung T fasst OH zu $(3x+1)/2$ zusammen und lässt H bei geradem Eingang einzeln stehen. Die Abbildung U fasst jeweils $OH^{a_i}$ zum nächsten ungeraden Zustand zusammen. Ihre Zeiten sind verschieden. Ein vollständiger Umlauf hat $k+A$ gewöhnliche Operationen, A T-Schritte und k U-Schritte.

**ANWENDBARES THEOREM.** Die Paritätskodierung von T nach [Terras](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/30/3/101028/a-stopping-time-problem-on-the-positive-integers) und die [2-adische Konjugation von Bernstein und Lagarias](https://doi.org/10.4153/CJM-1996-060-x) erklären die Struktur. Für jedes endliche T-Paritätswort der Länge m gibt es genau eine Startklasse modulo $2^m$. Elementar sieht man dies beim Anhängen eines Bits. Zwei bisherige Vertreter mit Differenz $2^m$ haben nach m T-Schritten Differenz $3^r$ bei r Einsen. Das nächste Paritätsbit trennt die beiden Hebungen. Die Induktion beginnt bei der einzigen Klasse modulo eins.

Daher ist **jedes endliche gewöhnliche Wort ohne OO** ab einer passenden positiven Zahl realisierbar. Ein letztes ungepaartes O wird zur Bestimmung der Eingangsparität vorübergehend mit H ergänzt. Bei b vorhandenen H und Endindikator $\epsilon=1$ für ein letztes O, sonst null, entsteht genau eine Klasse modulo $2^{b+\epsilon}$. Beim leeren Wort gilt der Modul eins. Ein fester Start muss genau diese Klasse besitzen. Fest vorgeschriebene Ungeradheit des Starts schließt ein erstes H aus. Durch diese Aussage werden weder Endwert noch Minimum garantiert.

Für jede gewöhnliche Maske der Länge t mit j O und b H setze
$$
Q=\sum_{\text{O an Stelle }i}3^{\#\text{O nach }i}2^{\#\text{H vor }i}.
$$
Induktion ergibt $2^bz_t=3^j n+Q$. Bei vorgeschriebenem Start n und Ziel $2N$ lautet der vollständige Test daher Klassenmitgliedschaft und $2^{b+1}N=3^j n+Q$. Bei $n=N$ ist $(2^{b+1}-3^j)N=Q$ erforderlich. Für die erste Periode gelten zusätzlich die Ordnungs- und Primitivitätsbedingungen.

## 2. Die exakte U-Maske

Für $a_0,\dots,a_{k-1}>0$ seien $S_j=\sum_{i<j}a_i$, $A=S_k$, $B_0=0$ und $B_{j+1}=3B_j+2^{S_j}$. Für ungerade n und y gilt
$$
2^A y=3^k n+B_k\iff U^k(n)=y\ \land\ \forall i<k:\ v_2(3U^i(n)+1)=a_i .
$$
**FORMAL VERIFIZIERT** in [Mask.lean](formal/lean/CollatzFormal/Mask.lean). Rückwärts folgt aus $3(3^i n+B_i)=3^{i+1}n+B_{i+1}-2^{S_i}$ die Teilbarkeit durch $2^{S_i}$, da 3 invertierbar ist. Nach Division ist der Quotient ungerade, weil $a_i>0$. Das liefert durch Induktion alle Bewertungen. Für $k>0$ ersetzt `timedMask` den U-Endpunkt durch den gewöhnlichen Treffer $C^{k+A-1}(n)=2y$ unter denselben Bewertungen. Die Zeit allein identifiziert das Wort nicht.

Ohne vorgeschriebenes y lautet der Test
$$
3^k n+B_k\equiv2^A\pmod{2^{A+1}},
\qquad n\equiv(3^k)^{-1}(2^A-B_k)\pmod{2^{A+1}}.
$$
Gegenüber dem gewöhnlichen Wort $OH^{a_0}\cdots OH^{a_{k-1}}$ wird ein zusätzliches Bit geprüft, die ungerade Endparität. Die Existenz des ungeraden Quotienten in der Kongruenz und `maskIff` liefern damit die Rückrichtung von Katalog 03. Lean hat die Quotientenform geprüft.

## 3. Periodische Masken und die p-adische Deutung

Beim unendlichen Wort bestimmen die geschachtelten Zweierklassen genau einen Punkt von $\mathbb Z_2$. Für die Positionen $S_j$ der ungeraden T-Eingänge lautet die inverse Paritätsformel
$$
n=-\sum_{j\ge0}\frac{2^{S_j}}{3^{j+1}}\quad\text{in }\mathbb Z_2 .
$$
Die endliche Näherung folgt aus der Präfixgleichung modulo $2^{S_k}$. Wegen $S_j\ge j$ konvergiert die Reihe 2-adisch. Bei Periodizität ist der Blockquotient $2^A/3^k$ 2-adisch kontrahierend. Summieren ergibt $B_k/(2^A-3^k)$. Für positive reelle Schließung braucht man $D=2^A-3^k>0$. Der Nenner D ist zu 6 teilerfremd. Daher ist der rationale Fixpunkt für $p=2,3$ immer p-adisch ganz. Das erklärt, warum auch tiefe Zweier- und Dreierklassen allein keine vollständige Ganzzahligkeit garantieren.

Für $q=D/\gcd(D,B_k)$ gilt $q=1$ genau dann, wenn $v_p(B_k)\ge v_p(D)$ für **alle** Primteiler p von D. Dies sind ausschließlich Primzahlen ab 5. Der Vorwärtscode modulo Zweierpotenzen und der Rückwärtscode modulo Dreierpotenzen kontrollieren die Realisierbarkeit an beiden Enden. Eine fehlende Bewertung bei einer anderen Primzahl muss separat nachgewiesen werden.

## 4. Abstand eines offenen Starts vom rationalen Fixpunkt

**NEUE MATHEMATISCHE FOLGERUNG und FORMAL VERIFIZIERT** in `Word.maskClearance`. Bei $D>0$ und wirklich realisierter Maske ab ungeradem n gilt
$$
 B_k-Dn=2^A(U^k(n)-n).
$$
Die Differenz rechts enthält ein zusätzliches Zweierbit. Daher gilt
$$
 |n-B_k/D|<2^{A+1}/D\quad\Longrightarrow\quad U^k(n)=n,\quad q=1 .
$$
Bei $q>1$ meidet also die **gesamte** Startklasse das offene Intervall um den rationalen Fixpunkt. Bei r Wiederholungen ersetzt $2^{A+1}/D$ sich durch $2/(1-(3^k/2^A)^r)$, weil der Fixpunkt derselbe bleibt. Die Maske der Wiederholung hat den Modul $2^{rA+1}$. Die Breite des verbotenen Intervalls wächst dabei nicht. Die Existenz passender Starts für jede endliche Wiederholung mit wechselndem n impliziert keine gewöhnliche Periode.

Äquivalent zu G03 ist die Existenz eines Startklassenvertreters in diesem offenen Intervall. Der Zugewinn ist die exakte Ausschlussbreite für **nicht schließende** Realisierungen. Es wurde kein Argument gefunden, das für jedes primitive Wort die ganze Klasse außerhalb des Intervalls hält.
