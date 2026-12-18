# L1 · Erster Koeffizientenschnitt

**A.** Für positive Tiefen $a_i$, $A_0=B_0=0$, $A_{j+1}=A_j+a_j$, $B_{j+1}=3B_j+2^{A_j}$ gilt entlang echter Kanten durch Induktion

$$2^{A_j}x_j=3^jN+B_j,\quad D_j=2^{A_j}-3^j,\quad R_j=B_j-D_jN=2^{A_j}(x_j-N).$$

D und R liegen in ℤ. Bei Rückkehr ist $D_kN=B_k>0$. Der erste positive Index ℓ mit $D_\ell>0$ existiert in diesem Fall. Für $0<i<\ell$ gilt $D_i<0$ wegen der Parität, also $x_i>N$. Für beliebige Bahnen wird Existenz nicht vorausgesetzt. [scaled und dichotomy](formal/lean/CollatzFormal/Cut41.lean) trennen am Minimum einer Periode mit verschiedenen Zuständen

* A · $\ell<k$ erzwingt $R_\ell\ge2^{A_\ell+1}$ durch verschiedene ungerade Enden.
* B · $\ell=k$ erzwingt $R_\ell=0$. Auch eine strikte obere Schranke kleiner als die positive Lücke lässt null zu.

## Gegenversuch und Quantoren

Weites L1 verlangt $R_\ell<2^{A_\ell+1}$ bei $N\ge7000$, $N\equiv3\bmod4$, $3\nmid N$, exakten Tiefen und verschiedenen $x_0,\ldots,x_\ell$. Enges L1 verlangt zusätzlich primitive Ergänzbarkeit auf $k>\ell$, $k>10\,\mathrm{bit}(N)$ mit Produktklammer und beiden überlappungskonsistenten H2-Rändern. Beide bleiben **E**. Am Zyklusminimum sind die Filter notwendig, weil ein Bild dreierfrei ist und Tiefe mindestens zwei sofort absteigen würde. Die endliche Suche prüft eine Obermenge ohne Verschiedenheit oder Ergänzung. Kein Treffer musste auf H2 nachgeprüft werden.

Bei festem Wort ist $3^\ell N+B_\ell\equiv2^{A_\ell}\pmod{2^{A_\ell+1}}$ eine einzige Klasse. Sie genügt, denn der Endwert ist ungerade ganz. Rückwärts haben Zwischenwerte nur Dreiernenner und ungeraden Zähler, vorwärts nur Zweiernenner. Somit sind sie ungerade ganz. Bei größerem Vertreter fällt R streng. Für A genügt die Prüfung bis $\lfloor(B_\ell-2^{A_\ell+1})/D_\ell\rfloor$. Pro Positionspaar ist höchstens ein kollidierender Start möglich wegen verschiedener Steigungen. Ergänzbarkeit für variable k folgt daraus nicht.

## Unbeschränkte Längenbarriere

**A · firstLength.** Bereits $N\ge7000$, erster Schnitt und $R_\ell\ge0$ implizieren $\ell>10(\lfloor\log_2N\rfloor+1)$. Selbst Ganzzahligkeit der Bahn wird hier nicht gebraucht. Die Drittelgrenze liefert $3N2^{A_\ell}\le3N3^\ell+\ell3^\ell$. Unter der entgegengesetzten Längenannahme wäre $\ell\le N$, $A_\ell\le2\ell$ und $0<A_\ell-\ell\log_2 3<\ell/N$. Der Lean-Beweis bitCut benutzt matveev23 und R39.binaryCut zur Begrenzung der Nenner, danach R30.compare mit rationalen Nachbarn, zunächst bis $N<10^{35}$, dann $10^6$, dann 210000 und zuletzt die kleine Reststrecke. cycleFirst setzt dies unmittelbar in Cycle ein. Die ältere Schranke nur für k hätte den inneren Schnitt nicht kontrolliert.

## Endliche Reichweite D

[research41.py](research41.py) berechnet für $1\le j\le20000$ die exakte Hülle $M_0=0$, $M_j=3M_{j-1}+2^{\lfloor\log_2(3^{j-1})\rfloor}$ und $D_{\min}=2^{1+\lfloor\log_2(3^j)\rfloor}-3^j$. Das größte $\lfloor M_j/D_{\min}\rfloor$ ist 206178386 bei j=15601. Jeder nichtnegative Rest in diesem Bereich läge daher innerhalb des geprüften Startintervalls.

Alle 34361898 zugelassenen Starts bis einschließlich 206178386 fielen am ersten vollständigen Schnitt, spätestens bei ℓ=232. [verify41.py](verify41.py) prüft das Maximum erneut und verwendet Einzelschritte mit je einer Halbierung. Der erste Übergang des Faktors unter eins liegt im selben ungeraden Block, dessen verbleibende Halbierungen ihn weiter verkleinern. Bei fester Parität bis t ist die Steigung $3^j/2^t<1$. Der kleinste Vertreter genügt bei bereits erfolgtem Abstieg. 29928243 gruppierte und 4433655 einzelne Prüfungen ergeben dasselbe Histogramm. [Daten](research/round41/results.json) · [Nachrechnung](research/round41/replay.json).

Damit benötigt ein hypothetischer Zyklus **beides**, $N>206178386$ und $\ell>20000$. Das ist eine endliche Rechnung mit mathematischer Übertragung. Die Existenz eines Schnittes für alle N und eine obere Schranke für k bleiben unbenutzt.
