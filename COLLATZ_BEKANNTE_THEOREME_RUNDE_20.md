# Runde 20 · Literatur und nachprüfbare Übertragungen

## 1. Linearformen für genau die Basen 2 und 3

**ANWENDBARES THEOREM.** Georges Rhin, [Approximants de Padé et mesures effectives d’irrationalité, 1987, S. 155–164](https://link.springer.com/chapter/10.1007/978-1-4757-4267-1_11), [Verlagsverzeichnis](https://link.springer.com/book/10.1007/978-1-4757-4267-1). Der Originalvolltext war über den Verlagslink nicht zugänglich. Die genaue Aussage wurde anhand von [M. Waldschmidt, Linear Independence of Logarithms of Algebraic Numbers, Abschnitt 12 vor den offenen Problemen](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/LIL.pdf#page=106) und [J. Siefken, Proposition 31](https://www.math.toronto.edu/siefkenj/homepage/papers/kc-minimality.pdf#page=27) abgeglichen. [Lagarias und Soundararajan, Beweis von Lemma 5.3](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/135526/jlms0289.pdf?sequence=1#page=13) zitieren Rhins Ungleichung (8) in einer Form mit positivem Vorfaktor. Für die asymptotische Folgerung genügt auch diese schwächere Fassung.

Für ganze $b_0,b_1,b_2$ und $B_*=\max(|b_1|,|b_2|)\ge2$ gilt
$$
|b_0+b_1\ln2+b_2\ln3|\ge B_*^{-13.3}.
$$
Für hinreichend großes $B_*$ steht bei Waldschmidt und Siefken der Exponent 7.616 anstelle von 13.3. Es wird keine unbekannte Wirksamkeitsschwelle als überprüft eingesetzt. Diese Literaturabschätzungen sind externe mathematische Eingänge. Keine davon wurde als Lean-Axiom hinzugefügt.

**Anwendung.** Schreibe $\alpha=\log_2 3$, $E=A-k\alpha$, $\Lambda=E\ln2$. Für die ungerade Periode gilt exakt
$$
0<\Lambda=\sum_i\ln(1+1/(3x_i))<k/(3N),\qquad k<A<2k .
$$
Die Wahl $(0,A,-k)$ hat $B_*=A\ge2$. Also
$$
(2k)^{-13.3}<\Lambda,\qquad N<k(2k)^{13.3}/3.
$$
Für genügend großes k gilt dieselbe obere N-Schranke mit 7.616. Damit ist der Exponent der Längenforderung asymptotisch $8.616$ statt des viel größeren $1+\kappa$ aus Matveev. Die Abschätzung ist unabhängig von der Reihenfolge. Die nächste Verknüpfung benutzt die tatsächlichen Fenster.

## 2. Zwei endliche Tests und eine Endlichkeitsaussage

Setze $H=\log_2(M/N)$ und
$$
\theta_0=\frac{(8/5)\ln(8/5)-(3/5)\ln(3/5)}{\ln3},\qquad
C_j=\max\{1/(2^{8/5}-3),(3^j3^{\theta_0})^{1/(1-\theta_0)}\}.
$$
Bei $j\ge2$, $N\ge C_j$, $M\le3N$ und $H+2/j<2$ gibt [`Cycle.near`](formal/lean/CollatzFormal/Near.lean) aus R06 und T01
$$
\ln k\le\ln j+(2+\ln N/\ln3)(H-1+4/j)\ln2. \tag{1}
$$
Die Zweier- und Dreierpotenzen in $C_j$ kontrollieren die logarithmische Drift und den gekürzten Phasennenner. Die Schwellen sind Beweisfolgen ohne Ausschluss kleiner Startwerte.

**Innerer Bereich.** Sei $243M+557<512N$. Dann $M/N<512/243$. Wähle $j=512$. Aus $(256/243)^{15}<5/2$, $\ln(5/6)\le-1/6$, $\ln2\le1$ und $\ln3\le2$ folgt
$$
15(H-1+4/512)\ln2<(49/50)\ln3 .
$$
Damit ist auch die Breitenannahme von (1) erfüllt. Für $N\ge C_{512}$ folgt
$$
15\ln k<15\ln512+2\ln3+(49/50)\ln N .
$$
Bei $\ln N\ge8000$ entsteht wegen $E<k/N$ der Schluss $(2k)^{14}E<1$. Das ist **FORMAL VERIFIZIERT** in [LengthTest](formal/lean/CollatzFormal/LengthTest.lean). Rhin verlangt dagegen $E>\Lambda>(2k)^{-13.3}$. Mithin gilt **MATHEMATISCH BEWIESEN mit externem Satz**
$$
\boxed{996301819\le N<\max(C_{512},\mathrm e^{8000})}
$$
im inneren Bereich. Die untere Grenze folgt aus [elf Schritten](COLLATZ_PI_STRUKTURPRUEFUNG_RUNDE_20.md). Die obere ist riesig. Sie ist kein Beleg für die Leerheit dieses Intervalls.

**Enger Bereich.** Sei $4M<9N+5$. Wegen $N\ge19963$ gilt $M/N\le1153/512$. Für $j=4096$ ergeben $(1153/1024)^9<3\cdot59/60$ und $\ln(59/60)\le-1/60$
$$
9(H-1+4/4096)\ln2<(299/300)\ln3 .
$$
Für $N\ge C_{4096}$ gilt daher
$$
9\ln k<9\ln4096+2\ln3+(299/300)\ln N .
$$
Bei $\ln N\ge36000$ folgt $(2k)^8 E<1$. Auch diese bedingte Implikation ist **FORMAL VERIFIZIERT**. Für hinreichend großes k widerspricht sie Rhins asymptotischer Abschätzung. Ein fester positiver Vorfaktor vor $(2k)^{-7.616}$ genügt, weil $8>7.616$.

**NEUE MATHEMATISCHE FOLGERUNG.** Es gibt höchstens endlich viele zusätzliche primitive positive Perioden mit $4M<9N+5$ bis auf Rotation. Denn unendlich viele verschiedene Perioden hätten verschiedene Minima und eine Teilfolge mit $N\to\infty$. Dann auch $k\to\infty$ nach der allgemeinen Schranke aus Abschnitt 1. Die beiden Voraussetzungen des engen Längentests wären schließlich erfüllt. Der Widerspruch schließt diese Folge aus. Eine endliche, möglicherweise nichtleere Ausnahmemenge bleibt. Die asymptotische Schranke wird nirgendwo auf eine willkürlich ausgewählte Einzelperiode angewandt.

**Verallgemeinerung.** Für hypothetische Familien mit $N\to\infty$ oder $k\to\infty$ gilt sogar
$$
\liminf M/N\ge 2\cdot3^{1/8.616}>9/4 .
$$
Bei wachsendem k wächst N, da ein festes Minimum nur eine erste Periode bestimmt. Der Zielwert liegt unter 3, denn $(3/2)^8>3$, und über $9/4$, denn $(9/8)^9<3$. Wäre der Limes inferior kleiner, so gäbe es ein festes y zwischen beiden Werten mit unendlich vielen $M/N\le y$. Für hinreichend großes festes j erfüllt diese Teilfolge die Breitenbedingung in (1) und $8.616(\ln(y/2)+4\ln2/j)<\ln3$. Folglich ist der obere Grenzwert von $\ln k/\ln N$ dort kleiner als $1/8.616$, im Widerspruch zu Abschnitt 1. Dies ist eine Familiengrenze. T02 selbst hat im vorhandenen Lean-Bestand weiterhin seinen ursprünglichen Exponenten.

## 3. Weitere geprüfte Werkzeuge

| Satz und Quelle | Voraussetzungen und konkrete Anwendung | Grenze |
|---|---|---|
| A.-M. Legendre, [Kettenbruchkriterium, Theorem 8.1.5](https://webspace.science.uu.nl/~beuke106/getaltheorie/getalscript.pdf#page=88) | Bei irrationalem $\alpha$ und gekürztem $p/t$ mit $|\alpha-p/t|<1/(2t^2)$ ist $p/t$ ein Konvergent. Für $p/t=A/k$ genügt $2t^2\le3N\ln2$. Wegen $\Lambda>0$ muss es ein oberer Konvergent sein. | Ohne diese Zusatzschranke keine pauschale Konvergentenforderung. Auch bei erfüllter Bedingung muss $t$ nicht gleich k sein. |
| E. M. Matveev, [Linearformen in Logarithmen II](https://www.mathnet.ru/eng/im314), [reelle Produktfassung bei Ddamulira, Gómez und Luca, Theorem 2](https://arxiv.org/pdf/1707.07519#page=4) | Positive algebraische Basen 2 und 3 über $\mathbb Q$, logarithmische Höhen $\ln2,\ln3>0.16$, Exponenten $A,-k$ mit Betrag höchstens $2k$, Produkt ungleich eins. Der alte Beweis liefert für $E\le1$ die Forderung $N<(2\mathrm e)^\kappa k^{1+\kappa}$. | Allgemeiner und im Projekt formalisiert. Die spezielle Rhin-Abschätzung ist ein separater Eingang. |
| C. Böhm und G. Sontacchi (1978), [bibliographischer Nachweis bei J. C. Lagarias, Eintrag 29](https://websites.umich.edu/~lagarias/doc/3x%2B1bib.pdf#page=10) | Affiner Fixpunkt einer vorgeschriebenen Operationsfolge. Die hiesige Normierung ergibt $x=B/D$. Die Gleichung wird in den [Operationsstrukturen](COLLATZ_OPERATIONSSTRUKTUR_RUNDE_20.md) unabhängig bewiesen. | Die Fixpunktformel allein liefert keine Ganzzahligkeit. Kein Anspruch auf Priorität. |
| R. Terras (1976), [Paritätsfolgen](https://doi.org/10.4064/aa-30-3-241-252), D. J. Bernstein und J. C. Lagarias (1996), [Konjugation](https://doi.org/10.4153/CJM-1996-060-x) | Für die Abbildung mit verkürztem ungeradem Schritt ist der binäre Code über $\mathbb Z_2$ mit dem Shift konjugiert. Nach Expansion jedes ungeraden Schritts folgt die eindeutige Startklasse der gewöhnlichen Maske. | Positive Ganzzahlen bilden nur eine Teilmenge des 2-adischen Raums. |
| H. Weyl (1916), [Kriterium in der Fachliteratur](https://www.renyi.hu/~p_erdos/1963-13.pdf#page=1), L. Fejér, [Kern und Gewichte](https://mathworld.wolfram.com/FejerAveraging.html) | Verschwinden aller festen nichttrivialen Fourierkoeffizienten liefert Gleichverteilung. Die [eigene Rechnung](COLLATZ_MATHEMATISCHE_KONSTANTEN_RUNDE_20.md) beweist die Koeffizientenschranke für empirische Periodenmaße und eine endliche Bogenbedingung. | Die Phase identifiziert keine Zweierpotenzschicht. |
| J. C. Lagarias und K. Soundararajan, [Benford’s law for the 3x+1 function](https://www.cambridge.org/core/journals/journal-of-the-london-mathematical-society/article/abs/benfords-law-for-the-3x1-function/B3398CC79AA9D35F8EA928233D003248), T. Tao, [Almost all orbits](https://arxiv.org/abs/1909.03562) | STRUKTURELLE ÄHNLICHKEIT. Logarithmische Verteilung von Anfangsabschnitten bei variierenden Starts bzw. Erreichen einer beliebig langsam divergierenden Schranke für fast alle Starts in logarithmischer Dichte. | Keine Aussage für jede einzelne hypothetische Ausnahmeperiode. Im Beweis wird kein probabilistischer Ersatz verwendet. |

Zur Reihenfolge folgt zusätzlich aus (1), dass in jeder hypothetischen wachsenden Familie mit $M/N\le y<3$ schließlich $k^2/N\to0$ gilt. Wähle j so groß, dass $2(\ln(y/2)+4\ln2/j)<\ln3$, was wegen $y<3<2\sqrt3$ möglich ist. Damit greift Legendre schließlich. Dann ist auch $0<A-k\alpha<1$, also $A=\lceil k\alpha\rceil$. Ein passender Konvergent legt das Budget der Operationen fest. Die Reihenfolge muss weiterhin die [Maskenprüfung](COLLATZ_OPERATIONSSTRUKTUR_RUNDE_20.md) bestehen.

## 4. Robin als methodischer Vergleich

Guy Robin (1984) bewies, dass die Riemannsche Vermutung genau dann gilt, wenn für alle ganzen $n>5040$ die strikte Ungleichung $\sigma(n)<\mathrm e^\gamma n\ln\ln n$ erfüllt ist. Bei falscher Vermutung gibt es unendlich viele Verletzungen. Siehe [Originalscan](https://fr.scribd.com/document/812768752/Robin-1984-noBackground) und [Choie, Lichiardopol, Moree und Solé, S. 357–358](https://www.numdam.org/item/10.5802/jtnb.591.pdf#page=2).

Die Endlichkeit eines Ausnahmebereichs hat dort eine andere logische Kraft, weil eine Gegenrichtung unendlich viele Verletzungen liefert. Ein einziger zusätzlicher Collatz-Zyklus genügt als Gegenbeispiel zur Ausschlussbehauptung. Seine Wiederholungen sind nicht primitiv. Der [lokalisierte Fehlertest](COLLATZ_SYNERGIEN_RUNDE_20.md) ist eine echte Äquivalenz mit einer kürzeren Prüfstrecke, aber noch kein Nachweis ihrer universellen Gültigkeit. Ein allgemeines Prinzip, das aus einem Zyklus unendlich viele primitive enge Perioden erzeugt, fehlt. Die Zahlen 5040 und 5184 haben hier keine gemeinsame Beweisfunktion.
