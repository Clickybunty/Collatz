# Runde 28 · P4 · Höhenränge und gerichtete Blockkosten

## Allgemeiner Fenstersatz aus Runde 27 · LEAN-VERIFIZIERT

Wie im [Original](COLLATZ_FENSTER_RUNDE_27.md) seien $N>1$, $q\ge1$, p ganz und $\gcd(p,q)=1$. Nur hier bezeichnet q die Fensterlänge. Die Folge positiver reeller Höhen $x_0,\dots,x_{q-1}\ge N$ erfülle im Inneren $2^{a_i}x_{i+1}=3x_i+1$ mit natürlichen Tiefen. Das schließt die positiven tatsächlichen Collatz-Tiefen ein. Kein Schritt aus dem letzten Wert wird gebraucht. Definiere
$$
\alpha=\log_2 3,\quad c(x)=\log_2(1+1/(3x)),\quad
b=\max(|\alpha-p/q|,|\alpha+c(N)-p/q|),\quad R=(q-1)b.
$$
Dann gilt
$$
\frac1q\sum_{i<q}c(x_i)\le F_{p,q}(N)
=\frac1q\sum_{j<q} c(N2^{\max(0,j/q-R)}).
$$
[window](formal/lean/CollatzFormal/OffsetMass.lean) schreibt die Potenz als $\exp(t\ln2)$ und die Logarithmen als Quotienten natürlicher Logarithmen. Für $y_i=\log_2(x_i/N)$, $A_i=\sum_{j<i}a_j$ und $E_i=y_i+A_i-ip/q$ ist jeder aufeinanderfolgende Abstand höchstens b. Setze $H=\max E_i$. Dann ist $z_i=y_i+H-E_i\ge0$. Die Reste von $\lfloor qz_i\rfloor=\lfloor qH\rfloor+pi-qA_i$ modulo q permutieren $0,\ldots,q-1$. Ein Rest j erzwingt $y_i\ge\max(0,j/q-R)$. Summation der fallenden Funktion c beweist die Behauptung auch für $q=1$ und negatives p.

## Engere Fehlergrenze · MATHEMATISCH BEWIESEN

Setze $D=(4N-1)/3$ und $t=\alpha-p/q$. Bei positiven Tiefen liegt in jedem Nachbarpaar mindestens ein Wert bei oder über D. Bei Tiefe 1 folgt das aus $x_{i+1}\ge(3N+1)/2$, sonst aus $3x_i+1\ge4N$. Für eine Differenz über s Schritte paare die ersten $2\lfloor s/2\rfloor$ Korrekturen. Somit liegt $E_{i+s}-E_i$ zwischen $st$ und $st+\lceil s/2\rceil c(N)+\lfloor s/2\rfloor c(D)$. Man darf R ersetzen durch
$$
R'=\max_{0\le s<q}\max\{-st,\ st+\lceil s/2\rceil c(N)+\lfloor s/2\rfloor c(D)\}.
$$
Beide Endpunkte sind höchstens $sb$ in Betrag, also $0\le R'\le R$. Bei $q\ge3$ und $t+c(N)>|t|$ ist die rechte Schranke strikt, da für $s=q-1$ ein Paar enthalten ist und kürzere Abstände weniger als R kosten. Für einen streng kleineren Korrekturtest muss zusätzlich wenigstens eine Rangschwelle aktiv sein.

## Niedrige Ränge · LEAN-VERIFIZIERT für die beiden lokalen Schritte

In einem ganzzahligen Zyklus mit Minimum N erzwingt $x<D$ die Tiefe 1. Wegen ungeradem Ziel ist $x\equiv3\bmod4$, wegen des zyklischen Vorgängers $3\nmid x$. Es bleiben nur $7,11\bmod12$ (lowClass). Eine streng wachsende Liste solcher Werte hat auf Rang s mindestens den Anfangswert plus $4s+4\lfloor s/2\rfloor$ (lowRank). Der Abstand nach zwei Stellen ist mindestens 12, der Einzelschritt mindestens 4.

**MATHEMATISCH BEWIESEN.** Sei $u_s$ die ab 0 gezählte s-te ungerade Nichtdreierzahl ab N, also eine Zahl ohne Faktor 3. In einer primitiven Periode k hat jeder Wert in einem q-Fenster höchstens $\mu=\lceil q/k\rceil$ Vorkommen. Mit $s=\lfloor j/\mu\rfloor$ ist der j-te sortierte Wert mindestens
$$
L_j=\max\{u_s,\ \min(D,N+4s+4\lfloor s/2\rfloor),\ N2^{\max(0,j/q-R')}\}.
$$
Denn liegt der Wert unter D, liegen auch alle kleineren dort. Für den Gitteranteil sind nach der Permutation mindestens q−j Werte über oder auf der j-ten Schwelle. Beide Argumente erlauben also dieselbe Sortierung. Bei N=35 scheidet der bisher nach dem reinen Dreiertest mögliche zweite Wert 37 aus, da $37<D$. Das Beispiel illustriert eine Rangrestriktion ohne Existenzbehauptung für einen Zyklus.

Summiere über alle k Fensterstarts. Jeder Zustand zählt q-mal, auch für $q>k$. Somit
$$
A_k\le\left\lfloor k\left(\alpha+q^{-1}\sum_{j<q}c(L_j)\right)\right\rfloor.
$$
Für $q=k$ müssen die der Größe nach sortierten Rotationszähler sogar $B_{(j)}^\circ\ge G L_j$ erfüllen. Der Ganzzahltest lässt sich mit einer unabhängig vorgegebenen unteren Grenze für N benutzen. Der Gitteranteil allein gilt auch rational.

## P4 → P1 · Eine Prüfung auch mit expandierenden Blöcken

**BEDINGT BEWIESEN.** Verwende jetzt $q=k$ im Rangtest und bezeichne $P_w=2^{H(w)}$, $Q_w=3^{l(w)}$, $P_{\min}=\min_w P_w$ für eine beliebige Zerlegung einer primitiven ganzzahligen Periode. Sei U eine gesicherte obere Grenze aller Zustände, etwa $(3/2)^{k-1}(N+1)-1$, denn $x_{i+1}+1\le(3/2)(x_i+1)$ ab dem Minimum. Die tatsächliche Änderung eines Blocks ist
$$
B(w)/P_w+(Q_w/P_w-1)X.
$$
Bei einer Wiederholung gibt es vor der ersten Überschreitung der Schwelle $2P_{\min}$ über dem kleinsten Randwert nur verschiedene Wörter. Betrachte darin die Teilmenge E wirklich ansteigender Blöcke. Ihre Summe der Änderungen ist mindestens $2P_{\min}$. Für $Q_w>P_w$ beschränke X durch U. Sortiere für die übrigen Wörter in E die Gewichte $\lambda_w=1-Q_w/P_w$ absteigend als $\lambda_0,\dots,\lambda_{r-1}$. Das kleinste Skalarprodukt entsteht bei aufsteigenden Höhen, denn der Tausch zweier falsch angeordneter Höhen gewinnt das Produkt beider Differenzen. Die s-te Höhe dieser Auswahl ist mindestens $L_s$. Notwendig ist daher für mindestens eine Teilmenge E der verschiedenen Worttypen
$$
2P_{\min}\le\sum_{w\in E} B(w)/P_w+
\sum_{w\in E,\ Q_w>P_w}(Q_w/P_w-1)U
-\sum_{s<r}\lambda_s L_s.
$$
Liegt jede rechte Seite darunter, scheidet die Klasse aus. Schon $B(w)\le(P_w-Q_w)N$ verbietet bei Kontraktion die Aufnahme in E. Für einen positiven ganzzahligen Anstieg sind sogar mindestens $2P_w$ Überschuss erforderlich. Der Test erlaubt explizit Expansion, bei großem U kann er wirkungslos sein. Er behauptet keine beliebige Erweiterung von B.

## P4 → P2 → P3 · Grenzen der Rückwirkung

**MATHEMATISCH BEWIESEN.** Für $q=k$ ersetzen $L_s$ die Argumente $N+2s$ in der [E08-Produktgrenze](COLLATZ_RUNDE28_P2_E08.md), weil die gewählten h verschiedenen Positionen auf Rang s mindestens die Höhe des gesamten s-ten Ranges haben. Dadurch kann die erlaubte rechte Seite nur sinken. Für kürzere Fenster braucht man eine gesonderte Zuordnung der ausgewählten Positionen. In P3 liefert die Rangbedingung auf Rotationszählern eine untere Schranke für $B^\circ$ bei $q_{\rm Nenner}=1$. Sie erzwingt ohne Rangverletzung keinen fehlenden Primfaktor. Die Klassen 7 und 11 modulo 12 gelten für ganze Zustände. Für rationale Zähler lautet die Tiefenbedingung $3Z+q_{\rm Nenner}\equiv2\bmod4$ und darf nicht unverändert übernommen werden.
