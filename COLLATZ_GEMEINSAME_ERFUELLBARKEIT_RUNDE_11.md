# Gemeinsame Erfüllbarkeit – Runde 11

[Gesamtsystem mit Einzelklassifikation](COLLATZ_GESAMTSYSTEM_RUNDE_11.md) · [P01–P10 und Quellenprüfung](COLLATZ_SYNERGIEN_GESAMTSYSTEM_RUNDE_11.md)

## 1. Was ein gemeinsamer Test bedeutet

Sei $\mathcal Z$ der Kern aus positiven ganzen ungeraden Zuständen, den echten Kanten 01, $N>1$, $k>1$, Schluss und strengem innerem Minimum. Sei $\mathcal F$ die Konjunktion aller **anwendbaren** Aussagen des Katalogs, jeweils auf denselben Variablen. Eine bedingte Zeile wird als Implikation eingesetzt. Die Aussage über eine Familie wird erst bei gemeinsamem Familienquantor eingesetzt. Die Hypothesen O01–O04 werden nicht verlangt.

**BEWIESEN.** $\mathcal Z\land\mathcal F\iff\mathcal Z$. Die Rückrichtung folgt aus den Herleitungen, die Hinrichtung aus dem enthaltenen Kern. Damit ist die Existenz eines Zeugen **ÄQUIVALENT ZUM URSPRUNGSPROBLEM** der zusätzlichen positiven Periode. Die Entscheidung ist **OFFEN**. Eine Aussage über alle unbeschränkten Bahnen ist davon getrennt.

Für eine Teilprüfung werden Daten vergessen, aber die übrigen Variablen innerhalb des Modells gebunden gehalten. Ein Teilmodell bezeugt logische Verträglichkeit der dort aufgelisteten Aussagen. Fehlt die Ganzzahligkeit, der Schluss oder eine echte Übergangsgleichung, ist der Schluss auf $\mathcal Z$ nicht zulässig. Keine der folgenden Unvereinbarkeiten benutzt ausschließlich Bedingungen, die hier für jede Länge ohne Zusatzannahme als widersprüchlich bewiesen wären.

## 2. Bezeugte Teilmodelle

### T1 – Beliebige offene echte Abschnitte

**ERFÜLLBAR IM ABGESCHWÄCHTEN MODELL.** Für jedes vorgegebene endliche positive Wort bestimmt 03 genau eine ungerade Startklasse modulo $2^{A+1}$. Die Invertierbarkeit von $3^k$ liefert die Klasse. Die Induktion über die Präfixzähler in 03 liefert die exakten Bewertungen. Beliebig große positive Vertreter erfüllen die lokalen Vorwärts- und Rückwärtsgleichungen, den additiven Transport, die Teilprodukte und alle einschlägigen Abschnittsidentitäten gleichzeitig. Für einen dreierfreien ältesten Start wähle eine passende Hebung modulo 3. Wo eine vorgegebene Untergrenze für alle Zustände gefordert wird, genügen hinreichend große Vertreter, weil alle endlich vielen affinen Steigungen positiv sind.

Das beweist weder Minimalität des ersten Werts noch periodische Fortsetzbarkeit. Für die strengere Teilforderung eines strikten Startminimums kann man symbolisch ein beliebig langes reines Anstiegsstück verwenden. Dann gilt $x_i+1=(3/2)^i(x_0+1)$ und $D<0$, also ist der Schluss unvereinbar mit diesem Stück als ganzer Periode. Das ist eine allgemeine Familie, keine Startwertsuche.

### T2 – Geschlossener rationaler Zeuge

**ERFÜLLBAR IM ABGESCHWÄCHTEN MODELL.** Aus [V8](COLLATZ_NEUE_HYPOTHETISCHE_BEDINGUNGEN.md) nehme für jedes $m\ge1$ genau einen Lauf von $m$ Einsen und einen von $2m$ Zweien. Es gilt $R=(32/27)^m>1$. Die affine Komposition hat Steigung $1/R$ und hebt 1 an. Der Fixpunkt ist daher größer als 1. Die Rotationsgleichung liefert positive rationale Zustände mit gemeinsamem ungeradem Nenner, exakten rationalen Zweierbewertungen und verschiedenen Rotationen. Ein Anstiegs- und ein Abstiegsabschnitt geben striktes Minimum, Maximum und eine einzige zyklische Zeitordnung. Die Summen- und Momentenidentitäten über die ungeraden Zustände, die Produktgleichung, der Rangtransport und P06 sowie die allgemeinen Matrixidentitäten P07 gelten gleichzeitig. Die Gleichungen sind rationale Fortsetzungen der ursprünglichen affinen Blöcke. Es wird keine abweichende ganzzahlige Dynamik eingeführt.

**UNVEREINBAR mit Ganzzahligkeit dieser Familie.** Aus $4^{2m}(N-1)=3^{2m}(M-1)$ folgte $N\ge1+3^{2m}$. G09 gäbe $N\le m/((32/27)^m-1)\le27/5$ durch Bernoulli. Das widerspricht bereits $m\ge1$. Für die rationale Konstruktion werden weder ganzzahlige Restklassen noch G09 oder die physischen geraden Schritte als erfüllt ausgegeben.

### T3 – Überlappung im Ordnungsmodell

**ERFÜLLBAR IM ABGESCHWÄCHTEN MODELL.** Zur gezielten Prüfung der Behauptung „Überlappung scheitert bereits an der Ordnung“ konstruiere zwei gleich gerichtete Vergleiche um die Extrema. Lege $d=3$, $k=7$, $j=h=2$ fest. Die gemeinsamen Vergleiche verlangen unter anderem $x_6<x_2<x_5<x_1<x_4$. Setze diese Kette zwischen $x_0$ und $x_3$. Daraus folgen in Zeitordnung die Ränge und die durch Anstieg bzw. Abstieg bestimmten binären Etiketten

$$
\rho=(1,5,3,7,6,4,2),\qquad a=(1,2,1,2,2,2,2).
$$

Dies ist ein gezieltes Gegenbeispiel im Permutationsmodell. Die Ränge stehen für Positionen, nicht für Collatz-Startzahlen.

* Für $i=-2,-1,0,1,2$ gilt $\rho(i)<\rho(i+3)$. Die Zustandsfenster treffen sich auf dem Hinweg bei den Positionen 1 und 2 und auf dem Rückweg bei Position 5. Die beiden gemeinsamen Ausgangsvergleiche bei $i=-2,1$ stimmen überein. Bei $i=-3,2$ unterscheiden sich die Exponenten, wie für die erste Abweichung gefordert.
* Nach aufsteigenden Starträngen gehen die Anstiege auf die Ränge $5,7$ und die Abstiege auf $1,2,3,4,6$. C06 innerhalb jeder Gruppe ist erfüllt. Die eingehenden Exponenten der sortierten Ziele lauten $(2,2,2,2,1,2,1)$. Die Präfixsummen $2,4,6,8,9,11$ übertreffen jeweils $12h'/7$ für die entsprechende Länge $1\le h'<7$. Die Permutation ist ein einziger Umlauf.
* Die Vorwärtssummen sind $S_1=1,S_2=3$, rückwärts $m_1=2,m_2=4$. Beide Hinwegzerlegungen aus P03 ergeben $A_+=4$, die Rückwegzerlegung $A_-=8$. Das globale Budget ist $3^7<2^{12}<4^7$. Die Werte $w=5,j=2$ ergeben die Bodenfunktionen aus P02, denn $3^2<40/3<3^3$ und $2^4<21<2^5$.
* Selbst die beiden isolierten Bewertungsforderungen lassen sich gleichzeitig ergänzen. Wähle formal $\delta\equiv11\bmod64$ und $\delta\equiv18\bmod27$. Dann ist $v_2(3\delta-1)=5$ und $v_3(\delta)=2$. Der chinesische Restsatz liefert beliebig große solche $\delta$. Wähle unabhängig $N\equiv19\bmod36$ über $2\delta$ und $M=2N+\delta$. Dann $N\equiv7\bmod12$ und $M\equiv29\bmod36$. Auch $0<\delta<N/2$ gilt. Die inneren Ränge lassen sich mit verschiedenen ungeraden Zahlen zwischen diesen Grenzen besetzen, ohne ihre Kanten als echte Schritte zu verlangen.

**UNVEREINBAR mit dem affinen Hinweg.** Schon die vorgeschriebenen ersten drei Exponenten $(1,2,1)$ verlangen nach 02
$$
16M=27N+23.
$$
Wegen $N\ge7$ ist $27N+23<32N$, im Widerspruch zu $M>2N$. Es genügen der bezeichnete Hinweg, $N\ge7$ und $M>2N$. Weder die Rückwegexponenten noch die Rangmatrix werden für diesen Widerspruch gebraucht. Das Teilmodell belegt die Verträglichkeit der genannten Ordnungs- und Summenbedingungen. Es erfüllt ausdrücklich weder die volle affine Dynamik noch alle weiteren Größen-, Momenten- oder Restklassentests. Die Existenz einer anderen Überlappung im echten System ist damit nicht entschieden.

## 3. Weitere kleine Konfliktmengen

Die folgenden Mengen sind hinreichend für den genannten Konflikt. Inklusionsminimalität wird nicht behauptet.

| Zusatzforderung | Gemeinsam verwendete Gesetze | Urteil und Grund |
|---|---|---|
| Einer der Extremwege hat Länge höchstens $\max(j,h)$ im engen Bereich | Strikte Extrema und die positiven Differenzen aus M04 und N01 | **UNVEREINBAR** nach P01. Am Extremum hat die Differenz das entgegengesetzte Vorzeichen. |
| $k-L<\gcd(k,d)$ | Strikte Paarordnung und zyklische Verschiebung | **UNVEREINBAR** nach P04. Ein vollständiger Verschiebungsumlauf müsste nur ansteigen. |
| Zwei Darstellungen derselben überlappten Weglänge liefern verschiedene Exponentensummen | Identische Zeitpositionen und feste Exponenten | **UNVEREINBAR** nach P03. Ein Weg hat nur eine Summe. |
| Zwei echte Teilmengen mit je einem Austritt, echtem nichtleerem Schnitt und echter Vereinigung besitzen eine Kante zwischen den exklusiven Teilen | N06 und Zählidentität P06 | **UNVEREINBAR**. Die beiden Austritte sind bereits durch Schnitt und Vereinigung verbraucht. |
| Eine Phasenauswahl überschreitet P08 | Getrennte Gipfel, getrennte Folgetäler und M03 | **UNVEREINBAR** auch ohne Tests an den übrigen Phasen. |
| Das verschobene Produkt erreicht seine maximale freie Sortierung | Minimum mit Exponent 1, positiver Abstieg und P09 | **UNVEREINBAR** durch den positiven Austauschgewinn. |
| Beide Extremwege überlappen für unendlich viele Mitglieder einer Familie im engen Bereich | P03 und $k/\log N\to\infty$ | **UNVEREINBAR** nach P04. Die Wachstumsannahme folgt aus dem geprüften N03. |

## 4. Prüfablauf und offene Schnittstelle

Für eine symbolische Vorgabe kann man in folgender Reihenfolge prüfen. Erstens müssen gemeinsame Summen, Rangetiketten und die Intervalle aus M01 auf identischen Indizes übereinstimmen. Zweitens müssen P06–P09 jeweils mit denselben Lücken, Gipfeln und Gewichten gelten. Drittens entscheidet erst ein vollständiger Zeuge der Kanten samt Schluss oder das äquivalente Wortkriterium. Ist ein solcher Zeuge gegeben, folgen die übrigen Bedingungen automatisch. Besteht nur eine Projektion die Tests, bleibt ihre Hebung auf einen vollständigen Zeugen **OFFEN**.

Ein vollständiger Beweis der Unvereinbarkeit bräuchte eine Überdeckung aller zulässigen Wörter oder eine globale Unmöglichkeit des Kerns. Eine Existenzentscheidung in Gegenrichtung müsste mindestens einen ganzen primitiven Zeugen liefern. Beides liegt nicht vor. Weder der schmale Bereich noch beliebig große Exponenten werden durch die jeweils anderen Teilargumente stillschweigend entfernt.
