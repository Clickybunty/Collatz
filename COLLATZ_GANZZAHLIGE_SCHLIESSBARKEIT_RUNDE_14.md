# Runde 14 · Wann schließt eine offene Bahn ganzzahlig?

[Ergebnisse für Zustandshöhen und Familien](COLLATZ_SYNERGIEN_RUNDE_14.md) · [Katalog](COLLATZ_BEDINGUNGSKATALOG.md) · [Gemeinsames Modell aus Runde 13](COLLATZ_GESAMTVERTRAEGLICHKEIT_RUNDE_13.md)

**OFFEN** bleibt die Existenz eines weiteren positiven ganzzahligen Zyklus. Wir trennen die Entscheidung für ein gegebenes Wort von der Existenz irgendeines solchen Wortes. Die folgenden Resultate setzen keine numerische Verifikationsgrenze voraus.

## Drei Modelle und ein gemeinsamer Maßstab

**P** ist ein echter endlicher Abschnitt, **R** die positive rationale affine Schleife eines primitiven Wortes $w=(a_0,\dots,a_{k-1})$ positiver Exponenten mit $k>1$ und $D=2^A-3^k>0$, **Z** der ganzzahlige Spezialfall. In R sind $x_i$ die rationalen Zustände, $N,M$ ihre ungeraden Extremwerte im Sinn der beschleunigten Darstellung. Größenargumente über Anstieg und Abstieg verwenden ausdrücklich $N>1$. Wir schreiben $\operatorname{den}$ für den positiven gekürzten Nenner.

Nach 00, 02 und G03 gilt für die Rotationszähler $B^{(i)}$ und den ursprünglichen Zähler $B=B^{(0)}$
$$
 x_i=B^{(i)}/D=z_i/q,\qquad q=D/\gcd(D,B).
$$
Denn $2^{a_i}B^{(i+1)}=3B^{(i)}+D$ und $D$ ist zu 6 teilerfremd. Somit haben alle Rotationszähler denselben ggT mit D. Die $z_i$ sind ungerade und zu q teilerfremd. Die affine Gleichung hat daher genau die vorgegebene Zweierbewertung auch als rationale Gleichung. Gleiche Zustände würden gleiche Zukunft und eine echte Wortrotation erzwingen. Genau bei $q=1$ liegt Z vor, die Eins scheidet wegen Primitivität und F02 aus. Die $z_i$ dienen nur dem Rechnen mit gemeinsamen Nennern.

## R01 · Offene Wiederholung und fixer Start

**BEWIESEN · Äquivalenz für P und R.** Für einen festen positiven ungeraden ganzzahligen Start $n$ und $m\ge1$ sind genau dann die ersten $mk$ Exponenten $m$ Kopien von w, wenn
$$
 qn-z_0=2^{mA+1}t,\qquad t\in\mathbb Z.
$$
Der echte Endwert $n_{mk}$ erfüllt dann
$$
 qn_{mk}-z_0=2\cdot3^{mk}t,\qquad
 n_{mk}-n=-2(2^{mA}-3^{mk})t/q.
$$

**Beweis.** Die Differenz zweier affiner Durchläufe wird pro Kopie mit $3^k/2^A$ multipliziert. Bei echtem Abschnitt ist $qn_{mk}-z_0$ gerade, woraus die Teilbarkeit links folgt. Umgekehrt unterscheidet sich nach jedem Präfix mit Länge j und Halbierungssumme H der mit q multiplizierte formale Wert vom entsprechenden ungeraden $z_{j\bmod k}$ um $3^j2^{mA+1-H}t$. Alle formalen Werte sind also ungerade nach Multiplikation mit q. Da sie aus n nur Zweierpotenzen als Nenner haben können und q ungerade ist, sind sie ungerade ganze Zahlen. Dies beweist die exakten Bewertungen und beide Formeln.

**Konsequenz.** Für jedes m gibt es unendlich viele passende positive Starts, da q modulo $2^{mA+1}$ invertierbar ist. Ein und derselbe Start trägt alle Wiederholungen genau bei $qn=z_0$. Bei $q>1$ hat jeder passende Start Abstand mindestens $2^{mA+1}/q$ vom rationalen Fixpunkt. Für ganzzahlige offene Starts liefert bereits eine Wiederholung mit $|qn-z_0|<2^{mA+1}$ die exakte Schließung.

**Gegenprüfung.** Das Existenzzeichen für n darf nicht vor den Allquantor für m gezogen werden. Auch wenn $q=1$ ist, schließen andere Starts derselben Präfixklasse nach diesen m Kopien nicht zum Start.

## R02 · Welchen Anteil des Nenners sieht ein Abstand?

**BEWIESEN · Identität in R.** Verbinde zwei Stellen durch l Schritte mit Halbierungssumme H. Dann
$$
 \operatorname{den}(x_{i+l}-x_i)=
 q/\gcd(q,2^H-3^l).
$$
Für eine nichtleere Auswahl von Verbindungen hat das kgV der Abstandnenner denselben Ausdruck mit dem ggT aller zugehörigen Potenzdifferenzen anstelle der einzelnen Differenz.

**Beweis.** Nach 02 gilt $2^H(z_{i+l}-z_i)=(3^l-2^H)z_i+qB_{\rm Stück}$. Sowohl 2 als auch $z_i$ sind Einheiten modulo q. Daher ist der beim Kürzen verlorene Faktor genau der angegebene ggT. Das kgV folgt durch Betrachtung der Primzahlbewertungen. Insbesondere erkennt eine Verbindung mit $\gcd(D,2^H-3^l)=1$ den vollen Nenner. Ist ihr Abstand ganzzahlig, schließt das ganze Wort ganzzahlig.

**Gegenprüfung.** Bei $a=1$ ist dies [Runde 7, §4](FORSCHUNG_GLOBALE_ZYKLUSDIFFERENZEN.md), bei $a=2$ ebenfalls voller Nenner. Bei größeren Exponenten muss der Kürzungsfaktor geprüft werden. **WIDERLEGT** ist der Schluss von einem beliebigen ganzzahligen Abstand auf ganze Zustände. Für einen Schritt mit Exponent 3 verschwindet in R02 der Faktor 5. Um diesen Fall gezielt zu prüfen, setze davor zwei Einsen. Das primitive Wort $(1,1,3)$ hat $D=5$ und $B=9+6+4=19$. Die rationalen Zustände $19/5,31/5,49/5$ erfüllen die drei affinen Gleichungen. Der letzte Abstand beträgt $6$, obwohl $q=5$. Dies ist ausschließlich ein Gegenbeispiel zur Umkehrung in R.

## R03 · Ein vollständiger Nennertest an Anstiegsstarts

**BEWIESEN · R mit $N\ge7$, insbesondere Z.** Zerlege das Wort an sämtlichen Einsen in Blöcke von einem Anstiegsstart bis unmittelbar vor den nächsten. Sei $m_1$ die Zahl der Blöcke $(1)$, $m_2$ die der Blöcke $(1,2)$. Dann
$$
 2m_1+m_2\ge v:=5k-3A>0.
$$
An mindestens $\lceil v/2\rceil$ solchen Verbindungen zwischen aufeinanderfolgenden Anstiegsstarts trägt der Abstand den vollen Nenner q.

**Beweis.** G01 folgt durch Teleskopieren auch in R. Wegen $(3+1/7)^3<32$ ist $v>0$. Es gibt Anstiege, da bei $N>1$ ein reiner Abstieg nicht schließt. Ein Block mit Länge l und Summe H trägt $5l-3H$ zu v bei. Die beiden genannten Typen liefern 2 und 1. Bei $l=2$ mit zweitem Exponenten mindestens 3 ist der Beitrag negativ. Bei $l\ge3$ ist $H\ge2l-1$ und der Beitrag höchstens $3-l$. Damit folgt die Zählung. Beide Typen haben $|2^H-3^l|=1$, also greift R02. Ein einziger Anstiegsstart wäre unmöglich, weil sein einziger Block dann einer dieser Typen sein müsste und beide $D<0$ haben.

**Gegenprüfung.** Eine Verbindung $(1,2)$ zum nächsten Anstiegsstart belegt das Teilwort $(1,2,1)$. Der zweite Start muss noch nicht selbst mit einer Zwei fortfahren. Insbesondere wird T3 nicht als universeller Extremweg benutzt.

## R04 · Wiederholte Paare reichen bei binären Wörtern

**BEWIESEN · R mit ausschließlich 1 und 2, beiden Symbolen und $k>4$.** Nimm für jedes mehrfach auftretende geordnete Paar die Abstände zwischen seinen Startstellen in der rationalen Schleife. Das kgV ihrer gekürzten Nenner ist q. Es genügen höchstens zwei ausgewählte Abstände. Daher ist Ganzzahligkeit aller dieser Abstände äquivalent zu Z.

**Beweis.** Kommt ein Dreierlauf gleicher Symbole vor, starten an zwei aufeinanderfolgenden Stellen identische Paare. R02 für den verbindenden Schritt liefert q. Sonst haben alle maximalen Läufe Länge eins oder zwei. Hätte jedes Symbol seine feste Lauflänge, wäre das Wort eine Wiederholung eines Blocks der Länge höchstens vier. Das verbieten Primitivität und $k>4$.

Wähle deshalb ein Symbol a mit beiden Lauflängen und nenne das andere b. Vor beiden Läufen startet das Paar $(b,a)$. Nenne die beiden ersten a-Zustände $X,Y$, wobei X den kurzen und Y den langen Lauf beginnt. Nach dem ersten Schritt ab Y stehe $Y'$. Dann starten bei X und $Y'$ die gleichen Paare $(a,b)$. Der Abstand $X-Y$ besitzt denselben Nenner wie der Abstand der beiden vorangehenden b-Stellen, weil der gemeinsame Schritt mit $3/2^b$ skaliert und die Nenner q teilen, also zu 6 teilerfremd sind. Der zweite gewählte Abstand ist $X-Y'$. Ihre Differenz ist $Y'-Y$ mit vollem Nenner q nach R02. Der Nenner einer Differenz teilt das kgV der beiden Nenner. Umgekehrt teilen beide q.

**Gegenprüfung.** Das Argument benutzt zwei konkrete Laufgrenzen und braucht kein freies Zusammensetzen von Zuständen. Für mehrere Primfaktoren kann das kgV als logischer Test nötig sein, aus dem Argument folgt keine garantierte einzelne volle Messung im zweiten Fall. Für größere Alphabete ist das jeweils andere Symbol nicht eindeutig.

## R05 · Wiederholung am selben Rangschnitt

**BEWIESEN · R mit $N\ge7$.** Für einen Schnitt nach dem h-ten sortierten Wert seien $c_h$ aufsteigende Querungen gegeben. Mit r Anstiegen, s Anstiegsphasen und $E=\sum(a_i-2)_+$ gibt es mindestens
$$
 \max\{0,\ v-3(r-s)-E-2(r-c_h)\}
$$
gerichtete Verbindungen zwischen aufeinanderfolgenden Anstiegsstarts, bei denen beide Starts das Paar $(1,2)$ tragen, beide Anstiege diesen Schnitt queren und der Startabstand den vollen Nenner q besitzt.

**Beweis.** In R03 ist $m_1=r-s$. Von den mindestens $v-2(r-s)$ Verbindungen des Typs $(1,2)$ entfallen höchstens $2(r-c_h)$ wegen eines nicht querenden Randstarts, denn jeder Anstiegsstart ist genau einmal Anfang und Ende einer Verbindung. Der erste Start hat das richtige Paar. Beim zweiten können höchstens $r-s$ Fälle an einer weiteren Eins und höchstens E an einem Exponenten größer als zwei scheitern. Die verbleibenden Verbindungen erfüllen R02. Mehrfachabzüge schwächen lediglich die Untergrenze.

**Schärfer im engen Bereich $4M<9N+5$.** Hier gilt $3M+1<8N$ wegen $N\ge7$. Daher sind alle Exponenten höchstens zwei. Zwei Anstiege in Folge würden $M\ge(9N+5)/4$ erzwingen. Alle r Anstiege starten somit mit $(1,2)$. Der größte Anstiegsstart $(2M-1)/3$ liegt strikt unter dem kleinsten Anstiegsziel $(3N+1)/2$. Der Schnitt unmittelbar nach dem größten Start hat also $c_h=r=s$ und ist maximal belegt. Dort gibt es mindestens $v>0$ solche Verbindungen. Bei Z liefert Q08 sogar genau v Blöcke der Länge zwei.

Für eine solche Verbindung von x nach y gilt $y=(9x+5)/8$ und $y-x=(x+5)/8$. Aus R02 folgt
$$
 q=1\quad\Longleftrightarrow\quad y-x\in\mathbb Z.
$$
Damit ist in dieser Lage die Frage aus Runde 13 nach identischen Paaren an einer maximal belegten Schwelle positiv beantwortet. Der Abstand identifiziert die Schließbarkeit. Seine Ganzzahligkeit wird damit noch nicht erzwungen.

**Gegenprüfung.** Hohe Belegung allein garantiert keinen positiven Wert der allgemeinen unteren Schranke. Außerhalb des engen Falls darf weder $c_h=r$ noch die Verteilung aus Q08 vorausgesetzt werden. Die Aussage über rationale Schleifen ist konditional und behauptet keine Existenz in der engen Lage.
