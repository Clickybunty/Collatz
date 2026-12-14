# Wiederherstellung verlorener Teilbarkeiten bei Collatz

14. Dezember 2026 · [Vorbericht zur Fortsetzung](FORSCHUNG_ERZWUNGENE_BRUCHREKONSTRUKTION.md) · [Frühere Grenze fester Primzahllisten](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md)

**BEWIESEN.** Bei zwei verbleibenden ungeraden Schritten können mehrere Primzahlpotenzen einzeln erfüllbar sein und einander beim gemeinsamen Exponenten ausschließen. Für 5 und 13 tritt dieser Konflikt schon nach einem gemeinsamen Nullrest auf (§§ 2–3).

**WIDERLEGT.** Die Vermutung, eine verlorene gemeinsame Teilbarkeit müsse dauerhaft verloren bleiben, scheitert bereits bei denselben Gesamtzahlen $k=40,A=64$. Allgemeiner lassen sich beliebige vorab ausgewählte endliche Primzahlmengen mit ihren vollen Potenzen in $D$ gemeinsam verlieren und zurückgewinnen, selbst mit striktem innerem Minimum (§§ 4–6).

**OFFEN.** Ob dabei für ein neues primitives Wort alle Primzahlpotenzen des jeweils entstehenden $D$ getroffen werden können. Ein fester Modul und der vom gesamten Wort abhängige Rückkehrteiler sind logisch verschiedene Prüfungen.

## 1. BEWIESEN – Das zeitliche System und die Bedeutung der Null

Es gelten nur $x_{i+1}=(3x_i+1)/2^{a_i}$ mit positiven ungeraden $x_i$ und $a_i=v_2(3x_i+1)$. Für Wörter positiver Exponenten gelten

$$
S_0=B_0=0,\quad S_{j+1}=S_j+a_j,\quad B_{j+1}=3B_j+2^{S_j},\qquad
B_k=\sum_{i<k}3^{k-1-i}2^{S_i}.
$$

Setze $A=S_k$, $D=2^A-3^k$. Eine positive Rückkehr verlangt $D>0$ und $B_k=DN$. Für $k>1$ ist dann $A\ge4$ und $D\equiv5$ oder $7\bmod8$, also $D>1$ und $\gcd(D,6)=1$. Die Eins schließt mit $k=1,A=2,D=B_1=1$. Hier ist keine Primzahlprüfung nötig. Ein einzelner positiver Fixpunkt verlangt $(2^{a_0}-3)N=1$ und ist damit eindeutig.

Für ungerades $M>1$ sei $h=\operatorname{ord}_M(2)$, die kleinste positive Potenzlänge mit $2^h\equiv1\bmod M$. Das gekoppelte System hat Zustand $(r,s)=(B_j\bmod M,S_j\bmod h)$. Sein Schritt ist

$$
(r,s)\longmapsto(3r+2^s,\ s+a_j)\pmod{(M,h)}.
$$

Der aktuelle Exponent kann den sofort folgenden Zählerrest nicht verändern. Er setzt die Phase für den nächsten Beitrag. Die normierte Variable $z_j=2^{-S_j}B_j\bmod M$ hat dieselben Nullzeiten und erfüllt $z_{j+1}=2^{-a_j}(3z_j+1)$. Ab $z_j=0$ wird der nächste Wert eine Einheit. Bei $3\mid M$ kann nach dem Start nie ein Nullrest auftreten, weil $B_j\equiv2^{S_{j-1}}\bmod3$ für $j\ge1$. Für Rückkehrteiler genügt daher der Fall $\gcd(M,6)=1$.

Am Schnitt $uv$ mit $|u|=j$ und $|v|=t$ ergibt die Transportformel aus dem Vorbericht

$$
2^{-S_j}B(uv)\equiv 3^t z_j+B(v)\pmod M.
$$

Die exakte Bedingung für eine Fortsetzung ist somit $B(v)\equiv-3^t z_j\bmod M$. Bei vorherigem Nullrest entscheidet nur das Restwort. Für mehrere Module ist ihr kgV einzusetzen. Für eine Primzahlpotenz $p^e$ müssen beim Addieren der beiden Terme entweder beide durch $p^e$ teilbar sein oder beide dieselbe Bewertung $d<e$ haben und nach Division durch $p^d$ entgegengesetzte Reste modulo $p^{e-d}$ besitzen. Bei verschiedenen Bewertungen unterhalb der geforderten Schwelle bleibt die kleinere stehen. Dies folgt durch Ausklammern der kleineren Primzahlpotenz.

**Echte Realisierung und Minimum.** Für jedes endliche Wort gibt es genau eine ungerade Startklasse modulo $2^{A+1}$, bestimmt durch $3^kN+B_k\equiv2^A\bmod 2^{A+1}$. Die 3 ist invertierbar. Aus $Z_i=3^iN+B_i$ und $3Z_i=Z_{i+1}-2^{S_i}$ folgt rückwärts $v_2(Z_i)=S_i$. Damit sind alle Bewertungen exakt. Bei festem Start gibt es hingegen nur eine einzige Fortsetzung.

Für die strikte innere Minimumsbedingung ist zusätzlich für jedes $0<i<k$ genau

$$
(2^{S_i}-3^i)N<B_i
$$

zu prüfen. Positive linke Koeffizienten liefern echte obere Grenzen für die Startklasse. Sind alle $2^{S_i}<3^i$, liegen alle inneren Zustände automatisch höher. Ein letzter Abstieg beendet dann den Versuch. Eine tatsächliche Minimumsperiode verlangt außerdem $x_k=N$.

## 2. BEWIESEN – Vollständiger Test für zwei verbleibende Schritte

Fixiere das Präfix $u$, den endgültigen Teiler $D>1$ und das Restbudget $H=A-S_j$. Für zwei Schritte $v=(a,b)$ mit $a+b=H$ ist $B(v)=3+2^a$. Damit lautet der einzige gemeinsame Exponententest

$$
2^a\equiv T=-3-9z_j\pmod M,\qquad M\mid D.
$$

Für eine Rückkehr zum strikten Minimum ist $1\le a\le H-2$, weil der letzte Exponent $b\ge2$ sein muss. Für einen bloßen Resttest ohne Vorgängerforderung genügt $a\le H-1$.

**Satz.** Zerlege $M=\prod P_i$ in paarweise teilerfremde Primzahlpotenzen. Für jede setze $h_i=\operatorname{ord}_{P_i}(2)$. Eine gemeinsame modulare Lösung im verlangten Intervall existiert genau dann, wenn

1. $T$ in jeder von 2 erzeugten Untergruppe der Einheiten modulo $P_i$ liegt,
2. für die damit bestimmten Klassen $2^{d_i}\equiv T\bmod P_i$ stets $d_i\equiv d_l\bmod\gcd(h_i,h_l)$ gilt,
3. die resultierende Klasse modulo $\operatorname{kgV}_i h_i$ einen Vertreter im Intervall hat.

**Beweis.** Die Lösungen je Primzahlpotenz sind genau $a\equiv d_i\bmod h_i$. Der allgemeine chinesische Restsatz für diese möglicherweise nicht teilerfremden Ordnungen liefert 2 und die gemeinsame Klasse. Der Intervallschnitt liefert 3. Umgekehrt erfüllt jeder solche Vertreter die verlangte Kongruenz modulo allen $P_i$ und damit modulo $M$. Ein Konflikt in 1–3 schließt das ganze Präfix mit diesem Restbudget aus. Eine bestandene Prüfung ist zunächst nur modular. Für festes $N$ müssen die tatsächlichen Exponenten, das Minimum und der Endwert zusätzlich passen.

**Verallgemeinerung auf eine bewegliche Grenze.** Sei $u$ fest, $v$ nichtleer und nur $a$ im Wort $u(a)v$ veränderlich. Zum Ausgleich des Gesamtbudgets darf der letzte Exponent von $v$ angepasst werden, da er $B(v)$ nicht beeinflusst. Für $t=|v|$ ist die Bedingung

$$
2^a B(v)\equiv-3^t(3z_j+1)\pmod M.
$$

Mit $g=\gcd(B(v),M)$ muss $g$ die rechte Seite teilen. Danach kann man durch $g$ teilen und $B(v)/g$ modulo $M/g$ invertieren. Für $M/g>1$ greift derselbe Exponententest. Bei $M/g=1$ genügt die erste Teilbarkeitsprüfung. Damit gilt das Ausschlusskriterium auch bei beliebig langen festen Zwischenstücken.

## 3. BEWIESEN – Ein echter Konflikt zwischen 5 und 13

Nach $B_j\equiv0\bmod65$ muss der Zweischrittstest $2^a\equiv-3\bmod65$ lösen. Es gelten

| Modul | Ordnung von 2 | Erforderliche Exponentenklasse |
|---:|---:|---|
| 5 | 4 | $a\equiv1\bmod4$ |
| 13 | 12 | $a\equiv10\bmod12$ |
| 25 | 20 | $a\equiv17\bmod20$ |

Diese Werte folgen durch Potenzieren. Beispielsweise sind $2^6\equiv-1$ und $2^4\not\equiv1\bmod13$, ferner $2^{10}\equiv-1$ und $2^4\not\equiv1\bmod25$. Modulo 5 muss $a$ ungerade sein, modulo 13 gerade. Die Restklasse $-3$ existiert modulo 65, liegt aber nicht in der von 2 erzeugten Untergruppe. Dasselbe Hindernis gilt für $25\cdot13=325$.

**Rotationsunabhängiger Ausschluss.** Ist $65\mid D$ und hat irgendeine zyklische Rotation ein Präfix der Länge $k-2$ mit $65\mid B_{k-2}$, so ist eine ganzzahlige Rückkehr unmöglich. Denn bei einer Periode wäre jede Rotation geschlossen. Diese Prüfung setzt keine Wahl des Minimums voraus.

**Gegenprüfung einer scheinbaren Klasse.** Wähle $k=4s+2$ mit $s\ge1$ und ein Präfix, das aus $s$ Viererblöcken mit jeweils durch 65 teilbarem Zähler besteht. Dann ist $65\mid B_{k-2}$. Für $65\mid D$ müsste jedoch $A\equiv-k\bmod4$ und $A\equiv4k\bmod12$ gelten, denn $3\equiv2^4\bmod13$. Das erzwingt $4\mid k$. Viererblöcke allein wären hier also ein **leerer Ansatz**. Die folgende Konstruktion vermeidet genau diese Unverträglichkeit.

**Unendliche Ausschlussklasse.** Schreibe $1^t$ für $t$ Exponenten 1. Setze

$$
u=(1,1,2,2,1,1,1,1,2,1^{29}),\qquad
k=40,\quad A=64,\quad H=23.
$$

Dann $|u|=38$, $S_{38}=41$, $B_{38}=2\,425\,326\,706\,674\,344\,785\equiv0\bmod65$ und $D=6\,289\,078\,614\,652\,622\,815$ mit $v_5(D)=v_{13}(D)=1$. Das Budget erlaubt beide Einzeltests. Der vorletzte Exponent 1 stellt am Ende die 5 wieder her, der Exponent 10 die 13. Beide zusammen sind unmöglich.

Für jedes $l\ge0$ stelle $1^{12l}$ vor $u$, setze $k=40+12l$, $A=64+24l$. Der vorangestellte Zähler $3^{12l}-2^{12l}$ ist durch 65 teilbar, da schon $3^4-2^4=65$. Die Verkettung bewahrt den gemeinsamen Nullrest. Beide Gesamtpotenzen bleiben modulo 65 unverändert. Es gilt $3^k<2^A<4^k$ und $H=23+12l$. Damit sind sämtliche Zweischrittfortsetzungen dieser unendlichen Familie ausgeschlossen. Die beiden Einzelwahlen $a=1,10$ lassen jeweils ein eindeutig größtes Schlussglied $b=H-a$ und damit primitive Wörter entstehen. Ihre inneren Präfixe erfüllen $2^{S_i}<3^i$. Für $u$ genügen die Prüfungen bei $i=4,9$ und vor den Zweierblöcken, da jeder Einser den Quotienten $2^{S_i}/3^i$ verkleinert. Bei $i=3$ ist $16<27$, bei 4 gilt $64<81$, bei 9 gilt $4096<19683$. Am vorletzten Schritt genügt $2^{51}<3^{39}$. Vorangestellte Einsen verstärken die strikten Ungleichungen.

## 4. BEWIESEN – Mindestdauer und gemeinsame Wiederherstellung

Die Wartezeit wird **ab dem früheren Nullrest** gezählt. Direkt danach ist der Rest eine Einheit. Für einen beliebigen zu 6 teilerfremden Modul ist die Mindestdauer mindestens 2. Sie ist genau 2, falls $-3\in\langle2\rangle\bmod M$ und kein Exponentenbudget vorgegeben ist. Eine allgemeine obere Grenze ist $t=\operatorname{ord}_M(3/2)$, denn für $t$ Einsen ist $B=3^t-2^t$. Diese obere Grenze ist zugleich die erste Wiederkehr bei ausschließlich Einsen. Unter ausschließlich Zweien ist sie analog genau $\operatorname{ord}_M(4/3)$.

Für 65 und 325 ist die kürzeste Dauer jeweils **drei** Schritte, also zwei weitere nach dem Verlust. Für $v=(a,b,c)$ gilt $B(v)=9+2^a(3+2^b)$. Daher

$$
B(3,2,c)=65,\qquad B(4,11,c)=32\,825=101\cdot325.
$$

Der letzte Exponent ist hier für den Zähler frei, für eine echte Bahn aber festgelegt. Bei festem Budget kann die Mindestdauer größer sein oder kein Treffer existieren. Für allgemeine $M$ berechnet man die exakte unbeschränkte Mindestdauer durch schichtweise Erreichbarkeit ab $z=0$ mit $a=1,\ldots,h$ bis zum ersten positiven Nulltreffer. Das sind alle möglichen Phasen. Mit Budget behält man zusätzlich die verbrauchte Halbierungszahl und verwirft Überschreitungen. Bei festem $N$ folgt man allein der echten Bahn.

### Gegenprobe mit demselben Rückkehrteiler

Setze $w=1^{28}(3,2,1)^3(3,2,13)$, wobei die Hochzahl bei Klammern Wiederholung bedeutet. Wieder sind $k=40,A=64$. Nach 28 Einsen ist $65\mid B_{28}$. Jeder folgende Dreierblock stellt den Nullrest wieder her. Insbesondere sind die Reste bei $j=37,38,39,40$ der Reihe nach $0,49,19,0$. Hier bringt die letzte Eins zugleich beide notwendigen Teilbarkeiten zurück. Die beiden unmittelbar vorherigen Nichtnullreste verschwinden gleichzeitig. Es gilt jedoch $\gcd(D,B_{40})=65<D$.

| Wort | $B_{40}\bmod65$ | $\gcd(D,B_{40})$ | echter Start | tatsächlicher Endwert |
|---|---:|---:|---:|---:|
| $u(1,22)$ | 30 | 5 | 27479749564281504071 | 18111033620146935631 |
| $u(10,13)$ | 39 | 13 | 32624975799110451527 | 21502089463078361531 |
| $w$ | 0 | 65 | 4869642874674741247 | 3209427568291202147 |

Die Starts sind die kleinsten positiven Vertreter aus § 1, bei Teilbarkeit durch 3 um einmal $2^{A+1}$ erhöht. Alle 40 Bewertungen wurden jeweils direkt geprüft. Jeder innere ungerade Wert lag über dem Start. Erst der Endwert unterschritt ihn. In allen drei Fällen gilt auch $B_{40}>D$, denn $B_{40}\ge3^{40}-2^{40}>D$. Damit liegt der formale rationale Fixpunkt über 1. Die inneren Präfixverhältnisse liegen jeweils strikt unter 1, sodass dieser Fixpunkt ein striktes rationales Minimum ist. Die vollständige Ganzzahligkeit scheitert in allen drei Fällen.

**Primzahlpotenzkontrolle.** Für $1^{79}(61)$ sind $k=80,A=140$. Es gilt $D\equiv50\bmod125$ und $D\equiv52\bmod169$, also $v_5(D)=2$, $v_{13}(D)=1$. Die Restfolge modulo 325 trifft bei $j=60$ und $80$ null, da $B_j=3^j-2^j$ für $1\le j\le80$ und die Ordnung von $3/2$ modulo 325 gleich 20 ist (10 modulo 25 und 4 modulo 13). Nach dem ersten dieser Treffer geht die Passung sofort verloren. Bei 80 kehren die vollen Potenzen beider ausgewählten Primzahlen zurück. Dies ist ein modularer Kontrollfall, keine Periode.

**Minimum als zusätzliche Hürde.** Ein echter Start $246530703359$ hat das Wort $1^{20}(4,11,2)$. Nach 20 und 23 Schritten ist der Zähler durch 325 teilbar. Bei Schritt 22 gilt aber $2^{35}>3^{22}$ und der tatsächliche Zustand liegt bereits unter dem Start. Die modulare Rechnung über alle 23 Schritte darf daher nicht als Minimumsversuch fortgeführt werden. Hier ist 325 ein Testmodul, kein Teiler des endgültigen $D$. Nach 40 statt 20 anfänglichen Einsen ist derselbe Dreierblock mit streng höheren inneren Werten möglich, etwa ab $99367263848628223$. Der Rest allein entscheidet die Minimumsfrage nicht.

## 5. BEWIESEN – Einfluss der Position und Erreichbarkeit

**Verschieben einer Grenze.** Verschiebt man $d>0$ Halbierungen vom späteren Exponenten $a_l$ zu $a_i$ mit $i<l$ und $a_l>d$, dann gilt bei festem $k,A$

$$
B'-B=(2^d-1)\sum_{j=i+1}^{l}3^{k-1-j}2^{S_j}.
$$

Nur die markierten Präfixsummen steigen um $d$. Für benachbarte Positionen besteht die Summe aus einer Einheit modulo jedem $M$ mit $\gcd(M,6)=1$. Dann ist die Änderung genau bei $h\mid d$ unsichtbar. Jede einzelne benachbarte Verschiebung um eins zerstört einen Nullrest modulo jedem solchen $M>1$. Bei längeren Verschiebungen entscheidet zusätzlich die Teilbarkeit der Zwischensumme. Für disjunkte Änderungsintervalle addieren sich die Differenzen. Bei Überlappungen ist der gesamte Exponentenunterschied je Summand einzusetzen.

**Exakte Gleichheit als ganze Zahl.** Bei festem $k,A$ haben verschiedene Wörter immer verschiedene Zähler. Aus $B-3^{k-1}=2^{a_0}B(\text{Restwort})$ folgt für $k>1$ wegen des ungeraden Restzählers die erste Bewertung. Rekursion liefert alle Exponenten bis auf den letzten, den $A$ bestimmt. Mehrere Änderungen können sich somit modular aufheben, aber bei einem tatsächlich anderen Wort nicht als ganze Zahl. Die beiden Wörter $1^{39}(25)$ und $w$ aus § 4 liefern bei gleichem $k,A$ beide Rest null modulo 65 und unterschiedliche ganze Zähler.

### Satz über alle Reste eines festen Moduls

Sei $M>1$ teilerfremd zu 6. Enthält eine Wortfamilie $M-1$ disjunkte Paare, in denen unabhängig $(1,2)$ oder $(2,1)$ eingesetzt werden kann, und sind die übrigen Positionen fest, dann nimmt $B\bmod M$ **jeden Rest** an. Länge und Summe bleiben gleich.

**Beweis.** Jeder Tausch erhöht genau eine Präfixsumme um 1. Seine additive Wirkung $c_i=3^{k-1-j}2^{S_j}$ ist eine Einheit modulo $M$ und unabhängig von den anderen Tauschen. Beginne mit der einelementigen Menge $X$ des Grundrests. Jedes neue Paar ersetzt $X$ durch $X\cup(X+c_i)$. Solange $X$ nicht der ganze Restklassenring ist, kommt wenigstens ein Wert hinzu. Andernfalls wäre $X$ invariant unter Addition einer Einheit, die die gesamte additive Gruppe erzeugt. Nach $M-1$ Paaren ist die Menge voll. Dies gilt auch für zusammengesetzte Moduln.

**Minimum und vorgegebene Summen.** Für $k\ge2(M-1)+2$ und $A\ge k+M-1$ beginne mit einer Eins, dann folgen die Paare, dann bei Bedarf weitere Einsen und zuletzt der Exponent für die Restsumme. Vor den Paaren ist $3^j/2^{S_j}=3/2$. Jedes Paar multipliziert mit $9/8$. Selbst die ungünstige erste Hälfte eines Paars hinterlässt mindestens $(3/2)(3/4)=9/8>1$. Daher sind alle inneren Zustände strikt größer als der Start. Für $A\ge k+M+1$ ist der letzte Exponent mindestens 3 und einmalig, das Wort also primitiv. Mit § 1 wird jede Wahl auf einer echten Bahn realisiert. Man wechselt dabei den Start. Für $M=5$ und $13$ wurden die jeweiligen Paarfamilien mit Schlussglied 3 als endliche Gegenprobe nachgerechnet. Sie erreichten jeweils alle Reste.

**Gekoppelter Zustand.** Die Paarwahlen verändern die Phase nicht. Durch die Länge des letzten Exponenten ist jede Endphase erreichbar, ohne den Zähler zu ändern. Damit gibt es für $\gcd(M,6)=1$ bei freien Wortlängen keine unerreichbaren Paare $(r,s)$. Schon im normierten System sind die Übergänge für feste Exponenten Permutationen. Bei beliebigen ungeraden Moduln $M=3^e m$ mit $e>0$ und $3\nmid m$ sind nach positiv vielen Schritten genau die Paare mit $3\nmid r$ erreichbar. Dazu reserviere zunächst ein Präfix mit genügend Paaren für den Modul $m$, dann $e$ weitere Schritte. Der frühere Zähler verschwindet modulo $3^e$ nach $e$ Schritten. Für $e\ge2$ steuert der vorletzte Exponent den letzten Summanden $2^{S_{k-1}}$ modulo $3^e$. Alle früheren Summanden sind durch 3 teilbar. Die 2 erzeugt sämtliche Einheiten modulo $3^e$, denn $v_3(4^{3^j}-1)=j+1$ folgt induktiv durch Kubieren. Für $e=1$ dient die letzte Phase des Präfixes dieser Wahl. Um eine Kopplung mit $m$ zu vermeiden, legt man zuerst die Phasen und die angehängten Schritte fest und variiert dann die Präfixpaare bei fester Summe. Ihre Änderungen werden modulo $m$ nur mit der Einheit $3^e$ multipliziert und ändern modulo $3^e$ nichts. Für $m=1$ entfällt die Paarwahl. Der letzte Exponent bestimmt die Endphase. Die Aussage betrifft unbeschränkte positive Wörter.

## 6. BEWIESEN – Beliebig viele vollständige lokale Wiederherstellungen

**Satz.** Zu jeder nichtleeren endlichen Menge $\mathcal P$ von Primzahlen $p>3$ und jeder ganzen Schranke $H\ge1$ gibt es ein primitives Wort mit $D>0$, bei dem alle ausgewählten Primzahlen $D$ teilen. Für $M=\prod_{p\in\mathcal P}p^{v_p(D)}$ gilt an einem echten inneren Index $j$

$$
M\mid B_j,\qquad \gcd(M,B_{j+1})=1,\qquad M\mid B_k.
$$

Trotzdem gilt $D\nmid B_k$. Das Wort hat ein striktes rationales Minimum über $H$ und ist auf ganzzahligen Abschnitten mit striktem innerem Minimum realisierbar. Der Satz verschärft die Aussage über feste Primzahllisten aus dem Vorbericht um einen vorgeschriebenen gemeinsamen Verlust und erneuten Treffer.

**Parameter.** Wähle eine weitere Primzahl $q>3$ außerhalb der Liste. Für alle $p$ der erweiterten Liste setze

$$
d=\operatorname{kgV}_p(p-1),\qquad e_p=v_p(2^d-1),\qquad
L=\operatorname{kgV}_p(p^{e_p}(p-1)).
$$

Hier gilt $e_p\ge1$ nach Fermat und $L>d$, etwa weil die größte Primzahl der Liste größer als alle $p-1$ der Liste ist und daher $d$ nicht teilt. Für $k\equiv0\bmod L$, $A\equiv d\bmod L$ folgt durch Euler $D\equiv2^d-1\bmod p^{e_p+1}$ und damit $v_p(D)=e_p$.

Wähle solche $k,A$ beliebig groß mit $1<2^A/3^k<1+1/(3H)$. Zur Existenz setze $\alpha=\log_2 3$. Die Irrationalität folgt aus der Primfaktorzerlegung. Nähere $d/L$ von unten durch Bruchteile von $n\alpha$ an und setze $k=Ln$, $A=d+L\lfloor n\alpha\rfloor$. Dann $A-k\alpha\to0^+$. Der elementare Schubfachbeweis aus [§ 5.1 des Strukturberichts](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md) gilt für jedes Ziel in $(0,1)$, da man ein beliebig kleines positives Vielfaches modulo 1 gewinnt und bis unmittelbar unter das Ziel vervielfacht. Insbesondere wachsen $k$ und $A-k$ unbeschränkt.

**Konstruktion.** Nun ist $M=\prod_{p\in\mathcal P}p^{e_p}$ fest. Setze $J=Mq$ und $t=\operatorname{ord}_{J}(3/2)>1$. Wähle $k$ so groß, dass vor den letzten $t$ Stellen Platz für eine Anfangseins und $J-1$ Paare ist. Fülle den Rest mit Einsen, nur die allerletzte Stelle erhält $b=A-k+1-(J-1)\ge3$. Nach § 5 kann man am Index $j=k-t$ durch die Paarwahlen

$$
B_j\equiv0\bmod M,\qquad B_j\equiv1\bmod q
$$

gleichzeitig einstellen. Hier wird der chinesische Restsatz durch tatsächlich erreichbare Präfixe ergänzt. Der letzte Blockabschnitt $v=1^{t-1}(b)$ hat $B(v)=3^t-2^t\equiv0\bmod J$, da der letzte Exponent den Zähler nicht ändert. Daher verschwindet $B_k$ modulo $M$, bleibt aber $3^t\bmod q$ und somit ungleich null modulo $q$. Der einzelne Schritt nach $j$ zerstört jede Teilbarkeit durch die ausgewählten Primzahlen. Die Länge $t$ muss nicht der erste erneute Treffer modulo $M$ sein.

Das letzte Glied ist einmalig. Alle inneren Präfixverhältnisse erfüllen $3^i/2^{S_i}>1$. Für den rationalen Fixpunkt gilt $B_k/D\ge3^{k-1}/D>H$. Die Rotationsgleichung $3B^{(i)}+D=2^{a_i}B^{(i+1)}$ folgt durch Verschieben der Summe. Die Quotienten $B^{(i)}/D$ sind positiv mit ungeraden Zählern und Nennern, sodass die Bewertungen auch rational exakt sind. Die Präfixverhältnisse zeigen, dass der angegebene Anfang striktes Minimum ist. Auf echten ganzzahligen Bahnen mit den nach § 1 möglichen Starts $N>B_k/D$ unterschreitet erst der letzte ungerade Wert den Start. Für die Zyklenfrage bleibt der Nennerfaktor $q$ unüberwindbar.

## 7. OFFEN – Reichweite der Ausschlüsse

**Was die letzte Addition entscheidet.** Für $M\mid D$ ist zum Schluss $z_{k-1}\equiv-1/3\bmod M$ erforderlich und hinreichend für $M\mid B_k$. Sie zerstört also jeden gerade vorhandenen Nullrest und kann zugleich einen vorherigen Nichtnullrest ausgleichen. Im Beispiel $w$ aus § 4 führt sie von 19 auf 0 modulo 65. Ein universeller Widerspruch aus dieser letzten Addition ist nicht hergeleitet.

**Welche Wörter übrig bleiben.** Für ein festes Präfix mit zwei freien Schlussblöcken ist der Test in § 2 vollständig, wenn alle Primzahlpotenzen von $D$ verwendet werden. Bei einem vorgegebenen ganzen Wort muss gerade dessen wirklicher Exponent in der erlaubten Klasse liegen. Die überlebenden Kandidaten für die einfacheren Ausschlüsse müssen in jeder Rotation die folgenden notwendigen Bedingungen erfüllen.

* Kein gemeinsamer Faktor von $D$ und $B_{k-1}$ darf größer als 1 sein.
* Nach jedem inneren Nullrest modulo $M\mid D$ muss das verbleibende Wort selbst Zähler null modulo $M$ haben. Seine Länge und sein Budget müssen dies zulassen.
* An jedem untersuchten Schnitt müssen die lokalen Zielreste in den jeweiligen Zweieruntergruppen liegen, die Exponentenklassen modulo ihren gemeinsamen Ordnungsteilern übereinstimmen und den tatsächlichen Exponenten zulassen. Das gilt auch für das gekürzte Problem bei einer beweglichen Grenze.
* In der Rotation zum kleinsten Wert müssen alle strikten Präfixungleichungen und der letzte Vorgänger $y=(2^bN-1)/3>N$ mit $b\ge2$ gelten.

**Die verbleibende Grenze.** § 6 widerlegt eine vollständige Überdeckung durch die bloße Prüfung einer fest gewählten endlichen Primzahlliste. Die Erreichbarkeit aus § 5 setzt hinreichend viele freie Paare relativ zum festen Modul voraus. Sie lässt sich nicht ohne Weiteres auf den mit dem Wort wachsenden Teiler $D$ übertragen. Kein Satz hier beweist, dass sich für jedes primitive Wort mit $k>1$ und $D>0$ ein scheiternder Schnitt oder eine fehlende Primzahlpotenz finden lässt.

Wären alle Potenzen von $D$ zugleich getroffen, ergäbe die Rotationsgleichung wegen $\gcd(D,6)=1$ ganzzahlige positive ungerade Zustände in jeder Rotation. Bei einem primitiven Wort wären sie durch Determinismus verschieden. Die kleinste Rotation hätte daher automatisch striktes Minimum. Sie könnte nicht die Eins enthalten, denn deren Wort ist $(2)$. Somit wäre $D\mid B_k$ in diesem Fall bereits eine echte neue Periode. Das Minimum kann einzelne offene Abschnitte verwerfen, aber nach vollständiger Teilbarkeit keine zusätzliche unabhängige Hürde für alle Rotationen bilden. Der allgemeine Ausschluss bleibt offen.
