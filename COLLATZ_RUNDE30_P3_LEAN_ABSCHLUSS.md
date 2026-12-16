# Runde 30 · Vollständige formale Absicherung des Zweitrefferausschlusses

**LEAN-VERIFIZIERT.** [Three.lean](formal/lean/CollatzFormal/Three.lean) schließt den Satz in der tatsächlichen Projektdefinition ab. [Audit30](formal/lean/Audit30.lean) importiert das Hauptmodul. Das [Axiomprotokoll](formal/lean/AXIOMS30.txt) nennt für cycleThree ausschließlich propext, Classical.choice und Quot.sound.

~~~lean
Collatz.R30.cycleThree {w : Collatz.Word} (c : Collatz.Cycle w) (u v : ℕ)
  (bounds : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) :
  3 ≤ (Collatz.R29.hits w u v).card
~~~

Die Voraussetzungen von Cycle sind k>1, positive periodische Tiefen, ungerade Zustände über eins, die genaue Schrittgleichung, Periodizität und Injektivität in der ersten Periode. Die Extremstellen müssen keine kanonischen Repräsentanten sein. Der Filter hits umfasst die Stellen ab 0 bis ausschließlich k mit $S_u(j)+2\le S_v(j)$. Keine externe Mindestlänge, keine Python-Daten, keine Falltabelle und kein zusätzliches Höhenverhältnis stehen im Typ.

## Weshalb der kürzere Beweis funktioniert

Die [Herleitung aus Runde 29](COLLATZ_RUNDE29_P1_E08.md) wird unabhängig durch ein anderes Argument abgesichert. Dieses beweist denselben Endsatz. Es verifiziert nicht jede einzelne damalige Zwischenrechnung. Insbesondere entfallen die halbe Gewichtung, der gesonderte Nullverlust, die zwei früheren Brüche und die Tabelle der Periodenlängen. Die entscheidende Alternative ist der Rückgriff auf [narrowResidue und narrowMinimumClass](formal/lean/CollatzFormal/Return.lean).

### 1 · Mindesthöhe und Bruchvergleich

Am Minimum gilt $N\equiv3\bmod4$. Für alle 225 Zahlen $4i+3$ mit $0\le i<225$ prüft descent über die gewöhnliche Abbildung C mit 200 Rekursionsstufen einen Wert unter dem Start. Die erste Stufe prüft den Start selbst. Der Beweis verwendet decide +kernel und hat keine Axiome. min900 beweist für jeden Zustand $2^s x_i$, dass ein solcher Abstieg unter N unmöglich ist. Im geraden Fall sinkt s um eins, im ungeraden Fall liefert der Schritt $2^{a_i}x_{i+1}$. Damit $N\ge900$.

Setze $\alpha=\ln3/\ln2$, $\epsilon=A-k\alpha$. Nach [smallE](formal/lean/CollatzFormal/Budget.lean) gilt $0<\epsilon<k/N$. Für benachbarte Brüche $p/q<r/s$ mit $rq-ps=1$ und $p/q<\alpha$ kann $A/k$ bei $k<q+s$ nicht strikt dazwischen liegen. Sonst wäre
$$k=s(qA-pk)+q(rk-sA)\ge s+q.$$
Wenn zusätzlich $\alpha\le r/s-1/B$ gilt, folgt $k/N>\epsilon\ge k/B$ und damit $N<B$.

logs benutzt den Mathlib-Restfehler für $\ln(1-x)$ nach n Summanden mit $x=13/256,n=32$ und $x=7153/531441,n=24$. Hier $1-x=3^5/2^8$ bzw. $2^{19}/3^{12}$. Die rationalen Summen und die Fehlerschranken liefern
$$\frac{9881527843552324}{6234549927241963}<\alpha<
\frac{157337933342942527}{99269183511505125}-10^{-35}.$$
Die Größenfolge der vier Anwendungen ist wichtig.

| Unterer Bruch | Oberer Bruch | Längenbedingung | Folgerung |
|---|---|---|---|
| 19/12 | 46/29 | $k<41$ | $N<900$, daher $k\ge41$ |
| untere Grenze aus logs | oberer Bruch aus logs | $k<10^{16}<q+s$ | $N<10^{35}$ |
| 1054/665 | 1539/971 | $k\le900<1636$ | $N<10^6$ |
| 84/53 | 233/147 | $k\le168<200$ | $N<19963$ |

### 2 · Der Zweitrefferzweig erzwingt enge Höhen

Bei weniger als drei Treffern liefert [cycleTwo](formal/lean/CollatzFormal/OffsetMass.lean) zwei verschiedene Mitglieder des Filters, also $h=2$. Schreibe $D=3^k,E=2^A$, $G=E-D>0$, $\delta=M-2N\ge3$. Nach [weightL, density und cyclicProduct](formal/lean/CollatzFormal/Neutral.lean) gelten
$$
(3N+1)G\delta\le2EM,\quad
k\delta(3N+1)\le2M(3M+k),\quad
(DM)^{k-2}N^2\le(2EN)^{k-2}M^2 .
$$
Bei $M\ge4N$ folgt $2E\le3D$, was dem Produktvergleich widerspricht, da $3^{l+2}<4^l$ für $l=k-4\ge10$. Danach liefert die zweite Ungleichung $4M<9N+5$. Zur Gegenkontrolle wäre für $9N/4\le M<4N$ die konkave Differenz $41(M-2N)(3N+1)-2M(3M+41)$ an beiden Randpunkten positiv für $N\ge900$. Ihr Koeffizient beim Ersetzen von 41 durch k ist dort ebenfalls positiv. Lean verwendet eine entsprechende ganzzahlige Polynomabschätzung.

Die vorhandenen engen Restklassen ergeben $\delta\bmod5184=4779$, also $\delta\ge4779$, und $N\ge19963$. Damit liefert weightL in der Form
$$(3N+1)\left(MG\delta+zDN\right)\le6EM^2$$
mit abgeschwächtem erstem Term (Multiplikation der ursprünglichen Ungleichung mit drei) bereits $100E\le101D$. Wegen $100M\le226N$ folgt $z\le10$. Insbesondere $E\le2D$, also $\epsilon\le1$. Damit ist eine tatsächlich erforderliche Nebenbedingung von lengthBound bewiesen.

### 3 · Matveev und Ende ohne Periodentabelle

Für jedes b mit $N<3^b$ ist $W<2\cdot3^b$. lengthL ergibt $k\le12(b+1)$. Zunächst gilt also $k\le12(\lfloor\log_3 N\rfloor+2)$. [lengthBound](formal/lean/CollatzFormal/Near.lean) nutzt [matveev23](formal/lean/CollatzFormal/Logarithms.lean) und liefert $\ln N<\kappa(1+\ln2)+(1+\kappa)\ln k$. kappaLimit genügt mit $\kappa\le10^{10}$. Die lineare Tangentenabschätzung $\ln(k/10^{14})\le k/10^{14}-1$ sowie $\ln10\le9$ und $\ln3\ge1/2$ liefern $k<10^{16}$ über lengthCut. Keine asymptotische Annahme wird benutzt.

Die zweite Tabellenzeile ergibt $N<10^{35}<3^{74}$, damit $k\le900$. Die dritte ergibt $N<10^6<3^{13}$, damit $k\le168$. Die vierte ergibt $N<19963$, im Widerspruch zur engen Mindestklasse. Das schließt alle k ab. Die Prüfung deckte keinen Fehler im bisherigen Endergebnis auf.
