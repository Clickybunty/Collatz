# Runde 19 · Von einem hohen Zustand zu vielen hohen Zuständen

Es sei $2^{a_i}x_{i+1}=3x_i+1$ die erste ungerade Periode der Länge $k>1$ mit Minimum N und Maximum M. Alle Indizes sind periodisch. Die beiden Ergebnisse haben unterschiedliche Prüfstände.

* **FORMAL VERIFIZIERT.** Für das unveränderte c aus T03 gilt $M>(2+336555c)N$.
* **MATHEMATISCH BEWIESEN.** Ein fester positiver Anteil der Zustände liegt außerhalb jedes Intervalls $[Y,2^{1+\eta}Y]$ mit $N\le Y\le2N$, für explizite absolute $\eta>0$. Insbesondere sind viele Zustände größer als $2N$. Dieser zweite Beweis steht unten und wurde nicht in Lean übertragen.

## 1. Weshalb eine Lücke entsteht

Die [Rekonstruktion aus Runde 18](COLLATZ_KONSTANTE_C_RUNDE_18.md) gibt die vollständige Notation. Setze $\alpha=\log_2 3$, $A=\sum a_i$, $E=A-k\alpha$, $H=\log_2(M/N)$ und $t=k/\gcd(A,k)$. Aus den positiven Additionen folgt $0<E=\sum_i\log_2(1+1/(3x_i))<k/N$. Gleich lange identische Exponentenfenster der Länge l mit verschiedenen Endstellen liefern nach Subtraktion zweier affiner Wege einen Abstand der ungeraden Endwerte, der ein positives Vielfaches von $2\cdot3^l$ ist. Denn für die gemeinsame Exponentensumme L gilt $2^L(x_{i+l}-x_{j+l})=3^l(x_i-x_j)$, und die Endwerte sind ungerade. Für $l=1+\lfloor\log_3((M-N)/2)\rfloor$ müssen daher k verschiedene Fenster vorhanden sein. Das ist die untere Forderung an die Vielfalt.

R06 begrenzt k durch $(3(M-N)/2)^{\theta(A/k)}$. Bei kleiner relativer Höhe und großem N ist $\theta(A/k)\le\theta(8/5)<1$. So wird E klein. T01 beschränkt den Informationsgehalt eines Fensters weiter. Die logarithmischen Lagen folgen modulo eins einer Rotation mit beschränktem Fehler. Bei $1\le H+1/J+E<2$ gibt es pro Präfix höchstens zwei mögliche ganzzahlige Niveaus. Der mittlere Anteil der Doppelwahlen ist höchstens $H-1+2/J+E+1/t$. Die Gruppen der Startphasen kosten $\log_2 J$ zusätzliche Bits. Gerade die Subtraktion von 1 macht die Nähe zur doppelten Höhe entscheidend.

Für die entgegengesetzte Längenforderung gilt
$$
\kappa=(7/5)30^5 2^{9/2}\ln2\ln3,\quad K=1+\kappa,\qquad
N<(2\mathrm e)^\kappa k^K. \tag{1}
$$
Bei $E\le1$ folgt dies aus dem in Lean instanziierten Matveev-Satz für $2^A3^{-k}-1$ mit Exponentengrenze $2k$ und $2^E-1\le E<k/N$. Bei $E>1$ gilt schon $k>N$. Diese Fortsetzung von (1) ist für Abschnitt 3 wichtig. Fensterzählung allein liefert keine positive untere Potenz für k.

## 2. Die formale Verstärkung

Mit $J=\lceil16K\rceil$, $\theta_0=\ln((8/5)^{8/5}/(3/5)^{3/5})/\ln3$ gelten unverändert
$$
N_*=\max\{2,(2^{8/5}-3)^{-1},(3^J3^{\theta_0})^{1/(1-\theta_0)},
[(2\mathrm e)^\kappa(4J)^K]^2\},\qquad
c=\min(1/N_*,2^{1+1/J}-2).
$$
Schreibe $C=336555c$. Die Zahl 336555 kommt aus der [gemeinsamen Kongruenz](COLLATZ_RESTKLASSEN_RUNDE_19.md). Wegen $J>64$, $K>4$ gilt $(2\mathrm e)^\kappa(4J)^K\ge(4J)^2\ge128J$. Also $N_*>336555J$, folglich $0<c<C\le1/J$. Mit $e^x\ge1+x$ und $2\ln2>1$ gilt $2+1/J<2^{1+1/J}$. Insbesondere ist hier tatsächlich $c=1/N_*$.

Angenommen $M\le(2+C)N$. Dann $4M<9N+5$. Aus Runde 18 folgt $N\ge19963$. Damit
$$
243M+557\le(486+243/64)N+557<512N.
$$
Die engere Bedingung ist also bewiesen, bevor sie benutzt wird. Sie erzwingt $\delta=M-2N\ge336555$. Für $N<N_*$ widerspricht das $\delta\le CN<336555$. Für $N\ge N_*$ gilt $H\le1+1/J$ und $M\le3N$. Der bereits bewiesene Satz `Cycle.near` liefert zusammen mit `crush` den Widerspruch aus $k\le4J N^{1/(2K)}$ und (1). Diese Beweisführung ist in [Stronger.lean](formal/lean/CollatzFormal/Stronger.lean) bis zur ersten U-Rückkehr formalisiert. Die Verbesserung ist ein Faktor bei unverändert sehr kleiner absoluter Konstante. Optimalität ist offen.

## 3. Ein Zählsatz für ein bewegliches Höhenintervall

Die folgende Variante benutzt nur die lokale Drift über ein Fenster. Sie setzt keine globale obere Schranke für $M/N$ voraus. Alle Logarithmen in den Codekosten sind zur Basis 2. Wähle
$$
T=\lceil64K\rceil,\quad G=16\cdot3^T,\quad
\eta=\min(1/G,\log_2(1+C/2)),\quad
N_0=\max\{(4G)^2,[(2\mathrm e)^\kappa(8G)^K]^2\},
$$
$$
p_0=\min\{1/(T\log_2 T),1/(12N_0)\}.
$$
**Satz.** Für jedes reelle $Y\in[N,2N]$ ist der Anteil p der ungeraden Zustände außerhalb von $I=[Y,2^{1+\eta}Y]$ mindestens $p_0>0$. Bei $N\ge N_0$ gilt sogar $p>1/(T\log_2 T)$ und man darf $\eta=1/G$ benutzen.

**Beweis für große N.** Nehme $p\le1/(T\log_2 T)$ an. Wähle $l=1+\lfloor\log_3(2N)\rfloor$. Dann $l\le2+\log_3 N\le4\sqrt N$ (etwa mit $\ln N\le2(\sqrt N-1)$), also $l/N\le1/G$. Wegen $2^{1+\eta}<3$ ist die Intervallbreite kleiner als $4N$. Die $m=(1-p)k\ge k/2$ Fenster der Länge l, deren **Ende** in I liegt, sind verschieden, denn $2\cdot3^l>4N$. Die Starts dürfen außerhalb liegen und l darf k übersteigen.

Gruppiere diese Starts i nach dem Bruchteil von $u_i=\log_2(x_i/Y)$ in G Intervalle der Breite $1/G$. In einer Gruppe mit linkem Rand b gilt für $0\le j\le l$, wenn $x_{i+j}\in I$,
$$
n_{ij}=\sum_{d<j}a_{i+d}-\lfloor u_i\rfloor
\in[b+j\alpha-1-\eta,\ b+j\alpha+2/G].
$$
Hier wurde nur $0\le\sum_{d<j} e_{i+d}\le l/N$ verwendet. Zwei ganzzahlige Möglichkeiten erfordern $\{b+j\alpha+2/G\}\in[0,3/G]$. Zwei solche Positionen mit Abstand $0<d<T$ sind unmöglich. Für den nächsten ganzzahligen Exponenten r zu $d\alpha$ gilt
$$
\|d\alpha\|=\frac{|\ln(3^d)-\ln(2^r)|}{\ln2}
\ge\frac1{2\cdot3^d\ln2}>3/G .
$$
Denn $3^d$ und $2^r$ sind verschiedene ganze Zahlen, ihr Maximum ist höchstens $2\cdot3^d$. Pro Gruppe gibt es somit höchstens $1+l/T$ Doppelwahlpositionen, unabhängig von k und von der Lage der Ausnahmen.

Markiere jede Fensterkante mit mindestens einem Endpunkt außerhalb I. Speichere pro Kante das Symbol 0 für unmarkiert und sonst den wirklichen Exponenten a. Das Symbolwort zusammen mit der Gruppe und den Doppelwahlen bestimmt das Fenster. Bei unmarkierten Kanten bestimmen die zwei zugehörigen Niveaus durch Differenz den Exponenten. Unbenutzte Doppelwahlbits lassen sich fest auf null setzen. Es muss kein unbekannter Zustand rekonstruiert werden.

Verwende die Gewichte $w_0=1-1/T$, $w_a=T^{-2}(1-1/T)^{a-1}$ für $a\ge1$. Sie summieren sich zu eins. Mit $b_0=-\log_2(1-1/T)\le2/T$ kostet jedes Symbol höchstens $b_0$ plus bei Markierung $2\log_2 T+a b_0$. Die Abschätzung folgt aus $-\ln(1-z)\le z/(1-z)$ und $T>256$. Über alle m Fenster gibt es höchstens $2pkl$ Markierungen und ihre Exponentensumme ist höchstens $lA<2kl$. Das folgt durch Erweiterung auf sämtliche k Starts mit Vielfachheiten. Der mittlere Aufwand pro Kante beträgt also höchstens
$$
 b_0+\frac{4p\log_2 T+2b_0}{1-p}\le18/T.
$$
Für jedes der m verschiedenen Fenster multipliziere $1/G$, das faire Bitgewicht der Doppelwahlen seiner Gruppe und die Symbolgewichte. Die Summe ist höchstens eins durch die eindeutige Dekodierung. Das geometrische Mittel liefert
$$
\log_2 k\le 1+\log_2 m\le\log_2 G+2+19l/T.
$$
Wegen $38/T<1$ und $19\ln2/(T\ln3)<1/(2K)$ folgt $k\le8G N^{1/(2K)}$. Mit (1) ergibt sich $N<[(2\mathrm e)^\kappa(8G)^K]^2$, ein Widerspruch.

**Kleine N.** Ist $Y>N$, liegt N außerhalb. Ist $Y=N$, liegt M wegen Abschnitt 2 außerhalb. Also $p\ge1/k$. Bei $p<1/2$ liegen mehr als $k/2$ verschiedene positive ganze Zahlen unter $3Y\le6N$, also $k<12N$. Bei $p\ge1/2$ ist die Behauptung unmittelbar. Damit gilt der Satz ohne empirische Untergrenze.

**Übertragung.** Für $Y=N$ folgt $\#\{i:x_i>2^{1+\eta}N\}\ge p_0k$. Schneidet man weniger als $p_0k$ Zustände weg und liegt das neue Minimum Y noch in $[N,2N]$, muss das neue Maximum $2^{1+\eta}Y$ übersteigen. Das ist eine Aussage über verbleibende Ränge, keine Periodizität der gekürzten Liste. Für beliebige fest benannte Paare ergibt der Beweis keinen proportionalen Abstand. Insbesondere macht er keine Aussage über das Ausbleiben des geraden Zustands $2N$.
