# B · Welchen Preis hat die Streuung?

Beratung zur Runde 51. Alle nachstehenden Beweise sind mathematische Vorprüfungen. Kein neuer Lean-Satz. Die Logarithmen sind natürlich. $u_i=1/x_i$ bezeichnet einen Kehrwert, U die ungerade Abbildung und H hier die Anzahl der Stellen $x_i\ge2N$. Die frühere Bezeichnung u für diese Anzahl entfällt in diesem Bericht.

## B1–B2 · Strenge und Faktor

Für $N>0$, $k\ge1$, $0\le u_i\le1/N$ seien $\mu=\sum u_i/k$, $V=\sum(u_i-\mu)^2$ und $c_N=1/[2(3+1/N)^2]$. Mit $g(u)=\ln(1+u/3)$ ist $g''=-(3+u)^{-2}$. Die Funktion $g(u)+c_N u^2$ ist konkav und sogar streng konkav, denn ihre zweite Ableitung ist im Inneren streng negativ. Jensen und $\sum u_i^2=k\mu^2+V$ ergeben
$$\sum_i g(u_i)\le k g(\mu)-c_N V.$$
Gleichheit gilt genau für konstante Listen. Bei einem primitiven Zusatzzyklus ist k>1 und die Ungleichung strikt. Der im Auftrag vorgeschlagene Faktor stimmt. Auf dem ganzen Intervall lässt sich der quadratische Koeffizient ohne weitere Daten nicht erhöhen, wie zwei nahe Punkte am rechten Rand zeigen.

Unabhängige Kontrolle mit Taylor-Integralrest für $d_i=u_i-\mu$ ergibt
$$J=k g(\mu)-\sum_i g(u_i)=\sum_i d_i^2\int_0^1\frac{1-t}{(3+\mu+t d_i)^2}\,dt.$$
Somit $c_NV\le J\le V/18$. Die untere Schranke ist bei Streuung strikt. Das ist eine Anwendung starker Konvexität auf −g, siehe [Rajba und Wąsowicz, Satz 2.1](https://opuscula.agh.edu.pl/vol31/1/art/opuscula_math_3107.pdf). R35 verwendete Streuung der x und die umgekehrte Krümmung von f. Cut41 behandelt Verteilungen je Zeitschicht. R50 benutzte die strenge Mittelwertungleichung ohne diesen V-Term. In den geprüften Projektunterlagen fand sich diese konkrete Kombination für Kehrwerte nicht.

## B3–B9 · Unabhängige Untergrenzen

Ausmultiplizieren ergibt $kV=\sum_{i<j}(u_i-u_j)^2$. Folgende Grenzen gelten jeweils unter den genannten Voraussetzungen.

* Genau ein Minimum N und sonst mindestens N+2 liefern $V\ge(k-1)(1/N-1/(N+2))^2/k$. Im Modell mit nur diesen Anforderungen ist Gleichheit durch Wiederholung von N+2 möglich. Verschiedenheit verbietet das für k>2.
* Sind $d_j$ die aufsteigenden ungeraden dreierfreien Zahlen ab N, $d_0=N$, so liefert der Stern um N bereits $kV\ge\sum_{j=1}^{k-1}(1/N-1/d_j)^2$. Bei H hohen Stellen ersetze die letzten H Ranguntergrenzen zusätzlich durch das Maximum mit der jeweiligen Ranguntergrenze der ungeraden dreierfreien Zahlen ab 2N. Dreierfreiheit gilt auf dem Umlauf, da jeder Wert Ziel ist.
* Für eine disjunkte Menge von l echten Niedrigtreffern bis $21N/20$ und H hohen Stellen gilt $V\ge lH(20/21-1/2)^2/(kN^2)$. Insbesondere geben N und H allein $H/(4kN^2)$. Aus virtuellen Treffern v werden erst nach Abzug erhöhter Treffer r die l=v−r realen niedrigen Werte. Erhöhte virtuelle Treffer zählen bereits unter H.
* Bei Höhenobergrenzen $x_i\le B_i$ und einer nachgewiesenen Distanz $D_{ij}$ gilt $|u_i-u_j|\ge D_{ij}/(B_i B_j)$. Für gleiche p Vergangenheitstiefen und f Zukunftstiefen mit Summe S gilt $D_{ij}=2^{S+1}3^p$ durch Vorwärts- und Rückwärtskongruenzen. Pro Paar das Maximum aller gesicherten Beträge verwenden. Ohne obere Höhe liefert die Distanz allein keine positive universelle Kehrwerttrennung. Verschiedene Schnitte desselben Wortes nicht addieren.
* Bei $u_i\in[l_i,h_i]$ gilt $V\ge\min_z\sum_i\operatorname{dist}(z,[l_i,h_i])^2$, da V selbst das Minimum über z der Summe der quadratischen Abstände ist. Die Projektion auf die Intervalle ergibt einen stückweise quadratischen Test, auch für fixierte Vor- und Rückwerte. Für denselben Zweck liefert ein einzelnes bekanntes N bei festem Mittel $V\ge k(1/N-\mu)^2/(k-1)$ per Cauchy für k>1.

### Eigener Vorschlag · Streuung aus dem Wechsel der Kantenrichtung

**Papierbeweis.** Setze $\rho=(N-1)/(7N+1)$ und $\tau=2/(5+1/\rho)=(N-1)/(6N-2)$ für N>1. Für jede geschlossene Folge tatsächlicher U-Kanten mit Minimum N gilt
$$\boxed{V\ge k\tau^2\mu^2.}$$
Denn bei Tiefe eins ist $(u_i-u_{i+1})/(u_i+u_{i+1})=(x_i+1)/(5x_i+1)>1/5$. Bei Tiefe mindestens zwei gilt $(u_{i+1}-u_i)/(u_i+u_{i+1})\ge(x_i-1)/(7x_i+1)\ge\rho$. Die Summen positiver und negativer Änderungen sind betragsgleich, bezeichne beide Beträge mit T. Daher $2k\mu\le (5+1/\rho)T$. Andererseits ist $2T=\sum|u_i-u_{i+1}|\le2\sum|u_i-\mu|\le2\sqrt{kV}$. Einsetzen beweist die Formel. Sie benutzt die zyklische Paarung und den Sprung jeder Kante, keine logarithmische Rückkehrannahme. Für N nahe eins wird sie schwach. Auf offenen Wegen ist der fehlende Randterm wesentlich.

**Verfeinerung mit A.** Mindestens $2k-A$ Tiefen sind eins. Für eine festgelegte Zahl n solcher Kanten kann man die positiven und negativen Differenzen getrennt quadrieren. Dann $4V\ge\sum(u_i-u_{i+1})^2\ge T^2(1/n+1/(k-n))$ für $0<n<k$. Minimierung des Faktors über zulässige ganze n ist sicher. Enthält der Bereich k/2, entsteht daraus allein kein Mehrgewinn. Schicht-, Restklassen- und Paargrenzen bleiben zusätzliche Nebenbedingungen.

## B10–B12 · Gemeinsame Kapazität und Größe des Effekts

Sei $K=A\ln2-k\ln3$, $y_i=x_i/2^{h_i}$ reduziert in $[N,2N)$, $Q=\sum N(1/y_i-1/x_i)$ und unabhängig $Q\ge L,\ \sum N/y_i\le kD_0$. Dann ist bei Rückkehr
$$\mu\ge3(\exp((K+c_NV)/k)-1),\qquad
3Nk(\exp((K+c_NV)/k)-1)+L\le kD_0.$$
Bei V>0 sind beide Zeichen **streng**. Grund ist die strikte Jensen-Lücke vor der monotonen Exponentiation und $Nk\mu+Q=\sum N/y_i$. Ein gültiges $V_0\le V$ darf eingesetzt werden. Q und V sind Funktionen derselben Werte. Der Rechenweg verbucht Q einmal beim Mittel und J einmal bei der Umrechnung in K. Das rechtfertigt die Kombination auch bei gemeinsamer Datengrundlage. Man darf keine weitere Streuungsstrafe von einer schon direkt berechneten Summe f abziehen.

Mit $\mu_0=3(\exp(K/k)-1)$ ist $V_0=k\tau^2\mu_0^2$ zulässig. Einfacher setze $m=(kD_0-L)/(Nk)$, begrenzt auf höchstens $1/N$. Bei m≤0 scheitert die Belegung sofort. Sonst
$$K< k[g(m)-c_N\tau^2m^2].$$
Die rechte Funktion wächst auf $[0,1/N]$, weil $1/(3+m)>2c_N\tau^2m$. Im normierten Budget pro Stelle liegt der Zusatz in der Größenordnung $1/N$ oder kleiner. Tatsächlich $J\le V/18\le k/(72N^2)$ durch die Intervallvarianz. Dieser Größenvergleich begrenzt die Hoffnung auf einen großen absoluten Gewinn.

**Exakte Trennung im Budgetmodell.** Setze N=47, k=17, A=27 und freies Budget $B=kD_0-L=54439/10000$. Für $a=68133/10^7$ gilt durch ganzzahlige Potenzen
$$(1+a/3)^{17}<2^{27}/3^{17}<(1+B/(3\cdot799))^{17}.$$
Die R50-Mittelwertprüfung allein lässt B zu. Dagegen ist $799(a+3c_N(23/140)^2a^2)>B$. Wegen $\exp v\ge1+v$ und $\mu_0>a$ verwirft die neue Schranke B. Das Budget ist kontrolliert gewählt, kein bewiesener 665er-Preis. Insbesondere liegt N unter der Projektschwelle. Kein neuer Ausschluss eines bisher offenen echten Periodenbereichs ist belegt.

## B13–B14 · Gegenprobe und Alternativen

Der rationale Umlauf $(19,31,49)/5$ mit Tiefen 1,1,3 erfüllt die Kanten und hat V>0. Er und jede positive rationale geschlossene Wortfamilie mit Minimum >1 bestehen sowohl die Kantenstreuung als auch die strenge Jensen-Rechnung. Unabhängige ganzzahlige Masken und Höhenpreise dürfen ihnen nicht unterstellt werden.

Ein stärkerer Verlust ist $\sum d_i^2/[2(3+\max(\mu,u_i))^2]$ aus dem Integralrest. Bei Intervalllisten obere Endpunkte einsetzen. Bei bekannten Gruppen getrennte Jensen-Schranken mit jeweiligen Mitteln verwenden und nur die Streuung **innerhalb** der Gruppen zusätzlich berechnen. Alternativ direkt die maximale Korrektursumme über eine gemeinsame Belegung bestimmen. Das vermeidet die Verluste durch zwei unabhängig optimierte Momente. Siehe [Anzahlfunktionen](COLLATZ_RUNDE51_INTEGRALRECHNUNG_VORPRUEFUNG.md).
