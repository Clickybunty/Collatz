# Überdeckung · Eine unendliche Wortklasse mit wirkungslosem Fünferrest

**Stufen 2, 4 und 5 relativ zu den nachstehend definierten Klassen. Kein Nachweis der Stufe 3.** Der wichtigste Unterschied zur K4-Kontrolle ist ein innerer Nachweis bei vollständiger Identität der gesamten Wortabbildung modulo 5. Der Nachweis nutzt keine gerichteten Endreste des Umlaufs.

## Allgemeiner Schnitt eines langen Anstiegs

Seien $1^{2r}$ innere Tiefen ab u mit $u+2r<k$, $r>0$. Setze $D=2^r,\ A=3^r$ und
$$X=x_u+1,\quad Y=x_{u+r}+1,\quad Z=x_{u+2r}+1.$$
Exakte Schritte liefern $DY=AX,\ DZ=AY$. Behalte aus den beiden Randprojektionen nur $D\mid X,\ A\mid Z$. Diese folgen durch Teilerfremdheit, ohne den anderen Halbweg einzusetzen. Im gelockerten Modell gelte in jeder Hälfte ein innerhalb der Hälfte konstanter Fehler. Aus $2(x'+1)=3(x+1)+e$ folgt durch Induktion
$$DY=AX+(A-D)e_1,\qquad DZ=AY+(A-D)e_2.$$
Bei gemeinsamer Komponente gilt $e_1=e_2$ und damit
$$(A+D)Y=AX+DZ,\qquad AD\mid Y.$$
Die rechte Seite ist durch AD teilbar, und jeder Primteiler von AD teilt genau einen der teilerfremden Werte A,D, somit nicht ihre Summe. Bei geradem Y erhält man hieraus allein keinen zusätzlichen Zweierfaktor. Die Kante über die Halbgrenze bewirkt genau den Übergang von zwei Komponenten zu einer. Für ganzzahlige Zustände und $0<Y<AD$ scheitert selbst ein reeller gemeinsamer Fehler. [ascentCut und ascentImpossible](formal/lean/CollatzFormal/Inner.lean) prüfen die ganzzahlige Version mit expliziter Bézout-Annahme.

**Gegenzeugen für das Teilmodell.** Verwende als Hintergrund positive gerade X,Y,Z mit $N+1\le X<Y<Z$ auf der gemeinsamen Bahn, $Y<AD$, die beiden Randteilbarkeiten und je Hälfte die affine Fehlergleichung. Im getrennten Modell gilt die jeweilige Ordnung nur am vorhandenen Paar. Für $D>6,\ A>3D,\ N+1\le2D$ sind links $(2D,2A)$ und rechts $(6D,6A)$ exakt. Mit gemeinsamem Y und getrennten Fehlern funktioniert
$$(X,Y,Z)=(6D,4A+2D,6A),\qquad (e_1,e_2)=(-2D,-4A).$$
Lean splitErrors prüft die Gleichungen. Innerhalb der Hälften ergeben sich sogar gerade verschobene Zustände $4\cdot2^{r-i}3^i+2D$ bzw. $2\cdot2^{r-i}3^i+4A$ für $0\le i\le r$. Nach Rückverschiebung sind sie ungerade und streng wachsend. Diese M2s-Zeugen erfüllen nicht die positiven Offsetbedingungen exakter Schritte. Die erste Hälfte kann mit einem konstanten Fehler verlaufen, weil das Modell ihre volle Rekursion ausdrücklich gelockert hat. Die echten Zeugen beider M1-Hälften benötigen verschiedene Y. Die Obergrenze für Y wird in allen drei Modellen identisch als notwendige Folge der exakten Dynamik vorgegeben. Die feinere Obergrenze für X wird nur zur Herleitung benutzt und in allen drei Projektionen fallengelassen. Kein Zeuge für ein vollständiges Anfangsstück wird behauptet.

## Vollständige Klasse

Allgemeiner reicht $1<\rho=2^{S_k}/3^k$, $\rho\ge2$ und $2^u k+1<4^r$. Denn ein Zyklusminimum N hätte $\rho\le(1+1/(3N))^k$. Für $N\ge k$ liefert die binomische Entwicklung mit $\binom kj\le k^j$ höchstens $\sum_{j=0}^k3^{-j}<3/2$. Also $N<k$. Aus $x_{i+1}\le2x_i$ folgt $X\le2^uN+1<D^2$, und der erste exakte Halbweg erzwingt $Y=AX/D<AD$. Damit sind **alle** Wörter mit dieser inneren Anstiegslage am Minimum ausgeschlossen. Der Schluss gilt sogar ohne die für die M1-Zeugen verwendeten Zusatzgrößen. Für $\rho$ knapp über 1 kann stattdessen jede unabhängig bewiesene Schranke $X<D^2$ eingesetzt werden. Die Aufnahme der halben exakten Transportgleichung für eine äußere Höhe bedeutet keine vollständige Schließung.

**Redundanzprüfung.** Schon die ganze exakte Einsenfolge zwingt $D^2\mid X$ (sogar $2D^2\mid X$ bei ungeradem Endzustand). Deshalb erfasst der bisherige Anstiegstest diese Wortklasse. Ebenso würde direkte gemeinsame Prüfung beider exakter Halbwege genügen. Die übertragbare Aussage ist stärker bezüglich der zugelassenen Fehler und schwächer bezüglich der tatsächlichen Zyklusdynamik. Die abgeschwächte Bedingung $AD\mid Y$ ist auch die Kombination der exakten einseitigen Projektionen $A\mid Y,\ D\mid Y$. Es liegt keine neue Hürde für fehlerfreie Anstiege vor.

## Explizite unendliche Familie

Für ungerades $r\ge201$ verwende
$$W_r=(12)^4\,1^{2r}\,2^4\,(113)^{5s},$$
wobei $2^4$ hier vier Symbole 2 meint. s ist die kleinste nichtnegative ganze Zahl mit
$$\rho=(8/9)^4(2/3)^{2r}(4/3)^4(32/27)^{5s}\ge2.$$
Sie existiert, ist positiv und höchstens $2r$, da $(4/9)(32/27)^{10}>2$ und $(8/9)^4(4/3)^4>1$. Es folgt $k=12+2r+15s<100r$ und $256k+1<4^r$ sowie $k<2^r$ durch Vergleich bei 201 und Induktion. Der einzige längste Einsenlauf garantiert Primitivität. Die Zahl der lokalen Minima wächst mit s, das wegen des exponentiellen Faktors $(2/3)^{2r}$ unbeschränkt wächst. Die Bilanz erlaubt die positive rationale Schleife.

**Schnittlage prüfen.** Die angenommene Rotation am Anfang des geschriebenen Worts muss auch wirklich die minimale sein. Am Ende des ersten (12)-Blocks gilt $x\mapsto(9x+5)/8>x$. Der einzelne Zwischenwert liegt ebenfalls höher. Nach den vier Blöcken und dem langen Anstieg liegen alle Werte über dem Start. Die vier Zweien senken bei Werten über 1, ihr Endwert liegt schon durch den multiplikativen Faktor $(9/8)^4(3/2)^{2r}(3/4)^4>1$ über dem Start. Der H-Block $x\mapsto(27x+19)/32$ hat Fixpunkt $19/5$. Sein Eingang liegt nach dem langen Anstieg über diesem Wert (schon die reine Vorwärtsabschätzung ab dem ersten positiven Einsenschritt genügt). Die H-Blockenden sinken strikt bis zum rationalen Start, die inneren Einsen liegen höher. Damit ist der erste Wert das Minimum. Die Ableitung braucht an den acht ersten Schritten nur eine grobe Wachstumsabschätzung, am Ende nur die Bilanz. Viele Schritte bleiben außerhalb der K2-Herleitung.

Modulo 5 wirkt 12 durch $3x$, die Einzeltiefe 1 durch $-x+3$, die Tiefe 2 durch $2x+4$, H durch $x+2$. Alle vier Gruppen wirken daher identisch auf jedem Startrest. **Der gesamte Endtest modulo 5 hat keine Wirkung.** Dennoch schließt die innere Rechnung mit u=8 alle N aus. Für jeden potentiellen Anker $900<N<k$ gelten die oben verlangten Größenbedingungen für die drei Projektionszeugen. Beispielsweise ist bei r ungerade auch $6A-1\equiv1\bmod8$ am Beginn der vier Zweien. Es wird keine exakte Fortsetzung über die vier Zweien verlangt. Positive Zeugen sind nur für dieses explizite Schnittmodell nachgewiesen. M0 scheitert schon am langen Anstieg.

## Ausnahmen und Grenzen

Die Vereinigung der bewiesenen Verbote umfasst die angegebene Anstiegsklasse, die K4-Wörter mit $5\nmid h$, bei exakter Dynamik die zusätzliche [25er-Klasse](COLLATZ_RUNDE33_K4_BLOCKFAMILIE.md), die [Siebenerfamilie](COLLATZ_RUNDE33_AFFINE_BLOCKMETHODEN.md) sowie die konkret zertifizierten Anker. Sie ist echt größer als der Fünfertest allein. Auf den verbleibenden Klassen müssen in jeder geprüften Lage folgende Bedingungen gleichzeitig gelten.

1. Jedes innere Fenster besitzt nach allen angewandten Höhen-, Bewertungs- und Startteilerprojektionen einen möglichen Schnitt. Jede getestete gemeinsame Spalte überlebt den zulässigen ganzzahligen Restvergleich.
2. Insbesondere können zwei gleiche aufeinanderfolgende Tiefen a nur Endpunkte mit $x\equiv z\bmod(2^a+3)$ haben, denn $2^a$ ist dazu teilerfremd. Bei langen Einsenläufen muss die Schnittbox ein Vielfaches von AD enthalten. Ist $\rho<2$, kann die grobe Schranke $N<k$ entfallen.
3. In der Blocksprache müssen die jeweiligen Gruppenreste passen. Wörter ohne diese Zerlegung werden davon nicht geprüft. Bei K4 mit $5\mid h$ und $5\nmid n$ kann allein die 25er-Gleichung immer einen Startrest wählen. Ein tatsächlicher Anker muss zusätzlich darin liegen.
4. Eine unbeschränkte Bildgitterprüfung scheitert als Ausschluss, falls alle rechten Seiten eines kompatiblen Falls bereits im Bild liegen. Dann entscheidet erst eine ganze Box oder eine weitere abhängige Zeile. Exakt zu prüfen ist die gemeinsame Existenz eines Falls, nicht jeweils ein verschiedener Fall.

Diese Bedingungen beschreiben das Entkommen der angegebenen Prüfungen und garantieren keine Bahn. Eine endliche Überdeckung sämtlicher Wörter mit variablen Tiefen und beliebiger Länge ist offen. Die räumliche Verteilung vieler kurzer, ungleicher Blöcke kann die langen Einsenfolgen ebenso vermeiden wie die beiden Gruppenmuster. Eine bloße Zählung lokaler Minima schließt diese Lücke nicht.
