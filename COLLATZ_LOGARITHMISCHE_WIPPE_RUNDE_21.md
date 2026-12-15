# Runde 21 · Drei Bilanzgrößen und zwei exakte Kriterien

## Definition

Für $x_i=U^i(n)$, n positiv ungerade, setze
$$
\alpha=\log_2 3,\quad \beta=\log_2(10/3),\quad
c(x)=\log_2(1+1/(3x)),\quad R_k=\sum_{i<k}c(x_i).
$$
Die Wippe sei $W_k=A_k-k\alpha-R_k$. Positive Werte bedeuten einen Höhenverlust. Aus $2^{a_i}x_{i+1}=3x_i+1$ folgt durch Logarithmieren und Teleskopieren
$$
-W_k=\log_2(x_k/n)=k\alpha-A_k+R_k.
$$
`logBudget` beweist die äquivalente Gleichung in natürlichen Logarithmen. Für $k>0$ gelten exakt Wachstum bei $W_k<0$, Schrumpfung bei $W_k>0$ und Rückkehr bei $W_k=0$. Divergenz gegen unendlich bedeutet $W_k\to-\infty$. Eine einzelne Zunahme genügt dafür nicht.

Gewöhnliche Zeit verbraucht k ungerade und $A_k$ gerade Schritte. Der Halbierungsanteil ist $A_k/(k+A_k)$, die Tiefe ist $A_k/k$, die logarithmische Änderung pro gewöhnlichem Schritt ist $-W_k/(k+A_k)$. Bei mittlerer Tiefe 2 ist der Anteil $2/3$. Die Hälfte der Startzahlen einer Klasse und die Hälfte der Operationszeiten sind verschiedene Größen. Auf dem bekannten Zyklus gilt ebenfalls Anteil $2/3$, aber logarithmische Änderung null.

## Mittlere Drift über Starts

Für jedes feste $k>0$ ist der Grenzwert des arithmetischen Mittels von $(k\alpha-A_k)/k$ unter den ersten X ungeraden Starts $\alpha-2\approx-0{,}415037499$. Die [Momentenkontrolle](COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md) rechtfertigt den Grenzübergang. Auch die mittlere tatsächliche logarithmische Änderung pro U-Schritt hat diesen Grenzwert. Auf jeder festen Maske wächst $x_i=(3^in+B_i)/2^{S_i}$ mit n gegen unendlich. Somit verschwindet dort der mittlere Korrekturanteil, weil er beschränkt ist und punktweise gegen null geht. Endlich viele Masken tragen beliebig nahe an Gesamtmasse eins. Auf dem Rest genügt $0<c(x)\le 2-\alpha$. Erst X, dann die erfasste Masse gegen den Grenzwert führen.

Für **eine festgehaltene Maske** ist der Hauptwert dagegen $\alpha-A_k/k$. Über eine einzelne konvergierende Bahn dominiert langfristig der Fixpunkt mit $c(1)=2-\alpha$. Der mittlere tatsächliche Drift geht dort gegen null. Eine auf Dauer strikt negative logarithmische Drift mit festem Abstand von null wäre für jede positive ganzzahlige Bahn unmöglich, weil $x_k\ge1$.

## Eine präzise hinreichende Übertragungsbedingung

Angenommen, die ungeraden Zustände einer einzelnen Bahn besuchen jede ungerade Klasse modulo $2^h$ mit Zeitanteil $2^{1-h}$ für jedes feste h. Dann gelten die endlichen Wortfrequenzen durch die Startklassenrechnung auch zeitlich. Für den Mittelwert unbeschränkter Tiefen genügt zusätzlich
$$
\lim_{L\to\infty}\limsup_{k\to\infty}
\frac1k\sum_{i<k,\ a_i>L}a_i=0.
$$
Tatsächlich konvergiert der abgeschnittene Anteil für jedes L gegen $\sum_{r=1}^L r2^{-r}$, und die Zusatzannahme kontrolliert den Rest. Damit folgt $A_k/k\to2$. Bereits ohne die Zusatzannahme wäre der Limes inferior mindestens 2. Die exakte Bilanz mit $x_k\ge1$ und $c(x)\le2-\alpha$ liefert für positive Bahnen ohnehin $\limsup A_k/k\le2$. Im konkreten System reicht also die Klassenannahme alleine für den Mittelwert. Sie scheitert jedoch bei jedem schließlich periodischen Verlauf, und der Fluchtsatz schließt sie auch für jede hypothetische nichtperiodische positive Bahn aus. Der Transfer über vollständige zeitliche Gleichverteilung kann damit keine universelle Beweisvoraussetzung sein.

## Individuelles Kriterium · FORMAL VERIFIZIERT

Für alle positiven ungeraden n gilt in [BalanceTest](formal/lean/CollatzFormal/BalanceTest.lean)
$$
\boxed{n\in\mathcal R\iff\exists k:\ 3^k2^{A_k}>10^k n}
\quad\iff\quad \exists k:\ A_k>\beta k+\log_2 n .
$$
Solange $x_i\ne1$, ist $x_i\ge3$ und $3(3x_i+1)\le10x_i$. Multiplikation bis vor k liefert $3^k2^{A_k}x_k\le10^k n$. Die strikte Überschreitung erzwingt also sogar einen Treffer $x_i=1$ mit $i<k$. Umgekehrt wächst nach Erreichen der 1 der Quotient $3^k2^{A_k}/10^k$ bei jedem weiteren U-Schritt um den Faktor $12/10$. Er überschreitet schließlich n. Das Kriterium ist entscheidbar für ein vorgelegtes Präfix, ohne allgemeine Schranke für die nötige Länge. Die Vorwärtsrechnung kann den Treffer bereits vor dem Zertifikat sehen.

## Universelles Kriterium · FORMAL VERIFIZIERT

`universalBalance` in [OrbitDrift](formal/lean/CollatzFormal/OrbitDrift.lean) beweist
$$
\boxed{\mathcal R=\mathbb N_{>0}
\iff \forall n>1\ \text{ungerade}\ \exists k\ge1:\ A_k(n)>\beta k.}
$$
Die rechte Seite ist schwächer pro Start als das individuelle Zertifikat. Falls ein kleinstes Gegenbeispiel n existiert, ist es ungerade und alle seine Folgezahlen sind mindestens n. Dann gilt $3^k2^{A_k}n\le10^kn$ für jedes k. Die Gegenrichtung folgt aus dem individuellen Kriterium. Beim Quantor über jeden Start entfällt also der Term $\log_2 n$. Die Äquivalenz beweist keine ihrer beiden Seiten.

**MATHEMATISCH BEWIESENE Verschärfung der Anforderung an einen Ausnahmestart.** Ersetze $\beta$ rechts durch $\beta(n)=\log_2(3+1/n)$ für $n>1$. Derselbe Beweis gilt, da bis zum ersten Abstieg unter n stets $3+1/x_i\le3+1/n$ gilt. Die Gegenrichtung benutzt $\beta(n)\le\beta$. Somit genügt bereits die kleinere, startabhängige Schwelle. Auf einer Bahn mit globalem Minimum n sind alle Präfixe daran gebunden. Auch die bekannte 1 bleibt korrekt ausgenommen, denn $\beta(1)=2$.

**OFFEN.** Eine positive ganze Zahl, deren sämtliche Präfixe unter der jeweiligen Schwelle bleiben, ist durch die Dichteaussagen nicht ausgeschlossen. Die [gemeinsame Prüfung](COLLATZ_SYNERGIEN_RUNDE_21.md) quantifiziert die verbleibende Ausnahme.
