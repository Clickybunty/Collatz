# Mathematische Anlage zur Beratung 48

22.12.2026 · [Gutachten](FORSCHUNGSBERATUNG_RUNDE_48.md) · [Lemmaplan](COLLATZ_RUNDE48_STRATEGIEVORSCHLAG.md)

Die Statusangabe eines Abschnitts gilt für seine Folgerungen, soweit keine engere Angabe folgt.

## 1. Gemeinsames Gitter und Transport · mathematisch hergeleitet

Sei $x_i>1$ eine primitive Periode aus k verschiedenen ungeraden ganzen Zahlen, Indizes periodisch fortgesetzt, $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. Jeder Zielwert ist prim zu drei. Für ein offenes Wort setze $S_0=B_0=0$, $S_{j+1}=S_j+a_j$, $B_{j+1}=3B_j+2^{S_j}$. Dann $2^{S_j}x_j=3^jx_0+B_j$. Der Mittelpunkt x liegt nach p Schritten P, die Zukunft F beginnt mit seiner ausgehenden Kante und umfasst f Schritte. Präfixe für F beginnen neu bei null.

**Offene Masken.** Für einen ganzen Mittelpunkt x gilt
$$2^{S_P}x\equiv B_P\pmod{3^p},\qquad 3^fx+B_F\equiv2^{S_F}\pmod{2^{S_F+1}}.$$
Die erste Bedingung macht den ältesten Start ganz, die zweite das letzte Ziel ganz und ungerade. Alle Zwischenwerte sind ganz, weil vorwärts nur Zweiernenner und rückwärts nur Dreiernenner vorkommen. Rückwärtseinsetzen zeigt Ungeradheit. Positivität und Intervallauflagen sind separat zu schneiden. Für $f=0$ bleibt die Parität. Der chinesische Restsatz gibt genau eine Klasse modulo $D=2^{S_F+1}3^p$. Im Gitter $x=x_*+Dn$ ändert sich der älteste Start pro Schritt um $2^{S_P+S_F+1}$. Die Forderung, dass auch dieser Start dreierfrei ist, streicht genau eine Restklasse von n modulo drei. Alle späteren Punkte sind automatisch dreierfrei. Das gilt auch bei $p=0$. Bei einer identifizierten Periodennaht können weitere Bedingungen hinzukommen.

**B und C.** Gleiche beidseitige Wörter erzwingen $D\mid x_i-x_j$. Die Summe ist bei gleicher Zukunft automatisch gleich. Gleiche Summe allein genügt im Allgemeinen nicht. Für verschiedene Positionen modulo k folgt $|x_i-x_j|\ge D$. Bei $p=f=10,S_F=16$ ist $131072\cdot59049=7\,739\,670\,528$. Für t verschiedene Zentren in $[L,H]$ gilt bei $t\ge1$
$$H-L\ge D\,P(t),\qquad P(t)=3\lfloor(t-1)/2\rfloor+((t-1)\bmod 2).$$
Denn zwei aufeinanderfolgende Abstände überdecken mindestens drei Gittereinheiten. Die vorgeschlagene Grenze $t\le1+\lfloor(H-L)/D\rfloor$ ist korrekt und für $t\ge3$ oft zu schwach. Exakt zählt man n von $\lceil(L-x_*)/D\rceil$ bis $\lfloor(H-x_*)/D\rfloor$ ohne die gesperrte Klasse. Für Paare gibt es keinen universellen Zusatzfaktor allein aus dieser Sperre. Siehe [M01/M02, I01 und N09](COLLATZ_BEDINGUNGSKATALOG.md).

**Transportlemma.** Für zwei Kopien desselben b-Wortes, $b=p+f$, schreibe $\delta_j$ für die Wertdifferenz nach j Kanten. Für ganze wie rationale exakte Schritte gilt
$$\frac{\delta_0}{2^{S_b+1}}=\frac{\delta_p}{2^{S_b-S_p+1}3^p}=\frac{\delta_b}{2\cdot3^b}.$$
Das folgt durch Subtraktion. Der Quotient ist bei ganzen ungeraden Kopien ganz. Damit sind sämtliche Schnitte eines festen Worts als reine Distanztests **redundant**. Die zyklische Umnummerierung ist bijektiv auf ungeordneten Paaren. Bei mittransportierten Intervallen ist selbst die Liste offener Wege dieselbe. Bei unabhängig vorgegebenen Breiten $W_j$ nutze das Minimum von $W_j/(2^{S_b-S_j+1}3^j)$, noch besser den Schnitt aller auf einen Parameter zurückgerechneten Intervalle. Bei gleicher Breite maximiert man den Nenner. Von j zu j+1 ändert er sich um $3/2^{a_j}$. Es gibt keine universell beste Aufteilung. Bei festem Zentrum und wachsendem Gesamtwort können weitere gemeinsame Schritte helfen.

**Teiltreffer.** Man kürzt auf gemeinsames Suffix links und Präfix rechts. Sind die nächsten Tiefen nach b gleichen Schritten verschieden, ersetzt ihr Minimum m die 1 im Zweierexponenten, mit exakt ungeradem Restfaktor. Das folgt durch Ausklammern von $2^m$ aus der Differenz beider Rohwerte. [R30.cycleRun](formal/lean/CollatzFormal/ShiftRuns.lean) ist hierfür **bereits formal bewiesen**. Bei verschiedenen zyklischen Starts kommt eine Abweichung spätestens innerhalb k Schritten, sonst liefert dieselbe affine Fixpunktgleichung gleiche Starts. Für unterschiedliche Klassen $r_i,r_j$ modulo $D_i,D_j$ gilt ferner $\delta\equiv r_i-r_j\bmod g$ mit $g=\gcd(D_i,D_j)$. Kleinster möglicher Betrag bei Rest $0<r<g$ ist mindestens $\min(r,g-r)$, bei Rest null und Verschiedenheit mindestens g. Bei Klassenvereinigungen über erlaubte Paare minimieren. Getrennte gleiche Buchstaben ohne zusammenhängenden Kontext liefern keine pauschale Multiplikation.

## 2. Belegung und Vielfalt · mathematisch hergeleitet

Setze $N=\min x_i,M=\max x_i,A=\sum a_i,K=A\ln2-k\ln3>0$. Für festes k gibt es endlich viele $k\le A<2k$ aus $3+1/x_i<4$. Es genügen alle positiven Kompositionen, auf Wunsch bis Rotation. Wegen $K=\sum\ln(1+1/(3x_i))<k/(3N)$ ist $N<k/(3K)$ und ab dem Minimum $x_j+1\le(3/2)^j(N+1)$ für $0\le j<k$. Das ergibt endliche, meist grobe Listen ohne vorausgesetzte Rückkehrteilbarkeit. Alternativ ist das vollständige Entscheidungsverfahren pro Wort
$$G=2^A-3^k>0,\quad x_0=B_k/G.$$
Teste ganz, ungerade, größer eins, alle Schritte, Naht und Verschiedenheit. Das ist vollständig für jedes k. Es liefert keine endliche Obergrenze für alle k. Das Einsetzen dieses Fixpunkts in eine angeblich unabhängige lokale Liste würde den globalen Test vorwegnehmen.

**Bedarf.** Für eine Gruppe von n Zentren mit höchstens d möglichen b-Wörtern kommt eines mindestens $\lceil n/d\rceil$-mal vor. Für ein bestimmtes Wort w mit Kapazitäten $C_v$ der anderen gilt $t_w\ge\max(0,n-\sum_{v\ne w}C_v)$. Ohne Zwang kann die Häufigkeit null sein. Bei gemeinsamem Intervall erzwingt die Wiederholung $M\ge N+\min_w D_w\,P(\lceil n/d\rceil)$ für $n,d>0$. Eine Untergrenze für N selbst braucht z.B. $M\le\lambda N$ mit unabhängig bewiesenem $\lambda>1$. Für gute Fenster mit allen Punkten in $[N,2N)$ sind höchstens $b+1$ Typen möglich nach der Präfixordnung aus [R47](COLLATZ_RUNDE47_FENSTERZAEHLUNG.md). Dort liefert die gemeinsame Endrangrechnung bereits mehr als bloßes Schubfachzählen.

**Preis der Vielfalt.** Schreibe $t_w$ für zyklische Häufigkeiten an allen k Starts, $s(w)=\sum a$ im Wort. Dann
$$\sum t_w=k,\qquad \sum t_w(s(w)-b)=b(A-k).$$
Für d verschiedene Typen kostet schon je eine Kopie mindestens $F_b(d)$, die Summe der d kleinsten Überschüsse j mit Multiplizität $\binom{j+b-1}{b-1}$ (schwache Kompositionen, $b\ge1$). Also $F_b(d)\le b(A-k)$. Besser sortiert man nur bewiesen mögliche Typen. Bei höchstens C Kopien pro Typ muss $d\ge\lceil k/C\rceil$ gelten. Übersteigt der Preis dort das Budget, ist der Fall erledigt. Mit Einzelkapazitäten fülle die billigsten zuerst bis k Plätze erreicht sind, bei Platzmangel sofortiger Ausschluss. Für Tiefen ab s, $s\ge2$, gilt zusätzlich $\#\{i:a_i\ge s\}\le\lfloor(A-k)/(s-1)\rfloor$. Vorkommen in b-Fenstern zählen diese Stellen b-mal.

Das Tiefenwort hat Minimalperiode k durch die Fixpunkteindeutigkeit. Für seine biunendliche Fortsetzung gilt $d_b\ge\min(k,b+1)$. Denn bei $d_{j+1}=d_j$ hat jeder j-Faktor eindeutige Fortsetzung und der zyklisch durchlaufene Faktorgraph ist ein einziger Kreis, also $d_j=k$. Beginne mit $d_0=1$. Für festes b und wachsendes k ist selbst $F_b(b+1)$ konstant. Eine allgemeine Budgetlücke bleibt **offen**. Die Kanten w vom Präfix zum Suffix der Länge $b-1$ müssen einen zusammenhängenden ganzzahligen Umlauf mit gleichen Ein- und Ausgangshäufigkeiten bilden (isolierte Knoten ignorieren). Ein Eulerumlauf rekonstruiert ein zyklisches Wort, eventuell eine Potenz. Die Höhen und die primitive Belegung bleiben zu prüfen.

**Konfliktzahl.** Bei t Kopien in Breite W und $c=1+\lfloor W/D\rfloor$ zerlege ab dem linken Rand in c halboffene Zellen der Länge D. Jedes Paar in derselben Zelle verletzt den Abstand. Für $t=qc+r,0\le r<c$ gibt es mindestens $c\binom q2+rq$ Konflikte durch Ausgleich der Zellzahlen. Summieren nur über disjunkte Paarfamilien. Für die strengere Dreiersperre ist ein Dreifachkonflikt möglich, ohne ein zu enges Paar zu liefern.

## 3. Hall, Nachfolger und Verlust · mathematisch hergeleitet

Fixiere einen Parameterzweig einschließlich N und zulässiger Intervallauflagen. Bilde $\mathcal A_i$ aus offenen Masken mit lokal nachweisbaren Höhenauflagen. Bei unbekannten Zweigen vereinigen oder verzweigen. Für $h\ge0$ hat die Schale $[2^hN,2^{h+1}N)$ reduzierte Höhe $y=x/2^h$. Virtuelle Treffer erfüllen $20x\le21\cdot2^hN$. Über 665 Positionen gelten bei $N\ge4\,000\,000$ zwischen 46 und 47 virtuelle Treffer. Das ist zunächst eine Gruppenauflage. Nur nach Fixierung oder sicherer Projektion darf man einzelne Kandidaten streichen. Bei unbeschränkten Listen kann Hall hier nur an einer endlichen Vereinigung scheitern, etwa nach Beschränkung auf niedrige Kandidaten. Dann zählt das Defizit notwendige Ausweichstellen.

Drei Positionen mit Tiefe eins im Intervall [7,11] haben jeweils die zwei dreierfreien Kandidaten 7 und 11. Jedes Paar hat verschiedene Vertreter, alle drei zusammen nicht. Dies ist ein Beispiel für Listen, ohne Behauptung über drei real aufeinanderfolgende Positionen. Bei identischen Listen komprimiere den Bedarf. Allgemeiner gruppiere Werte mit gleichem Vektor der Listenzugehörigkeiten, zähle ihre Kapazität durch Intervallschnitt und CRT, gegebenenfalls Inklusion und Exklusion. Für Kosten müssen die verschiedenen Preise erhalten bleiben. Verschiedene gleich lange Zukunftswörter haben disjunkte Startlisten, weil der nächste Schritt deterministisch ist. Bei disjunkten Listen sind Einzelmaxima als freie Platzbelegung gleichzeitig erreichbar. Bei gleichen Zukünften und verschiedenen Vergangenheiten können die Listen überlappen.

**Verschobene Belegung.** Sei $T(x)$ der ungerade Nachfolger. Für jedes feste $d\ge0$ muss die Familie $T^d(\mathcal A_i)$ Hall erfüllen, weil $i\mapsto i+d$ die Positionen permutiert. So konkurrieren auch disjunkte Ausgangslisten um denselben späteren Wert. Etwa $7\mapsto11$ und $29\mapsto11$ bei Tiefen 1 und 3. Die Startlisten bestehen Hall, die Zielbilder scheitern. Dies erweitert die Anwendung von C05 im Katalog. Bei vollständiger beidseitiger Unterstützung $T(\mathcal A_i)=\mathcal A_{i+1}$ für alle i sind die endlichen Karten bijektiv und bloß verschobenes Hall bringt keinen Gewinn. Bei exaktem festen Wort und nichtleeren endlichen Listen folgt dann sogar die Rückkehr, weil die affine Komposition streng wachsend eine endliche geordnete Menge permutiert. Primitivität bleibt zu prüfen.

Für $q_N(x)=N(2^{h(x)}-1)/x$ gilt $Q=\sum q_N(x_i)$. Wähle eine endliche Menge von Verschiebungen J und nichtnegative, endlich unterstützte Preise $\lambda_{d,z}$. Dann
$$
L_J=\sum_i\min_{x\in\mathcal A_i}\left(q_N(x)+\sum_{d\in J}\lambda_{d,T^d(x)}\right)-\sum_{d\in J,z}\lambda_{d,z}
\ \le Q .
$$
Beweis durch Einsetzen der wirklichen Wahl. Für jedes d wird jeder Wert höchstens einmal belegt. Eine leere Liste schließt sofort aus. Für $J=\{0\}$ ist dies die übliche Zuordnungsdualität. Mehrere Bilder können eine Lücke zwischen linearer und ganzzahliger Optimierung lassen. Separate erfolgreiche Matchings müssen dieselben Startwahlen verwenden. Für ein beliebiges rationales Potential F darf man innerhalb des Minimums $F(Tx)-F(x)$ addieren, da die Gesamtsumme null ist. So lässt sich [Flow39](formal/lean/CollatzFormal/Flow39.lean) einbeziehen. Das Produkt aus [R36](COLLATZ_RUNDE36_K6_GLOBALE_KAPAZITAET.md) ist als Konkurrenztest mitzuführen.

**Direkt berechenbare Ergänzung.** Sei $H_i$ die Liste aller hohen Kandidaten, $B_i$ die der niedrigen. Für $I$ gilt $d_I=(|I|-|\bigcup_{i\in I} B_i|)_+$. Mindestens $d_I$ Positionen in I sind hoch. Summiere die $d_I$ kleinsten Zeilenminima von $q_N$ über $H_i$ in I (leere Zeile kostet unendlich). Dies liefert $L_I$. Für disjunkte I darf man summieren. Bei erzwungenen erhöhten virtuellen Treffern kostet jeder mindestens $10/21$. Bei fixierter hoher Schale sinkt der Preis mit x, also für eine Untergrenze die größten zulässigen Werte verwenden. Bloße Spreizung impliziert keinen monotonen Q-Zuwachs.

Mit $P_b$ als sicherer Obergrenze guter Fenster, $U_b=\max(0,\lceil(k-P_b)/(b+1)\rceil)$ und verifizierten unteren Grenzen $\underline u,\underline r$ ist damit
$$
Q_{\min}=\max\left(0,5\underline u/16,\max_{b\ge1}(U_b/3-1/12),
\underline u/4+19\underline r/84,\ L_J,\ \sum_{I\ \mathrm{disjunkt}}L_I\right)
$$
für jede fest gewählte disjunkte Familie zulässig. Verwende nur geprüfte b. Die alten Terme folgen aus [P5](COLLATZ_RUNDE47_KOMPENSATIONSKAPAZITAET.md). Für $N\ge4\,000\,000$ liefert die [Phasensumme](COLLATZ_RUNDE47_KEHRWERTBILANZ.md)
$$3NK<\sum N/x_i=\sum N/y_i-Q<480k/665-Q.$$
Damit genügt $Q_{\min}\ge480k/665-3NK$ in jedem Parameterzweig. Eine gleichmäßige solche Schranke ist **offen**. Für eine strikte Verbesserung in einer Lockerung mit $N=7$ verwende $\{7,17\},\{29\}$. Das gemeinsame Bild 11 der billigsten Wahl 7,29 erzwingt den Wechsel auf 17 mit Bild 13, Zusatz $7/17$. Der Preis $\lambda_{1,11}=7/17$ zertifiziert genau diesen Gewinn. Die Listen sind abstrakt, ohne Minimumsanker oder Anspruch auf eine Bahn.

## 4. Kantendefekt · mathematisch hergeleitet

Nimm zwei ganze ungerade Kandidaten x und y für i und i+1. Die linke Zukunft enthält a und danach ein gemeinsames Wort F der Summe S, die rechte beginnt mit F. Die linke Vergangenheit endet mit P der Länge p, die rechte mit P gefolgt von a. Verlange nur die jeweiligen offenen Masken aus Abschnitt 1. Dann gilt
$$2^{a+S+1}3^{p+1}\mid\varepsilon=3x+1-2^ay.$$
Denn $u=(3x+1)/2^a$ ist ganz und ungerade und hat dieselbe Zukunft F wie y. Also $2^{S+1}\mid u-y$. Ebenso ist $v=(2^ay-1)/3$ ganz und hat dieselbe Vergangenheit P wie x, also $3^p\mid x-v$. Nun $\varepsilon=2^a(u-y)=3(x-v)$. Bei einheitlichen Fenstern mit l vergangenen und f zukünftigen Kanten an beiden Zentren, $l,f\ge1$, setze $p=l-1$ und nimm die letzten $f-1$ Kanten der linken Zukunft als F.

Für unabhängige Intervalle $[L_i,H_i]$ liegt der Defekt zwischen $3L_i+1-2^aH_{i+1}$ und $3H_i+1-2^aL_{i+1}$. Kein Vielfaches schließt das Paar aus, nur null erzwingt die Kante, nur ein von null verschiedenes Vielfaches schließt eine echte Kante ebenfalls aus. Die strikte Betragsschranke ist hinreichend. Schärfe bei $p=S=0,a=1,x=7,y=17$ mit $u=11,v=11$ und Defekt −12. Lokal korrekt anschließbare Kandidaten können global unvereinbar bleiben. Sind hingegen an **einer** injektiven Wahl alle k Kanten samt Naht korrekt und alle Werte ungerade größer eins, liegt definitionsgemäß ein Zusatzzyklus vor. Der Defektsatz allein widerlegt keine solche Wahl.

## 5. Drei Belastungstests · vorläufig bestätigt durch exakte Kontrollrechnung

Basis [models.py](tools47/models.py) und [Daten](research/round47/models.json). Nummerierung I–III entspricht mode 0–2. Je $k=47468,A=75235,E=227,r=0$, die hohen Anzahlen sind 0, 1 und 19462. Ein Konflikt ist ein ungeordnetes Paar verschiedener Endindizes modulo k mit demselben vorhergehenden b-Wort und positivem rationalem Abstand **strikt kleiner** als $2\cdot3^b$. Keine Prüfung rationaler Teilbarkeit, keine Dreiersperre, kein Zusammenwerfen verschiedener b. Alle Starts einschließlich Naht. Erste Länge bezieht sich nur auf diesen Filter.

|Modell|Minimum abgerundet|erstes b|Paare dort|indexdisjunkt dort|Paare b=9|Typen b=20|Paare b=20|indexdisjunkt b=20|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|I|1044289613|9|64928|23730|64928|21|68752400|23728|
|II|1044278632|9|64903|23728|64903|42|68689113|23719|
|III|808216230|8|6166|3083|69137|63|23773460|23708|

Bei III sind das **23 773 459 weitere Paare** neben (40,52). Dessen Abstand liegt in $[29069423,29069424)$ gegenüber 6973568802. Bei b=8 genügen bereits die Endindizes (0,31867) mit Abstand in $[11802,11803)$ gegenüber 13122. Bei b=20 ist die ganze Spannweite in allen drei Modellen kleiner als die Schwelle, da $M<3N$ und $2N<2\cdot3^{20}$. Damit ist die Anzahl genau $\sum_w\binom{t_w}2$. Der gemeinsame Mechanismus ist geringe Wortvielfalt bei eng liegenden rationalen Höhen. Bei b=8 muss man innerhalb der Klassen sortieren. Im dritten Modell sind dort 6171 Endindizes betroffen, bei b=9 und 20 alle 47468. Die Paarzahl wächst nicht monoton, denn Verlängerung spaltet Klassen. So sind es bei III für b=16 bereits 30764816.

**Unabhängigkeit.** Die Tabelle maximiert nur disjunkte Endpaare. In einer sortierten Klasse kann der erste Wert bei zu großem Nachbarabstand nicht gepaart werden. Sonst kann man die ersten zwei paaren, denn zwei bisherige Partner weiter rechts können untereinander gepaart werden (beide liegen innerhalb der Schwelle vom zweiten). Bei nur einem bisherigen Partner genügt Austausch. Das beweist die Greedy-Regel. Überlappende Wege und der gemeinsame Fixpunkt verhindern eine Lesart als logisch unabhängige Ursachen. Eine Untergrenze für vollständig positionsdisjunkte Zeugen bei $b<k$ ist $\lceil m/(4b+1)\rceil$ aus m enddisjunkten Paaren, denn je Ende gibt es höchstens 2b andere Enden mit überschneidendem Fenster. Bei III und b=20 sind dies mindestens 293. Zusätzliche Schnitte derselben Fenster erzeugen nach Abschnitt 1 keine weiteren unabhängigen Zeugen.

**Reproduktion.** Python 3 mit aktiven Assertions. Das Programm zählt äquivalent am Start. Zur Gegenkontrolle wurden b=8,9,20 auch am Ende gezählt, mit Gruppierung nach den b vorangehenden Buchstaben modulo k und Schwelle $2\cdot3^b$. Die Fixkommadarstellung ist hier beweissicher für diese Vergleiche, weil die geprüften verschiedenen Nachkommateile modulo R eine Differenz genau auf der skalierten ganzzahligen Schwelle ausschließen. Der Fehler einer Differenz ist strikt kleiner als eine Einheit der letzten Stelle. Die Worterzeugung folgt R47 und ist keine unabhängige Rekonstruktion ihrer Modellannahmen.

~~~python
from collections import defaultdict
k,A=47468,75235
D=2**A-3**k
for m in range(3):
 S=[i*A//k-int((m==1 and i==35) or (m==2 and 13*k<=100*((i*A)%k)<=54*k)) for i in range(k+1)]
 a=bytes(t-s for s,t in zip(S,S[1:]))*2
 z=0
 for s in S[:-1]:z=3*z+(1<<s)
 B=z
 R=1<<64
 X=[]
 for i in range(k):
  X.append(z*R//D)
  z,t=divmod(3*z+D,1<<a[i])
  assert not t
 assert z==B and len(set(x%R for x in X))==k
 print('mode',m,X[0]//R)
 for b in range(1,21):
  g=defaultdict(list)
  for i in range(k):g[a[i:i+b]].append(i)
  count=match=0;ex=None;covered=set()
  for w,ids in g.items():
   ids.sort(key=X.__getitem__)
   l=0; prev=None;d=R*(2<<sum(w))
   for j,i in enumerate(ids):
    while X[i]-X[ids[l]]>=d:l+=1
    count+=j-l
    if j>l:
     covered.update((i,ids[j-1]))
     if not ex:ex=(ids[j-1],i,(X[i]-X[ids[j-1]])//R,d//R)
    if prev!=None and X[i]-X[prev]<d:
     match+=1;prev=None
    else:prev=i
  print(b,len(g),count,match,len(covered),ex)

~~~

## 6. Grenze jedes festen reinen Abstandshorizonts · mathematisch hergeleitet

Wähle teilerfremde A,k mit $1<A/k<2$, $K=A\ln2-k\ln3>0$. Verwende das mechanische Wort $S_i=\lfloor iA/k\rfloor$ auch für negative i, $a_i=S_{i+1}-S_i$. Für die eindeutige positive rationale periodische Lösung liefert Rückwärtsaufrollen mit $r_i=\{iA/k\}$
$$
x_i=\frac{\sum_{j=1}^k 3^{j-1}2^{-\lceil jA/k-r_i\rceil}}{1-e^{-K}}.
$$
Denn $S_i-S_{i-j}=\lceil jA/k-r_i\rceil$. Die Reste sind genau $0,1/k,\ldots,(k-1)/k$. Beim Wechsel zu einem höheren Rest nimmt kein Summand ab. Mindestens ein Summand verdoppelt sich, wähle j mit Bruchteil gleich dem höheren Rest. Sein alter Wert ist mindestens $3^{j-1}2^{-jA/k-1}\ge e^{-K}/6$. Jeder Summand wächst um höchstens Faktor zwei, der letzte bleibt gleich. Somit
$$
M<2N,\qquad \min_{i\ne l}|x_i-x_l|\ge\frac1{6(e^K-1)} .
$$
Die Werte sind verschieden, das Wort primitiv. Für genügend kleines K liegt auch N über eins, schon der erste Summand genügt. Die Nenner sind nach der Fixpunktformel ungerade und die Rotationszähler ebenfalls. Eine ganzzahlige Realisierung ist ausgeschlossen durch [Cycle.J06](formal/lean/CollatzFormal/Extremes.lean), die $M\ge2N+3$ verlangt.

Für jeden festen Horizont B wähle K so klein, dass die rechte Seite größer als $2\cdot3^B$ ist. Das ist möglich durch obere Kettenbruchkonvergenten von $\log_2 3$ (irrational durch Primfaktorzerlegung, alternierende Seiten und Fehler unter $1/k^2$). Dann bestehen alle reinen Tests für $p+f\le B$ nach Transport zum Ende. Auch die einfache Spannweitenforderung für t Kopien folgt durch Sortierung. Mit Faktor zwei Reserve reicht es sogar für die stärkere M02-Spanne, da $P(t)\le2(t-1)$. Damit ist eine universelle Erkennung rationaler Nichtganzzahligkeit allein durch diese festen Abstandstests **widerlegt**.

**Konkrete Kontrolle für B=20.** Wähle $A=217976794617,\ k=137528045312$. Der ggT ist eins. Mit $z=(n-1)/(n+1)$ und $l(n)=2\sum_{j=0}^{79}z^{2j+1}/(2j+1)$ gilt $0<\ln n-l(n)<2z^{161}/(161(1-z^2))$ für n=2,3. Einsetzen mit gegensinnigen Endpunkten ergibt $8.98\cdot10^{-13}<K<9.00\cdot10^{-13}$. Wegen $e^K-1\le K/(1-K)$ ist der Mindestabstand größer als $10^{11}$. Dafür braucht man keine Simulation der Periode. Dieses vierte Modell hat andere Parameter und keine hohen Zustände. Es übersteht weder J06 noch den Anspruch auf ganzzahlige Masken. Ein Modell gleicher Parameter wie III mit allen bisherigen Strukturfiltern ist damit **offen**.

## 7. Asymmetrie und Rückkehr · mathematisch hergeleitet

Mit $z_i=2^{S_i}x_i/4^i$ folgt $z_i-z_{i+1}=2^{S_i}(x_i-1)/4^{i+1}>0$ direkt aus $4x-(3x+1)=x-1$. Auch $(x-1)/(3x)=1/3-1/(3x)$ ist korrekt. Der Verlust summiert sich bei Rückkehr zu $x_0(1-2^{A-2k})>0$. Die Normierung ist selbst nicht periodisch. Der Rest $\Delta=Gx_0-B_k$ verschwindet genau bei affiner Rückkehr längs der vorgegebenen Schritte. Die Logbilanz ist bei tatsächlichen positiven Schritten äquivalent zur Rückkehr durch Teleskopieren. Für lose Listen ist sie nur eine notwendige Bedingung. Ohne unabhängige Einschränkung von $x_0$ darf man weder $\Delta\ne0$ noch einen zusätzlichen Zustand folgern. Die arithmetischen Masken, Injektivität und die Kosten tatsächlich erzwungener Schalen liefern die zusätzliche Information. $E=c+r$ zählt strukturelle Abweichungen, Q misst eine andere Größe. Ein 29er kostet nicht automatisch einen hohen Zustand.
