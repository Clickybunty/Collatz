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
