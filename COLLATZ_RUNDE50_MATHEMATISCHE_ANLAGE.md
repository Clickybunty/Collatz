# Mathematische Anlage · Voruntersuchungen I–O

Status der folgenden Ableitungen ist Papierbeweis im Rahmen der Beratung. Die Kontrollrechnungen sind klein und exakt. Es wurden keine neuen Lean-Module angelegt. T hat bei ungeradem Eingang die erste Halbierung integriert. O und E als Buchstaben bezeichnen ungerade und gerade Eingänge. Das strukturelle E aus R47 wird nur außerhalb von Wörtern benutzt.

## 1 · Maximalblöcke und Wiederaufladung

Für r aufeinanderfolgende O gilt $2^r(T^r n+1)=3^r(n+1)$. Umgekehrt erzwingt $2^r\mid n+1$ per Induktion diese r Eingänge. Die Maximallänge ist $v_2(n+1)$, für E entsprechend $v_2(n)$. Bei U hat ein Lauf reiner Tiefe eins genau einen Schritt weniger, weil der letzte O des T-Laufs in eine gerade Quelle führt. Reine E führen genau bei Zweierpotenzen direkt zur Eins. Die formal unendliche O-Lösung $n=-1$ ist keine positive natürliche Zahl.

Mit $n=2^rm-1$, m ungerade, ist $Y=3^rm-1$, $s=v_2(Y)\ge1$, $z=Y/2^s$ ungerade. Genau
$$2^{r+s}z=3^r n+3^r-2^r,\quad
\Delta V=r\alpha-\log_2((Y+1)/(z+1)),\quad
r'=v_2(3^rm+2^s-1)-s.$$
Ein weiterer Lauf der Länge mindestens d verlangt $3^rm\equiv1-2^s\bmod 2^{s+d}$. Für exakte Länge d ersetze rechts durch $1-2^s+2^{s+d}$ modulo $2^{s+d+1}$. Außerdem $2^s z\equiv-1\bmod3^r$. Mit jeder zusätzlichen geforderten Wiederaufladungsstelle halbiert sich die Dichte der zulässigen m in der binären Klasse. Kein einzelnes positives Paar r,s ist verboten. Jedes endliche Blockwort ist realisierbar, denn ein zusätzlicher Paritätsbuchstabe trennt die beiden Hebungen modulo der nächsten Zweierpotenz durch eine ungerade Steigung im Zähler. Den nächsten ungeraden Eingang mitfordern, wenn der letzte E-Lauf maximal sein soll.

**Abstiegstest.** Ein vollständiger Block fällt genau bei $(2^{r+s}-3^r)n>3^r-2^r$. Für mehrere Blöcke multipliziere die affinen Matrizen mit erster Zeile $(3^r,3^r-2^r)$ und zweiter Zeile $(0,2^{r+s})$ in zeitlich umgekehrter Produktreihenfolge. Für Gesamtmatrix $(a,b;0,d)$ ist die Bedingung $(d-a)n>b$. Das zeigt insbesondere, warum selbst eine Steigung kleiner eins im Grenzfall noch nicht reicht. Bei 1, r=s=1 herrscht Gleichheit. Für jede feste Folge teurer Wiederaufladungen gibt es geeignete Starts. Ob **ein** natürlicher Fluchtrealisierer unbeschränkte Lauflängen haben kann, ist offen. Eine generelle Pflicht zu unbeschränkten Lauflängen folgt aus der Frequenzschranke ebenfalls nicht.

## 2 · Gemeinsame Schnittmenge der beiden Ausnahmetypen

[Monks et al., Satz 6.4](https://arxiv.org/pdf/1204.3904#page=22) besagt, dass $S=\{n>0:n\equiv20\bmod27\}$ jede divergente T-Bahn und jeden nichttrivialen T-Zyklus trifft. Auf Fluchtbahnen gilt dies erneut nach jedem Startversatz. Somit sind die Besuche in beiden Fällen unendlich häufig. Jeder Besuch zählt, auch ein gerader. Die folgenden Resultate setzen keine Aussage über gleichmäßige Besuchsabstände voraus.

**Hinreichender Rahmen.** Für jeden Start in S fordere entweder Erreichen von 1 oder nach endlich vielen Wiederbesuchen einen kleineren Wert eines wohlfundierten Ranges auf S. Auf einem Ausnahmeweg wäre ein unendlicher strikter Rangabstieg möglich, Widerspruch. Alternativ genügt eine Schranke für die Zahl aller S-Besuche je Start. Beide globalen Anforderungen wären unter der Collatz-Vermutung selbst erfüllt, denn der Zielzyklus vermeidet S. Eigenständige Arbeit erfordert Teilklassen oder Teilungleichungen.

### Beliebig viele steigende erste Wiederbesuche

**Herleitung.** Für festes $r\ge4$ und jedes $J\ge1$ gibt es beliebig große ungerade Starts in S mit J aufeinanderfolgenden Erstwiederkehrwörtern $O^r E^2$. Die Abbildung eines solchen Blocks ist
$$F_r(n)=\frac{3^rn+3^r-2^r}{2^{r+2}},\qquad
c_r=-\frac{3^r-2^r}{3^r-2^{r+2}},\qquad F_r(n)-c_r=\frac{3^r}{2^{r+2}}(n-c_r).$$
Der rationale Fixpunkt $c_r<0$ hat einen zu sechs teilerfremden Nenner. Für Kongruenzen wird der Nenner invertiert. Es gilt $v_2(c_r+1)=r$ und $c_r\equiv20\bmod27$, da $4c_r\equiv-1\bmod27$. Wähle $n\equiv c_r\bmod 2^{J(r+2)+1}$ und $n\equiv20\bmod27$ mittels CRT. Der rationale Zweig ab $c_r$ hat exakt r ungerade Eingänge und dann zwei gerade, weil das Zwischenmaximum $4c_r$ ist. Dieselben endlichen Paritäten folgen ganzzahlig durch Reduktion, da jeder Kurzschritt höchstens eine Stelle Zweierpräzision verbraucht. Dies kann auch direkt über $v_2(n+1)=r$ und $v_2(3^r(n+1)/2^r-1)=2$ geprüft werden.

Bei einem S-Start ist $v_3(n+1)=1$. Jeder O erhöht diese Bewertung um eins, daher ist kein innerer O-Zielwert wieder in S. Das Maximum ist $-1\bmod27$, nach einmaligem Halbieren erhält man $13\bmod27$, nach zweimaligem $20\bmod27$. Es handelt sich wirklich um erste Wiederbesuche. Da $3^r>2^{r+2}$ für alle $r\ge4$, steigen die Besuchswerte strikt. Auch zwischen den Besuchen fällt die Bahn nicht unter den jeweiligen Start.

**Beispiel.** Für r=4 sind die ersten zwei Wiederbesuche ab 13007 die Werte 16463 und 20837. Es gilt $17F_4(n)+65=(81/64)(17n+65)$. Die Anzahl aufeinanderfolgender solcher Blöcke mit ungeradem Endpunkt ist für einen ungeraden S-Start genau $\lfloor(v_2(17n+65)-1)/6\rfloor$. Notwendig folgt dies durch Iteration und Ungeradheit des Endpunkts, hinreichend aus der Konstruktion. Auf dieser Teilklasse fällt der ganzzahlige Rang $(17n+65)2^{v_2(17n+65)}$ pro Block um den Faktor $81/4096$. Für r=5 mit einem weiteren gleichen Block haben beide Enden $v_2(17n+65)=4$, daher steigt derselbe Rang. Eine einzelne korrigierende Bewertung reicht nicht.

### Schranke für eine ganze Klasse von Potentialversuchen

**Papierlemma, Priorität international ungeklärt.** Fixiere einen Modul M, endlich viele nicht identisch verschwindende ganzzahlige Polynome $P_i$ und die Merkmale
$$\sigma(n)=(n\bmod M,(v_2(P_i(n)),v_3(P_i(n)))_i).$$
An Nullstellen kann eine Sondermarke gesetzt werden. W sei auf jeder festen Merkmalsklasse ab einer klassenspezifischen Grenze nicht fallend in n und in eine strikt geordnete Menge abgebildet. Der erlaubte positive Horizont $J(\sigma)$ sei für jede Klasse endlich, gemessen in S-Wiederbesuchen. Dann gibt es beliebig große S-Starts, an denen innerhalb dieses Horizonts **kein** strikt kleinerer W-Wert bei einem S-Wiederbesuch auftritt. Auch die 1 wird bis zum letzten betrachteten Besuch nicht erreicht.

**Beweis.** Die $c_r$ sind paarweise verschieden, da $(1-z)/(1-4z)$ für $z=(2/3)^r$ im betrachteten Intervall streng monoton ist. Wähle r so, dass kein $P_i(c_r)$ null ist. Für p=2,3 wähle $b_p$ größer als alle entsprechenden Bewertungen und mindestens drei. Aus $n\equiv c_r\bmod p^{b_p}$ folgt gleiche Bewertung sämtlicher Polynome. Bei jedem Block sinkt die Zweierpräzision um $r+2$, die Dreierpräzision wächst um r. Man kann somit für jede gewünschte Zahl B von Blöcken alle Besuchswerte in genau diesen Bewertungsklassen halten, indem anfangs $b_2+B(r+2)$ binäre und $b_3$ ternäre Stellen festgelegt werden. Die CRT-Vertreter können beliebig groß sein.

Nur die maximal M Restfarben variieren. Sei J das Maximum der endlich vielen zugehörigen Horizonte und wähle $B=MJ$. Starte oberhalb aller relevanten Monotonieschwellen. Gäbe es von jedem betrachteten Start mit noch mindestens J verfügbaren Blöcken einen strikten W-Abstieg, könnte man M solche Abstiege verkettet ausführen. Unter den M+1 gewählten Besuchen hat ein Paar gleiche Farbe. Der spätere Wert ist größer, sein W aber strikt kleiner. Widerspruch. Die Folge kann ebenso an jedem vorgegebenen Startniveau beginnen.

**Abgrenzung.** Keine Widerlegung frei höhenabhängiger Horizonte, von Verfahren mit nichtmonotonen Merkmalsfasern oder von Schritten zu beliebigen Zwischenpositionen für nichtmonotone W. Ein fester Horizont für normalen Größenabstieg scheitert auch mit Zwischenpositionen. Die Beispiele wechseln mit B. Der gemeinsame rein periodische 2-adische Grenzstart ist negativ rational. Es gibt keinen Schluss auf einen natürlichen unendlichen Gegenweg. Das Resultat ergänzt [R41](COLLATZ_RUNDE41_POTENTIALE.md) und [R45](COLLATZ_RUNDE45_HAUPTTHEOREM.md) mit anderen Quantoren.

## 3 · Vom geraden Beitrag zur R49-Gleichung

Für ein U-Wort mit Tiefen $a_i\ge1$, $S_0=0$, $S_{i+1}=S_i+a_i$, $A=S_k$, $B_0=0$, $B_{i+1}=3B_i+2^{S_i}$ gilt $2^Ax_k=3^kx_0+B_k$. Setze $G=2^A-3^k$. Direkt verschoben folgt
$$2^A(x_k+1)=3^k(x_0+1)+C_k,\qquad
C_k=B_k+G=\sum_{i<k}3^{k-1-i}2^{S_i}(2^{a_i}-2).$$
Denn $2^{a_i}(x_{i+1}+1)=3(x_i+1)+2^{a_i}-2$. Jedes Glied mit Tiefe eins verschwindet. Die zusätzlichen geraden Schritte sind genau die Träger des verschobenen Offsets. Das ist eine positive Zerlegung, kein zweiter Rückkehrtest. Insbesondere
$$2^{\sum_{\rm gerade} C(y)}=1+\frac{C_k}{3^k(x_0+1)},\qquad C(y)=1-L(y).$$

Bei Rückkehr zum Minimum N gilt $GN=B_k$, $G(N+1)=C_k$. Mit $e_i\ge S_i$, etwa aus $2^{S_i}x_i\le N(3+1/N)^i$, ergibt sich die [R49-Identität](formal/lean/CollatzFormal/One49.lean)
$$GN+\sum_{i<k}3^{k-1-i}(2^{e_i}-2^{S_i})=\sum_{i<k}3^{k-1-i}2^{e_i}.$$
Die Differenz zwischen Maximaloffset und wirklichem Offset bleibt unverändert, wenn bei festem k,A beide um G verschoben werden. Also nur einmal buchen. Ein erzwungenes $S_i\le e_i-d$ kostet mindestens den Anteil $1-2^{-d}$ am jeweiligen Maximalterm. Für denselben Index ist das stärkste d maßgeblich. Eine Vorwärtsmaske erzwingt die exakten Tiefen bis zu ihrer Reichweite. Ein Rückwärtsrest kann die zulässigen hohen Präfixwerte im selben Wort noch weiter reduzieren.

## 4 · Konditioniertes Restbudget

Nach $j=\lfloor k/2\rfloor$ echten U-Schritten sei $x=x_j$, $t=k-j>0$, $s=A-S_j\ge t$. Für den Rest werden $h'=s-t$ zusätzliche Halbierungen benötigt. Erforderlich sind
$$R=2^sN-3^t x,\qquad
Z=\frac{2^s(N+1)}{3^t(x+1)}=1+\frac{R+2^s-3^t}{3^t(x+1)}.$$
Bei Rückkehr gilt $B_{\rm Rest}=R$ und $Z=\prod_{\rm gerade}(y+2)/(y+1)$. Damit liegt die energetische Zielgröße bei festem x,N,t,s bereits fest. Die Verschiebung von R zu Z ist affin. Zusätzliche Information entsteht nur aus verschiedenen unabhängig konstruierten Obermengen möglicher Beiträge.

**Zulässige Lockerung.** Beginne mit [R49 P16](COLLATZ_RUNDE49_FEHLENDES_LEMMA.md). Für $0=d_0<\cdots<d_t=s$ fordere für $0<i<t$
$$2^{d_i}N\le(3+1/N)^i x,\quad 3^{t-i}<2^{s-d_i}.$$
Die zweite Grenze benutzt den positiven Restoffset ab mindestens N. Für $t=1$ ist der letzte Schritt zum Minimum gesondert auf Tiefe mindestens zwei zu prüfen. Für einen Rest mit $h'>0$ sind $1<Z\le\prod_{a\in Y}(a+2)/(a+1)$ notwendig, wobei Y die ersten $h'$ freien geraden dreierfreien Quellen ab 2N bezeichnet. Entferne nur tatsächlich verbrauchte Quellen. Bei $h'=0$ gilt $Z=1$. Eine obere Höhenschranke für jede Quelle liefert analog eine untere Grenze für Z. Die verfügbare Änderung liegt zwischen $t\alpha-\sum L(y_{\max})$ und $t\alpha-\sum L(y_{\min})$ bei gültigen Einzelintervallen.

**Eigener Vorschlag.** Gruppiere die Restwörter gleichzeitig nach $B\bmod 2^b$ und $B\bmod3^p$. Im Zielbereich sind die beiden Reste von R vorgeschrieben. Innerhalb jeder gemeinsamen Klasse bilde Minima und Maxima von B. Der R49-Vergleich mit den getrennten Listen erlaubt verschiedene Zeugen. Eine gemeinsame Klasse hält die Zeugen zusammen. Mit $M=2^b3^p$ und Intervallbreite kleiner M bleibt höchstens ein Offset. Enthält eine nichtleere, exakt berechnete Klasse R im Intervall, so ist dieser Offset R. Bei bloßen Intervallhüllen folgt nur ein Kandidat.

Zur Berechnung reicht für kleine Moduli eine Tabelle mit Zustand $(i,d_i,B_i\bmod M)$, bei Bedarf erweitert um letzte Tiefe, reservierte Plätze oder Schale. Aktualisiere bei $d_{i+1}>d_i$ mit $B_{i+1}=3B_i+2^{d_i}$. Minima und Maxima pro Zustand genügen für die linearen Übergänge, solange die Zukunft allein vom Zustand abhängt. Bei wegabhängigen Filtern weiter aufspalten oder konservativ lockern. Es gibt höchstens $(t+1)(s+1)M$ Grundzustände. Das Wachstum in b,p begrenzt die Methode. Für die geometrische Überlagerung nur mit R47/R48 vereinbare Schalen und 12/17/29-Anschlüsse zulassen. Vorwärts verwendete Werte und Zwischenketten dürfen nicht erneut reserviert werden, außer am gemeinsamen Rand. Der vollständige Binärtest modulo $2^{s+1}$ bei festem x rekonstruiert schon das tatsächliche Wort und wäre als unabhängige Leistung irreführend.

### Exakt kontrolliertes Trennbeispiel

Setze $N=7,x=113,t=5,s=12$. Dann $R=1213$, $Z=16384/13851$ und die lose obere Energiegrenze ist $8192/6003$. Die Präfixdecken lauten 5,7,8,10. Unter 180 Wörtern liegt B zwischen 211 und 3889. Mit dem Zielrest modulo 8 bleiben 50 mit Extremwerten 341 und 3133, modulo 9 separat 20 mit Extremwerten 259 und 1249. Beide Intervalle enthalten R. Gemeinsam bleiben nur 421,493,565,709,781,925. Damit ist die Rückkehr unmöglich. Dies ist ein Test der Lockerungen, kein Gegenbeispiel zum vollständigen R49-Lemma mit tatsächlichem Halbweg und hohen Mindestwerten. Auch die genaue U-Iteration darf den kleinen Fall leichter entscheiden.

## 5 · Reproduzierbare Kontrollen

Ausführbares Python 3 ohne Zusatzpakete. Der erste Block prüft die Tabelle in der [Energiebilanz](COLLATZ_RUNDE50_ENERGIEBILANZ.md). Die zweite Rechnung benutzt unmittelbar die gewichtete Summe statt der Tabellenrekursion. Die letzte vergleicht tatsächliche T-Schritte mit der Wiederkehrformel.

~~~python
from fractions import Fraction as F
from itertools import combinations
for N,k,h in [(7,5,3),(4000000,7621,4458),(2**39,190537,111457)]:
    q=pow(h,-1,k)
    p=(q*h-1)//k
    assert q*h-k*p==1 and 2**(p+q)<3**q and 2**(h+k)>3**k
    assert (2*N+1)**(h-p)*2**(k-q)>(N+1)**(h-p)*3**(k-q)
    assert (2*N+1)**h*2**k<(N+1)**h*3**k
N,x,t,s=7,113,5,12
R=2**s*N-3**t*x
Z=F(2**s*(N+1),3**t*(x+1))
cap=F(1)
for z in [7,8,10,11,13,14,16]:
    cap*=F(2*z+2,2*z+1)
assert 1<Z==F(16384,13851)<cap==F(8192,6003)
W=[]
for d in combinations(range(1,s),t-1):
    if all(2**j*N**(i+1)<=(3*N+1)**i*x and 3**(t-i)<2**(s-j)
           for i,j in enumerate(d,1)):
        W.append(sum(3**(t-1-i)*2**u for i,u in enumerate((0,)+d)))
for m,expected in [(1,(180,211,3889)),(8,(50,341,3133)),(9,(20,259,1249))]:
    A=[v for v in W if (v-R)%m==0]
    assert (len(A),min(A),max(A))==expected
assert sorted(v for v in W if (v-R)%72==0)==[421,493,565,709,781,925]
for r in range(4,10):
    for J in range(1,6):
        a,b,d=3**r,3**r-2**r,2**(r+2)
        m=2**((r+2)*J+1)
        n=20+27*((-(20*(a-d)+b)*pow(27*(a-d),-1,m))%m)
        if (r,J)==(4,2):assert n==13007
        for j in range(J):
            z=n
            for i in range(r+2):
                assert (z%2==1)==(i<r)
                z=(3*z+1)//2 if z%2 else z//2
                assert (z%27==20)==(i==r+1)
            assert z>n and d*z==a*n+b
            n=z
print("OK")
~~~
