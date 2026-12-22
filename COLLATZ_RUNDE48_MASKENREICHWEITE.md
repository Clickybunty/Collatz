# Ergänzung P7 · Wann die lokale Prüfung bereits den ganzen Zyklus verlangt

**Papierbeweis mit externer Logarithmenschranke.** Die letzte arithmetische Implikation ist als [adaptive](formal/lean/CollatzFormal/Edge48.lean) in Lean geprüft. Das Ergebnis präzisiert die Grenze des [offenen Lemmas aus R47](COLLATZ_RUNDE47_FEHLENDES_LEMMA.md) nach Ergänzung unabhängiger Höhenhüllen.

Seien $k\ge7621$, $k\le A<2k$, $K=A\ln2-k\ln3>0$, $N<k/(3K)$. Nehme positive ungerade Kandidaten, beschränkt durch
$$x_i+1\le(3/2)^i(N+1),\qquad 0\le i<k.$$
Das ist ab dem Minimum für jede echte Periode notwendig. Fordere an jeder Stelle nur die beiden offenen Masken der Länge $l=\lfloor k/4\rfloor$ nach vorn und hinten im selben zyklischen Wort. Dann sind bereits **alle** Kanten exakt.

## Beweis der Größenreserve

Wir zeigen $\ln(N+1)<k/40$. Für $k\le10^{15}$ umschließt [phase.py](tools48/phase.py) durch die rationale atanh-Reihe mit Restmajorante $\alpha=\log_2 3$ im Abstand unter $10^{-40}$ von
$$p/q=123139092617126647266/77692117359936589403.$$
Der Bruch ist gekürzt, $10^{15}<q<10^{20}$. Daher $|A-k\alpha|\ge1/q-k10^{-40}$ und $K>10^{-21}$. Es folgt $N+1<10^{37}<e^{120}$, hinreichend für die Behauptung.

Für größere k verwende [Matveev in der reellen Produktfassung, Satz 2 bei Ddamulira, Gómez und Luca](https://arxiv.org/pdf/1707.07519#page=4). Die Basen 3 und 2 sind rational und positiv, Grad eins, Exponenten k und −A, Beträge unter $2k$, Höhenparameter 1.1 und 0.7. Das Produkt $3^k2^{-A}$ ist ungleich eins. Die Konstante $1.4\cdot30^5\cdot2^{4.5}\cdot1.1\cdot0.7$ liegt unter $10^9$. Daher
$$K>1-e^{-K}>\exp[-10^9(1+\ln(2k))].$$
Somit $\ln(N+1)<(10^9+1)(1+\ln(2k))<k/40$. Die letzte Ungleichung gilt bei $10^{15}$ wegen $\ln(2\cdot10^{15})<40$, danach fällt $(1+\ln(2k))/k$ streng. Dies ist eine Anwendung der bereits in N03 benutzten Methode.

Für $u=U(x_i)$ und den Kandidaten $y=x_{i+1}$ sind beide Werte positiv und kleiner als $(3/2)^k(N+1)$, auch über die Naht. Der Logarithmus dieser Hülle ist kleiner als $0.431k$, während $l\ln6>(k/4-1)1.79>0.431k$. Nach [P7](COLLATZ_RUNDE48_KANTENDEFEKTE.md) ist $u-y$ durch $2^{S_F+1}3^l$ teilbar, wobei $S_F\ge l-1$. Damit ist der Betrag kleiner als der Modul, also null. Der Lean-Satz benötigt nur die beiden gemeinsamen Maskengleichungspaare und eine genügend kleine gemeinsame Obergrenze für u und y.

**Folge.** Bereits ein Viertel der Periode auf jeder Seite genügt mit diesen Hüllen. Das ist eine hinreichende, keine optimale Länge. Ist eine engere Hülle M bekannt, genügt $6^l\ge M$ für $0\le u,y<M$. Große Höhen können positionsabhängig behandelt werden. Der Übergang ohne Höhenhüllen ist nicht bewiesen. Eine Belegung in diesem Regime zu widerlegen bleibt so schwer wie der entsprechende Zyklusausschluss. Die Reduktion liefert keinen Widerspruch aus der erzwungenen Gleichheit selbst.
