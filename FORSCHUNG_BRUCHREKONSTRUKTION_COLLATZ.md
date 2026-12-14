# Collatz – Bruchrekonstruktion und Rückkehr zum Minimum

14. Dezember 2026 · [Clickybunty/Collatz](https://github.com/Clickybunty/Collatz) · Ausgangsstand `918d8d2`

**BEWIESEN.** Die späteren Brüche und die Halbierungsbilanz bestimmen einen für den Schluss erforderlichen Anfangsbruch. Seine Abweichung vom tatsächlichen Anfangsbruch ist exakt ein positives Vielfaches der Rückkehrabweichung (§ 2). Der gemeinsame ungerade Nachfolger ganzer Familien von Zahlen liefert zusätzlich eine Schranke mit Exponent 10 (§ 6).

**WIDERLEGT.** Die geraden Nenner, exakten Zweierbewertungen und das strikte Maximum des ersten Bruchs allein erzwingen im rationalen Modell keinen Rest. Auch eine positive universelle relative Abstandsschranke für ganzzahlige Rückkehrversuche scheitert (§§ 5 und 7).

**OFFEN.** Der Ausschluss jeder weiteren primitiven positiven ganzzahligen Periode. Alle folgenden Zyklusaussagen sind notwendige Bedingungen oder ausdrücklich ausgewiesene Äquivalenzen. Unbeschränkte Bahnen sind eine eigene Frage.

## 1. BEWIESEN – Transport jedes einzelnen +1

Es sei $x_0=N$ positiv und ungerade. Für $0\le i<k$ mit $k\ge1$ setzen wir

$$
a_i=v_2(3x_i+1),\quad x_{i+1}=(3x_i+1)/2^{a_i},\quad
S_j=\sum_{i<j}a_i,\quad S_0=0,\quad A=S_k.
$$

Jeder gerade Zwischenwert ist ein Vielfaches des nächsten ungeraden Werts und größer als dieser. Für eine erste Rückkehr zum globalen Minimum genügt daher $x_j>N$ für $0<j<k$ und $x_k=N$. Eine Wiederholung vor dem Schluss wäre wegen der Eindeutigkeit des Nachfolgers mit einer ersten Rückkehr unvereinbar. Bei $k=1$ ergibt $(2^{a_0}-3)N=1$ nur $N=1,a_0=2$. Bei $N>1$ muss $a_0=1$ gelten, denn $(3N+1)/4<N$. Also $N\equiv3\bmod4$. Vor dem Schluss muss $a_{k-1}\ge2$ gelten, da eine einzige Halbierung den ungeraden Wert vergrößert.

Aus $2^{S_{j+1}}x_{j+1}=3(2^{S_j}x_j)+2^{S_j}$ folgt induktiv ab $B_0=0$

$$
B_{j+1}=3B_j+2^{S_j},\qquad
B_k=\sum_{j=0}^{k-1}3^{k-1-j}2^{S_j},\qquad
2^Ax_k=3^kN+B_k.
$$

Der Summand zur Zeit $j$ kommt durch die restlichen $k-1-j$ Verdreifachungen und $A-S_j$ Halbierungen zustande. Mit $D=2^A-3^k$, $r=3^k/2^A$ folgt

$$
E_k(N)=1-\frac{x_k}{N}=\frac{DN-B_k}{2^A N},\qquad
\boxed{x_k=N\iff DN=B_k}.
$$

Insbesondere ist $D>0$ notwendig. Für $D<0$ ist $E_k<0$, und $D=0$ ist unmöglich.

## 2. BEWIESEN – Was die späteren Brüche rekonstruieren

Schreibe $f_i=1/(3x_i+1)$. Der Anteil des alten Zustands am neuen beträgt

$$
1-f_i=\frac{3x_i}{2^{a_i}x_{i+1}}.
$$

Die Halbierungen skalieren beide Beiträge gleich. Multiplikation kürzt alle inneren Zustände heraus. Mit $P=\prod_{i<k}(1-f_i)$ und $Q=\prod_{1\le i<k}(1-f_i)$ (leeres Produkt 1) gilt auch auf offenen Wegen

$$
P=(1-f_0)Q=r\frac{N}{x_k},\qquad
\boxed{P=r\iff x_k=N}.
$$

**A. Bruchrekonstruktion.** Löse die Sollgleichung nach dem fehlenden ersten Faktor auf. Der einzige mit Schluss verträgliche Wert lautet

$$
\widehat f_0=1-\frac rQ.
$$

Bei einem Minimum $N>1$ ist $a_0=1$ bekannt. Jeder spätere Einheitsbruch liefert seinen Exponenten durch die Zweierbewertung des Nenners. Damit ist die rechte Seite aus der geordneten Reststrecke und der Minimumsbedingung bestimmbar. Auf offenen Wegen kann der Sollwert sogar negativ sein. Davon zu unterscheiden ist das bloße Rückwärtslesen bei $k\ge2$. Aus $x_1=(1/f_1-1)/3$ erhält man $f_0=1/(2x_1)$ schon lokal, unabhängig vom weiteren Verlauf.

**B. Zustandsrekonstruktion.** Weil $r/Q=(1-f_0)x_k/N$, gilt der Fehlersatz

$$
\boxed{\widehat f_0-f_0=(1-f_0)E_k(N)}.
$$

Also ist genau die Übereinstimmung mit dem zyklischen Sollwert äquivalent zur Rückkehr. Auch $f(x_k)=f(N)$ ist wegen Injektivität äquivalent. Die Produktform fügt der affinen Bilanz keine Teilbarkeitsforderung hinzu.

**C. Zyklische Rekonstruktion.** Für eine vorgegebene echte Bahn fehlen zur primitiven Minimumsperiode noch die strikten inneren Ungleichungen. Für ein abstraktes Wort ist zusätzlich die Ganzzahligkeit zu prüfen (§ 5). Die Produktgleichung allein prüft keine frei eingegebene Liste auf zulässige Nachbarschaften.

## 3. BEWIESEN – Der Versuch ab 7

| $x_i$ | $3x_i+1$ | $a_i$ | $x_{i+1}$ |
|---:|---:|---:|---:|
| 7 | 22 | 1 | 11 |
| 11 | 34 | 1 | 17 |
| 17 | 52 | 2 | 13 |
| 13 | 40 | 3 | 5 |

Bis 13 sind erst drei Brüche wirksam. $A=4$, $B_3=9+6+4=19$ und $E_3=-6/7$. Beim vierten Block ist $40\to20\to10\to5$ zwingend. Damit endet der Minimumsversuch. Der Wert 5 dient nur als Nachweis des ersten Abstiegs. Es gilt $A=7$, $B_4=73$, $D=47$, $E_4=2/7$. Der Sollbruch ist $1/22+(21/22)(2/7)=7/22$. Der Anteil des ersten +1 am Endwert ist inzwischen $(1/22)Q=27/640$.

Eine Rückkehr zu 7 verlangt im normalen Verlauf unmittelbar zuvor 14, weil $3x+1$ bei ungeradem $x$ gerade ist. Der letzte ungerade Vorgänger müsste $(2^a7-1)/3$ sein, mit geradem $a$ wegen der Bedingung $2^a7\equiv1\bmod3$. Bei $a=2$ wäre das 9, selbst ein Vielfaches von 3 ohne ungeraden Zyklusvorgänger. Die tatsächliche Strecke endet schon vor jeder solchen Möglichkeit. Der Bruch $1/22$ bezeichnet die Herkunft eines Anteils und bleibt kein fester Summand.

## 4. BEWIESEN – Drei verschiedene Prozentangaben

Durch sukzessives Abspalten der Faktoren erhält man exakt

$$
1-P=\sum_{i<k} f_i\prod_{i<h<k}(1-f_h)
=\sum_{i<k}\frac{3^{k-1-i}2^{S_i}}{2^A x_k}
=\frac{B_k}{2^A x_k}.
$$

Die Verknüpfung zweier Anteile ist somit $u+v-uv$. Frühere Beiträge erhalten bei jedem neuen +1 ein kleineres Gewicht. Für $k>1$ und striktes inneres Minimum gilt

$$
f_0<1-P<1-(1-f_0)^k<1.
$$

Links genügt $Q<1$, rechts gilt $f_i<f_0$ für $i>0$. Das liefert echte strikte Grenzen, aber keinen Ausschluss von $1-P=1-r$.

| Bezugsgröße | Exakte Aussage |
|---|---|
| Korrektur relativ zum Endwert $1-P$ | Immer zwischen 0 und 100 Prozent. |
| Korrektur relativ zum Start $C=B_k/(2^AN)$ | Bei Schluss genau $1-r<1$. Auf offenen Strecken sind beide Seiten von 1 möglich. Gleichheit ist wegen ungeradem $B_k$ und geradem $2^AN$ ausgeschlossen. |
| Gesamtzustand $x_k/N=r+C$ | Oberhalb bei $C>1-r$, darunter bei $C<1-r$, gleich bei $C=1-r$. Unterhalb endet die Zulässigkeit als Minimumsversuch. Gleichheit gilt bei 1 und bleibt für neue Perioden offen. |

Zum zweiten Fall liefert $7\to11$ beschleunigt $C=1/14$. Ab 31 folgen durch exakte Entfernung der Zweierfaktoren

$$
47,71,107,161,121,91,137,103,155,233,175,263,395,593,445,167,251,377,283,425,319,479,719.
$$

Hier sind $k=23,A=32$ und $C=(719\cdot2^{32}-31\cdot3^{23})/(31\cdot2^{32})>1$. Alle inneren Werte liegen über 31. Daraus folgt keine Aussage über spätere Konvergenz.

## 5. BEWIESEN – Welche Reste die Halbierungen überleben

Jeder Einheitsbruch ist gekürzt. Sein Nenner ist $2^{a_i}x_{i+1}\equiv1\bmod3$. Ein gemeinsamer kleinster Nenner ist $2^{\max a_i}\operatorname{kgV}_i(x_{i+1})$. Im Produkt werden die Exponenten dagegen addiert. Auch $1-f_i$ ist gekürzt, denn $3x_i$ und $3x_i+1$ sind teilerfremd. Nach dem Teleskopieren ist $v_2(P)=-A$ schon auf jeder echten offenen Strecke. Bei Schluss kürzt sich der gesamte ungerade Zustandsanteil weg. Für jede ungerade Primzahl $p$ gilt

$$
v_p(P)=k\,v_p(3)+v_p(N)-v_p(x_k).
$$

Die verschwindenden Differenzen bei Schluss sind damit vollständig erklärt. Eine Halbierung ist modulo jedem ungeraden Modul $m$ Multiplikation mit $2^{-1}$, der Rest kann sich ändern. Modulo $2^b$ braucht man vor einer Halbierung den Rest modulo $2^{b+1}$. Die zulässigen Halbierungen selbst haben Divisionsrest null. Insbesondere $x_{i+1}\equiv(-1)^{a_i}\bmod3$, also enthält eine Periode kein Vielfaches von 3.

**Exakte Wortprüfung.** Für positive Exponenten ist $B_k$ ungerade und $B_k\equiv2^{S_{k-1}}\bmod3$. Die ganze Exponentenfolge ab ungeradem $N$ ist genau dann zulässig, wenn

$$
3^kN+B_k\equiv 2^A\pmod{2^{A+1}}.
$$

Vorwärts folgt das aus ungeradem $x_k$. Rückwärts hat $Z_k=3^kN+B_k$ Bewertung $A$. Wegen $3Z_j=Z_{j+1}-2^{S_j}$ und $S_{j+1}>S_j$ folgt absteigend $v_2(Z_j)=S_j$ für $Z_j=3^jN+B_j$. Das bestimmt eine einzige Startklasse modulo $2^{A+1}$. Bei $DN=B_k$ ist der Test automatisch erfüllt. Auf echten Bahnen ist $DN-B_k$ stets durch $2^{A+1}$ teilbar. Bei Nichtnull folgt $|E_k|\ge2/N$, doch Teilbarkeit schließt null ein.

**Invariante des Wortes.** Sei $B^{(i)}$ der Zähler der bei $a_i$ beginnenden zyklischen Rotation, $B^{(0)}=B_k$. Verschiebt man in der Summe den ersten Term ans Ende, erhält man

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)}.
$$

Da $\gcd(D,6)=1$, bleibt $g=\gcd(D,B^{(i)})$ konstant. Für $D>0$ haben alle rationalen Fixpunkte der Rotationen denselben gekürzten Nenner $q=D/g$. Bei $q=1$ sind sie positive ungerade ganze Zahlen und die Identität erzwingt die exakten Bewertungen. Umgekehrt verlangt jede ganzzahlige Rückkehr $q=1$. Dies greift die [Rotationsrechnung aus Runde 04](UEBERGABE_AN_CHATGPT_COLLATZ_04.md) auf.

**WIDERLEGT im rationalen Modell.** Bei $(1,1,3)$ sind $D=5,B_k=19$. Es folgt

$$
19/5\to31/5\to49/5\to19/5.
$$

Die Werte von $3x+1$ sind $62/5,98/5,152/5$ mit Bewertungen $1,1,3$. Die Brüche $5/62,5/98,5/152$ haben gerade Nenner, der erste ist strikt maximal, $P=27/32$ und der Rest null. Hier ist $v_2(u/v)=v_2(u)-v_2(v)$. Diese Rechnung testet ausschließlich die Tragweite jener Eigenschaften. Es sind keine ganzzahligen Einheitsbruchdaten und keine zulässige ganzzahlige Bahn.

## 6. BEWIESEN – Ein Ausschlusskriterium aus gemeinsamen Nachfolgern

**Satz.** Jede primitive positive ganzzahlige Periode mit Minimum $N>1$ erfüllt

$$
\boxed{(12N-65)(2^{10A}-3^{10k})<60k\,3^{10k}.}
$$

**Schritt 1.** Für ungerades $u>0$ gilt $3(4u+1)+1=4(3u+1)$, also $U(4u+1)=U(u)$ für die beschleunigte Abbildung $U$. Auf einer primitiven Periode ist $U$ eine Permutation. Von zwei solchen Zahlen kann daher höchstens eine vorkommen. Man darf nicht einfach alle Zahlen $4u+1$ streichen, da $u$ selbst fehlen könnte.

Ordne die ungeraden Periodenwerte als $N=y_0<\cdots<y_{k-1}$. Setze $T=y_j$. Im Intervall $[N,T]$ liegen höchstens $(T-N)/3+4/3$ Zahlen der Klassen $1,5\bmod6$. Denn zwischen jeweils zwei übernächsten Kandidaten liegen mindestens sechs Einheiten, zwischen benachbarten mindestens zwei. Also

$$
3T\ge9j+3N-3.
$$

Bilde nun alle Paare $(u,4u+1)$ mit $u\equiv1\bmod6$, $N\le u\le(T-1)/4$. Die zweiten Glieder sind $5\bmod6$. Beide Glieder sind Kandidaten, alle Paare disjunkt. Der erste mögliche linke Wert $u_0$ ist höchstens $N+2$, weil $N\equiv1,5\bmod6$. Die Anzahl der Paare ist daher mindestens

$$
\max\left(0,1+\left\lfloor\frac{T-1-4u_0}{24}\right\rfloor\right)
\ge\frac{T-4N-9}{24}.
$$

Jedes Paar kostet mindestens einen Platz. Damit

$$
j+1\le\frac{T-N+4}{3}-\frac{T-4N-9}{24},
\qquad 7T\ge24j+4N-17.
$$

Das gewichtete Mittel der ersten Schranke für $3T$ mit Gewicht $2/9$ und der zweiten für $3T$ mit Gewicht $7/9$ ergibt

$$
3y_j\ge10j+2N-19/3.
$$

**Schritt 2.** Aus $N\equiv3\bmod4$ und $3\nmid N$ folgt $N\ge7$. Für $t=1/(3y_j)$ gilt

$$
(1+t)^{10}<1+\frac{10t}{1-9t/2}.
$$

Tatsächlich ist nach Multiplikation mit $1-9t/2$ der lineare Koeffizient links $11/2$ wie rechts, der quadratische $45-45=0$ und alle höheren bis Grad 11 negativ, da die Quotienten aufeinanderfolgender Binomialkoeffizienten ab dem zweiten sinken. Mit $H=2N-65/6>0$ folgt $3y_j-9/2\ge10j+H$. Folglich

$$
\left(\frac{2^A}{3^k}\right)^{10}
=\prod_{j<k}\left(1+\frac1{3y_j}\right)^{10}
<\prod_{j<k}\frac{10(j+1)+H}{10j+H}
=1+\frac{10k}{H}.
$$

Das ist die Behauptung. Sie ergänzt [Satz 1 des Nicht-Null-Versuchs](BEWEISVERSUCH_NICHT_NULL.md) mit Exponent 9. Für festes $N$ wächst die obere Grenze für $2^A/3^k$ nun wie $k^{1/10}$ statt $k^{1/9}$. Bei kleinen $k$ kann die ältere Konstante günstiger sein. Für $D$ klein gegenüber $3^k$ entsteht kein allgemeiner Widerspruch.

## 7. BEWIESEN – Logarithmen und historische Distanz

Die exakte logarithmische Form bei Schluss ist

$$
0<A\log2-k\log3
=\sum_{i<k}-\log(1-f_i)
=\sum_{i<k}\log(1+1/(3x_i))
< k\log(1+1/(3N))<k/(3N)
$$

für eine neue primitive Periode. Eine untere Schranke ist der erste Summand, streng wegen $k>1$. Die Logarithmen dienen hier dem Vergleich. § 6 benötigt nur rationale Ungleichungen.

Im lokal geprüften [PDF von Stevan Menicanin](27JanuarCollatzSchrankeDe.pdf), *Collatz-Vermutung – Mathematische Struktur und universelle Konvergenz*, Version 3.1 vom 12. Februar 2025, stehen auf S. 6 in § 4.1 die Gleichungen (5)–(9). Der Ansatz $3^m2^{-d}=2$ erfasst nur den homogenen Faktor. Selbst daraus folgte für $d>0$ lediglich $m/d=(1+1/d)\log2/\log3$, nicht Gleichung (8). Für einen echten Abschnitt bis $2N$ lautet die Bilanz mit $m$ ungeraden Operationen und $d$ Halbierungen

$$
m\log3-d\log2+\sum_{i<m}-\log(1-f_i)=\log2.
$$

Das gilt auch bei einem letzten unvollständigen Block, weil jede ausgeführte Halbierung genau $\log2$ abzieht. Eine weitere Halbierung macht daraus die Rückkehrbilanz.

Auf S. 9, Gleichung (12), wird $d(n)=\min_{x\text{ auf der Bahn ab }n}|x-2n|$ betrachtet. Für ungerades $N$ gilt $d(N)=0$ genau bei positiver Rückkehr, da deren letzter Schritt von $2N$ kommt. Vor der letzten Halbierung des Blocks $k$ beträgt der relative Abstand $2|E_k|$. Die historische Distanz minimiert dagegen über die ganze Bahn. Die auf S. 14–15 diskutierte Schranke $0{,}00418$ wird hier nicht vorausgesetzt.

**WIDERLEGT – positive uniforme Abstandsschranke.** Die Konstruktion aus dem [Prüfbericht, § 6](PRUEFBERICHT_PLUS_EINS.md) lässt sich auch von der oberen Seite des Startwerts ausführen. Wähle wachsende $k$ mit $A=\lfloor k\log_2 3\rfloor$ und $k\log_2 3-A\to0^+$. Dies folgt aus Irrationalität durch Schubfachteilung der Bruchteile von $0,\alpha,\ldots,Q\alpha$ für $\alpha=\log_2 3$. Eine positive Indexdifferenz hat Bruchteil $\delta$ oder $1-\delta$ mit $0<\delta<1/Q$. Im zweiten Fall liefert das $\lfloor1/\delta\rfloor$-Fache einen Bruchteil zwischen 0 und $\delta$. Die Indizes sind unbeschränkt.

Setze $b=A-k\ge1$ für große $k$. Wähle beliebig großes ungerades $h$ mit $3^kh\equiv1+2^b\bmod 2^{b+1}$, möglich wegen der Invertierbarkeit von 3. Bei Bedarf lässt sich durch Addition von Vielfachen des Moduls $3\nmid N$ erreichen. Ab $N=2^kh-1$ entstehen $x_j=2^{k-j}3^jh-1$ für $0\le j<k$ durch jeweils eine Halbierung. Der letzte Block hat genau $b+1$ Halbierungen und endet bei $x_k=(3^kh-1)/2^b$. Somit

$$
1<\frac{x_k}{N}=\frac{3^k}{2^A}+\frac{3^k-2^k}{2^AN}\longrightarrow1
$$

bei wachsendem $k$ und $N$. Alle Zwischenwerte bleiben über dem Start. Wegen $0\le d(N)/N\le2(x_k/N-1)$ ist der Limes inferior null. Die Starts wechseln. Diese Wörter haben $D<0$, sind also von vornherein keine Schlusskandidaten. Für die andere Seite mit $D>0$ belegt der verlinkte Prüfbericht einen ersten Abstieg mit beliebig kleinem relativem Fehler. Keine der beiden Annäherungen beweist Gleichheit.

## 8. OFFEN – Der verbleibende Rest

Ein Wort heißt primitiv, wenn es keine Potenz eines kürzeren Wortes ist. Bei $D>0$ wähle die Rotation mit kleinstem $B^{(i)}$. Die rationalen Rotationswerte sind bei primitivem Wort verschieden. Denn bei gleichem Wert ist durch die Zweierbewertung von $3x+1$ der nächste Exponent eindeutig, da alle $B^{(i)}/D$ ungeraden Zähler und Nenner haben. Dann wären die Rotationen identisch. Umgekehrt hätte eine Wortpotenz schon nach dem Grundwort eine Rückkehr, denn eine streng wachsende affine Abbildung kann einen Punkt bei der ersten Anwendung nicht verschieben und später zurückbringen.

Nach § 5 fehlt genau der folgende Satz, formuliert ohne unbekannte Bahnwerte. Für jedes primitive positive Exponentenwort mit $D>0$ und $M=\min_i B^{(i)}>D$ gelte

$$
\boxed{\gcd(D,M)<D.}
$$

Äquivalent müsste jeweils eine Primzahlpotenz $p^e\mid D$ existieren, die $M$ nicht teilt. Für $D=1$ müsste schon $M>D$ ausgeschlossen werden. Bei Verletzung liefert § 5 unmittelbar eine ganzzahlige primitive Periode mit Minimum $M/D>1$. Jede gesuchte Periode verletzt umgekehrt den Satz. Damit ist die Lücke exakt eingegrenzt. § 6 erlaubt vorab das Verwerfen ganzer Parameterbereiche. Für die übrigen Wörter fehlt ein allgemeines Argument gegen die vollständige Teilbarkeit durch den ungeraden, zu 3 teilerfremden Faktor $D$.
