# Beratungsanlage · Zwei Restmengen und eine Schranke für wiederholte Besuche

Stevan Menicanin, Projektleitung · Beratung vor Freigabe · Basis 3678e475aea28e2953b8a9c18b2562222ca19096

Die folgenden Herleitungen sind Arbeitsgrundlagen für die gemeinsame Entscheidung. Die neuen Aussagen sind nicht in Lean formalisiert. Die endlichen Zahlen sind auf dem Referenzstand nachgerechnet. Kein Zusatzzyklus wird vorausgesetzt, außer als ausdrückliche Bedingung eines Wenn-dann-Satzes.

## A. Was die 188.244 Klassen codieren

U ist die ungerade Abbildung. Alle Indizes beginnen bei null, die erste Tiefe steht an Wortposition eins. Für ungerade n≥7000 sei F₇ die Abwesenheit eines ungeraden 0<z<n mit U^b(z)=U^i(n), 0≤i,b≤7. Das ist ein Quadrat. Das Fenster aus Runde 45 mit I=R=7 enthält es echt als Indexmenge. F₇ ist daher keine Gleichsetzung beider Definitionen.

Schreibe x=n mod 4096 und t=n mod 2187. Die [Wortformel](COLLATZ_RUNDE43_EINMUENDUNG.md) legt ein Siebenerwort w mit Tiefensumme A und Offset B in genau einer Klasse x modulo 2^(A+1) fest. Jede dieser Klassen hat 2^(11−A) binäre Hebungen, wenn A≤11. Die [affinen Vergleiche ab 7000](COLLATZ_RUNDE43_RESTKLASSEN.md) gewährleisten die Gleichförmigkeit auf jeder Zelle. Daher genügt beim Nachrechnen ein Vertreter pro Wort und t. Ohne diese Schranken wäre die Stichprobe ungenügend.

**Endliches Ergebnis.** Unter den 85 nicht absteigenden Wörtern bleiben 46. Für ein solches w sei T(w) die Menge der t, bei denen der kleinere Partner im Quadrat fehlt. Es gibt genau zwei verschiedene nichtleere Mengen A₀⊂B₀. B₀ ist z.B. T(1111111). Die Zahlen 1,2,… im Wort bezeichnen exakte Zweierbewertungen.

|Wortanfang unter den 46|Wörter|x|zulässige t|Zellen|
|---|---:|---:|---:|---:|
|11|34|126|1.168|147.168|
|12|12|36|1.141|41.076|
|Summe|46|162|1.168 verschiedene|188.244|

A₀=B₀ ohne die 27 Hebungen von t≡60 mod 81. Die gesamte offene Relation ist somit ein Produkt aus 162 und 1.168 Resten abzüglich eines einzigen Rechtecks von 36·27=972 Zellen. Äquivalent treten 1.141 ternäre Spalten mit 162 zulässigen x und 27 mit 126 auf. Die 162 Zeilen enthalten 116 zusätzliche binäre Varianten gegenüber je einem Vertreter pro Wort. Für 1.168 t gibt es 1.166 zusätzliche Varianten gegenüber je einem Vertreter pro nichtleerem Spaltenprofil. Die übrigen Zeilen und Spalten sind leer. Diese Äquivalenz bezieht sich nur auf die Ja-Nein-Entscheidung für dieses Fenster.

**Konkreter Mechanismus.** Beim Anfang 12 muss die dritte Tiefe wegen 2^5>3^3 eins sein. Für 121 gilt nach direkter Rekursion B₁=1, B₂=5, B₃=23, also 16y=27n+23. Für das Konkurrenzwort (1,1,1,2,1,1,3) ist S=10. Die gemeinsame affine Gleichung reduziert sich auf

    81z = 64n − 33.

Damit z ganz genau für n≡60 mod 81, positiv, ungerade und kleiner für die betrachteten n. Die echte Rückwärtskette folgt aus der Wortmaske. Dieser eine Zeuge erklärt die fehlenden Zellen. Dass keine weiteren Unterschiede zwischen den beiden Profilen bestehen, ist ein endliches Exhaustionsergebnis. Es ist keine Behauptung über Fenster j>7.

Die maximal zusammengefassten ternären Restklassen von A₀ haben bei Modul 9,27,81,243,729,2187 die Anzahlen 1,5,11,14,18,16, zusammen 65. Bei B₀ lauten sie 2,3,9,14,18,16, zusammen 62. Drei vollständige Geschwister werden jeweils durch den Elternrest ersetzt. Das ist eine kanonische Zusammenfassung im ternären Baum, keine globale Minimalitätsbehauptung über beliebige Darstellungen.

### Zwei verschiedene Arten von Rückwärtsgleichheit

Für identische Mengen zulässiger binärer Partner gibt es die zwei Spaltenprofile oben. Für die Menge aller **legalen, tiefenbeschrifteten** U-Rückwörter bis Länge sieben ab n ohne Größenvergleich gibt es dagegen 443 Typen. Die 726 ternären Vielfachen von drei in B₀ teilen den Typ ohne positive Rückkante. Die übrigen 442 Einheiten sind einzeln unterscheidbar.

Beweis der zweiten Aussage. Gleiche Reste modulo 3^7 erlauben dieselben Rückwörter, weil jeder Schritt eine Dreierstelle verbraucht. Unterscheiden sich zwei Einheiten erstmals modulo 3^(s+1), s<7, so wähle für den ersten Wert s legale Rückschritte mit jeweils dreierfreiem Ergebnis. Das geht, da unter den drei gleichparitären Tiefen in sechs aufeinanderfolgenden positiven Tiefen genau zwei ein dreierfreies Ergebnis liefern. Die Differenz nach j gemeinsamen Schritten ist die alte Differenz mal eine Zweierpotenz geteilt durch 3^j. Bis j<s bleiben beide Werte Einheiten mit gleichem Rest modulo drei. Bei j=s unterscheiden sie sich modulo drei. Eine weitere legale Tiefe für den ersten ist beim zweiten unmöglich. Positivität folgt bei ganzzahliger Rückrechnung aus 2^a y−1>0. Der Typ ignoriert konkrete Höhen, den Vergleich z<n und seitliche Schnitte. Anschluss in Lean über die Wortrekonstruktion in Synthesis42 und die Differenzrechnung von Copy45.

### Weitere universelle und verteilte Merkmale

|n mod 9|0|3|6|7|1|
|---|---:|---:|---:|---:|---:|
|Zellen|39.366|38.880|38.394|38.718|32.886|

116.640 sind dreierteilbar, 71.604 dreierfrei. Alle erfüllen n≡3 mod 4, n mod 16 in {7,11,15}. Alle sieben Bilder sind strikt größer als n. Die Folge muss dabei nicht monoton sein. Die Tiefensumme 7,8,9,10,11 tritt in 18.688, 55.848, 64.976, 39.442, 9.290 Zellen auf. Die längste einzelne Tiefe in den 46 Wörtern ist vier. Am Anfang stehen genau 1,2,3,4,5,6 bzw. mindestens 7 Einsen in 41.076, 42.048, 35.040, 24.528, 17.520, 9.344 bzw. 18.688 Zellen. Multiplikationen folgen unter C niemals direkt aufeinander. Hier zählt eine Eins eine ungerade Operation mit genau einer anschließenden Halbierung. Für n≡−1 mod 4096 sind sogar mindestens elf Einsen erzwungen, die genaue Länge kann weiter wachsen. Jede Primzahl p≥5 ist zum Gesamtmodul teilerfremd. Jede offene Klasse enthält beliebig große Vielfache und Nichtvielfache von p, sogar jeden vorgegebenen endlichen p-adischen Bewertungswert. Das entscheidet nichts über Primzahlen in einer hypothetischen Periode.

## B. Separates Gitter für Zyklusminima

Unter der Annahme eines primitiven Umlaufs mit ungeradem Minimum N≥7000 darf jeder seiner ungeraden Punkte die nächsten sieben Schritte nicht unter N fallen. Definiere B₇ als die 226 binären Reste der 85 Wörter, die für jede Präfixsumme S_j, 1≤j≤7, die Bedingung 2^S_j<3^j erfüllen. Setze

    Z = {x mod 12288 : x mod 4096 in B₇ und 3∤x}.

Z hat 452 Elemente. Die 494.262 ungeraden Klassen ohne direkten Abstieg auf dem großen Modul teilen sich in 164.754 dreierteilbare und 329.508 dreierfreie Klassen. Die drei Werte ergeben sich aus 226 mal 2.187, 729 bzw. 1.458. Der zulässige Zyklus-Vorfilter umfasst damit 329.508 Klassen. Sein Schnitt mit F₇ umfasst 71.604. Wer F₇ für Zyklusminima verwendet, verliert ohne Rechtfertigung 257.904 Klassen. Keines dieser Gitter entscheidet die Existenz eines Zyklus.

### B1. Gitter im unteren Höhenbereich

Für **jeden** ungeraden Umlaufpunkt y im abgeschlossenen Band [N,21N/20] gilt y mod 12288 in Z. Denn mit S_j als Tiefensumme ab y gilt

    2^S_j ≤ (y/N)(3+1/N)^j ≤ (21/20)(21001/7000)^j.

Für j=1,…,7 ist dies strikt kleiner als die nächste Zweierpotenz über 3^j. Die Dreierfreiheit folgt aus dem Umlauf. Umgekehrt verspricht ein passender Rest nur die sieben lokalen Mindesttests. Die Bedingung gilt auch bei Umlauf über die gewählte Schnittstelle hinweg.

Sei g(r) der Abstand zum nächsten strikt größeren Vertreter von Z ab r∈Z, periodisch fortgesetzt. Dann ist für jeden anderen ungeraden Umlaufwert y>N

    y−N ≥ min(g(N mod 12288), floor(N/20)+1).

Für N≥7000 ist der erste Term stets kleiner. Die 452 Abstände reichen von 4 bis 108. Nur 30 beginnen mit Abstand 4, 422 mit mindestens 8. Bei r=2543 und 9775 beträgt er 108. Dies sind Zahlen des zulässigen Gitters, keine Häufigkeiten realer Zyklen. Die frühere niedrige Rangschranke in [Runde 29](COLLATZ_RUNDE29_P2_HOEHEN.md) ist als Vergleich erforderlich. Der Nutzen besteht in der restabhängigen Verschärfung am konkreten Schnitt.

### B2. Zeitabstand und Exponentenbudget

Für zwei aufeinanderfolgende Besuche im Band mit d≥1 ungeraden Schritten und S Halbierungen gilt

    3^d / 2^S < y_neu/y_alt ≤ (3+1/N)^d / 2^S,
    20/21 ≤ y_neu/y_alt ≤ 21/20.

Setze p=27d−17S und q=12S−19d. Dann sind p,q nichtnegative ganze Zahlen und

    d=12p+17q,   S=19p+27q.

Begründung. Für d=1,2,3 verbieten die obigen Ungleichungen jede Zweierpotenz, wie die beiden Tests im Rechenblock zeigen. Wegen 2^19<3^12 und (21/20)^12<2 gilt 2^(12S)>2^(19d−1), also q≥0. Schreibe R=21001/7000. Aus R^17<2^27 und (21/20)^17 R^68<2^109 folgt für d≥4

    2^(17S) ≤ (21/20)^17 R^(17d) < 2^(27d+1).

Das gibt p≥0. Die Inversion folgt aus 12·27−17·19=1. Das Zahlenpaar beschreibt Summen, es zerlegt das wirkliche Wort nicht automatisch in Teilwörter der Längen 12 und 17.

Bei m Besuchen in einer primitiven ungeraden Periode der Länge k mit Gesamttiefe A, einschließlich des letzten Übergangs zum ersten Besuch, folgt

    m ≤ Σ(p+q) = 8k−5A < (8−5 log₂3)k.

Der letzte Schritt benutzt 2^A>3^k. Auch ein einziger Besuch wird mit der vollen Rückkehrdauer gezählt. Gleichheit in der ersten Ungleichung verlangt ausschließlich (12,19) und (17,27). Vier aufeinanderfolgende Zwölfer sind unmöglich, weil (3^12/2^19)^4>21/20. Zwei aufeinanderfolgende Siebzehner sind unmöglich, weil (R^17/2^27)^2<20/21. Die reine Zeitbedingung lässt gemischte Folgen offen. Sie liefert keine universelle Entleerung. Die Methode knüpft an die [Nachbarbruchrechnung aus Runde 32](COLLATZ_RUNDE32_P3_MULTIPLIKATIVE_STRUKTUR.md) an.

**Verbindung mit der Rückkehrmarke.** Schreibe E=8k−5A−m. Jede Besuchslücke hat p+q≤E+1, daher d≤17(E+1). Jeder ungerade Zustand liegt höchstens 17(E+1)−1 Schritte nach dem vorangegangenen oder gerade erreichten Bandbesuch. Aus U(x)+1≤(3/2)(x+1) folgt für das ungerade Maximum M und die letzte Tiefe a vor N

    (2^a N+2)/3 ≤ M+1 ≤ (3/2)^(17(E+1)−1) · (21N/20+1).

Die linke Seite ist P+1 für den letzten Vorgänger P. Damit kostet eine große letzte Tiefe entweder zusätzliche Unterbrechungen oder weniger Bandbesuche. Beispielsweise ist E=0 mit a≥12 bereits unmöglich, weil (4096N+2)/3>(3/2)^16·(21N/20+1) für N≥7000. Das verbietet eine ganze gemeinsame Parameterfamilie, lässt E>0 und kleinere Marken offen. Nur eine unabhängig erzwungene große Höhe oder Tiefe erzeugt so einen zusätzlichen Preis. Es wäre unzulässig, E=0 aus der bloßen Existenz eines Zyklus abzuleiten.

### B3. Verknüpfung am ersten Schnitt

Mit der Notation von [Cut41](formal/lean/CollatzFormal/Cut41.lean) gilt am ersten positiven Koeffizientenschnitt ℓ die Identität Bℓ−DℓN=2^Sℓ(xℓ−N). Bei ℓ<k liefert B1 für N≥7000

    cℓ ≥ dℓ N + (1+dℓ) g(N mod 12288),
    cℓ=Bℓ/3^ℓ,   dℓ=(2^Sℓ−3^ℓ)/3^ℓ.

Somit scheidet die gesamte innere Familie aus, wenn eine unabhängig gültige obere Schranke diese rechte Seite strikt unterschreitet. Für ℓ=k bleibt cℓ=dℓN. Ein Nullrest darf nie mit einem positiven Mindestabstand behandelt werden. B1 stärkt die Zwei-Einheiten-Grenze der Dichotomie und verbindet sie mit bekannten lokalen Höhenideen. Ein quantifizierter Gewinn gegenüber allen früheren Schranken zusammen ist erst zu prüfen.

Für einen Vollumlauf bezeichne r_i(N) den i-ten positiven Rang im periodischen Gitter ab N mit r₀=N, H=floor(21N/20)+1. Aus B1 und B2 folgt für die sortierten Umlaufpunkte y_i mit Index ab null

    y_i ≥ min(r_i(N), H),   und y_i ≥ H für i≥8k−5A.

Außerhalb des Bandes bleiben die früheren Rangbedingungen gültig. Man nehme je Rang das Maximum gültiger Untergrenzen, dann summiere man log(1+1/(3y_i)) mit diesen Untergrenzen. Damit entsteht eine sichere obere Schranke für log(2^A/3^k). Dieses rangweise Verfahren ist gegenüber den Ausgangsrängen niemals schwächer. Es ist nicht automatisch besser als die längenunabhängige Schalenabschätzung. Keine Aussage über die Reihenfolge der sortierten Ränge in der Bahn.

## C. Rechenprotokoll

Im unveränderten Repository mit Python 3.11 oder neuer ohne Optimierung zuerst python -B verify43.py ausführen. Die unabhängige Periodenprüfung bestätigte die alte und neue Matrix einschließlich 52.884 zusätzlicher Ausschlüsse. Danach folgenden Block aus dem Projektstamm mit Python -B ausführen. Er liest die vorhandenen Resultate, wiederholt die affine Zählung und baut die Profile über echte inverse Bäume auf. Es werden keine Forschungstabellen überschrieben. Das Skript setzt auf den vorhandenen Beweis der Klassengültigkeit oberhalb der Schwelle auf. Keine vollständige Lean-Zertifizierung der Zählung.

```python
from research43 import *
from itertools import takewhile
data=json.loads((out/'results.json').read_text())
assert json.loads(json.dumps(coverage()))==data['seven']
rows={}
direct=Counter()
patterns={}
for u in words(7,11):
    if not safe(u): continue
    a,c=affine(u)
    d=2**(a+1)
    r=(2**a-c)*pow(3**7,-1,d)%d
    direct[u]=D//d
    openT=[]
    for j in range(T):
        n=r+d*((j-r)*pow(d,-1,T)%T)
        if n<H: n+=d*T
        y=n
        for i in range(8):
            if smaller(n,y,7): break
            y=step(y)[0]
        else: openT.append(j)
    if openT:
        patterns[u]=tuple(openT)
        for x in range(r,D,d): rows[x]=patterns[u]
cells=[(x,t) for x in rows for t in rows[x]]
assert len(cells)==188244
columns=Counter(t for x,t in cells)
profiles=Counter(tuple(x for x in rows if t in rows[x]) for t in columns)
B7=set()
for u,mul in direct.items():
    a,c=affine(u)
    d=2**(a+1)
    r=(2**a-c)*pow(3**7,-1,d)%d
    B7.update(range(r,D,d))
Z={x for x in range(3*D) if x%D in B7 and x%3}
def g(x):
    return next(i for i in range(1,3*D+1) if (x+i)%(3*D) in Z)
A,B=sorted(set(rows.values()),key=len)
assert set(A)==set(B)-set(range(60,T,81))
assert all((v==A)==(x%16==11) for x,v in rows.items())
assert all((v==A)==(u[:2]==(1,2)) for u,v in patterns.items())
print('direct words, binary, Z, lifted',len(direct),len(B7),len(Z),len(Z)*729)
print('open words, binary, ternary, columns',len(patterns),len(rows),len(columns),len(profiles))
print(Counter(map(len,patterns.values())),Counter(map(len,rows.values())),Counter(columns.values()))
print('mod9',Counter(t%9 for x,t in cells))
print('sums',Counter(sum(u) for u,v in patterns.items() for _ in range(len(v)*direct[u])))
print('runs capped',Counter(min(7,((x+1)&-(x+1)).bit_length()-2) for x,t in cells))
print('gaps',Counter(g(x) for x in Z))
def cylinders(seq):
    def rec(t,m):
        hit=sum(j in seq for j in range(t,T,m))
        if not hit:return Counter()
        if hit==T//m:return Counter({m:1})
        return sum((rec(t+j*m,3*m) for j in range(3)),Counter())
    return rec(0,1)
print('cylinders',cylinders(set(A)),cylinders(set(B)))
for j in range(1,8):
    assert 21*21001**j<20*2**((3**j).bit_length())*7000**j
    assert 20*3**j>21*2**((3**j).bit_length()-1)
assert 2**109*20**17*7000**68>21**17*21001**68
assert 2**27*7000**17>21001**17 and 21**12<2*20**12
assert 3**48*20>21*2**76 and 21*21001**34<20*7000**34*2**54
assert 4096*20*2**16*7000 > 3**17*(21*7000+20)
assert affine((1,2,1))==(4,23) and affine((1,1,1,2,1,1,3))==(10,2363)
assert max(map(max,patterns))==4
assert sorted(x for x in Z if g(x)==108)==[2543,9775]
assert len(cells)==sum(columns.values()) and len(columns)==1168
assert sum(t%3==0 for x,t in cells)==116640
assert sum(t%3!=0 and x%8==3 for x,t in cells)==15912
```

Der vollständige Rechenblock kann über den Marker python aus dieser Datei extrahiert werden. Die neue Beratung enthält keine weitere Fensterstufe.
