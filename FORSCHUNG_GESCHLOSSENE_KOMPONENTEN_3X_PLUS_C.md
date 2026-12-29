# Geschlossene Komponenten von $3x+c$ und die Rolle der Eins

14. Dezember 2026 · Anschluss an die [Synthese zu Eins und Halbierungen](FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md)

Für positives ungerades $c$ sei $C_c(x)=3x+c$ bei ungeradem $x$ und $C_c(x)=x/2$ sonst. Eine Periode wird einmal gezählt, unabhängig vom Startpunkt. Wir unterscheiden einen Zyklus von seinem Einzugsgebiet, das auch nichtperiodische Vorgänger enthält.

## 1. BEWIESEN – Endliche Mengen und Zyklen

Für eine nichtleere endliche Menge $S$ mit $C_c(S)=S$ ist die Einschränkung surjektiv und damit bijektiv. Die Menge zerfällt in disjunkte Zyklen. Umgekehrt ist jede endliche Vereinigung von Zyklen eine solche Menge. Bereits $C_c(S)\subseteq S$ garantiert mindestens einen enthaltenen Zyklus, da auf jeder Bahn innerhalb von $S$ ein Wert wiederkehren muss.

Für $c=1$ sind daher äquivalent

* Jede nichtleere endliche Menge mit $C_1(S)=S$ enthält die Eins.
* Jede nichtleere endliche vorwärts abgeschlossene Menge enthält die Eins.
* Der einzige positive Zyklus ist $\{1,2,4\}$.

Für den Rückschluss wählt man einen eventuell vorhandenen anderen Zyklus allein als $S$. Bei Gleichheit wäre sogar jede solche nichtleere Menge genau $\{1,2,4\}$, sofern der Zyklenausschluss gilt. Über unbeschränkte Bahnen folgt daraus nichts.

## 2. BEWIESEN – Der gemeinsame Teiler eines Zyklus

Sei $Z$ ein einzelner Zyklus und $d=\gcd\{x:x\in Z\}$. Dann gilt

$$
\boxed{d\mid c,\qquad \gcd(x,c)=d\quad\text{für jedes }x\in Z.}
$$

**Beweis.** Der Zyklus enthält einen ungeraden Wert $u$, da reine Halbierung strikt abnimmt. Damit teilt $d$ auch $(3u+c)-3u=c$. Umgekehrt teilt jeder Teiler von $x$ und $c$ sämtliche Nachfolger. Bei Halbierung bleibt er erhalten, weil $c$ ungerade ist. Vom Punkt $x$ aus durchläuft man den ganzen Zyklus. Somit teilt $\gcd(x,c)$ den Wert $d$ und umgekehrt. Bei einer Vereinigung mehrerer Zyklen gilt diese punktweise Aussage nur je Zyklus.

Da $d$ ungerade ist, bleibt beim Teilen durch $d$ die Parität erhalten. Aus

$$
C_c(dy)=d\,C_{c/d}(y)
$$

folgt eine eindeutige Zerlegung in Skalierungsfaktor $d$ und einen Zyklus mit ggT 1 für den Parameter $q=c/d$. Jeder Wert dieses verkleinerten Zyklus ist teilerfremd zu $q$. Es gilt $3\nmid q$, denn andernfalls wäre jeder ungerade Schritt sofort durch 3 teilbar.

Ist $3\nmid c$, dann ist $\gcd(x,c)$ sogar auf der gesamten Bahn konstant. Es gilt $\gcd(3x+c,c)=\gcd(3x,c)=\gcd(x,c)$ und die Halbierung ändert den ggT nicht.

**Folge.** Für $c=5$ bilden die Vielfachen von 5 eine exakt um den Faktor 5 vergrößerte Kopie der gewöhnlichen Collatz-Dynamik. Ein weiterer Zyklus in dieser Klasse wäre äquivalent zu einem weiteren positiven Collatz-Zyklus. Bei $c=1$ hat jeder Zyklus ggT 1. Diese Aussage verhindert keine zwei Zyklen mit demselben ggT.

## 3. BEWIESEN – Der kleinste additive Parameter eines Operationswortes

Sei $w=(a_0,\ldots,a_{k-1})$ ein primitives Wort positiver Exponenten. Setze $S_j=\sum_{i<j}a_i$, $A=S_k$, $D=2^A-3^k$ und $B=\sum_{j<k}3^{k-1-j}2^{S_j}$. Für $D\le0$ gibt es keinen positiven Fixpunkt. Für $D>0$ definiere

$$
g=\gcd(D,B),\qquad q(w)=D/g.
$$

Dann gilt für jedes positive ungerade $c$

$$
\boxed{w\text{ realisiert einen ganzzahligen Zyklus für }C_c
\quad\Longleftrightarrow\quad q(w)\mid c.}
$$

Bei Realisierung ist der ggT des gesamten Zyklus genau $c/q(w)$.

**Beweis.** Iteration ergibt $2^Ax_k=3^kx_0+cB$. Bei Schluss muss $x_0=c(B/g)/q(w)$ ganzzahlig sein. Die beiden Faktoren $B/g$ und $q(w)$ sind teilerfremd. Das beweist die Notwendigkeit.

Für die Rotationszähler $B^{(i)}$ gilt $3B^{(i)}+D=2^{a_i}B^{(i+1)}$ durch Verschieben der Summe. Wegen $\gcd(D,6)=1$ ist $g$ rotationsunabhängig. Ist $c=dq(w)$, so sind die Werte $x_i=dB^{(i)}/g$ positiv und ungerade. Die Rotationsgleichung ergibt $3x_i+c=2^{a_i}x_{i+1}$. Die Bewertungen sind exakt, und die Primitivität schließt eine kürzere Periode aus. Aus $\gcd(x_i,c)=d$ folgt mit § 2 die Behauptung über den ggT. Diese Rechnung verbindet die [Rotationsanalyse](FORSCHUNG_BRUCHREKONSTRUKTION_COLLATZ.md) mit der abgeschlossenen Menge.

**Folge für die relativen Beiträge.** Für $f_c(x)=c/(3x+c)$ gilt $f_c(dy)=f_{c/d}(y)$. Die Skalierung ändert keinen relativen Beitrag. Bei $q(w)=1$ sind alle gekürzten Beiträge Einheitsbrüche für den normalisierten Zyklus. Allgemein ist $\gcd(q,3y+q)=1$ wegen $\gcd(y,q)=1$ und $3\nmid q$. Der gekürzte Zähler jedes Beitrags ist daher exakt $q(w)$. Das ergibt eine direkt an der Bruchstruktur ablesbare Kennzahl des Zyklus.

## 4. BEWIESEN – Vier Zyklen für denselben Parameter 5

Die folgenden vollständigen Perioden wurden Schritt für Schritt geprüft. Die letzte Zahl jeder Zeile führt zum ersten Wert zurück.

| Werte des Zyklus | Wort ab Minimum | $D$ | $B$ | $q(w)$ | ggT |
|---|---|---:|---:|---:|---:|
| $1,8,4,2$ | $(3)$ | 5 | 1 | 5 | 1 |
| $5,20,10$ | $(2)$ | 1 | 1 | 1 | 5 |
| $19,62,31,98,49,152,76,38$ | $(1,1,3)$ | 5 | 19 | 5 | 1 |
| $23,74,37,116,58,29,92,46$ | $(1,2,2)$ | 5 | 23 | 5 | 1 |

Damit sind mindestens vier Zyklen belegt. Für $k=3,A=5$ sind die letzten beiden sogar vollständig, da alle Zerlegungen von 5 in drei positive Teile bis auf Rotation diese beiden Wörter ergeben. Die rationalen Fixpunkte bei $c=1$ sind $19/5$ und $23/5$. Der Faktor 5 beseitigt bei beiden exakt den gekürzten Nenner. Die Fixpunkte sind dann ganzzahlig, obwohl kein einzelner Block die Minima 19 oder 23 fixiert.

**WIDERLEGT.** Die Vermutung, zwei getrennte Zyklen müssten sich durch ihren ggT mit dem additiven Parameter unterscheiden, scheitert an 19 und 23. Selbst identische Werte von $k,A,D,q$ und ggT genügen nicht zur Identifikation eines Zyklus.

**BEWIESEN – Ganze Familien.** Für jedes positive ungerade Vielfache von 5 existieren mindestens vier Zyklen durch Skalierung der Tabelle. Allgemeiner realisiert $c=D>0$ jedes primitive Wort derselben Länge $k$ und Summe $A$. Denn $q(w)\mid D$. Verschiedene Wörter bis auf Rotation liefern verschiedene Zyklen, da eine echte Periode ihre Bewertungen eindeutig bestimmt. Für $c=1$ müssen dagegen sämtliche Faktoren von $D$ bereits im jeweiligen $B$ stecken.

## 5. OFFEN – Die eigentliche Abkopplungsfrage

Für $c=1$ ist $(2^a-3)N=1$ nur bei $(N,a)=(1,2)$ möglich. Ein neuer Zyklus müsste einen zusammengesetzten Fixpunkt mit $q(w)=1$ besitzen. Die präzise offene Behauptung lautet

$$
\boxed{q(w)>1\quad\text{für jedes primitive Wort mit } k>1,\ D>0.}
$$

Eine gesonderte Minimumsbedingung ist in dieser Form entbehrlich. Bei $q(w)=1$ liefert § 3 bereits eine echte positive Periode. Enthielte sie 1, wäre ihr primitives Wort $(2)$. Andernfalls liegt ihr kleinstes Element automatisch über 1. Die Mindestrotation ist damit eine Folgerung der Konstruktion.

Der Vergleich erklärt die unterschiedliche Rolle der beiden Einsen. Das Minimum 5 ist bei $c=5$ die skalierte Eins der gewöhnlichen Dynamik. Das Minimum 1 gehört bei $c=5$ zur selben ggT-Klasse wie die längeren Perioden ab 19 und 23. Ein weiteres Minimum für $c=1$ müsste in derselben Klasse wie die bekannte Eins auftreten. Die Klassenzerlegung allein entscheidet dessen Existenz nicht.
