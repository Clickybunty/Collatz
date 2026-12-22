# Diskrete Summen und echte Endpaare

Beratung, keine Freigabe zur Durchführung. Die folgenden Resultate sind Herleitungen auf Papier oder ausdrücklich bezeichnete endliche Nachrechnungen. U überspringt alle Halbierungen nach $3x+1$, $a=v_2(3x+1)$, $S_i=\sum_{l<i}a_l$, $A=S_k$, $K=A\ln2-k\ln3$. T integriert nur die erste Halbierung. Alle Zustände einer primitiven Zusatzperiode sind an den k ungeraden Quellen verschieden, positiv, ungerade und dreierfrei. Das kleinste N ist 3 modulo 4, sonst fällt die erste Kante.

## A1–A4 · Wirkliche Diskretheit auch ohne Höhenobergrenze

Setze $P(X)=\prod_{x\in X}(3x+1)/(3x)$. Auf Mengen von k dreierfreien Quellen gilt $v_3(P)=-k$. Bei einer beschränkten Höhe gibt es nur endlich viele Summen. **Auch ohne Höhenobergrenze ist bei festem k jeder erreichte Wert isoliert.** Sortiere die k Quellen einer Folge verschiedener Summen. Durch wiederholte Teilfolgenwahl wird jede Koordinate konstant oder strebt gegen unendlich. Mindestens eine muss entweichen. Das Grenzprodukt hat dann Dreierbewertung −l mit l<k. Es kann weder ein Produkt der ursprünglichen Länge noch $2^A/3^k$ sein. Hier wird die Bewertung nur am expliziten rationalen Grenzprodukt verwendet, keine Stetigkeit der Bewertung in der reellen Topologie vorausgesetzt.

Folglich hat bei festem k,A ein fehlendes K sogar positiven Abstand zur Summenmenge und ein vorhandenes K nur endlich viele Darstellungen als sortierte Listen. Die Menge ist im Allgemeinen nicht abgeschlossen, denn kürzere Produkte sind Häufungswerte. Die Aussage liefert keinen einheitlichen Abstand in k und entscheidet das Fehlen nicht.

**Effektive Variante.** Für ein Teilprodukt P aus l<k Werten ist $T_*=2^A/3^k$ ungleich P. Bei $P\ge T_*$ ist positive Fortsetzung ausgeschlossen. Sonst muss der nächste Wert x bei r=k−l fehlenden Plätzen
$$P(1+1/(3x))^r\ge T_*$$
erfüllen. Damit ist er effektiv nach oben beschränkt, da der linke Ausdruck gegen P fällt. Die exakte Grenze erhält man durch Verdopplung und binäre Suche mit ganzen Produkten. Das gibt einen endlichen Entscheidungsbaum für feste Daten auch ohne Bahniteration. Dreierfreiheit und Abstände schärfen jede Fortsetzung. Seine Größe ist nicht uniform gebunden. Bei vorgegebenem N liefert das Startprodukt den ersten Schnitt.

## A5–A8 · Ein Gegenmodell mit exakter Gleichheit

**Unabhängig ganzzahlig nachgerechnet.** Betrachte die sortierten Quellen X und ihre tatsächlichen Bilder Y in derselben Reihenfolge.

~~~text
X  47  55  71  73  83 107 125 169 343 499 535 665  667 889 1133 1241 1265
Y  71  83 107  55 125 161  47 127 515 749 803 499 1001 667  425  931  949
~~~

Die beiden Listen sind jeweils injektiv, ungerade und dreierfrei, mit demselben Minimum. Die tatsächliche Tiefensumme ist 27. Beide Produkte sind
$$161432230973492175155860199644824963359375.$$
Damit ist $\sum_X f(x)=27\ln2-17\ln3$ exakt. Unter anderem passen $73\to55\to83\to125\to47\to71\to107\to161$ als echte Kanten. Doch 161 fehlt in X. Schon bei Höhe 73 sind vier Quellen und nur drei Bilder vorhanden. Bis einschließlich 73 liegen die Quellen 47,55,71,73 und die Bilder 47,55,71. Die Treppen sind verschieden.

Dies widerlegt die Hinlänglichkeit der exakten Summenbedingung sogar bei tatsächlichen einzelnen Kanten, injektiven Bildern und positiver Streuung. Es verletzt keine bewiesene Periodenschranke, da keine Periode vorliegt. Die Liste wurde durch einen kleinen binären Optimierungstest mit Primzahlbilanzen gefunden. Ihre Prüfung erfordert keinen Solver. Für ein Beispiel mit unveränderter tatsächlicher Tiefensumme wähle einen Austausch von 499 durch 487 oder 503, beide 3 modulo 4 und dreierfrei. Lässt man im Vergleich nur die zwei Alternativen zu, liegt K in einer echten Innenlücke der eingeschränkten Liste.

Gemeinsame Wörter liefern Mindestabstände und damit engere Ränge innerhalb einer Wortgruppe. Bei gegebener Summe der x erhöht eine Spreizung im Sinn der Majorisierung die Summe der konvexen f. Bei gegebener Summe der Kehrwerte vermindert sie hingegen die Summe der konkaven g. Diese Ordnungen dürfen nicht vertauscht werden. Allgemeine Sätze über große Summenmengen konvexer Folgen entscheiden die Zugehörigkeit eines einzelnen Ziels nicht. Die produktbezogene Dreierbewertung liefert hier mehr.

## C1–C3 · Exakter Rückwärtsschnitt

Schreibe $x=x_j$, $t=k-j\ge2$, $s=A-S_j$, $q=t-2$. Für letzte Tiefen a,b positiv mit $a+b\le s-q$ setze $d=s-a-b$. Dann
$$y=(2^bN-1)/3,\qquad z=(2^{a+b}N-2^a-3)/9.$$
Beide sind genau dann ganze Zahlen, wenn $2^{a+b}N\equiv2^a+3\bmod9$. Reduktion modulo drei erzwingt bereits die erste Division. Beide sind dann ungerade, positiv und die Tiefen exakt. y ist dreierfrei durch die Kante aus z. Für dreierfreies z ist zusätzlich $2^{a+b}N\not\equiv2^a+3\bmod27$ nötig. Somit genügt für die Restprüfung N modulo 27 und a,b modulo 18. Bei $N\equiv1\bmod3$ ist b gerade, sonst bei $N\equiv2\bmod3$ ungerade. Für innere y,z fordere $(2^b-3)N>1$ und $(2^{a+b}-9)N>2^a+3$. Insbesondere b≥2. Die exakte Höhenobergrenze beschränkt b etwa durch $2^b N\le3B_y+1$. Verwerfe Gleichheit von y,z, Kollisionen mit reservierten Präfixstellen und Verletzungen der bekannten Band- oder Maskenbedingungen. Bei q=0 ist z=x die vorgeschriebene Naht, d=0 und der Gleichheitstest direkt. Bei q>0 ist z eine eigene Position. Bei k=2 oder sehr kurzen Schnitten identische Indizes nur einmal zählen.

Die q mittleren Kanten benötigen den Offset
$$R_{ab}=2^d z-3^q x,\qquad R=2^sN-3^t x=9R_{ab}+2^d(3+2^a).$$
Für q≥1 muss $3^q-2^q\le R_{ab}\le3^{q-1}+2^{d-q}\sum_{i=1}^{q-1}3^{q-1-i}2^i$ gelten. Grund sind $i\le d_i\le i+d-q$ bei i>0. Die [R50-Decken](https://github.com/Clickybunty/Collatz/blob/12f21f90cc069221c01b687344c747db24db4d26/COLLATZ_RUNDE50_RESTEXTREMA.md) gelten für die gesamte Rückkehr. Beim verkürzten Mittelstück ist sein Ziel z möglicherweise größer als N. Daher darf die alte Suffixschranke zum Minimum nicht unverändert auf z angewendet werden. Korrekt ist $3^{q-i}N<2^{d-d_i}z$ für i<q. Der Schnitt erbt außerdem sämtliche bekannten Anfangstiefen und Endmasken.

## C4–C9 · Vergleich mit demselben Modulus

**Kleine exakte Gegenprobe mit echtem Hinweg.** N=47, k=17, A=27, j=7. Die tatsächliche Liste bis zum Schnitt ist 47,71,107,161,121,91,137,103. Damit $S_j=10$, $t=10$, $s=17$, $R=78337$. Unter den 2127 Wörtern der R50-Lockerung bleiben modulo 216 genau 102. Die Extrema 74665 und 242929 lassen R passieren. Auf derselben Liste, ohne weitere Reststellen, ergibt sich

|letzte Tiefen|Zahl|Minimum|Maximum|y|z|d|benötigter Mitteloffset|
|---|---:|---:|---:|---:|---:|---:|---:|
|1,3|101|98857|242929|125|83|13|4153|
|5,3|1|74665|74665|125|1333|9|6713|

Beide bedingten Intervalle verwerfen R. Der kleinste Betrag in der ersten Gruppe ist 20520 über dem Ziel, in der zweiten 3672 darunter. Dieselbe Trennung ergibt sich ohne vollständige Wortsuche. Die Kongruenzen modulo 9 und 27, Mindesthöhen und $a+b\le9$ lassen nur die zwei Paare zu. Für das erste ist 4153 kleiner als $3^8-2^8=6305$. Beim zweiten ist d=q+1. Über dem Minimum sind nur die Zuwächse $0,128,320,608,1040,1688,2660,4118$ möglich. Sie entstehen, indem genau eine Tiefe von eins auf zwei wächst. 408 fehlt. Allgemein kann man bei d=q+1 diese q geordneten Suffixsummen binär durchsuchen.

**Reichweite.** Bei Modulus 648 verwirft schon die einzelne Hülle mit Minimum 107497 den Fall. Auch ein weiterer echter Vorwärtsschritt und andere Projektschranken können den Fall erledigen. Die 17er-Kandidatur ist historisch ohnehin unzulässig. Der Zusatzgewinn ist exakt der Vergleich von Intervallen auf denselben 102 Wörtern. Die 17er-Quellenliste oben und dieser Präfixtest sind verschiedene Lockerungen. Sie bilden keinen gemeinsamen Zeugen.

**Unendliche Kontrollfamilie.** Der offene Weg 721,541,203,305,229,43 hat Tiefen 2,3,1,2,4. Für $N=43+2916j$ und $X=721+49152j$ bleibt er als Wort von X nach N erhalten. Denn die Anfangsverschiebung ist durch $2^{13}$ teilbar und am Ende beträgt die Verschiebung $3^5\cdot12j$. Jede innere lineare Steigung ist größer als die Verschiebung des Endes. Für $j=16l$ bleibt zugleich $N\equiv43\bmod64$. Ab N sind dann die Tiefen 1,2,2 fest, das dritte Ziel $(27N+23)/32<N$. Bei 43 ist dies 37 über 65 und 49. Die ganze Teilfamilie ist als Minimum ausgeschlossen. Hier scheitert bereits der Hinweg allein. Eine unendliche strikte Trennung gegenüber beiden jeweils bestandenen stärksten Einzeltests ist damit nicht bewiesen.

## C7, C10–C11 · Frühzeitiges Hindernis

Bei zwei Restkanten muss der Restoffset $C=3+2^a$ sein. Für $C>3$ mit geradem C−3 schließt jeder ungerade Teiler größer eins von C−3 aus. Bei bekanntem $a\le a_{\max}$ genügt etwa ein Zeuge modulo einer ungeraden Primzahl, sofern er die betreffende Zweierpotenz ausschließt. Nach Abtragung eines Präfixes mit Summe e und Offset B in einem Rest mit noch zwei Endkanten ist $C=(R-9B)/2^e$. Ein ungerader Teiler von $R-9B-3\cdot2^e$ wirkt schon vor der Division. Die gemeinsame Information ist die Fixierung eines solchen Teilers für **alle** noch möglichen B eines Astes. Die R50-Konstruktion $g_n(c)$ erzwingt genau ein solches Hindernis, aber keinen echten Hinweg.

Bei adaptiver Zerlegung verfeinert jedes zusätzliche Suffix die Vereinigung der bedingten Intervalle monoton, sofern die Grundliste gleich bleibt. Die vollständige Zerlegung entscheidet das Wortproblem durch Rekonstruktion. Deshalb zuerst Länge zwei und allenfalls einen weiteren Schritt bei unentschiedenen Gruppen testen. Den Gewinn stets gegen gleich viele vorwärts oder rückwärts festgelegte Schritte messen. Ein universeller Ausschluss durch die kurze Hülle wäre hinreichend und womöglich zu stark. Die exakte Variante bei echten Präfixen ist dem Zyklusausschluss äquivalent.

## B und G als gemeinsame Zusatzprüfung

Bei jedem Paar y,z reservieren und aus der freien Stufenverteilung entfernen. Die [Streuung](COLLATZ_RUNDE51_STREUUNG_VORPRUEFUNG.md) begrenzt die Mittelwertlockerung. Die [gewichtete Treppe](COLLATZ_RUNDE51_INTEGRALRECHNUNG_VORPRUEFUNG.md) optimiert die tatsächlichen Korrekturen. Ist der Pfad bereits exakt, liefert keine dieser identischen Endbilanzen eine weitere Bedingung. Bei getrennten Listen kann ein einziger gemeinsamer Belegungszeuge wesentlich stärker sein.
## Reproduktionsnotiz

Die folgende unabhängige Kontrolle verwendet Python 3 mit aktiven Assertions und nur die Standardbibliothek. Sie prüft insbesondere die 17er-Gleichheit mitsamt den zwei benachbarten Alternativen, den exakten Schnittfall und die rationale Budgettrennung. Eine erste Auswertung der Gruppen verwendete irrtümlich die Schlüssel statt der Wortwerte einer Tabelle und brach ab. Die folgende direkte Enumeration umgeht diese Zuordnung und wurde erfolgreich ausgeführt.

~~~python
from math import prod
from fractions import Fraction as F
from itertools import combinations
def step(x):
    v=3*x+1
    return (v&-v).bit_length()-1,v//(v&-v)
X=[47,55,71,73,83,107,125,169,343,499,535,665,667,889,1133,1241,1265]
for x,sign in [(487,1),(499,0),(503,-1)]:
    X[9]=x
    A,Y=zip(*map(step,X))
    assert min(X)==min(Y)==47 and sum(A)==27
    assert len(set(X))==len(set(Y))==17
    assert all(v%2 and v%3 for v in [*X,*Y])
    D=prod(Y)-prod(X)
    assert (D>0)-(D<0)==sign
    if not sign:
        assert prod(X)==161432230973492175155860199644824963359375
        assert [sum(v<=t for v in X)-sum(v<=t for v in Y) for t in (73,161)]==[1,-1]
N=47
x=N
S=0
for _ in range(7):
    a,x=step(x)
    S+=a
assert (x,S)==(103,10)
t,s=10,17
R=2**s*N-3**t*x
groups={}
count=0
strong=[]
for m in combinations(range(1,s),t-1):
    if any(2**j*N**(i+1)>(3*N+1)**i*x or 3**(t-i)>=2**(s-j)
           for i,j in enumerate(m,1)):continue
    count+=1
    B=sum(3**(t-1-i)*2**j for i,j in enumerate((0,)+m))
    if (B-R)%216==0:
        groups.setdefault((m[-1]-m[-2],s-m[-1]),[]).append(B)
    if (B-R)%648==0:strong.append(B)
assert (count,R,min(strong))==(2127,78337,107497)
assert {w:(len(v),min(v),max(v)) for w,v in groups.items()}=={
    (1,3):(101,98857,242929),(5,3):(1,74665,74665)}
pairs=[]
for b in range(1,9):
    for a in range(1,10-b):
        y=(2**b*N-1)//3
        z=(2**a*y-1)//3
        if min(y,z)>N and z%3 and step(z)==(a,y) and step(y)==(b,N):
            pairs.append((a,b,2**(s-a-b)*z-3**8*x))
assert pairs==[(1,3,4153),(5,3,6713)]
assert [sum(3**(7-i)*2**i for i in range(h,8)) for h in range(8,0,-1)]==[0,128,320,608,1040,1688,2660,4118]
B=F(54439,10000)
a=F(68133,10**7)
assert (1+a/3)**17<F(2**27,3**17)<(1+B/(3*799))**17
assert 799*(a+3*(F(23,140)*a)**2/(2*(3+F(1,47))**2))>B
print('OK')
~~~
