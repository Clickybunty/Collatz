# Runde 21 · Parität und endliche Verteilungen

## Vier verschiedene Aussagen

Wir zählen unter den ersten X positiven ungeraden Zahlen $2j+1$, $0\le j<X$. Für eine Eigenschaft P ist $d_o(P)$ der Grenzwert ihrer Trefferzahl geteilt durch X. Das ist dieselbe relative natürliche Dichte wie beim Abschneiden nach dem Zahlenwert. Die folgenden Resultate brauchen keine untere Verifikationsgrenze.

1. **Endliche Periode.** Für $n=4b+1$ ist $f(n)=6b+2$, für $n=4b+3$ ist $f(n)=6b+5$. Jedes vollständige Paar ungerader Reste liefert beide Ausgänge je einmal.
2. **Natürliche Dichte.** Das unvollständige letzte Paar ändert die Zahl der Treffer gegenüber $X/2$ um höchstens $1/2$. Beide Grenzwerte sind $1/2$.
3. **Bedingte Verteilung.** Unter den Starts mit bisher nur ungeraden Ausgängen teilt sich die nächste Stufe wieder genau hälftig im vollständigen verfeinerten Modul und im Grenzwert. Gewichtet werden ursprüngliche Starts.
4. **Zeitliche Verteilung.** Der Start 1 hat bei U immer Tiefe 2 und nie Tiefe 1. Damit ist eine allgemeine zeitliche 50:50-Forderung **WIDERLEGT**.

Die ersten h Ausgänge sind genau dann ungerade, wenn $n\equiv-1\bmod 2^{h+1}$. Denn entlang dieser Fortsetzung gilt $f^i(n)+1=3^i(n+1)/2^i$, und Ungeradheit verlangt einen weiteren Faktor 2. Die Überlebensdichte ist $2^{-h}$. Die beiden Hebungen modulo $2^{h+2}$ trennen Abbruch und Fortsetzung. Alle endlichen Stufen sind besetzt, ihr Schnitt unter positiven ganzen Zahlen ist leer. Im 2-adischen Raum verbleibt $-1$.

## Beliebige Paritätsmuster

Für Muster nach einem geraden Ergebnis muss die Fortsetzung definiert werden. Verwende $T(n)=n/2$ für gerade n und $T(n)=f(n)$ für ungerade n. T liest die Parität **vor** jedem Schritt. Zu einem Wort $e_0,\dots,e_{L-1}$ gehören $s_i=\sum_{j<i}e_j$ und
$$
2^L T^L(n)=3^{s_L}n+\sum_{j<L}e_j2^j3^{s_L-s_{j+1}}.
$$
Der Zähler muss modulo $2^L$ verschwinden. Weil 3 invertierbar ist, ergibt das einen Rest. Die Bedingung genügt auch. Reduktion modulo 2 gibt die erste Parität, Einsetzen des ersten Schrittes und Kürzen von 2 liefert die verkürzte Bedingung. Induktion beendet den Beweis. Bei $e_0=1$ ist die relative Dichte $2^{1-L}$, bei $e_0=0$ unter ungeraden Starts null. h vorgeschriebene Folgeparitäten nach der Startparität haben also Dichte $2^{-h}$. Bei C ist nach einem ungeraden Schritt eine Halbierung zwingend. Für dessen Zeitachse darf man keine unabhängigen Paritätsbits ansetzen.

Das ist die endliche Kodierung von [Terras](https://doi.org/10.4064/aa-30-3-241-252). Die verträglichen Klassen für alle L identifizieren den 2-adischen Start mit einer Bitfolge, und T verschiebt diese Folge. Vgl. [Bernstein und Lagarias](https://doi.org/10.4153/CJM-1996-060-x). Das normierte Haarmaß gibt jeder Klasse Gewicht $2^{-L}$. Die Unabhängigkeit der Bits folgt auf Zylindern. Die positiven ganzen Zahlen bilden eine abzählbare Haar-Nullmenge. Ein Fast-überall-Satz darf alle diese Starts ausnehmen.

## Die vollständige U-Maske

**FORMAL VERIFIZIERT** in [Distribution](formal/lean/CollatzFormal/Distribution.lean). Für positive $a_0,\ldots,a_{k-1}$ seien $S_i=\sum_{j<i}a_j$, $A=S_k$, $B_0=0$, $B_{i+1}=3B_i+2^{S_i}$. Die vollständige Maske ist äquivalent zu
$$
3^k n+B_k\equiv 2^A\pmod{2^{A+1}}.
$$
Denn der Quotient ist dann positiv ungerade, und `maskIff` aus Runde 20 erzwingt alle Einzelbewertungen. Die umgekehrte Richtung folgt aus den tatsächlichen Schritten. Für $k>0$ erfüllt $j=(n-1)/2$ somit
$$
j\equiv (3^k)^{-1}\left(2^{A-1}-\frac{3^k+B_k}2\right)\pmod{2^A}.
$$
Für das leere Wort gilt der Modul 1. In der T-Kodierung gibt es pro Exponent eine 1 und $a_i-1$ Nullen, gefolgt von der nächsten 1 als gemeinsamem Rand. Dieser letzte Rand erklärt den zusätzlichen Faktor 2 im Modul für n.

Für $m=2^A$, $0\le r<m$ und die entsprechende Klasse ist die Trefferzahl genau
$$
C_X=\lfloor X/m\rfloor+\mathbf1_{r<X\bmod m}.
$$
Der formale Satz `classCount` verwendet die äquivalente multiplizierte Gleichung. `classDensity` beweist den Grenzwert durch Einschließung mit Fehler höchstens $1/X$. `patternDensity` liefert
$$
d_o(a_0,\ldots,a_{k-1})=2^{-A}=\prod_{i<k}2^{-a_i}.
$$
Eine Verlängerung um r hat bedingtes Gewicht $2^{-r}$. Jedes vollständige Exponentenwort entspricht einer eigenen Klasse. Verschiedene Exponentensummen erfordern verschiedene Moduln.

**MATHEMATISCH BEWIESEN.** Für beliebige Teilmengen des abzählbaren Wortraums fester Länge gilt die Summenregel hier tatsächlich. Endliche Teilmengen geben untere Dichteschranken durch Addition. Dasselbe für das Komplement gibt obere Schranken, die zusammentreffen, weil die Gesamtmasse $(\sum_{r\ge1}2^{-r})^k=1$ ist. Damit folgen auch die Unabhängigkeit beliebiger fest ausgewählter Koordinaten und die Randgesetze. Dies ist kein allgemeiner Satz über abzählbare Additivität natürlicher Dichte. Die Länge bleibt beim Grenzübergang fest.
