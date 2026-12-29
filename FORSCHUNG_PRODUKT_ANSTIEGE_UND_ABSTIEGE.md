# Wann ist das Produkt der Faktoren $3+1/x$ eine Zweierpotenz?

Ausschließlich die positive Collatz-Abbildung mit $3x+1$ und Halbierungen. Anschluss an die [Synthese zu Eins und Halbierungen](FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md).

## 1. BEWIESEN – Auf welcher Strecke ist die Frage offen?

Für aufeinanderfolgende positive ungerade Zustände $x_{i+1}=(3x_i+1)/2^{a_i}$ mit $a_i=v_2(3x_i+1)$ gilt bei $A=\sum_{i<k}a_i$ bereits auf offenen Abschnitten

$$
P=\prod_{i<k}\left(3+\frac1{x_i}\right)
=2^A\frac{x_k}{x_0}.
$$

Wegen ungerader Endpunkte ist $v_2(P)=A$. Falls $P$ irgendeine Zweierpotenz ist, kommt also ausschließlich $2^A$ infrage, und zwar genau bei $x_k=x_0$. Liegt der Endpunkt über dem Start, ist $P>2^A$, bei einem Abstieg darunter ist $P<2^A$. In beiden Fällen ist auch jede andere Zweierpotenz ausgeschlossen. Die ungeraden Primfaktoren im Inneren kürzen sich paarweise durch die Nachfolgerregel. Das Problem liegt bei den Endpunkten.

Bei $k=1$ ergibt $(2^a-3)x_0=1$ die einzige Lösung $x_0=1,a=2$. Einzelne Prozentangaben haben verschiedene Nenner. Die hinzugefügte Einheit relativ zum Start beträgt $1/x$, ihr Anteil am Ergebnis beträgt $1/(3x+1)$. Bei 1 sind das 100 und 25 Prozent.

## 2. BEWIESEN – Zusammenfassung ganzer Anstiege und Abstiege

Unterstelle eine primitive Periode mit Minimum $N>1$. Bei $a=1$ steigt der ungerade Wert, bei $a\ge2$ fällt er. Beide Richtungen müssen auftreten. Zerlege die Periode zyklisch in $s$ Abschnitte vom lokalen Minimum $n_j$ über den nächsten lokalen Höchstwert $M_j$ bis zum nächsten Minimum $n_{j+1}$. Auf dem Anstieg folgen $\ell_j\ge1$ Exponenten 1. Die Minima sind verschieden, $n_s=n_0$. Setze

$$
R=\frac{2^A}{3^k},\quad F(x)=1+\frac1{3x}.
$$

Bei Schluss gilt $R=\prod_i F(x_i)$. Auf einem Anstiegsschritt $x\to y$ ist $y+1=3(x+1)/2$, also

$$
F(x)=\frac{x+1}{x}\frac{y}{y+1}.
$$

Auf einem Abstiegsschritt $x\to y$ mit Exponent $a\ge2$ gilt dagegen

$$
F(x)=\frac{x-1}{x}\frac{y}{y-1}
\underbrace{\frac{y-1}{y-2^{2-a}}}_{c(a,y)}.
$$

Dies folgt aus $2^ay-4=3(x-1)$. Bei $a=2$ ist $c=1$, bei $a\ge3$ gilt $0<c<1$. Das ist die Stelle, an der die Einzelfixpunkteigenschaft der Eins in eine Rechnung über längere Folgen eingeht.

Auf dem Anstieg kürzen sich alle inneren Faktoren mit $x+1$, auf dem Abstieg diejenigen mit $x-1$. Beim zyklischen Multiplizieren ergeben die beiden Beiträge an jedem Minimum $(n_j+1)/(n_j-1)$ und am Höchstwert $(M_j-1)/(M_j+1)$. Wegen $M_j+1=(3/2)^{\ell_j}(n_j+1)$ folgt exakt

$$
\boxed{
R=
\prod_{j=0}^{s-1}
\left(1+\frac{2(1-(2/3)^{\ell_j})}{n_j-1}\right)
\prod_{i:\,a_i\ge3}
\frac{x_{i+1}-1}{x_{i+1}-2^{2-a_i}}.
}
$$

Die Formel ist eine Identität unter Rückkehrannahme. Die folgenden Ausschlüsse benutzen zusätzlich die Ganzzahligkeit und die Verteilung der lokalen Minima.

**Kontrolle an einem offenen Abschnitt.** Bei $7\to11\to17\to13\to5$ in beschleunigter Schreibweise ist der letzte Korrekturfaktor $4/(5-1/2)=8/9$. Ohne zyklisches Schließen behalten wir die verschiedenen Randfaktoren. Es ergibt sich

$$
\prod_{x\in\{7,11,17,13\}}F(x)
=\frac87\frac{17}{18}\frac{16}{17}\frac54\frac89
=\frac{640}{567}.
$$

Der Gesamtfaktor ist $3^4\cdot640/567=640/7=2^7\cdot5/7$. Der Endwert 5 beendet den Minimumsversuch.

## 3. BEWIESEN – Ein Ausschluss über die Anzahl lokaler Minima

Jeder Anstieg trägt höchstens $1+2(1-(2/3)^{\ell_j})/(N-1)$ bei. Insbesondere

$$
R\le\prod_j\left(1+\frac{2(1-(2/3)^{\ell_j})}{N-1}\right)
<\left(\frac{N+1}{N-1}\right)^s.
$$

Die erste Ungleichung kann bei nur einem Minimum und ausschließlich Zweierabstiegen Gleichheit sein. Die zweite ist immer strikt. Die Abhängigkeit von der Länge eines Anstiegs bleibt also begrenzt, auch wenn dieser sehr viele Faktoren enthält.

**Verschärfung durch Restklassen.** Jedes lokale Minimum beginnt einen Anstieg. Es ist deshalb $3\bmod4$, und als ungerader Nachfolger ist es kein Vielfaches von 3. Sortiere die Minima zu $y_0=N<\dots<y_{s-1}$. Die zulässigen Klassen 7 und 11 modulo 12 ergeben abwechselnd Lücken 4 und 8 oder umgekehrt. Daher gilt

$$
y_j\ge N+6j-\varepsilon,\qquad
\varepsilon=\begin{cases}2&N\equiv7\pmod{12},\\0&N\equiv11\pmod{12}.\end{cases}
$$

Für $z>3$ gilt $((z+1)/(z-1))^3<(z+3)/(z-3)$, denn $(z-1)^3(z+3)-(z+1)^3(z-3)=16z>0$. Da $N\ge7$, kann man $z=N+6j-\varepsilon$ einsetzen und die Produkte kürzen. Es folgt

$$
\boxed{(N-3-\varepsilon)(2^{3A}-3^{3k})<6s\,3^{3k}.}
$$

Somit schließt die umgekehrte schwache Ungleichung die Rückkehr aus. Diese Bedingung zählt lokale Minima, während die [frühere Produktschranke](FORSCHUNG_BRUCHREKONSTRUKTION_COLLATZ.md) alle ungeraden Werte zählt. Welche Schranke günstiger ist, hängt vom Muster ab.

**Beispiel für die Trennwirkung.** Für die hypothetischen Parameter $N=127,k=17,A=27$ besteht die einfache Prüfung $2^{27}/3^{17}<(382/381)^{17}$. Dennoch gilt $2^{27}/3^{17}>(128/126)^2$. Eine solche Rückkehr mit höchstens zwei lokalen Minima ist daher unmöglich. Dies vergleicht notwendige Bedingungen und behauptet nicht, dass die tatsächliche Bahn diese Parameter besitzt.

## 4. BEWIESEN – Die Anstiegslängen liefern weitere ganzzahlige Grenzen

Nach genau $\ell_j$ Anstiegsschritten folgt ein Abstieg, also $M_j\equiv1\bmod4$. Aus $M_j+1=(3/2)^{\ell_j}(n_j+1)$ folgt

$$
v_2(n_j+1)=\ell_j+1,\qquad n_j\ge2^{\ell_j+1}-1.
$$

Für jede Länge $\ell$ kann man daher als Untergrenze das kleinste $b_\ell\ge N$ mit $b_\ell\equiv2^{\ell+1}-1\bmod 2^{\ell+2}$ und $3\nmid b_\ell$ nehmen. Gibt es $h_\ell$ Anstiege dieser Länge, liegen ihre aufsteigend geordneten Startwerte mindestens bei $b_\ell+t2^{\ell+2}$ für $0\le t<h_\ell$. Folglich ist zusätzlich notwendig

$$
R\le\prod_{\ell:\,h_\ell>0}\prod_{t=0}^{h_\ell-1}
\left(1+\frac{2(1-(2/3)^\ell)}{b_\ell+t2^{\ell+2}-1}\right).
$$

Am letzten Abstieg mit Exponent $a\ge3$ kann die rechte Seite noch mit $(N-1)/(N-2^{2-a})<1$ multipliziert werden, weil genau dieser Faktor in § 2 enthalten ist. Damit verbindet sich der letzte Schritt über $2N$ mit der Struktur aller Anstiege.

## 5. OFFEN – Was bleibt?

Es fehlt der Nachweis, dass jedes primitive Wort, das alle diese notwendigen Bedingungen erfüllt, an der vollständigen Ganzzahligkeit scheitert. Für $D=2^A-3^k>0$ und $B=\sum_{j<k}3^{k-1-j}2^{\sum_{i<j}a_i}$ bleibt $D\nmid B$ für alle primitiven Wörter der Länge $k>1$ zu zeigen. Die Produktschranken liefern echte Ausschlüsse bei Verletzung. Bei Einhaltung erlauben sie weiterhin die Null des Rückkehrfehlers. Eine allgemeine Unmöglichkeit der Zweierpotenz ist daher nicht bewiesen.
