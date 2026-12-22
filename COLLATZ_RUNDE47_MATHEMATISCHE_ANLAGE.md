# Beratungsanlage 47 · Was eine Unterbrechung zählt

Stevan Menicanin, Projektleitung · Ausgangsstand d0dfa6ee0fe9db3e7436da31446c8bb8baf46724. Mathematische Voruntersuchung vor der Freigabe. Die neuen Ableitungen sind weder formalisiert noch extern begutachtet. Die Bezeichnungen beziehen sich auf die [Bandrechnung der Runde 46](COLLATZ_RUNDE46_NIEDRIGBAND.md).

## 1. Bereich und zyklische Zählung

Es seien xᵢ die verschiedenen ungeraden Quellen einer hypothetischen primitiven Zusatzperiode in zyklischer Ordnung, x₀=N das Minimum, k die Periode und 2^aᵢ xᵢ₊₁=3xᵢ+1 mit aᵢ≥1. Sei A=∑aᵢ. Das abgeschlossene Band ist [N,λN] mit λ=21/20. Ein Abstand endet am nächsten Besuch, auch über die Naht hinweg. Der Endpunkt zählt erst als Quelle des nächsten Abschnitts. Für einen Abstand (d,S) gelten

    p=27d−17S,  q=12S−19d,  L=p+q=8d−5S,
    (d,S)=(12L+5q,19L+8q),  0≤q≤L.

T=∑L=8k−5A, m≥1 zählt Besuche, J zählt L≥2 und E=T−m. Die Uhr L läuft nur zwischen Besuchspunkten streng vorwärts, ein einzelner U-Schritt kann negatives Gewicht haben.

**Bereits enthalten.** Bei J=0 widerspricht die periodische Fortsetzung dem Viererargument, auch für m<4. Bei J>0 zerlege den Kreis nach jeder Unterbrechung in den folgenden elementaren Lauf und die nächste Unterbrechung. Die J Läufe können leer sein, haben höchstens 21 Elemente und zählen genau m−J. Bei m=1 ist J=1 und der Lauf leer. Daher m≤22J und E≥J≥ceil(m/22). Das steht bereits mit h statt J in [Runde 46, Positive Überschüsse](COLLATZ_RUNDE46_12_17_STRUKTUREN.md). Die Formalisierung no22 liefert den lokalen Widerspruch. Die zyklische Zählbrücke fehlt in Lean.

## 2. Anschluss und Vorzeichen

Für N≥20000 setze R=60001/20000. Zwischen Bandwerten x,y gilt

    3^d/2^S < y/x ≤ R^d/2^S,    1/λ ≤ y/x ≤ λ.

Für jedes L überlebt deshalb nur q im obigen ganzzahligen Bereich mit 20·3^d<21·2^S und 20·2^S≤21·R^d. Dies ist ein vollständiger Test dieser beiden Hüllen. Er entscheidet weder die innere Besuchsfreiheit noch die exakte Realisierung. Für festes d,S kann man alle positiven Kompositionen von S in d Teile durchlaufen. Jede bestimmt eine affine Abbildung und eine binäre Startklasse. Alle inneren Bilder müssen >λN sein. Bei freiem N und Start sind dies nach Multiplikation mit Zweierpotenzen lineare ganzzahlige Bedingungen samt Kongruenzen. Für eine vorgegebene Folge müssen die Enden identisch weitergereicht werden.

|L|Paare nach Hüllentest|
|---|---|
|1|(12,19) ↑, (17,27) ↓|
|2|(24,38) ↑, (29,46) ↓|
|3|(36,57) ↑, (41,65) ↓|
|4|(53,84) ↑|
|5|(65,103) ↑, (70,111) ↓|
|6|(77,122) ↑, (82,130) ↓|

Für ↑ genügt 3^d>2^S, für ↓ gilt R^d<2^S. Das Vorzeichen gilt für den ganzen Abschnitt. Der 17er schrumpft trotz L=1. Ein 29er kompensiert im Produkt sogar einen 53er, denn R^82<2^130. Ein 24er verschärft dessen Wachstum.

|aufeinanderfolgende Typen, beide Richtungen|12|17|24|29|
|---|---|---|---|---|
|12|möglich|möglich|möglich|möglich|
|17|möglich|verboten|möglich|verboten|
|24|möglich|möglich|verboten|möglich|
|29|möglich|verboten|möglich|verboten|

„Möglich“ bedeutet nur, dass die addierten Paare den Hüllentest passieren. Die Matrix ist symmetrisch, weil die Summen die Reihenfolge vergessen. Bei größeren L ist für jeden zusammenhängenden Teilblock erneut zu testen. Eine gemeinsame reelle Höhenfolge für die gelockerten Quotienten lässt sich durch Vorwärtstransport eines Intervalls und Schnitt mit dem Band prüfen. Für eine geschlossene Folge muss derselbe Anfangswert wieder erreicht werden.

## 3. Neue Herleitung für die Beratung · Drei Arten der ersten Rückkehr nach Entfernen der Höhenstufe

Diese Rechnung gilt schon für periodische positive reelle Lösungen der Schrittgleichungen mit ganzzahligen positiven Tiefen und N≥20000. Definiere die eindeutige ganze Stufe hᵢ≥0 und die reduzierte Höhe yᵢ durch

    xᵢ=2^hᵢ yᵢ,   N≤yᵢ<2N.

Ein **virtueller Besuch** bedeutet yᵢ≤λN. Er ist genau dann ein echter Besuch, wenn hᵢ=0. Die rechte Grenze 2N ist offen. Der effektive Exponent zwischen zwei Zeitpunkten ist s=S+h_Ende−h_Start. Dann gilt

    y_Ende/y_Start = 2^(−s) ∏(3+1/xᵢ).

Der additive Term benutzt die echte Höhe. Insbesondere wird auf y keine eigene Collatz-Abbildung angewendet.

**Vorläufiger Satz.** Jeder nächste virtuelle Besuch hat genau eines der Paare (d,s)=(12,19),(17,27),(29,46).

* Für d≤29 prüfe 20·3^d<21·2^s und 20·2^s≤21·R^d. Es genügen 0≤s≤48, weil s<0 zu großem Wachstum und s≥49 zu starker Schrumpfung entspräche. Die einzigen Paare sind 12/19, 17/27, 24/38 und 29/46.
* Nach 12 Schritten liegt der ungekürzte Vergleichswert y₀∏(3+1/xᵢ)/2^19 zwischen N und 2N, denn 1<3^12/2^19 und λR^12/2^19<2. Daher ist er genau y₁₂. Wenn der Besuch ausbleibt, ist y₁₂>λN. Nach weiteren 12 Schritten liegt der Vergleichswert erneut unter 2N wegen λR^24/2^38<2 und er ist größer als y₁₂. Also kein Ersttreffer bei 24.
* Ab diesem verfehlten 12er liegt der Wert nach weiteren 17 Schritten bei Division durch 2^27 strikt über λN·3^17/2^27>N und höchstens bei λN·R^29/2^46<λN. Er ist daher die reduzierte Höhe y₂₉. Falls bei 17 noch kein Treffer vorlag, ist 29 der erste.

Alle Aussagen gelten unabhängig von der Wahl der Schnittstelle. Der dritte Typ entsteht durch die Lage der Bandgrenzen und braucht keine ganzzahlige Ausnahmedynamik.

### Exakte Trennung des Überschusses

Seien v die Anzahl virtueller Besuche pro Periode, c die Zahl ihrer 29er-Abstände und r=v−m die Zahl virtueller Besuche in höheren Stufen. Die effektiven Exponenten summieren sich wegen hₖ=h₀ zu A. Die drei Typen kosten 1,1,2. Folglich

    T=v+c,    E=c+r.

Ein echter Abstand j umfasst rⱼ+1 virtuelle Abstände, darunter cⱼ vom Typ 29. Dann Lⱼ−1=rⱼ+cⱼ exakt. Der echte 24er verbirgt zwei 12er und einen höheren virtuellen Besuch. Der echte 29er kann entweder ein einziger virtueller 29er sein oder aus 12 und 17 in einer der beiden Reihenfolgen mit einem höheren Besuch entstehen. Diese Unterscheidung ist aus d,S allein unmöglich.

Zwischen zwei virtuellen 29ern muss mindestens ein anderer virtueller Abstand liegen, denn λR^58<2^92. Deshalb verbrauchen cⱼ≥1 solche Ereignisse mindestens 2cⱼ−1 virtuelle Abstände. Es folgt

    c≤J+floor(r/2),   J≥max(ceil(m/22), c−floor(r/2)).

Bei r=0 gilt J=c=E. Die Rechnungen erzwingen nicht r>0. Eine Vergrößerung von r kann mehrere bisherige Unterbrechungen in einer einzigen echten Lücke zusammenfassen.

## 4. Doppelseitige Kontrolle durch 665 Phasen

Für N≥4 000 000, R₀=3+1/4000000 und w=10001/10000 gelten exakt

    2^1054 < 3^665 < R₀^665 < w·2^1054,
    w^5320<2,    2^369 < λ^5320 < 2^375.

Betrachte 665 aufeinanderfolgende Quellen. In Einheiten von 1/665 der binären logarithmischen Skala liegt die reduzierte Phase der j-ten Quelle modulo 665 bei

    θ₀+1054j+εⱼ,   0≤εⱼ<1/8.

Denn der kumulierte Korrekturfaktor gegenüber 2^(1054j/665) ist höchstens w. Die ganzzahligen Halbierungen verschwinden modulo 665. Wegen ggT(1054,665)=1 bilden die unkorrigierten Phasen ein verschobenes Einheitsgitter. Die Ziellänge W=665 log₂ λ liegt zwischen 46+1/8 und 47−1/8. Jedes Gitterelement im Kreisbogen [0,W−1/8] trifft sicher. Jeder Treffer muss vor Korrektur im Bogen [−1/8,W] liegen. Damit liegen zwischen 46 und 47 virtuelle Besuche im Fenster, auch bei Überschreiten des Nullpunkts. Summiere zyklisch.

    46k ≤ 665v ≤ 47k,
    T−floor(47k/665) ≤ c ≤ T−ceil(46k/665).

Das ist eine beidseitige Schranke für den Anteil c. Für m gibt es daraus keine entsprechende Untergrenze ohne Kontrolle von r. Aus Runde 46 folgt sogar c/k>20863/4625740. Somit können die bisherigen unteren Grenzen für E bereits durch c allein gedeckt werden. Wenn E=J, ergibt sich m/J<16 durch m/k≤47/665 und J/k>20863/4625740. Für beliebige Kosten ist dieser Schluss unzulässig.

## 5. Ein unabhängiger Preis erhöhter Zustände

Sei u die Anzahl der xᵢ≥2N. Dann 0≤r≤u. Die Rangrechnung aus [KOMPENSATION](COLLATZ_RUNDE46_KOMPENSATION.md) gilt auch für y, da im selben Fenster die Phasen 1054j−665(Sⱼ+hⱼ−h₀) weiterhin paarweise verschieden sind und die multiplikative Korrektur dieselbe ist. Aus t=1001042869/1000000000, t^665<2 und w∑_{j<665}t^(−j)<480 folgt durch Sortieren und Mitteln ∑1/yᵢ<480k/(665N). Für hᵢ≥1 beträgt N(1/yᵢ−1/xᵢ) mindestens 1/4, beim höheren virtuellen Treffer mindestens 10/21. Die Mengen dürfen nicht doppelt belastet werden. Setze K=A log 2−k log 3. Auf einem Umlauf folgt

    3NK < 480k/665 − u/4 − (19/84)r.

Bei N≥4 000 000 und K>0 ist dies eine unabhängige Obergrenze für r und über E=c+r auch für E. Beispielsweise gilt r<(21/10)(480k/665−3NK), da u≥r. Die triviale Schranke r≤v−1 kann wesentlich besser sein. Der Gewinn hängt an einer hinreichend großen Potenzlücke K oder einer anderweitig belegten großen Zahl erhöhter Zustände. Für einen belastbaren Ausschluss sind gerichtete Logarithmenschranken oder rationale Ersatztests erforderlich.

### Vorläufige ganzzahlige Gegenrichtung über geordnete Fenster

Wähle b≥1 mit 2^b≥2N. Gut sei ein Start, dessen b+1 Quellen einschließlich des Endes unter 2N bleiben. Unter echten ganzzahligen, vor der Rückkehr verschiedenen Quellen gibt es höchstens b+1 gute Startpositionen.

Vergleiche zwei gute Fenster mit Anfang X<Y. Setze Pⱼ=2^Sˣʲ Xⱼ und Qⱼ=2^Sʸʲ Yⱼ mit lokalen Summen. Zu Beginn P<Q<2P. Aus Pⱼ<Qⱼ<2Pⱼ und dem Höhenverhältnis strikt zwischen 1/2 und 2 folgt Sʸʲ−Sˣʲ∈{0,1}. Mit Pⱼ₊₁=3Pⱼ+2^Sˣʲ und der analogen Q-Rekursion bleiben beide strikten Vergleiche erhalten. Die Vektoren der b Präfixsummen sind somit geordnet, und ihre Komponentensummen liegen in einem Intervall der Länge b. Gleiche Summe ergibt gleiche Tiefenwörter. Die binäre Maske erzwingt dann Gleichheit der Starts, weil ihre Differenz durch mindestens 2^b teilbar und kleiner als 2^b ist. Dies widerspricht der Injektivität.

Jede der u hohen Quellen trifft höchstens b+1 zyklische Fenster. Daher

    k ≤ (b+1)(u+1),    u ≥ ceil(k/(b+1))−1.

Hier wird die Idee von [Window42](formal/lean/CollatzFormal/Window42.lean) auf echte Höhenfenster übertragen. Es ist kein unmittelbarer Aufruf des dortigen Satzes über maximale Koeffizientenstellen. Der Mechanismus verlangt Ganzzahligkeit und liefert eine untere Grenze für u, nicht automatisch für r. Die Kombination mit der Obergrenze ist ein konkreter Forschungstest.

## 6. Kontrollbeispiel gegen einen reinen Bilanzbeweis

Das folgende kleine Rechenrezept erzeugt zwei rationale periodische Modelle. Es wurde im Rahmen der Beratung mit ganzen Zählern geprüft. Es verwendet keine gerundeten Höhen, keine Collatz-Suche und keine fremden Dateien.

```python
from collections import Counter
k, A = 47468, 75235
D = 2**A - 3**k
assert D > 0
for flip in (0, 35):
    S = [i*A//k - int(flip != 0 and i == flip) for i in range(k+1)]
    B = 0
    for s in S[:-1]:
        B = 3*B + 2**s
    z = B
    hits, distinct = [], set()
    high = 0
    elevated = 0
    assert B % D != 0
    for i in range(k):
        a = S[i+1]-S[i]
        assert a > 0 and z >= B and (3*z+D) % (2**a) == 0
        distinct.add(z % 1000000000000000003)
        assert z < 2*B or 10*z > 21*B
        if 20*z <= 21*B:
            hits.append(i)
        high = max(high, z)
        elevated += int(z >= 2*B)
        z = (3*z+D) >> a
    assert z == B and len(distinct) == k
    gaps = Counter(j-i for i,j in zip(hits, hits[1:]+[k]))
    print(B//D, high//B, gaps, 8*k-5*A-len(hits), elevated)
```

|Änderung|floor(N)|floor(Maximum/N)|12er|17er|29er|E|
|---|---|---|---|---|---|---|
|keine|1044289613|1|2414|701|227|227|
|S₃₅ um eins gesenkt|1044278632|2|2414|701|227|227|

Die 47468 verschiedenen Reste dienen nur als hinreichender Verschiedenheitsnachweis. Ein Primzahlargument ist unnötig. Die Zustände sind z/D, die Gleichung ist exakt 2^a xᵢ₊₁=3xᵢ+1. Wegen des Kegeltests sind die drei Zeitabstände jeweils eindeutig den Summen 19,27,46 zugeordnet. Im ersten Modell gilt r=0, im zweiten wurde direkt überprüft, dass auch dort kein erhöhter Punkt die reduzierte Bandlage trifft (es gab kein z mit 2B≤z≤21B/10 und das Maximum liegt unter 3B). Beide besitzen J=E=227. Damit entsteht kein zwingender weiterer Korrekturbedarf allein aus Bandlage, eindeutigen Zuständen, positiver Asymmetrie und exakter Plus-eins-Bilanz. Das zweite Modell übersteht sogar die reine Größenforderung aus Cycle.J06. Beide scheitern an der Ganzzahligkeit. Kein Gegenbeispiel zur Collatz-Vermutung.

**Unterscheidende Probe.** Die letzte Ausgabe elevated ist im ersten Fall 0 und im zweiten 1. Für eine ganzzahlige primitive Periode mit k=47468 und 2N≤2^31 erzwingt dagegen §5 mit b=31 mindestens ceil(47468/32)−1=1483 Quellen ab 2N. Damit trennt die geordnete Fensterzählung beide rationalen Modelle von einer ganzzahligen Belegung dieser Größenordnung. Sie verwirft nicht das gesamte Parameterpaar (k,A), denn eine andere Belegung könnte mehr hohe Zustände enthalten. Das zweite Modell kann auch nicht über eine bloße Mindestforderung von einem hohen Punkt entfernt werden.

## 7. Reproduzierbare kleine Grenztests

```python
from fractions import Fraction as F
R, lam = F(60001,20000), F(21,20)
def fits(d,s):
    return 3**d < lam*2**s and 2**s <= lam*R**d
assert [(d,s) for d in range(1,30) for s in range(49) if fits(d,s)] == [
    (12,19),(17,27),(24,38),(29,46)]
w, t = F(10001,10000), F(1001042869,1000000000)
assert w**5320 < 2 and 2**369 < lam**5320 < 2**375
assert 2**1054 < 3**665 < F(12000001,4000000)**665 < w*2**1054
assert t**665 < 2 and w*sum(t**(-i) for i in range(665)) < 480
```

Der nächste Schritt wäre eine unabhängige Prüfung und Formalisierung dieser Beratungsherleitungen nach Freigabe.
