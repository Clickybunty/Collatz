# M4 · Ein Parameter für alle Stellen

T halbiert nach jedem Bit, U springt zwischen ungeraden Werten. Bei t T-Schritten und b_j Einsen vor Position j verschiebt ein Startzuschlag $2^tm$ den Zustand dort um $2^{t-j}3^{b_j}m$. Induktion über die zwei Paritäten beweist dies, da die Verschiebung bis zum letzten Eingang gerade ist. Für k U-Tiefen, $S_i=\sum_{j<i}a_j,\ A=S_k$, fixiert erst das zusätzliche Endbit die letzte ungerade Ausgabe. Alle positiven Vertreter sind
$$x_i(m)=x_i+c_i m,\quad c_i=2^{A+1-S_i}3^i.$$
Die Gleichheit $2^{a_i}c_{i+1}=3c_i$ erhält sogar vorhandene Modellfehler und ihre Bindungen, wenn alle Stellen gemeinsam verschoben werden. Im exakten Fall sind diese Fehler null. [Lean](formal/lean/CollatzFormal/Memory37.lean) prüft den linearen Schritt, [Table37](formal/lean/CollatzFormal/Table37.lean) die T-U-Uhr.

## Vollständige Parametermenge für lineare Auflagen

Für endlich viele feste oder rational-affin bewegliche Schranken bringt Nennerbeseitigung jede Ungleichung auf $dm\le b$. Positive d geben eine abgerundete Obergrenze, negative eine aufgerundete Untergrenze, d=0 einen konstanten Test. Dies schließt $N(m)+2$, Maximalhöhen, die Marken $2^jN(m)$ für jedes geforderte j und $3x_i(m)+1=2^jN(m)$ ein. Eine ganzzahlige linke Seite erlaubt das Entfernen entsprechender Boden- oder Deckenfunktionen. Jede modulare Zeile $cm\equiv b\bmod d$ mit d>0 fordert $\gcd(c,d)\mid b$ und hinterlässt nach Kürzung eine einzige Klasse. CRT kombiniert sie genau bei Übereinstimmung modulo paarweiser ggT. Eine Kollision schließt höchstens ein m aus, außer bei identischen Geraden, die bei geforderter Verschiedenheit alles ausschließen. Somit bleibt ein Intervall in einer Progression mit endlich vielen Löchern oder die leere Menge. Für unterschiedliche U-Positionen sind die Steigungen wegen der Dreierpotenzen verschieden.

## Bewegliche Hüllen und Kosten

Für eine Teilstrecke mit Tiefe D als **Exponentensumme** und Länge r müssen bei positiver Mindesthöhe N die Grenzen
$$3^r x_i\le 2^D x_{i+r},\qquad N^r 2^D x_{i+r}\le(3N+1)^r x_i$$
gelten. Sie folgen durch Multiplikation der Faktoren $3+1/x$. Nach gemeinsamer Hebung ist die zweite Prüfung polynomial vom Grad höchstens r+1. Über den reellen Nullstellen und den dazwischenliegenden konstanten Vorzeichenintervallen erhält man endlich viele ganzzahlige Intervalle, mit gesonderter Prüfung ganzzahliger Nullstellen und des Nullpolynoms. Das gilt auch rückwärts bei positiven Nennern. Damit ist eine einzige Progression in einem einzigen Intervall für allgemeine Hüllen nicht zugesichert. Beispiel für zwei Bereiche ist $(m-1)(m-3)\ge0$.

Das Produkt der positiven Faktoren fällt streng in m. Ein Restproduktfenster gibt daher ein Intervall. Auf einem exakten vollständigen Weg ist seine Gleichheit mit $2^A$ genau Rückkehr. Bei Teilprodukten kann der Schnitt aus M2 mit externen Parametern schon vorher leer werden. $F=\sum(x_i-1)$ und $C=\sum(4-2^{a_i})x_{i+1}$ sowie der Randterm $4(x_0-x_k)$ sind affin. Mit $D_i=2^{a_i}$ gilt $F=C+4(x_0-x_k)+\sum e_i$. Die Mindestmasse $k(N+k-2)$ für verschiedene ungerade Zustände ist ebenfalls affin. Die lokale Abweichung $x_i-1$ bleibt positiv, ihr Vorzeichen allein entscheidet keine Rückkehr.

## Unendliche Familien

Für N=19+32m, m≥0, ergeben die Tiefen 1,3 die Werte $29+48m$ und $11+18m$. Die zweite Stelle unterschreitet jedes Minimum dieser Progression. Alle Fortsetzungen sind erledigt. Allgemeiner gibt jeder Block von r Einsen in T und s Nullen mit anschließendem ungeradem Zustand
$$2^{r+s}(B(N)-N)=(3^r-2^{r+s})N+3^r-2^r.$$
Bei $2^{r+s}>3^r$ scheidet die gesamte zugehörige Klasse oberhalb $(3^r-2^r)/(2^{r+s}-3^r)$ aus. Etwa s=r+1 liefert für jedes r≥1 schon bei jedem positiven N strikte Unterschreitung. Die Klasse ist nichtleer, denn für $N=2^r u-1$ genügt $3^r u\equiv1+2^s\bmod2^{s+1}$. Damit sind unbeschränkt viele Präfixlängen erfasst. Eine vollständige Überdeckung folgt daraus nicht.
