# Runde 12 – Falsifikationsprüfung des Extremwertsatzes

**Urteil zu J06: BEWIESEN.** Für jeden zusätzlichen primitiven positiven ganzzahligen Collatz-Zyklus gilt für das kleinste und größte **ungerade** Glied $M>2N$, sogar $M\ge2N+3$. Gegenstand der Prüfung sind [J06 und J07](COLLATZ_BEDINGUNGSKATALOG.md) und [V5, V6](COLLATZ_NEUE_HYPOTHETISCHE_BEDINGUNGEN.md). Die folgende Herleitung setzt keinen Statusvermerk und keine rechnerische Grenze voraus.

## 1. Vollständige Rekonstruktion

**1. Reduktion und Verschiedenheit.** Angenommen, eine zusätzliche primitive positive ganzzahlige Periode existiert. Eine reine Folge von Halbierungen kann nicht schließen. Auf jedes ungerade Glied folgt die positive gerade Zahl $3x+1$, danach erfolgen bis zum nächsten ungeraden Zustand genau $a=v_2(3x+1)\ge1$ Halbierungen. Die ungeraden Zustände $x_i$ erfüllen mit zyklischen Indizes
$$
2^{a_i}x_{i+1}=3x_i+1.
$$
Ein wiederholter Zustand vor dem ersten Schluss ergäbe durch Determinismus eine kürzere Periode. Die $k$ ungeraden Zustände sind also verschieden. Die Abbildung auf ihnen ist die zyklische Zeitverschiebung und damit bijektiv. Außerhalb dieser Menge wird keine Injektivität vorausgesetzt.

**2. Nichttrivialität.** Das Erreichen der Eins würde die bekannte Periode erzwingen. Folglich $N=\min x_i>1$. Bei $k=1$ würde $(2^a-3)N=1$ gelten. Beide Faktoren müssten positive ganze Zahlen gleich eins sein. Das ergibt nur $N=1,a=2$. Also $k>1$ und $M=\max x_i>N$. Die Rotation mit $x_0=N$ ist nur eine Indexwahl.

**3. Richtungen.** Für $x>1$ ist $(3x+1)/2>x$, aber $(3x+1)/4<x$. Genau der Exponent 1 gibt einen Anstieg. Jeder größere Exponent gibt einen Abstieg. Da ein nichtkonstanter Umlauf schließt, treten beide Richtungen auf. Insbesondere verlässt ein Anstieg das Minimum und ein Abstieg das Maximum.

**4. Anfang der Widerlegungsannahme.** Setze jetzt $M\le2N$. An **jeder** Stelle gilt
$$
2^{a_i}=(3x_i+1)/x_{i+1}\le(3M+1)/N\le6+1/N<8 .
$$
Daher sind die Exponenten genau aus $\{1,2\}$. Diese Einengung ist eine Folge der angenommenen Breite. Zuvor waren die Exponenten nach oben unbeschränkt.

**5. Trennung der Starts.** Wäre ein Abstiegsstart $x$ kleiner als ein Anstiegsstart $y$, so wäre
$$
\frac{U(y)}{U(x)}=2\frac{3y+1}{3x+1}>2 .
$$
Das Quotientenmaximum zweier Zustände beträgt höchstens $M/N\le2$. Daher liegen alle Anstiegsstarts unter allen Abstiegsstarts. Gleichheit zwischen verschiedenen Starts scheidet aus.

**6. Trennung der Ziele.** Jedes Anstiegsziel ist mindestens $(3N+1)/2$, jedes Abstiegsziel höchstens $(3M+1)/4$. Die Differenz dieser Grenzen beträgt $(6N+1-3M)/4\ge1/4>0$. Damit liegen alle Anstiegsziele **über** allen Abstiegszielen. Auch der formale Rand $M=2N$ wurde berücksichtigt.

**7. Rangpermutation (V5).** Nummeriere die Zustände nach ihrer Größe von 0 bis $k-1$. Sei $r$ die Anzahl der Anstiege und $d=k-r$ die der Abstiege. Beide sind positiv. Die ersten $r$ Ränge steigen, die letzten $d$ fallen. Die $r$ verschiedenen Anstiegsbilder müssen wegen Bijektivität und Schritt 6 gerade die höchsten $r$ Ränge besetzen. Innerhalb jeder Gruppe erhalten die streng wachsenden affinen Funktionen die Reihenfolge. Somit ist der Nachfolgerrang von Rang $j$
$$
\pi(j)=\begin{cases}j+d&0\le j<r,\\j-r&r\le j<k.\end{cases}
$$
Er ist also $j+d$ modulo $k$. Die Rangliste wird hier nicht als Zeitliste gelesen. Erst die Iteration von $\pi$ ergibt den zeitlichen Ablauf. Da alle Zustände auf einer Bahn liegen, muss $\gcd(k,d)=1$ gelten. Andernfalls bliebe der Rang modulo diesem gemeinsamen Teiler konstant.

**8. Fenstersummen.** Beim Übergang von $j$ zu $j+d\bmod k$ ist der Exponent genau eins plus dem Übertrag beim Überschreiten von $k-1$. Die Überträge in $l$ aufeinanderfolgenden Schritten summieren sich zu $\lfloor(j+ld)/k\rfloor$, da $0\le j<k$. Somit
$$
H(j,l)=l+\left\lfloor\frac{j+ld}{k}\right\rfloor .
$$
Für festes $l$ differieren die Summen um höchstens eins. Es gilt $A=\sum a_i=k+d$ und hier bereits $\gcd(A,k)=1$.

**9. Kontrolle des allgemeinen Hilfssatzes V6.** Auch ohne die letzte Teilerfremdheit lässt sich der Fall $g=\gcd(A,k)>1$ für ein derart ausgeglichenes primitives Wort ausschließen. Jede Länge $l$ hat die mittlere Fenstersumme $lA/k$, weil jeder Exponent $l$-mal gezählt wird. Für $l=k/g$ ist das Mittel ganzzahlig. Ganze Summen mit Spannweite höchstens eins müssen dann alle gleich sein. Benachbarte Fenster unterscheiden sich um $a_{i+l}-a_i$, also hätte das Wort die echte Verschiebungssymmetrie $l$.

Warum ist das unmöglich? Bei wiederholtem Wortblock wäre die Abbildung eines Blocks eine streng wachsende affine Funktion $F$. Aus $F(x)>x$ würden strikt wachsende Iterierte folgen, aus $F(x)<x$ strikt fallende. Wegen der Rückkehr gilt $F(x)=x$, im Widerspruch zur Verschiedenheit vor dem ersten Schluss. Damit ist die Wortprimitivität aus der Zustandsprimitivität hergeleitet. Schritt 9 prüft den zweiten Beweiszweig von V6. Für die Rangrotation reicht bereits Schritt 7.

**10. Rückkehrteiler jeder Rotation.** Für einen beliebigen zeitlichen Start seien $S_0=0$, $S_j=\sum_{i<j}a_i$ und $B_0=0$. Durch Multiplikation der jeweiligen Kante mit $2^{S_i}$ folgt induktiv
$$
2^{S_j}x_j=3^jx_0+B_j,\qquad
B_{j+1}=3B_j+2^{S_j},\qquad
B_k=\sum_{j=0}^{k-1}3^{k-1-j}2^{S_j}.
$$
Beim Schluss ist $D x_0=B_k$ mit $D=2^A-3^k$. Die Zähler sind positiv, also $D>0$. Der Start ist ganzzahlig, daher $D\mid B_k$ **für jede Rotation**. $D$ bleibt bei Rotation gleich. Ferner $\gcd(D,6)=1$, da $D$ ungerade ist und modulo 3 einer Zweierpotenz entspricht. Wegen $k\ge2$ ist $2^A>3^k\ge9$, also $A\ge4$. Modulo 8 ist $D\equiv-3^k\equiv5$ oder $7$. Daher $D>1$.

**11. Vergleich zweier Rotationen.** Wähle im teilerfremden Fall $1\le t<k$ mit $tA=mk+1$ für ein ganzes $m$. Die $k$ zeitlichen Fenstersummen $H_i$ der Länge $t$ liegen nach Schritt 8 höchstens eins auseinander und haben Mittel $m+1/k$. Genau eine ist $m+1$, alle übrigen sind $m$. Wähle einen Start mit $H_0=m$. Er muss nicht das Minimum sein. Vergleiche seine Präfixsummen mit denen der um $t$ Schritte verschobenen Rotation. Im periodisch fortgesetzten Wort gilt
$$
S'_j-S_j=(S_{j+t}-S_t)-S_j=H_j-H_0 .
$$
Für $0\le j<k$ ist die rechte Seite genau einmal 1, an einer Stelle $j_*\ne0$, und sonst 0. Die Zähler unterscheiden sich somit um
$$
B'_k-B_k=3^{k-1-j_*}(2^{S_{j_*}+1}-2^{S_{j_*}})
=3^{k-1-j_*}2^{S_{j_*}}.
$$

**12. Abschließender Widerspruch.** Nach Schritt 10 muss $D>1$ die Differenz teilen. Nach Schritt 11 besitzt sie nur die möglichen Primteiler 2 und 3, zu denen $D$ teilerfremd ist. Damit ist die gemeinsame Annahme aus binären Exponenten und beiden Rangtrennungen für eine solche Periode unmöglich (J07). Schritte 4–6 erzwangen sie aus $M\le2N$. Folglich $M>2N$ (J06). Am Maximum gilt wegen des Abstiegs $4\mid3M+1$, also $M\equiv1\bmod4$. Wegen $2N\equiv2\bmod4$ ist die positive Differenz mindestens 3.

## 2. Voraussetzungen je Schritt

Z bezeichnet die Ausgangsannahme und H die Gegenannahme $M\le2N$. „Ganz“ trennt ganze Zustände von der bloßen Ganzzahligkeit der Blocklängen. „Primitiv“ nennt die Stelle, an der Verschiedenheit oder Erstschluss benötigt wird. Übernommene Daten werden nicht als neue Voraussetzungen gezählt.

| Schritt | Benutzte Daten und Geltung | Ganz | Primitiv |
|---|---|---|---|
| 1 | Z, allgemeine Reduktion | Ja, Parität und Bewertung | Ja, Verschiedenheit |
| 2 | Z, eindeutige Fixpunktlösung | Ja, Faktorzerlegung | Erstschluss aus 1 |
| 3 | Alle nichtkonstanten Umläufe über 1 | Nur Exponenten ganz | Nein |
| 4 | Z + H, beidseitige Extremwerte | Nur Exponenten ganz | Nein |
| 5 | 3, 4 und H | Keine ganzzahligen Zustände nötig | Verschiedene Starts |
| 6 | 3, 4 und H | Nein | Nein |
| 7 | 1, 5, 6 und Monotonie je Klasse | Nur Ränge und Anzahlen | Ja, ein Umlauf |
| 8 | 7, binäres Wort | Nur diskrete Exponenten | Über 7 |
| 9 | Allgemeine Prüfung bei ausgeglichenen Fenstern und $g>1$ | Nur Wortdaten | Ja für Ausschluss einer Wortpotenz |
| 10 | Bereits unter Z für jede Rotation | Ja für $D\mid B_k$ | Nein für die Gleichung |
| 11 | 8 und Teilerfremdheit, rein kombinatorisch | Nur Wortdaten | Über 7 oder 9 |
| 12 | 10 und 11, dann Entlassung von H | Ja, außerdem für den Modul-4-Zusatz | Über 7 oder 9 |

## 3. Falsifikationsversuche

**Rationale Gegenprobe.** Für das Wort $(1,2,2)$ liefern die Zähler $23,37,29$ mit gemeinsamem Nenner 5 die positive affine Schleife. Nach Multiplikation mit dem Nenner lauten die drei Gleichungen $3\cdot23+5=2\cdot37$, $3\cdot37+5=4\cdot29$ und $3\cdot29+5=4\cdot23$. Das sind die Gleichungen der ursprünglichen Affinabbildung auf Brüchen. Alle drei gekürzten Zähler und der Nenner sind ungerade. $37/23<2$. Bei $D=5$ scheitert gerade $D\mid23$. Die Übertragung auf rationale Schleifen ist **WIDERLEGT**. Die Ganzzahligkeit in Schritt 10 ist unverzichtbar.

**Weitere Angriffe.** Eine Spiegelung oder nichtmonotone Zuordnung in Schritt 7 würde entweder die strikte Monotonie innerhalb einer Gruppe oder die vollständige Bildmenge verletzen. Ein angeblich beliebig großer Exponent unter H verletzt die exakte Kantenobergrenze in Schritt 4. In Schritt 11 wird keine neue Bahn mit frei gesetzten Exponenten angenommen. Beide Rotationen sind Ausschnitte derselben geschlossenen Bahn. Der Beweis setzt weder das Fehlen anderer Zyklen noch J06 selbst, T3, eine asymptotische Aussage oder einen verifizierten Startbereich voraus.

**Abschluss.** Der ursprüngliche Beweis V5/V6 ist unter den in J06 vorausgesetzten Modellbedingungen korrekt. Er schließt den Teilfall $M\le2N$ aus. Die Existenzfrage für $M>2N$ bleibt offen.
