# Runde 7 – Globale Zyklusdifferenzen

[These, Antithese und Gegenkonstruktion](THESE_ANTITHESE_ZYKLUSSTRUKTUR.md) · [Übergabe](UEBERGABE_AN_CHATGPT_GLOBALE_ZYKLUSSTRUKTUR.md) · [Ausgangspunkt der Abstandsrechnung](FORSCHUNG_HYPOTHETISCHER_ZYKLUS_THESE_ANTITHESE.md)

**OFFEN.** Ein universeller Zyklenausschluss folgt aus den nachstehenden Abstandssätzen bisher nicht. **BEWIESEN** sind eine exakte Zweierbewertung jeder Differenz, ein gemeinsamer Produkttest für alle Paare und eine notwendige Wiederholungslänge aus dem Halbierungsbudget. Die Gegenkonstruktion erklärt, weshalb selbst eine große Zahl erzwungener Abstände in die Gesamtspanne passen kann.

Diese Runde ist rein theoretisch. Es wurden weder Bahnen simuliert noch Wörter oder Startzahlen durchsucht. Alle Indizes in einer Periode sind zyklisch.

## 1. BEWIESEN – Symbolische Konstruktion und exakte Hürde

Seien $a_i\ge1$ die Bewertungen der ungeraden Schritte, $k>1$, $S_j=\sum_{i<j}a_i$, $A=S_k$, $\rho=A/k$. Ein primitives Wort ist keine Wiederholung eines kürzeren Wortes. Mit $D=2^A-3^k$ und $B=\sum_{j<k}3^{k-1-j}2^{S_j}$ gilt $2^Ax_k=3^kx_0+B$ durch Iterieren von $2^{a_i}x_{i+1}=3x_i+1$.

Für $D>0$ sei $B^{(i)}$ der volle Zähler ab Position $i$. Verschieben der Summe gibt $3B^{(i)}+D=2^{a_i}B^{(i+1)}$. Da $\gcd(D,6)=1$, ist $g=\gcd(D,B^{(i)})$ konstant. Setze

$$
q=D/g,\qquad z_i=B^{(i)}/g,\qquad x_i=z_i/q.
$$

Alle $z_i$ und $q$ sind ungerade. Die Beziehung $2^{a_i}z_{i+1}=3z_i+q$ dient nur zum Beseitigen der Nenner der ursprünglichen Gleichung. Es wird keine andere Dynamik untersucht. Rationale Zustände haben exakte Zweierbewertungen, weil $q$ und $z_{i+1}$ ungerade sind. Gleiche Zustände würden gleiche Fortsetzungen und damit gleiche Rotationen erzwingen. Bei Primitivität sind daher alle Zustände verschieden. Die kleinste Rotation liefert das strikte Minimum $N$ und wir bezeichnen das Maximum mit $M$.

Genau bei $q=1$ ergibt diese Konstruktion einen ganzzahligen Zyklus. Sie sichert alle vorgeschriebenen Halbierungen, alle geraden Zwischenwerte und die letzte Rückkehr $2N\to N$. Die Eins wäre bei $k>1$ ausgeschlossen, weil $(2^a-3)N=1$ nur $(1,2)$ zulässt. An einem ganzzahligen Minimum über 1 gilt $a_0=1$, denn $(3N+1)/4<N$. Kein ungerader Nachfolger ist durch 3 teilbar. Also $N\equiv7,11\bmod12$ und $a_{k-1}\ge2$. Das Produkt der Schrittverhältnisse ergibt $3^k<2^A<4^k$. Somit $\log_2 3<\rho<2$.

## 2. Angriff A – Wie viel Wiederholung ist unvermeidlich?

### 2.1 BEWIESEN – Häufigkeit und Alphabet

Schreibe $p_l$ für die Zahl verschiedener zyklischer Teilwörter der Länge $l$ und $c_l$ für die höchste Vielfachheit eines solchen Teilworts unter den $k$ Startstellen. Bezeichne die Zahl verschiedener Exponenten mit $s$. Es gilt

$$
p_l\le\min(k,s^l),\qquad
k\le c_l p_l,\qquad
1+\frac{s(s-1)}{2k}\le\rho.
$$

Denn außer den $k$ Pflichthalbierungen kosten $s$ verschiedene positive Exponenten wenigstens $0+1+\cdots+(s-1)$ weitere Halbierungen. Wiederholungsfreiheit bei Länge $l$ verlangt also $s\ge\lceil k^{1/l}\rceil$ und zugleich $s(s-1)\le2(A-k)$. Insbesondere ist sie für $l=1$ unmöglich bei $k\ge3$. Es gibt mindestens $2k-A$ Einsen, denn jeder andere Exponent kostet mindestens zwei Halbierungen. Für jedes $b\ge2$ ist die Zahl der Stellen mit $a_i\ge b$ höchstens $(A-k)/(b-1)$. Ein einzelner Exponent darf dagegen bis $A-k+1$ gehen. Das formale Wort mit $k-1$ Einsen und genau diesem Schlussglied schöpft die Schranke aus.

### 2.2 BEWIESEN – Eine logarithmische Mindestlänge ohne Exponentengrenze

Für jede Länge $l\ge1$ gilt

$$
\boxed{c_l\ \ge\ k\,2^{-l\rho}.}
$$

**Beweis.** Setze $H_i=\sum_{j=0}^{l-1}a_{i+j}$. Jedes $a_i$ wird genau $l$ Mal gezählt, also $\sum_i H_i=lA$. Das arithmetisch-geometrische Mittel liefert $\sum_i2^{-H_i}\ge k2^{-l\rho}$. Andererseits ist die Summe der Gewichte $2^{-\sum a}$ über sämtliche verschiedenen positiven $l$-Tupel genau $(\sum_{a\ge1}2^{-a})^l=1$. Jedes Tupel tritt höchstens $c_l$ Mal auf. Das beweist die Behauptung ohne Annahme über einzelne große Exponenten.

Insbesondere erzwingt $2^{lA}<k^k$ eine Wiederholung. Bei $k\ge4$ ist sogar für $l=\lfloor\log_4 k\rfloor$ wegen $\rho<2$ stets $c_l>1$. Mindestens ein solches Paar benötigt später mindestens den Abstand $2\cdot3^l$ an den Enden. Bei $c_l$ Vorkommen gibt es mindestens $\binom{c_l}{2}$ betroffene Paare. Alternativ liefert $\sum_v\binom{c(v)}2\ge(k^2/p_l-k)/2$ durch Quadrieren der Vielfachheiten $c(v)$ der verschiedenen Teilwörter.

**Schärfung.** Für $0<t<1$ verwende die rein algebraischen Gewichte $(1-t)t^{a-1}$ mit Summe 1. Derselbe Beweis gibt $c_l\ge k[(1-t)t^{\rho-1}]^l$. Differenzieren des Logarithmus liefert das Maximum bei $t=(\rho-1)/\rho$. Die Gewichte dienen einer Summenabschätzung, ohne Verteilungsannahme über Collatz-Bahnen.

**WIDERLEGT auf Wortebene.** Die stärkere Vermutung, das Budget erzwinge Wiederholungen von mehr als logarithmischer Größenordnung, scheitert an der Konstruktion in der Begleitdatei. Sie benutzt sogar nur die Exponenten 1 und 2.

## 3. Angriff B – Exakte Abstände statt bloßer Teilbarkeit

Die Differenzmenge $\mathcal D$ merkt sich nicht, wie oft ein Abstand vorkommt. Wir verwenden daher zusätzlich die indizierten Differenzen $d_{ij}=|x_i-x_j|$ und $D_{ij}=q d_{ij}=|z_i-z_j|$ für $i<j$. Für $q=1$ sind alle positiv gerade, das Maximum ist $M-N$ und das Minimum liegt zwischen 2 und $(M-N)/(k-1)$ durch Sortieren. Die $k-1$ Abstände vom Minimum sind verschieden. Somit $k-1\le|\mathcal D|\le\binom k2$. Für die signierten Differenzen jeder festen Verschiebung $t$ gilt $\sum_i(x_{i+t}-x_i)=0$. Außerdem ist $\sum_{i<j}d_{ij}^2=k\sum_i x_i^2-(\sum_i x_i)^2$ durch Ausmultiplizieren.

### 3.1 BEWIESEN – Die erste Abweichung legt die genaue Zweierpotenz fest

Sei $l_{ij}$ die maximale gemeinsame Vorwärtslänge beginnend bei $i,j$, $H_{ij}$ die zugehörige Halbierungssumme und $u_{ij}$ die maximale Zahl gleicher unmittelbar vorhergehender Exponenten, rückwärts ab $i-1,j-1$ verglichen. Leere Übereinstimmungen sind erlaubt. Alle Längen sind bei Primitivität endlich. Setze

$$
e_{ij}=H_{ij}+\min(a_{i+l_{ij}},a_{j+l_{ij}}).
$$

Dann

$$
\boxed{v_2(D_{ij})=e_{ij},\qquad v_3(D_{ij})\ge u_{ij}.}
$$

**Beweis.** Bei gleichen Abschnitten gilt durch Subtraktion $2^{H_{ij}}D_{i+l_{ij},j+l_{ij}}=3^{l_{ij}}D_{ij}$, mit symmetrischer Indexschreibweise. Am ersten ungleichen Schritt ist $3(z_v-z_w)=2^{a_v}z_{v+1}-2^{a_w}z_{w+1}$. Nach Ausklammern der kleineren Zweierpotenz bleibt ungerade minus gerade oder umgekehrt. Das bestimmt die Bewertung exakt. Dieselbe Differenzgleichung für die gemeinsame Vergangenheit liefert den Faktor $3^{u_{ij}}$ am Ende. Wenn die ersten rückwärts ungleichen Exponenten verschiedene Parität haben, ist die Dreierbewertung exakt $u_{ij}$, denn $2^{a_v}z_{v+1}\equiv q\bmod3$ mit $3\nmid q$.

**Konsequenz.** Zwei identische absolute Differenzen müssen denselben $e_{ij}$ besitzen. Verschiedene Fenster desselben Paares dürfen ihre Teilbarkeiten nicht mehrfach multiplizieren. Die gemeinsame Vergangenheit und Zukunft liefern das Produkt $2^{e_{ij}}3^{u_{ij}}$ nur wegen der Teilerfremdheit. Für drei verschiedene Positionen wird unter den drei $e$-Werten das Minimum mindestens zweimal angenommen, wie aus der Addition signierter Differenzen folgt. Diese Verträglichkeit ist schon im rationalen Modell mit ungeradem Nenner automatisch erfüllt.

Für einen gemeinsamen Abschnitt mit Länge $l$, Summe $H$ und $c$ Vorkommen bleiben die früheren Schranken $q(M-N)\ge2(c-1)\max(2^H,3^l)$ gültig. Die Starts liegen in einer Klasse modulo $2^{H+1}$ und die Enden in einer Klasse modulo $2\cdot3^l$. Die neue exakte Bewertung kann die erste Schranke verschärfen.

### 3.2 BEWIESEN – Gemeinsamer Produkttest für alle Differenzen

**Globale Bilanz der Skalierungen.** Sei $n_a$ die Zahl der Stellen mit Exponent $a$. Die zyklische Verschiebung aller ungeordneten Paare ist eine Permutation. Deshalb ist das Produkt aller Verhältnisse $d_{i+1,j+1}/d_{ij}$ gleich 1. Auf den Paaren mit gleichem Exponenten ist das Verhältnis exakt $3/2^a$. Damit gilt

$$
\boxed{\prod_{i<j:\,a_i\ne a_j}\frac{d_{i+1,j+1}}{d_{ij}}
=\prod_a\left(\frac{2^a}{3}\right)^{\binom{n_a}{2}}.}
$$

Dieselbe Argumentation gilt auf jeder einzelnen Bahn der Paare unter der simultanen Verschiebung, mit den dortigen Paarzahlen als Exponenten. Die ungleichen Operationen müssen also die gesamte vorgegebene Skalierung der gleichen Operationen kompensieren. Die Produktbilanz allein ist auch rational erfüllt. Erst der folgende Vergleich benutzt die Ganzzahligkeit der skalierten Abstände.

Für $K=\binom k2$ definiere

$$
F_k=\prod_{r=1}^{k-1}r!,\quad E_2=\sum_{i<j}e_{ij},\quad
E_3=\sum_{i<j}u_{ij},\quad
C_k=\prod_{r=1}^{k-1}\min\{1,r/(k-r)\}^{k-r}.
$$

Setze $[v]_+=\max(v,0)$ und

$$
L_k=F_k\,2^{[E_2-v_2(F_k)]_+}\,3^{[E_3-v_3(F_k)]_+}.
$$

Für das Produkt $V=\prod_{i<j}D_{ij}$ gilt

$$
\boxed{L_k\mid V,\qquad L_k\le V\le C_k\,[q(M-N)]^K.}
$$

Damit werden auch Paare ohne gemeinsame Operation erfasst. Im Vergleich zum früheren Test an einem einzelnen Teilwort ist dies eine gleichzeitige Forderung an alle Paare. Eine generelle Dominanz eines der beiden Tests wird nicht behauptet.

**Beweis der Untergrenze.** Für jede Primzahl $p$ zählt $v_p(V)$ über alle $a\ge1$ jeweils die Paare gleicher Restklasse modulo $p^a$. Bei fester Zahl $k$ wird diese Paarzahl durch möglichst gleich große Klassen minimiert. Sind zwei Größen $b\ge c+2$, verringert die Verlagerung eines Elements von $b$ nach $c$ die Summe der Binomialkoeffizienten zweiter Ordnung um $b-c-1$. Die $k$ aufeinanderfolgenden Zahlen $0,\ldots,k-1$ erreichen die minimale Belegung für jede Potenz gleichzeitig. Ihr Differenzprodukt ist $F_k$. Somit $F_k\mid V$. Abschnitt 3.1 gibt zusätzlich $v_2(V)=E_2$ und $v_3(V)\ge E_3$. Die Maxima je Primzahl sind zu verwenden, damit die Faktoren nicht doppelt gezählt werden.

**Beweis der Obergrenze.** Sortiere die $z_i$ als $y_0<\cdots<y_{k-1}$ und setze $T=y_{k-1}-y_0$. Für jeden Rangabstand $r$ hat die Summe der $k-r$ Abstände $y_{i+r}-y_i$ höchstens den Wert $rT$, denn jede benachbarte Lücke wird höchstens $r$ Mal gezählt. Jeder Abstand ist auch höchstens $T$. Das arithmetisch-geometrische Mittel liefert den Faktor $(T\min\{1,r/(k-r)\})^{k-r}$. Multiplikation über $r$ ergibt die Aussage.

**Lokale Verstärkung.** Derselbe Satz gilt für jede Auswahl von $m\ge2$ Zuständen, mit $m$ anstelle von $k$ in den Konstanten, den Summen über die gewählten Paare und deren eigener Spannweite. Die Übereinstimmungen werden weiterhin im ursprünglichen Zyklus gelesen. Beispielsweise verlangt jede Auswahl von $m$ Zuständen schon als gerade Differenzstruktur die Breite $2(m-1)/q$. In einem kurzen Werteintervall können die zusätzlichen Bewertungsbedingungen schärfer sein. Eine große Gesamtspanne allein beantwortet diese lokale Frage nicht.

### 3.3 BEWIESEN – Eine unabhängige obere Grenze und ein wortbasierter Ausschluss

Setze $W=\max_i(S_i-i\rho)-\min_i(S_i-i\rho)$ und $R=2^A/3^k$. Eine beliebige rotierte Präfixsumme der Länge $j$ ist höchstens $j\rho+W$. Daher ist

$$
M\le\frac{2^W3^{k-1}}{D}\sum_{j=0}^{k-1}R^{j/k}
< U:=\frac{2^W k 2^A}{3D}.
$$

Es folgt aus jeder der Bedingungen

$$
L_k\ge C_k U^K,\qquad
\max_{i<j}2^{e_{ij}}3^{u_{ij}}\ge U,\qquad
2(c-1)\max(2^H,3^l)\ge U
$$

ein Widerspruch zu $q=1$. Alle Vergleiche sind durch Potenzieren mit $k$ und Beseitigen der Nenner exakt möglich. Diese hinreichenden Ausschlüsse benötigen die Auswertung von $B$ nicht. Die Umkehrungen gelten nicht.

**Unbedingte Folgerung aus dem Budget.** Für $k\ge4$ und $l=\lfloor\log_4 k\rfloor$ ist nach § 2 mindestens $2\cdot3^l\le q(M-N)$ nötig. Schon die elementare Sortierung liefert auch $2(k-1)\le q(M-N)$. Die logarithmische Garantie allein erzwingt deshalb keine überlineare Spannweite. Ihre Aussage betrifft zusätzlich die Orte und Teilbarkeiten der Abstände.

## 4. BEWIESEN – Was die gesamte Differenzmenge über die Ganzzahligkeit verrät

Ein echter Anstieg existiert, da eine neue Periode nur mit Abstieg nicht schließen kann. Für $a_i=1$ gilt

$$
x_{i+1}-x_i=(x_i+1)/2=(z_i+q)/(2q).
$$

Weil $\gcd(z_i,q)=1$ und $q$ ungerade ist, hat dieser Abstand gekürzt genau Nenner $q$. Also ist das kgV der gekürzten Nenner **aller** rationalen Abstände gleich $q$. Schon ein ganzzahliger Anstiegsabstand würde die gesamte rationale Schleife ganzzahlig machen. Damit scheitert die Vorstellung eines rational verschobenen, aber vollständig ganzzahligen Abstandsgitters bei $q>1$.

Das ist eine Äquivalenz, kein eigenständiger Ausschluss. Die Differenzgleichungen für gleiche Abschnitte sind homogen. Multipliziert man alle rationalen Zustände mit $q$, erhält man eine endliche Menge ungerader ganzer Zahlen, die sämtliche dieser homogenen Differenzgleichungen erfüllt. Aus den Abständen allein folgt daher kein Widerspruch ohne Kontrolle des Maßstabs. Die skalierte Menge wird nicht als Collatz-Bahn verwendet. Beim Einsetzen in die ursprüngliche Gleichung beträgt die Abweichung $2^{a_i}z_{i+1}-(3z_i+1)=q-1$. Erst die fest vorgeschriebene Einheit legt die absolute Skala fest.

## 5. OFFEN – Die Grenze der drei Angriffe

Bei der Eins schließt $3+1=4$ im Wort $(2)$. Es gibt keine Paare verschiedener ungerader Zustände. Für $k>1$ gelten die zusätzlichen Bedingungen aus §§ 2–4 für jede hypothetische Periode. Die [Gegenkonstruktion](THESE_ANTITHESE_ZYKLUSSTRUKTUR.md) zeigt, dass selbst bei logarithmisch kurzen Wiederholungen und großem rationalem Minimum alle **auf die volle Spannweite bezogenen** Tests aus § 3 bestanden werden können. Sie scheitert an einer lokalisierten Bedingung.

Eine hinreichende noch fehlende Aussage wäre folgende. Zu jedem primitiven Wort mit $k>1$, $D>0$ und rationalem Minimum über 1 existiere eine Auswahl $I$ von mindestens zwei Indizes mit einer aus dem Wort bewiesenen oberen Schranke $T_I$ für deren rationale Spannweite, sodass

$$
C_{|I|} T_I^{\binom{|I|}{2}}< L_I.
$$

Hier wird $L_I$ genau wie in § 3.2 für diese Auswahl gebildet. Bei $q=1$ wäre dies unmöglich. Bereits für zwei Stellen genügt $|x_i-x_j|<2^{e_{ij}}3^{u_{ij}}$. Die Existenz einer solchen Auswahl ist nicht bewiesen und könnte eine stärkere Forderung als der Zyklenausschluss sein. Der exakte äquivalente offene Kern bleibt $D\nmid B$ für jedes primitive Wort der Länge größer als 1 mit $D>0$. Es fehlt eine Überdeckung der Wörter ohne hinreichend engen nachgewiesenen Abschnitt. Ein Ausschluss von Zyklen würde über unbeschränkte Bahnen separat noch keine Entscheidung liefern.
