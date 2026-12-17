# Forschungsberatung vor Runde 38 · Was kostet eine gemeinsame Reservierung?

Stevan Menicanin · ChatGPT · Codex · Beratung auf Stand 098a82cd31a7b6fad0713c057cf3f935d818b79a

**Empfehlung.** Zuerst gemeinsame Reservierung an genau einer Kante gegen die vollständigen bisherigen Einzelpreise prüfen. Bereits Zeile 21 liefert dafür eine positive lokale Kontrolle. Die beiden Endwerte 1607 und 2411 bestehen einzeln alle gemischten K6-Preise und scheitern als Paar am reinen Produkt. Dieselbe Rechnung liefert eine diskrete multiplikative Lücke. Das Wort war schon in Runde 37 ausgeschlossen. Die wissenschaftlich offene Frage ist der zusätzliche Gewinn auf Wortebene.

[Strategie, präzise H2-Fassung, Lemmas und Prioritäten](COLLATZ_RUNDE38_STRATEGIEVORSCHLAG.md). Die Vorprüfung hier betrifft nur ein bekanntes Wort und zwei Primzahlen. Es gab keinen neuen Längensuchlauf.

## P1 · Eine Kante genügt lokal

Wir verwenden [Zeile 21](COLLATZ_RUNDE37_GEGENMODELLE.md) mit nullbasierten Stellen, k=46, A=73, N=31 und den ursprünglichen V2-Listen X vor jedem Preis. Ihre 122 Einträge sind sämtlich verschieden. Damit ist jede Zeilenwahl injektiv, auch nach gemeinsamer Fixierung. Hall-Konkurrenz trägt zu diesem speziellen Widerspruch nichts bei.

Setze $f(x)=(3x+1)/x$, $P(t)=\prod_{i<46}f(t_i)/2^{73}$ und $D(t)=\sum_{i<46}[1+(3-2^{a_{i-1}})t_i]$ mit zyklischem Vorgänger. Bei jeder echten Belegung sind P=1 und D=0 notwendig. Ausgangsvektor ist $Z_i=\max X_i$. Jede Zeile der Tabelle ändert **nur** die genannten Einträge von Z. Wegen der Monotonie von f minimiert Z das Produkt, auch nach den jeweils fest vorgegebenen Änderungen. Die Vergleichszahlen sind exakt abgerundete rationale Werte.

|Änderungen an Z|D|$\lfloor10^{12}P\rfloor$|
|---|---:|---:|
|24→1055|−12|1000004852916|
|25→1583|−24|1000002508619|
|25→1607|0|999999364472|
|25→1607, 22→467, 36→4375|0|1000017442072|
|26→2411, 36→4375|0|999999398237|
|26→2411, 22→467, 36→4363|0|1000017476984|
|25→1607, 26→2411|−24|1000000726965|

**Einzelprüfung.** Zu jeder der beiden Fixierungen gibt es zwei vollständige injektive Zuordnungen mit D=0, eine oberhalb und eine unterhalb des Produktziels. Bei jedem [K6-Preis](COLLATZ_RUNDE36_K6_GLOBALE_KAPAZITAET.md) ist der Quotient des Belegungswerts zum Ziel $B^{pD}P^q$. Für q positiv wähle den oberen Zeugen, für q negativ den unteren, für q null einen beliebigen der beiden. Der Quotient ist mindestens eins. Also kann kein zulässiges striktes duales Zertifikat existieren, unabhängig von p und B. Diese Zeugen belegen das Überleben im ursprünglichen Y. Die übrigen Stellen müssen dafür keine gemeinsame Bahn bilden.

**Paarprüfung.** In $X_{25}=(1583,1595,1607,1619)$ und $X_{26}=(2363,2375,2387,2399,2411,2423,2435)$ gibt es für die Tiefe eins genau 1583→2375 und 1607→2411. Die erste Kante verliert 1583 bereits durch einen Einzelpreis. Die zweite besteht den H-Test auf diesem Abschnitt. Zusammen fixiert überschreiten ihre beiden Werte selbst beim kleinsten Gesamtprodukt das Ziel relativ um mindestens $726965/10^{12}$. Der strikte Test erfolgt auf dem ursprünglichen X. Somit ist **der gesamte Ein-Kanten-Abschnitt** nach gemeinsamer Reservierung leer. Zwei Stellen sind für einen Zusatzgewinn gegenüber denselben Einzeltests minimal.

**Grenze des Befunds.** H hat einen Existenzquantor über Abschnitte. Derselbe Kandidat scheitert bereits auf [24,26] nach Entfernung von 1055. Auch 1607 hat in $X_{24}$ keinen exakten Vorgänger und der Nachfolger von 2411 ist 3617 außerhalb von $X_{27}$. Wer über mehrere Kanten immer weiter exakte Unterstützung fordert, erkennt diese Schwäche ebenfalls. Ein fairer späterer Vergleich muss solche Verfahren separat ausweisen. Die neue Paarprüfung gewinnt hier gegenüber der isolierten H-Prüfung auf [25,26]. Sie liefert keinen neuen ausgeschlossenen Zykluskandidaten gegenüber Runde 37.

### Reproduktion der kleinen Kontrolle

Vom Projektstamm mit Python und aktivierten Assertions ausführbar. Das Programm liest die Gitterdefinition aus [verify37.py](verify37.py). Die Preisrechnung, die Kanten und die Primzeugen werden direkt geprüft.

~~~python
from verify37 import boxes, factor
from math import prod, isqrt

w = list(map(int, "1111221211211123112121111111331111121243121126"))
X = boxes(31,w)
assert sum(map(len,X)) == len(set().union(*X))
Z = [g[-1] for g in X]
def test(changes):
    t = [changes.get(i,x) for i,x in enumerate(Z)]
    assert all(x in g for x,g in zip(t,X))
    d = sum(1+(3-2**w[i-1])*x for i,x in enumerate(t))
    return d, (10**12 * prod(map(factor,t))) // 2**73
cases = [{24:1055},{25:1583},{25:1607},
         {25:1607,22:467,36:4375},{26:2411,36:4375},
         {26:2411,22:467,36:4363},{25:1607,26:2411}]
for K in cases:
    print(K,test(K))
assert [(x,y) for x in X[25] for y in X[26] if 3*x+1==2*y] == [(1583,2375),(1607,2411)]
for p in (1607,3617):
    assert all(p%d for d in range(2,isqrt(p)+1))
    print(p,[(i,x,x%p,(3*x+1)%p) for i,g in enumerate(X)
             for x in g if x%p==0 or (3*x+1)%p==0])
~~~

### Drei und mehr Stellen

Bei unabhängigen Zeilen lässt sich die Lage vollständig erklären. Setze $s=-\log P(Z)$ und $\delta_i=\log(f(u_i)/f(Z_i))\ge0$. Die untere Produktgrenze nach Reservierung J scheitert genau bei $\sum_{i\in J}\delta_i>s$. Die obere Seite folgt spiegelbildlich aus den Minima. Damit sind drei gemeinsam notwendige Stellen denkbar, wenn alle Paarsummen passen und die Dreiersumme zu groß ist. In einer abstrakten Produktbox mit relativen Wahlfaktoren 1 und 2 und Ziel 4 bestehen alle ein- und zweifachen Fixierungen auf 2. Drei solche Fixierungen scheitern. Dies ist ein Modellbeispiel.

Bei überlappenden Fenstern müssen gemeinsame Positionen identisch sein. Werte, Faktoren und additive Beiträge werden nur einmal gezählt. Entfernte Fenster können über gemeinsame Wertvorräte, globale Budgets und fortwirkende Fehlerbindungen konkurrieren. Die Lücke zwischen ihnen bleibt als eigener Außenbereich bestehen. Am zyklischen Übergang sind k und 0 dieselbe Position. Die originale H-Regel erlaubt keine beliebige Erweiterung über die Anker hinweg. Für solche Erweiterungen ist eine eigene Notwendigkeitsprüfung erforderlich.

## P2 · Restbudget und scharfe Extremwerte

Schreibe $r(x)=f(x)/3$, $b(x)=\log r(x)$ und $\rho=2^A/3^k$. Für eine injektive Reservierung u auf J mit m freien Stellen gilt
$$R_J=\log\rho-\sum_{i\in J}b(u_i),\quad e^{R_J}=\rho/\prod_J r(u_i),\quad Q_J=3^m e^{R_J}.$$
Die Präfixrekursion folgt durch Wegnehmen eines Faktors. Für m>0 ist $R_J>0$ notwendig, für m=0 muss es null sein. Auf einem exakten Präfix gilt zusätzlich $R_j=\log(2^{A-S_j}N/(3^{k-j}x_j))$. Der bereits exakte Teil enthält deshalb in der logarithmischen Darstellung keine weitere unabhängige Information.

Sei $\mathcal F_J$ die Menge der vollständigen injektiven Außenwahlen aus X ohne reservierte Werte. Leerheit ist ein Hall-Konflikt. Sonst liefern Minimum und Maximum von $\sum b$ über diese **selben Zuordnungen** die schärfsten Intervallgrenzen im Matchingmodell. Unterhalb des Minimums ist das verbleibende Budget zu klein, oberhalb des Maximums zu groß. Randgleichheit lässt nur Optimierer übrig. Für die nächste Stelle i teste jeden zulässigen Wert y gegen die Grenzen für $J\cup\{i\}$ und $R_J-b(y)$. Auch die billige Schranke $b(y)\le R_J$ liefert bei positivem Budget $y\ge1/[3(e^{R_J}-1)]$, strikt bei weiteren freien Stellen. Beide Richtungen gleichzeitig sind sinnvoll, wenn die Anker dieselben Stellen nur einmal belasten und dasselbe Außenmatching verwendet wird.

**Rechenwahl.** Logarithmen erklären Beiträge und erlauben gute Heuristiken. Das letzte Urteil braucht nur positive rationale Produkte, Kreuzmultiplikation und bei Bedarf Kürzungen. Für reine Produktkosten genügt sogar ein sortierter Matchingaufbau, weil f nur vom Wert abhängt. Bei gemischten Preisen hängt die Kostenzeile über die Eingangstiefe von der Position ab. Die K6-Regel enthält bei **derselben** Fixierung die reinen Extremtests als Spezialfall. Die gemeinsame Fixierung verändert den zulässigen Bereich. Einzeln angewandte vollständige K6-Tests decken das Paarbeispiel nicht ab.

## P3 · Was der Überschuss bei 1055 tatsächlich misst

$x-1$ ist der positive Fehlbetrag von $3x+1$ gegenüber $4x$. Bezogen auf $3x$ ist er $(x-1)/(3x)=1/3-1/(3x)$. Der tatsächliche Zuschlag gegenüber $3x$ ist $1/(3x)$. Dessen logarithmische Wirkung ist b(x). Der relative Fehlbetrag wächst mit x, b(x) fällt. Für $z_i=2^{S_i}x_i/4^i$ folgt
$$z_0-z_k=\sum_{i<k}2^{S_i}(x_i-1)/4^{i+1}.$$
Bei Rückkehr ist links $N(1-2^{A-2k})$. Dieselbe Unterscheidung erscheint logarithmisch als $\log(4/3)-b(x)>0$ gegenüber der symmetrischen Referenz. Auf einem Zyklus ergibt ihre Summe $(2k-A)\log2$. Diese positive Summe ist mit veränderter Normierung vereinbar.

Die Zahl zu 1055 ist korrekt als **mindestens 0,0004852916 Prozent relativer Produktüberschuss**, bei Zielmarke 100 Prozent also ebenso viele Prozentpunkte darüber. Sie ist weder der lineare Fehlbetrag 1054 noch unmittelbar der logarithmische Abstand. Sie entsteht aus der kleinsten verfügbaren gemeinsamen Kompensation bei dieser Festlegung. Ein kleineres x verbraucht mehr logarithmisches Budget. Erst notwendige Grenzen für die anderen Werte verhindern den Ausgleich. Eine universelle Folgerung bräuchte einen Beweis, dass in jedem zulässigen Wort mindestens ein ganzer Abschnitt alle Ausweichmöglichkeiten verliert.

## P4 · Eine echte multiplikative Lücke

**Die Einzelfixierung 1607 reicht für einen diskreten Gegenbeleg.** Die beiden Zeugen mit D=0 schließen das Ziel strikt zwischen ihren Produkten ein. Unter allen 122 Einträgen ist 1607 der einzige durch die Primzahl 1607 teilbare Nenner. Kein Zähler $3x+1$ ist durch 1607 teilbar. Damit hat jedes Produkt nach dieser Fixierung Bewertung −1 statt null. Bei Fixierung 2411 ist $3\cdot2411+1=7234=2\cdot3617$ der einzige Träger der Primzahl 3617 und die Bewertung ist +1. In beiden Fällen liegt das verlangte Restprodukt strikt innerhalb des Extremalintervalls und ist unerreichbar, selbst mit den additiven Nullzeugen auf beiden Seiten. Die Zeugen verwenden die ursprünglichen Listen und Injektivität. Das ist keine Aussage über Produkte nur bereits vollständig exakter Wege.

Allgemein addieren sich $\nu_p(3x+1)-\nu_p(x)$. Die volle Zweierbewertung ist durch die vorgeschriebenen Ausgangstiefen und ungeraden Eingaben bereits A. Die Dreierbewertung verschwindet bei Dreierfreiheit. Für p≥5 sind einseitige Träger, erzwungene Überschüsse oder Lücken in der Menge erreichbarer Bewertungssummen interessant. Auf jeder exakten Strecke kürzen sich alle inneren Zustände. Für ungerade p bleiben nur die Randbewertungen. Eine Verzweigung nach bereits gekürzten Innenfaktoren kann daher redundant sein.

Bei modularen Produkten sind nichtinvertierbare Nenner vorab über Bewertungen abzuspalten oder die ganzzahligen Kreuzprodukte zu vergleichen. Für gekürzte Brüche a/b und c/d ergibt Ungleichheit den Abstand mindestens $1/(bd)$. Diese Schranke setzt die Ungleichheit voraus. Primphasen oder unvereinbare Belegungen müssen sie erst begründen. Die endliche Betrachtung aller auftretenden Primzahlen mit **einer gemeinsamen Wahl** ist äquivalent zur rationalen Produktgleichheit. Unabhängige Zeugen für jede Primzahl genügen nicht. Ziel sollte ein kleiner gemeinsamer Nachweis vor vollständiger Rekonstruktion sein. Die zwei Einzelprimzahlen aus Zeile 21 sind dafür Kontrollen, ihr Nutzen gegenüber gestützter exakter Nachbarschaft ist noch offen.
