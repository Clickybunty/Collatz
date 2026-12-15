# Runde 21 · Perioden, Zeit und Rückkehr über 2N

## Die zulässige Bilanz einer zusätzlichen Periode

N und M sind die ungeraden Extrema. Bei erster U-Periodenlänge $k>1$ sei $A=A_k$. Die aus [Runde 20](COLLATZ_ABSTAND_ZU_2N_RUNDE_20.md) übernommene gewöhnliche Periode hat Länge $k+A$. Die logarithmische Schließung ergibt
$$
A=k\alpha+\sum_{i<k}c(x_i),\qquad
\log_2(3+1/M)<A/k<\log_2(3+1/N)<2,
$$
mit $\alpha=\log_2 3$ und $c(x)=\log_2(1+1/(3x))$. Die strikten Mittelwertschranken folgen aus nichtkonstanten Zuständen und strikter Monotonie. Unterhalb von 2 ist $2k-A$ eine positive ganze Zahl, also
$$
1\le 2k-A < k(2-\alpha),\qquad
h_1=2k-A+\sum_{r\ge3}(r-2)h_r .
$$
Hier zählt $h_r$ die Exponenten der Tiefe r. Im engen Binärbereich $4M<9N+5$ erzwingt die obere Schrittgrenze $2^{a_i}N\le3M+1<8N$ mit der dort bewiesenen Mindestgröße die Tiefen 1 und 2. Dann $h_1=2k-A$ und $h_2=A-k$. Wiederholte Anstiege ab dem Minimum erfordern $N\equiv-1\bmod2^{j+1}$ für j aufeinanderfolgende Einsen. Zwei aufeinanderfolgende Einsen irgendwo ergäben einen Zustand mindestens $(9N+5)/4$, im engen Gebiet also unmöglich. Die letzten Schritte zum Minimum erfordern $a_{k-1}\ge2$ und $2^{a_{k-1}}N\equiv1\bmod3$. Bei Nähe zur Grenze ist die Reihenfolge damit bereits eingeschränkt.

Für den Fixpunkt $x=1$ ist $3x+1=4=2^2x$. Die gewöhnliche Folge durchläuft $1,4,2,1$. Eine Multiplikation mit Addition und zwei Halbierungen liefern $\alpha-2+\log_2(4/3)=0$. Es gibt keinen Zustand 3 in dieser Periode. Für $x>1$ ist $c(x)$ kleiner. Das schließt jede weitere Periode mit Mittel 2 aus, aber lässt das offene Intervall oberhalb von $\alpha$ bestehen.

## Wie selten ist eine erlaubte Maske?

Alle positiven Kompositionen von A der Länge k haben dasselbe Startgewicht $2^{-A}$. Die Zahl primitiver markierter Wörter ist
$$
P(k,A)=\sum_{d\mid\gcd(k,A)}\mu(d)\binom{A/d-1}{k/d-1}.
$$
Das folgt durch Zerlegung nach der Wiederholungszahl und Möbius-Inversion. Im Fall eines periodisch wiederholten kürzeren Wortes hat die affine Abbildung der kürzeren Strecke als positive affine Abbildung keinen echten Zyklus größerer Länge. Deshalb erfordert eine erste Periode ein primitives Wort. Die k Rotationen eines primitiven Wortes sind verschieden und haben daher gemeinsam Gewicht $k2^{-A}$ als offene Startmasken. Auf einer tatsächlichen Periode sind dieselben k Rotationen unter gleichförmiger Wahl der Stelle die gesamte Verteilung. Ein gezogener k-Block hat dort immer Summe A und Varianz null, gegenüber $2k$ im Startgesetz. Bei kürzeren Fenstern der Länge l ist die mittlere Summe $lA/k$ nach `windowBalance`. Überlappungen verhindern eine unabhängige Neuziehung.

Im binären Bereich ohne benachbarte Einsen ist bei $p=h_1>0$ die Zahl markierter zyklischer Wörter höchstens
$$
\frac{k}{p}\binom{k-p-1}{p-1}
$$
für $2p\le k$, andernfalls null. Markiere eine der p Einsen und verteile $k-p$ Zweien in p positive Lücken. Die Zahl ist vor der Primitivitäts- und Schließungsprüfung exakt. Multiplizieren mit $2^{-A}$ gibt eine obere Dichte der zugehörigen offenen Wörter. Die zusätzliche innere Bedingung $243M+557<512N$ erzwingt nach `innerGrid` außerdem $N\equiv40786939\bmod63700992$ und $M-2N\equiv101362347\bmod127401984$. Die Zweieranteile sind mit der tatsächlichen Startklasse zu schneiden, die Dreieranteile mittels chinesischem Restsatz. Eine Multiplikation der Dichten zweier überlappender Zweierklassen wäre falsch.

## Exakter Treffer

Bei Start N gilt $d_t=C^t(N)-2N$. `offsetStep` trennt die Paritätszweige. `clockNext` liest Blockzeiten $\tau_i=i+S_i$. Für die angenommene erste Periode beweist `hitUnique`
$$
0\le t<k+A\ \Longrightarrow\ (d_t=0\iff t=k+A-1).
$$
Zum Treffer werden k ungerade Schritte und $A-1$ Halbierungen verbraucht. Im letzten Block muss genau eine Halbierung übrig und der ungerade Endwert N sein. Der Vorläufer y erfüllt $3y+1=2^{a_{k-1}}N$, die letzte gewöhnliche Strecke enthält $4N,2N,N$. Daraus folgen für die Trefferzeit die obigen offenen Grenzen für A, jeweils um $k-1$ verschoben.

Für vorgelegte positive Exponenten und ungerades N sichert eine realisierte Startklasse vorerst nur einen ungeraden Endwert z. Nach `timedMask` wird $2z$ zur richtigen Zeit getroffen. Damit $z=N$ gilt, braucht es bei $D=2^A-3^k$ den vollen Zähler $B=DN$. Für ein primitives Wort mit $D>0$ ist $D\mid B$ nach G03 genau die Existenzbedingung. Die Rotation zum Minimum ist gesondert vorzunehmen. Bei der tatsächlichen Maske ist $B-DN=2^A(z-N)$ durch $2^{A+1}$ teilbar. `Word.maskClearance` nutzt diese Lücke.

**OFFEN.** $q=D/\gcd(D,B)>1$ würde die ganzzahlige Schließung verhindern. `Word.residueJump` und `Word.localJump` aus den Runden 19 und 20 lokalisieren einen positiven Abrundungsfehler unter den jeweiligen Hypothesen. Die Startdichte einer Maske bleibt positiv unabhängig von q. Die Wiederholungen einer hypothetischen Periode haben als Anfangswörter Dichte $2^{-jA}$ nach j Wiederholungen. Ihr Schnitt kann den ganzzahligen Fixpunkt enthalten, obwohl seine Dichte null ist. Selbst der bekannte Fixpunkt belegt dieses Prinzip. Die logarithmische Wippe liefert keinen Widerspruch an der geforderten Nullstelle.
