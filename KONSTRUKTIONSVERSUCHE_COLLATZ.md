# Konstruktionsversuche für einen weiteren positiven Collatz-Zyklus

[These und Antithese](FORSCHUNG_HYPOTHETISCHER_ZYKLUS_THESE_ANTITHESE.md) · 14. Dezember 2026

## Runde 1 – Vollständige kleine Längen

Für $k>1$ genügt $3^k<2^A<4^k$ nach dem Hauptbericht. Wir erzeugen alle positiven Zerlegungen jedes solchen $A$ in $k$ Teile durch Schnitte. Pro primitiver Rotationsklasse behalten wir den lexikographisch kleinsten Vertreter und rotieren anschließend zum kleinsten Zähler. Die Spalten zählen Wörter vor Rotation, primitive Klassen, davon Klassen mit rationalem Minimum über 1 und schließlich die ganzzahligen Treffer unter diesen. Der letzte Wert der Zeile minimiert den gekürzten Nenner $q$ unter den Kandidaten mit Minimum über 1, bei Gleichstand maximiert er das Minimum.

| $k$ | kleinstes $A$ | Wörter | primitiv | Minimum $>1$ | Treffer | ausgewähltes Minimum |
|---:|---:|---:|---:|---:|---:|---:|
|2|4|0|0|0|0|–|
|3|5|6|2|2|0|23/5|
|4|7|20|5|5|0|101/47|
|5|8|105|21|17|0|319/13|
|6|10|378|62|34|0|221/59|
|7|12|1386|198|83|0|157/83|
|8|13|5940|740|280|0|13/11|
|9|15|22308|2478|676|0|11219/2617|
|10|16|89375|8927|2146|0|10849/499|

**Prüfkette.** Bei $k=2$ ist der Summenbereich leer. Bei $k=3$ liefern $(1,1,3)$ und $(1,2,2)$ die Minima $19/5$ und $23/5$. Beim Wort $(1,1,2,2,1,1,3,3)$ ist $A=14$, $D=9823=11\cdot893$ und das Minimum $13/11$. Nicht jede Zeile verwendet das kleinste erlaubte $A$. Alle in der Tabelle verbleibenden Klassen scheitern erstmals an der Ganzzahligkeit. Bei positiven nichtprimitiven Wörtern genügt die Prüfung des Grundwortes, da jede Blockabbildung streng wächst. Wenn das rationale Minimum höchstens 1 ist, scheidet es schon als gesuchtes Minimum aus.

### Reproduzierbare Kontrolle mit ganzen Zahlen

Der folgende Python-Code prüft die Tabelle. Die Rotation prüft durch exakte Division jede Blockgleichung. Im Trefferzweig wird zusätzlich die tatsächliche ganzzahlige Bahn kontrolliert.

```python
from itertools import combinations
from math import gcd,comb
for k in range(2,11):
 lo=(3**k).bit_length()
 total=prim=over=whole=0
 best=None;top=None
 for A in range(lo,2*k):
  D=2**A-3**k
  for c in combinations(range(1,A),k-1):
   total+=1
   w=tuple(y-x for x,y in zip((0,)+c,c+(A,)))
   if not all(w<w[i:]+w[:i] for i in range(1,k)):continue
   prim+=1
   b=sum(3**(k-j-1)*2**s for j,s in enumerate((0,)+c))
   z=b;small=(z,0)
   for i,a in enumerate(w):
    assert (3*z+D) % (1<<a) == 0
    z=(3*z+D)>>a
    assert z%2==1
    if z<small[0]:small=z,i+1
   assert z==b
   b,i=small;w=w[i:]+w[:i]
   if b<=D:continue
   over+=1;g=gcd(b,D);q=D//g
   if q==1:
    whole+=1
    N=x=b//D
    assert N>1 and N%12 in (7,11)
    for r,a in enumerate(w):
     y=3*x+1
     assert (y & -y)==2**a
     x=y>>a
     assert x>N if r+1<k else x==N
   tmp=(q,-b//g,w)
   if best is None or tmp<best:best=tmp
   if top is None or b*top[1]>top[0]*D:top=(b,D,w)
 print(k,lo,total,prim,over,whole,best,top)
```

## Runde 2 – Maximum gegen Wiederholung

Berechne für die Bodenfolge $k=41,A=65$ den Abstand der Rotation um $t$ mit $65t\equiv1\bmod41$. Ihre Präfixsummen unterscheiden sich von der Grundfolge nur einmal um 1, da die Reste $65j\bmod41$ alle Klassen durchlaufen. Die Wörter unterscheiden sich daher nur an zwei benachbarten Stellen. Der gemeinsame zyklische Abschnitt umfasst 39 Exponenten mit Summe 62, weil die beiden anderen 1 und 2 sind. Somit ist $q(M-N)\ge2^{63}$. Die Breite ist $W=40/41<1$. Direktes Einsetzen liefert $M<2\cdot41\cdot2^{65}/(3D)<2400$. Schon daraus folgt $q>2^{63}/2400$.

| Wort | $D$ | $q$ | $qN$ | $qM$ |
|---|---:|---:|---:|---:|
| Bodenfolge $(41,65)$ | 420491770248316829 | 420491770248316829 | 364625035073295549935 | 717092404687534171069 |
| $(1,1,2,2,1,1,3,3)$ | 9823 | 11 | 13 | 79 |

Für die zweite Zeile sind $W=20/8$ und der stärkste rechte Ausdruck der Packungsbedingung bei Länge 2 gleich 18. Die grobe Höhenschranke übersteigt 18. Dieser Teilausschluss ist also kein vollständiges Verfahren. Für die erste Zeile liefert die Differenz der Rotationszähler sogar direkt $q=D$, da die einzige abweichende Präfixposition eine Differenz der Form $2^h3^j$ erzeugt. Diese letzte Beobachtung ist bereits aus Satz D6 des Operationsrhythmus bekannt.

## Runde 3 – Zwei konkurrierende Kandidaten bei 17 Schritten

Setze $k=17,A=27$, also $D=5077565$. Wir verteilen zehn Zweien auf 17 Positionen, der Rest sind Einsen. Wegen der Primzahllänge ist jede nichtkonstante Anordnung primitiv. Bis auf Rotation bleiben $\binom{17}{10}/17=1144$ Möglichkeiten.

| Wahl | Wort, Ziffer je Exponent | $\gcd(D,B)$ | $q$ | $qN$ | $qM$ |
|---|---|---:|---:|---:|---:|
| Kleinster Nenner in dieser Suche | 12111212221222122 | 355 | 14303 | 1144325 | 4972639 |
| Kleinster Nenner unter den Überlebenden der globalen Packung | 11112222121221222 | 5 | 1015513 | 74097223 | 379242713 |

Bei der zweiten Auswahl wird die globale Packung mit der **tatsächlichen rationalen** Spannweite geprüft, indem man testweise $q=1$ auf der linken Seite der notwendigen Ungleichung einsetzt. Das ist strenger als die grobe Höhenprüfung. Für die Längen 1 bis 4 sind die jeweils stärksten geforderten Spannweiten 72, 160, 256, 256. Ab Länge 5 kommen keine Teilwörter doppelt vor. Tatsächlich ist $M-N=305145490/1015513>300$. Das erste Wort verlangt bereits bei Länge 8 mindestens 32768 und scheitert daran.

Zum zweiten Wort gehören $B=370486115$ und ein echter ganzzahliger Start $264025631$. Wähle den positiven Vertreter der Kongruenz $3^{17}x+B\equiv2^{27}\bmod 2^{28}$ und kontrolliere ihn durch direkte Iteration. Alle 17 Bewertungen und alle 16 strikten inneren Ungleichungen stimmen. Erst der letzte Schritt landet bei $254037331$. Der ganzzahlige Start ist kein gerundeter rationaler Fixpunkt. Für die rationale Schleife beträgt der Abstand der Stellen 6 und 11 bei Indexbeginn 0 nur $8645888/1015513$.

### Gegenprüfung zur Auswahl in Runde 3

Bei festem $k=17,A=27$ durchläuft der absolute Nenner in der untersuchten Zweier-Einser-Klasse die vier Werte $5077565,1015513,71515,14303$. Eine absteigende Auswahl in genau dieser Reihenfolge ist $12121221212212122$, $12121212212122122$, $12121221212121222$, $12111212221222122$. Der kleinste Wert bleibt über 1. Diese endliche Verbesserung ist von der asymptotischen relativen Kürzung in Runde 6 zu unterscheiden.

```python
from itertools import combinations
from math import gcd
def calc(w):
 k=len(w);A=sum(w);D=2**A-3**k;S=B=0;r=[]
 for i,a in enumerate(w):
  B=3*B+2**S;S+=a
 g=gcd(B,D); z=B//g;q=D//g;v=[]
 for a in w:
  v.append(z); z=(3*z+q)>>a
 start=v.index(min(v));w=w[start:]+w[:start]
 bound=0;bestl=0
 for l in range(1,k):
  sub={}
  for i in range(k):
   p=tuple((w+w)[i:i+l]); sub[p]=sub.get(p,0)+1
  if len(sub)==k:break
  b=max(2*(c-1)*max(2**sum(p),3**l) for p,c in sub.items())
  if b>bound:bound=b;bestl=l
 return (q,-min(v),max(v),bound,bestl,w)
def hunt(k,A):
 best=None;alt=None;counts={}
 for c in combinations(range(k),A-k):
  w=[1]*k
  for i in c:w[i]=2
  if any(w>=w[i:]+w[:i] for i in range(1,k)):continue
  t=calc(w)
  counts[t[0]]=counts.get(t[0],0)+1
  if not best or t<best:best=t
  if t[2]+t[1]>=t[0]*t[3] and (not alt or t<alt):alt=t
 assert sum(counts.values())==1144
 assert sorted(counts)==[14303,71515,1015513,5077565]
 assert best[:4]==(14303,-1144325,4972639,32768)
 assert alt[:4]==(1015513,-74097223,379242713,256)
 print(best,alt,counts)
hunt(17,27)
```

Der Code verwirft alle nichtminimalen lexikographischen Rotationen. Die zweite Auswahl prüft die tatsächliche Spannweite gegen die größte Forderung über alle Längen. Sobald sämtliche Teilwörter einer Länge verschieden sind, gilt das auch für alle längeren. Bei gleichem Nenner bevorzugt der Vergleich das größte Minimum.

## Runde 4 – Angriff auf den zweiten Kandidaten

Im Wort $11112222121221222$ beginnen an den Positionen 6 und 11 die gleichen vier Exponenten $(2,2,1,2)$ mit Summe 7. Der verbindende Abschnitt $(2,2,1,2,1)$ besitzt $t=5,h=8,b=557$. Die Spannweite der ganzzahligen Phasen $17S_i-27i$ ist 40. Damit

$$
U=2^{40/17}\frac{17\cdot2^{27}}{3\cdot5077565}
<\frac{8\cdot17\cdot2^{27}}{3\cdot5077565}<1200.
$$

Die Startdifferenz müsste bei Ganzzahligkeit ein nicht verschwindendes Vielfaches von 256 sein. Ihr Betrag ist aber höchstens $\max(13\cdot1200,557)/256<61$. Dies widerlegt die Konstruktion ohne den Gesamtzähler. Der rationale Abstand $8645888/1015513$ liegt wie gefordert unter 61. Sein Zähler ist $256\cdot33773$. Der gemeinsame Nenner ist daher wesentlich.

## Runde 5 – Exakte Kontrollen des Präfixsatzes

| $k$ | $A$ | $g$ | $t$ | $h$ | geprüftes $d$ | $l$ | erforderliches $d$ mindestens |
|---:|---:|---:|---:|---:|---:|---:|---:|
|1000|1585|5|200|317|23|20|24|
|1001|1587|1|521|826|23|20|24|
|10000|15850|50|200|317|81|60|82|
|10001|15852|1|8196|12991|81|60|82|

In allen Zeilen ist $3^t<2^h$. Bei den ersten beiden ist $3^{21}=10460353203>1001\cdot2^{23}=8396996608$. Bei den beiden übrigen gilt $3^{61}>10001\cdot2^{81}$. Kleinere $d$ vergrößern die linke Seite schwach und verkleinern die rechte strikt. Die Tabelle gibt notwendige Untergrenzen, keine tatsächlichen Perioden an.

```python
from math import gcd
for k, d in [(1000,23),(1001,23),(10000,81),(10001,81)]:
    A = (3**k).bit_length()
    g = gcd(k,A)
    t = k//g if g>1 else pow(A,-1,k)
    h = t*A//k
    l = (k-1)//(2*d+int(g==1))-1
    assert 3**t < 2**h and 3**(l+1) > k*2**d
    print(k,A,g,t,h,d,l)
```

## Runde 6 – Gemischte Konstruktion mit 188 Schritten

Setze $r=70,s=16,b=24$ im Aufbau des Hauptberichts. Dieses kleine Kontrollbeispiel benutzt direkt geprüfte Teilbarkeiten statt der hinreichenden Parameterregel. Hier ist $L=17$, $9^2\equiv8^2\bmod17$, $27^{16}\equiv16^{16}\equiv2^{24}\equiv1\bmod17$. Außerdem ist 11 invertierbar modulo 17.

Es ergeben sich $k=188,A=298$, $264<N<265$, $\gcd(D,B)=17$. Der gekürzte Nenner hat 87 Dezimalstellen. Bereits die Blockschranke beweist $q>10^{61}$. Alle 187 echten Präfixe expandieren. Kein einziger ungerader Zustand ist ganzzahlig.

```python
from math import gcd
r,s,b=70,16,24
w=[1,2]*r+[1,1,2]*s
w[-1]+=b
A=B=0
for i,h in enumerate(w):
    B,A=3*B+2**A,A+h
    if i+1<len(w):
        assert 2**A<3**(i+1)
D=2**A-3**len(w)
g=gcd(B,D)
assert (len(w),A,g)==(188,298,17)
assert 264*D<B<265*D
assert B==5*(9**r-8**r)*27**s+8**r*19*((27**s-16**s)//11)
assert len(str(D//g))==87 and 2*8**r*D>10**61*5*2**A
assert (B//g+5*(D//g))%(2*8**r)==0
```
