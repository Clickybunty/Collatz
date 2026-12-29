# Ausschlussprüfung für positive Collatz-Zyklen

**Nachtrag** · [Gemeinsame Restklassen und ein ausgeschlossener Präfixzweig](TEILER_A.md). Die neue Lean-Prüfung umfasst 28 Sätze. Die Grenzen der beiden offenen Bereiche bleiben erhalten.

Forschungsstand 6a8fa62 einschließlich S03 und [abc-Prüfbericht](../../COLLATZ_ABC_PRUEFBERICHT.md). [Kriterien und Gegenproben](KRITERIEN.md) · [Formale Kette und offene Fälle](KETTE.md)

**OFFEN** bleibt der allgemeine Ausschluss. **BEWIESEN mit endlicher Rechenprüfung** ist hier die folgende Einschränkung. Jede zusätzliche primitive positive Periode hätte entweder

* $k=190537,\ s=301994,\ 8589934592<N\le691374249164$ oder
* $k\ge269872$.

Die beiden Fälle sind notwendige Bereiche. Keiner ist als realisierbar nachgewiesen. Die erste Länge ist das Minimum der unten beschriebenen Exponentenprojektion. Es gibt keinen Anspruch auf die beste bekannte Schranke. Die Rechnung verwendet weder abc noch eine externe Kollatz-Reichweite. Der endliche Abstieg ist ein separates Python-Zertifikat, kein neuer Lean-Satz. Wer diesen Rechenschritt ausklammert, liest alle Folgerungen aus $N>2^{33}$ als bedingt.

## 1. Was geprüft wird

**BEWIESEN.** Setze $U(x)=(3x+1)/2^{v_2(3x+1)}$ auf positiven ungeraden Zahlen. Eine primitive zusätzliche Periode hat $k>1$ verschiedene ungerade Werte $x_i>1$, $x_k=x_0=N=\min_i x_i$. Indizes sind zyklisch. Setze $a_i=v_2(3x_i+1)\ge1$, $S_i=\sum_{j<i}a_j$, $s=S_k$ und

$$
C_i=\sum_{j=0}^{k-1}3^{k-1-j}2^{\sum_{t<j}a_{i+t}},\qquad C=C_0,\qquad D=2^s-3^k.
$$

Iteration von $2^{a_i}x_{i+1}=3x_i+1$ gibt $2^sN=3^kN+C$, also $DN=C$ und $D>0$. Es gilt $\gcd(D,6)=1$. Jeder Zustand ist Bild und daher dreierfrei. Am Minimum ist $N\equiv3\bmod4$, da sonst $U(N)\le(3N+1)/4<N$.

Umgekehrt genügen bei einem positiven Tiefenwort $D>0,\ D\mid C,\ C>D$ für eine Zusatzperiode. Aus $2^{a_i}C_{i+1}=3C_i+D$ folgt die Teilbarkeit rundum. Alle $C_i$ sind ungerade, die Quotienten $C_i/D$ erfüllen daher exakt die geforderten Bewertungen. Ein Besuch von 1 würde die Rückkehr zu einem Wert über 1 verhindern. Kürzen auf die erste Rückkehr und Rotation liefern die gewählte Darstellung. Siehe [S01](../../COLLATZ_S01_AEQUIVALENZBEWEIS.md) und [Grain.T1](../../s01/Grain.lean). Die Teilbarkeit ist bei vollständigem Wort bereits eine Entscheidungsregel. Ein erfolgreicher Test darf nicht nachträglich als Widerspruch behandelt werden.

## 2. Unabhängige Mindesthöhe

**BEWIESEN.** Für $T(x)=x/2$ bei geradem und $T(x)=(3x+1)/2$ bei ungeradem $x$ gilt für $0\le j\le b$

$$
T^j(r+2^b t)=T^j(r)+2^{b-j}3^{o_j}t,
$$

wobei $o_j$ die Zahl ungerader Quellen der ersten $j$ Schritte ab $r$ ist. Bis zum letzten Schritt stimmen die Eingabeparitäten überein. Das beweist die Formel induktiv. Fällt $T^j(r)<r$, so ist $3^{o_j}<2^j$ wegen des nichtnegativen affinen Offsets. Jede Anhebung fällt also ebenfalls. Ein kleineres gerades Bild führt durch Halbieren zu einem kleineren ungeraden Wert.

**NUMERISCH BESTÄTIGT.** In Anlehnung an die [R47-Abstiegsrechnung](../../COLLATZ_RUNDE47_PARAMETERBEREICHE.md) zerlegt abstieg.py die $2^{31}$ Zahlen $3\bmod4$ unter $H=2^{33}$ nach $b=22$. Es bleiben 93222 Restklassen vor dem Dreiertest. 2020204552 Werte entfallen durch Klassenabstieg oder Teilbarkeit durch drei. Für alle weiteren 127279096 Werte berechnet die Prüfung das Bild nach 22 Schritten und dann exakte Zwölferschritte mit derselben Formel. Alle erreichen ein kleineres Bild. Eine überschrittene Suchgrenze löst einen Fehler aus, niemals einen Ausschluss. Python-Ganzzahlen haben hier keine feste Wortbreite. Die Zahl $H$ selbst ist gerade. Damit folgt $N>H$.

## 3. Exponenten ohne Gleitkomma

**BEWIESEN.** Die Produktbilanz liefert mit $M=\max x_i$

$$
\frac{k}{3M+1}< K=s\ln2-k\ln3=\sum_i\ln(1+1/(3x_i))<\frac{k}{3N}.
$$

Die strikten Logarithmusgrenzen folgen durch Integration von $1/(1+t)$. Außerdem $M+1\le(3/2)^{k-1}(N+1)$ durch Iteration von $U(x)+1\le3(x+1)/2$.

Setze $(a,b)=(176251,111202)$ und $(c,d)=(125743,79335)$. Die exakten Vergleiche $2^a<3^b$, $(3H+1)^d<2^c H^d$ und $bc-ad=1$ ergeben

$$
a/b<\log_2 3<s/k<\log_2(3+1/H)<c/d.
$$

Also sind $p=ck-ds$ und $r=bs-ak$ positive ganze Zahlen. Inversion gibt

$$
(k,s)=p(b,a)+r(d,c).
$$

Für $p=r=1$ erhält man $(190537,301994)$. Sonst ist $k\ge190537+\min(b,d)=269872$. Kein Kürzen von $s/k$ vorausgesetzt. Auch für **jedes Teilfenster** mit $0<t<190537$ und Tiefensumme $A$ ist die Bewegungsrichtung festgelegt. Bei $2^A<3^t$ steigt der Wert. Andernfalls liegt $A/t$ mindestens bei $c/d$, da kein Bruch dieses Nenners im offenen Intervall liegt. Das Produkt der $t$ Faktoren $3+1/x_i$ ist dann kleiner als $2^A$ und der Wert fällt. Insbesondere müssen echte Präfixe vom Minimum in diesem Bereich $S_t\le\lfloor t\log_2 3\rfloor$ erfüllen. Suffixe zum Minimum verlangen die umgekehrte strikte Potenzordnung. Jede rein kontrahierende Zerlegung mit durchgehend kürzeren Blöcken ist damit unmöglich.

## 4. Phasen und Kosten

**BEWIESEN.** Normiere $x_i=2^{h_i}y_i$ mit $h_i\ge0$ ganz und $N\le y_i<2N$. Definiere $u=\#\{i:h_i>0\}$, $g$ als Zahl der Übergänge von niedrig zu hoch und $Q=\sum_i N(1/y_i-1/x_i)$. Virtuelle Treffer erfüllen $y_i\le21N/20$, echte $x_i\le21N/20$. Ihre Anzahlen seien $v,m$. Nach [R47](../../COLLATZ_RUNDE47_ZERLEGUNG.md) haben virtuelle Ersttreffer die Paare (Länge, effektive Tiefe) $(12,19),(17,27),(29,46)$, wobei die effektive Tiefe die Tiefensumme plus die Änderung von $h$ ist. Sei $c_{29}$ die Zahl der langen Abschnitte. Summieren ergibt

$$
8k-5s=v+c_{29},\quad E=8k-5s-m=c_{29}+v-m,\quad 46k\le665v\le47k.
$$

Für die letzte Grenze benutzt [Phase47](../../COLLATZ_RUNDE47_PHASEN665.md) die verschiedenen Marken modulo 665 und $w=10001/10000$ als Verzerrungsfaktor. Die $j$-te aufsteigende Höhe ab Rang null ist mindestens $N2^{j/665}/w$. Die in pruefen.py verifizierte geometrische Majorante mit $t=1001042869/10^9<2^{1/665}$ ergibt $\sum_{\rm Fenster}N/y_i\le w\sum_{j<665}t^{-j}<480$. Zyklisch zählt jeder Index 665-mal. Somit

$$
3NK+Q<\sum_i N/y_i\le kD_0<480k/665,\qquad
D_0=\frac1{665}\sum_{j<665}\min(1,w2^{-j/665}).
$$

Für jedes zulässige Paar folgt $E\ge c_{29}>20863k/4625740$ aus $s/k<11025/6956$ ([R47](../../formal/lean/CollatzFormal/ThirtyFive47.lean), dort auch die direkte Schranke für $E$). Also $E\ge860$. Die Kostenuntergrenzen aus der [Tabelle](KRITERIEN.md) können maximiert werden. Addition bedarf eines Nachweises getrennter Belastungen.

## 5. Kleinster Exponentenzweig

**BEWIESEN unter der Mindesthöhe aus Abschnitt 2.** Im Folgenden nur $(k,s)=(190537,301994)$. Setze $z=D/2^s$. Exakte Potenzvergleiche geben

$$
645075/10^{13}<z<10^{-7},\quad z<K=-\ln(1-z)<z/(1-z),\quad kK<\ln2.
$$

Mit $K_i=\sum_{j<i}\ln(1+1/(3x_j))$ und $d_i=K_i-iK/k$ gilt

$$
\ln(y_i/N)=(is/k-S_i-h_i)\ln2+d_i.
$$

Es gilt $|d_i-d_j|\le K$ durch Differenz zweier Zahlen in $[0,K]$ für geordnete Indizes. Da $\gcd(k,s)=1$, liegen die nichttrivialen Rasterpunkte mindestens $\ln2/k$ von den Bandrändern entfernt. Also

$$
S_i+h_i=\lfloor is/k\rfloor,\qquad j_i=is\bmod k,\qquad y_i/N=2^{j_i/k}\exp(d_i).
$$

Die Rangfolge bleibt erhalten. Aus $2^{13411/k}<(21/20)(1-10^{-7})$ und $2^{13412/k}>(21/20)/(1-10^{-7})$ folgen exakt $v=13412$ und die vollständige Positionsregel $j_i\le13411$. Damit $c_{29}=914$ und aus $k=12v+5n_{17}+17c_{29}$ folgen $n_{17}=2811,\ n_{12}=9687$. Dies bestimmt weder $m$ noch die Höhenstufen. Der [R49-Projektionswert](../../COLLATZ_RUNDE49_VARIABLENELIMINATION.md) $600000000007$ fällt nach vier U-Schritten auf $379687500005$.

### Verschärfung der Mindestwert-Obergrenze

Setze $\lambda=693147/10^6<\ln2$ (sechs positive Terme der Reihe für $2\operatorname{atanh}(1/3)$). Die fallende Funktion $2^{-t/k}$ liefert durch Integralvergleich

$$
\sum_i N/y_i\le e^K\sum_{j<k}2^{-j/k}
< B=\frac{1000000}{999999}\left(1+\frac{k}{2\lambda}\right).
$$

Für eine bekannte Obergrenze $N\le X$ gibt [rankPack](../../formal/lean/CollatzFormal/Rank47.lean) höchstens $P=17+\lfloor(X-1)/(2\cdot3^{16})\rfloor$ vollständig niedrige Fenster mit 16 Kanten. Jedes übrige Fenster beginnt hoch oder enthält einen Übergang nach oben. Also $u+16g\ge k-P=17W$.

Jeder Hochlaufanfang hat $2N\le x<3N$, also $y=x/2$ und Preis $N/x$. Die $g$ Anfänge in absteigender Höhe haben ab Rang null Preis mindestens $(1-z)2^{j/k}/3$ wegen des Abstands von mindestens $j$ Rasterplätzen zum größten Anfang und $|d_i-d_l|\le K$. Alle $u-g$ Fortsetzungen kosten mindestens $1/4$. Mit $\exp(t)\ge1+t$ folgt

$$
Q\ge f(g)+(u-g)/4,\qquad
f(v)=\frac{999999}{3000000}\left(v+\frac{\lambda v(v-1)}{2k}\right).
$$

Für $0\le v\le k$ gilt $0<f'(v)<1$. Bei $g\ge W$ folgt $Q\ge f(W)$ direkt. Bei $g<W$ gilt $u-g\ge17(W-g)$, was den Unterschied $f(W)-f(g)$ mehr als bezahlt. Das kombiniert die [Laufdeckung](../../COLLATZ_RUNDE48_KOMPENSATIONSVERLUST.md) und das [Periodenraster](../../COLLATZ_RUNDE49_KONTINUIERLICHE_OPTIMIERUNG.md) ohne doppelte Abrechnung.

Beginnend bei $X=\lfloor480k/(665\cdot3z)\rfloor$ ersetze $X$ durch $\lfloor(B-f(W))/(3\cdot645075/10^{13})\rfloor$. Jede Ersetzung ist sicher, da $3NK+Q<B$.

| Eingabe X | P | W | Neue Obergrenze |
|---:|---:|---:|---:|
| 710669119569 | 8271 | 182266/17 | 691397830705 |
| 691397830705 | 8047 | 182490/17 | 691374249164 |
| 691374249164 | 8047 | 182490/17 | 691374249164 |

Damit $u\ge\lceil W\rceil=10735$. Der stabile Wert betrifft diese Abschätzung. Er ist kein Nachweis der Erreichbarkeit.

## 6. Reproduktion und Schluss

Aus dem Repository-Stamm mit Python 3 und Standardbibliothek ausführen.

~~~text
python -B research/ausschluss/abstieg.py 33
python -B research/ausschluss/pruefen.py
~~~

Der erste Lauf prüft die volle Mindesthöhe. Die Optionen 22 und 30 sind kleinere Kontrollbereiche. Der zweite Lauf prüft separat die Potenzvergleiche, Kostenschritte, 665er-Schranken, R49-Daten, R51-Streuungszahl, S03 und Gegenproben. Er ersetzt den ersten Lauf nicht. **NUMERISCH BESTÄTIGT** sind außerdem die Rotationstests für alle Wörter der Längen 1 bis 7 über den Tiefen 1 bis 4. Bei positiver Differenz bestanden nur Wiederholungen von (2) den Teilbarkeitstest. Keine Hochrechnung auf andere Wörter.

**OFFEN.** Für feste Länge sind die Tiefensummen beschränkt und die Wörter endlich. Der erste Zweig wurde eingegrenzt, nicht vollständig durchsucht. Für den zweiten fehlt eine absolute obere Länge oder ein einheitlicher Widerspruch. Die [Entscheidungskette](KETTE.md) beschreibt beide Restaufgaben. Unbeschränkte Bahnen sind eine weitere Frage.
