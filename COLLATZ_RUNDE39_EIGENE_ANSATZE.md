# Gegenfamilie mit höchstens sechs fehlerhaften Kanten

**B · Mathematischer Satz, ohne Lean-Formalisierung.** Die folgende Grenze betrifft eine Relaxation. Die inneren V2-Höhenbänder, die volle Produktgleichheit und der mit k wachsende exakte Rand bleiben außerhalb des Satzes.

## Quantoren und Ergebnis

Fixiere h ≥ 1, einen Modul m ≥ 1 und eine endliche Menge P ungerader Primzahlen. Es gibt beliebig große N und dazu beliebig lange primitive Wörter in den Tiefen 1 und 2 mit unbeschränkt vielen Wechseln, für die Folgendes gilt. Bei beliebiger Vorgabe von bis zu h zusätzlichen Kanten gibt es zwei Belegungen desselben Wortes mit demselben Minimum N. Jede besteht aus verschiedenen ungeraden, positiven, dreierfreien Zahlen $x_0=N,\dots,x_{k-1}$ mit $x_k=N$.

* Überall gilt $v_2(3x_i+1)=a_i$. Die ersten und letzten h sowie alle vorgegebenen Kanten sind exakt. Überhaupt dürfen höchstens sechs Kanten fehlerhaft sein.
* Überall gilt $U(x_i)\equiv x_{i+1}\pmod m$. Für jedes $p\in P$ gilt sogar $v_p(U(x_i))=v_p(x_{i+1})$ ungekürzt. Also verschwinden alle entsprechenden Summen und Potenzschichtdifferenzen.
* Jede Belegung hat additive Masse null. Eine liegt mit ihrem Produkt strikt unter, die andere strikt über dem Ziel. Beide überstehen gemeinsam jeden Versuch, die gesamte Wahlmenge durch einen einzigen strikten K6-Preis zu trennen. Auch jede Linearkombination mit den genannten verschwindenden Bilanzen scheitert.

Insbesondere funktionieren selbst beliebig viele **vorher festgelegte** Primzahlen zusammen mit vollständiger additiver Kompensation und zweiseitigem Produkttest nicht als universeller Ausschluss in diesem Modell. Die zwei Produktzeugen sind verschieden. Die Wahl der Fehlerstellen kann von den vorgeschriebenen Kanten abhängen.

## 1. Periodische rationale Referenz

Setze $H=\max(20,h)$ und wähle $L>2H+2h+10$. Nimm für alle $p\in P$ mit $p>3$ ein gemeinsames Vielfaches T ihrer Gruppenordnungen $p-1$ (sonst 1). Wähle b so groß, dass $L+b\equiv-1\pmod T$ und im Wechselteil h+1 disjunkte Gruppen aus jeweils drei aufeinanderfolgenden Positionen samt ihren vier berührenden Kanten Platz haben. Die ersten beiden Positionen jeder Gruppe haben eingehende Tiefen 1 und 2. Lasse zwischen den Gruppen und zu beiden Enden freie Positionen.

Das Grundwort $1^L(12)^b2^{L+2}$ hat $k_0=2(L+b)+2$ und $A_0=3(L+b)+4$. Damit ist $k_0\equiv0,\ A_0\equiv1\pmod T$. Für $p>3$ aus P ist $D_0=2^{A_0}-3^{k_0}\equiv1\pmod p$. Der eindeutige rationale Fixpunkt einer Rotation ist $B_i/D_0$ mit positivem affinem Zähler. Er kann negativ sein. Benötigt werden nur seine von null verschiedenen p-adisch ganzen Rotationswerte. Wähle für jedes solche p eine Genauigkeit $e_p$ strikt größer als sämtliche dortigen Bewertungen und mindestens so groß wie der Exponent in m.

## 2. Einfügen und Einstellen des logarithmischen Budgets

Füge nach dem Wechselteil und vor dem letzten Zweierlauf $(12)^r(122)^s$ ein. Die beiden Blockabbildungen sind affine Permutationen modulo jedem $p^{e_p}$, $p>3$ aus P. Fordere r und s als positive Vielfache einer gemeinsamen Ordnung dieser Permutationen und der multiplikativen Ordnungen von 2 und 3 in diesen Ringen. Dann bleiben D modulo diesen Potenzen und die rationalen Rotationswerte an sämtlichen alten Stellen unverändert modulo den jeweiligen Potenzen. Das folgt durch Einsetzen der Identitätsabbildung und Invertieren von D. Für 2 und 3 ist D ohnehin eine Einheit. Alle Rotationszähler sind ungerade und modulo 3 von null verschieden. Das neue Wort ist primitiv wegen seines einzigen längsten zyklischen Einserlaufs.

Wähle nun eine beliebig große Skala R. Setze $\Lambda=A\log2-k\log3$. Die Einfügungen ändern sie um
$$-r\log(9/8)+s\log(32/27).$$
Das Verhältnis der beiden positiven Logarithmen ist irrational. Ein rationales Verhältnis ergäbe durch Potenzieren eine unmögliche Gleichheit der Exponenten von 2 und 3. Durch Dichtheit der irrationalen Rotation lassen sich r und s unter den genannten Teilbarkeiten beliebig groß wählen mit $6.2<3R\Lambda<6.3$. Konkret wählt man zuerst ein großes s, dessen Rest modulo der Schrittweite des r-Terms in das verschobene Zielintervall fällt, dann das positive r. Nun ist der rationale Umlauf z positiv.

## 3. Ganze Vertreter und exakte Teilwege

Wähle einen festen Modul M, teilbar durch $24m$ und alle $p^{e_p}$. Wähle jede Stelle kongruent zu $z_i$ modulo M. Wegen $8\mid M$ und $a_i\le2$ ist die Ausgangstiefe exakt. Der Quotient U bleibt modulo m erhalten. An einer gebrochenen Kante mit Ziel an alter Stelle bleiben auch alle Bewertungen aus P exakt, da 2 für diese ungeraden Primzahlen invertierbar ist. Für 3 genügt Dreierfreiheit. Alle späteren Brüche liegen an alten Stellen.

Wähle N in $[R,1.005R]$ kongruent zu $z_0$ modulo $M 2^{2(H+h+2)}3^{H+h+2}$. Das ist möglich für alle genügend großen R, unabhängig von r und s. Damit sind bis zu H+h Schritte vorwärts und rückwärts ganzzahlig mit den richtigen Resten. Die Werte nach i Einsern bzw. j inversen Zweiern sind
$$ (3/2)^i(N+1)-1,\qquad (4/3)^j(N-1)+1.$$
Sie sind alle größer als N und für großes R paarweise verschieden. Die endlich vielen positiven Steigungen beider Seiten stimmen wegen eindeutiger Primzerlegung nie überein.

Wähle die Länge beider exakter Ränder unabhängig in $[H,H+h]$, sodass die jeweils anschließende Bruchkante nicht vorgeschrieben ist. Wähle eine der h+1 Gruppen, deren vier Kanten frei sind. Nur diese vier und die zwei Randbrüche bleiben frei. Die restlichen zwei zusammenhängenden inneren Wege können beliebig hoch gelegt werden. Für einen Weg mit Tiefensumme S auf seinen internen Kanten genügt ein Start kongruent zum rationalen Referenzwert modulo $M2^S$. Alle folgenden Werte sind dann in der richtigen Klasse modulo M. Bei einem noch so langen, aber festen Weg sind die Steigungen $3^j/2^{S_j}$ verschieden. Kollisionen beschränken den Start auf endlich viele Ausnahmen. So können beide Wege disjunkt und mit beliebig kleinen logarithmischen Beiträgen gewählt werden.

## 4. Zwei freie Variablen schließen die Masse

Wähle den dritten Gruppenwert in der einen Belegung beliebig hoch, in der anderen in $[1.5R,1.6R]$ mit passendem Rest. Meide die endlich vielen Randwerte. Die beiden übrigen Gruppenwerte u,v gehen in
$$D(x)=\sum_i(1+(3-2^{a_{i-1}})x_i)$$
mit Koeffizienten +1 und −1 ein. Da $D(z)=0$, ist der Rest des geforderten Unterschieds u−v richtig modulo M. Der erforderliche Unterschied kann durch Auswahl des dritten Wertes von null verschieden gehalten werden, da dessen Koeffizient ebenfalls ±1 beträgt. Eine gemeinsame Verschiebung von u,v um Vielfache von M macht beide beliebig groß, verschieden von allen anderen Werten und lässt die Masse exakt null. Damit stimmen F und C aus dem Auftrag überein.

## 5. Strikte Produktseiten

Bei $b(x)=\log(1+1/(3x))$ ist der Grenzwert des mit 3N multiplizierten Randbeitrags für Randlängen f,g
$$\sum_{i=0}^f(2/3)^i+\sum_{j=1}^g(3/4)^j.$$
Er liegt für $f,g\ge20$ zwischen 5.98 und 6. Da nur endlich viele Längen betrachtet werden, liegt der mit 3R multiplizierte Beitrag für großes R zwischen 5.9 und 6.05. Alle frei hohen Werte zusammen können weniger als 0.05 beitragen, nach derselben Skalierung. Der mäßig hohe dritte Gruppenwert steuert in der zweiten Belegung mehr als 0.60 bei. Damit liegen die Summen strikt beiderseits von $\Lambda$. Auch die globale Minimumsgrenze folgt, weil selbst die größere Summe höchstens $k b(N)$ beträgt. Sämtliche K6-Gewichte auf der Masse verschwinden. Je nach Vorzeichen des Produktgewichts liefert eine der zwei Belegungen einen Gegenzeugen.

**Gegenprüfung.** Die Konstruktion braucht sehr hohe Vertreter. Die großen Sprünge an den sechs freien Kanten sind der konkrete Grund, warum das Resultat nicht auf V2 oder auf durchgehend kleine Schrittfehler übertragen werden darf. Trotz der geringen Fehlerzahl fehlt gerade die Größenkontrolle an den Schnittstellen. Bei $h=\lfloor k/8\rfloor$ darf die Dichtheitswahl nicht nachträglich benutzt werden, da die Schrittweiten dann von k abhängen.
