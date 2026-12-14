# Runde 10 – Synergien, Abhängigkeiten und Umkehrungen

[Einzelprüfung](COLLATZ_EINZELPRUEFUNG_ALLER_BEDINGUNGEN.md) · [Gegebenheiten](COLLATZ_GEGEBENHEITEN_REGISTER.md) · [Katalog](COLLATZ_BEDINGUNGSKATALOG.md)

Z bezeichnet die hypothetische primitive positive ganzzahlige Periode des Katalogs, F eine gedachte Familie paarweise verschiedener solcher Perioden. Alle Aussagen N01–N10 sind **BEWIESEN** unter ihren Voraussetzungen. Die Kennungen bezeichnen Beiträge zu diesem Katalog, ohne Anspruch auf historische Priorität. Nur N03 und die ausdrücklich darauf aufbauenden Aussagen nutzen einen externen zahlentheoretischen Satz. Alle Logarithmen ohne Index sind natürlich.

## N01 – Erste Abweichung in Vorwärtsrichtung

**Z, notwendige Gegebenheit und Synergie aus A01, B01, B03, J06, K02 und V2.** Setze $\delta=M-2N$. Für $0<\delta<N/2$ sind alle Exponenten 1 oder 2, denn $3M+1<8N$ bei $N\ge7$. Vergleiche die Zustände $X_i=U^i(N)$ und $Y_i=U^i(M)$. Bei Tiefe 0 sind die Ausgänge verschieden. Sei $h\ge1$ die erste weitere Tiefe mit verschiedenen Ausgängen. Es gibt sie spätestens nach einem Umlauf. Setze $S=1+\sum_{i=1}^{h-1}a(X_i)$, also die Halbierungszahl des Weges von $N$ bis $X_h$.

Nach dem ersten Schritt ist $Y_1-X_1=(3\delta-1)/4>0$. Bis zur Tiefe $h$ bleiben die Unterschiede positiv. An dieser Tiefe haben die Zustände verschiedene Reste modulo 4, also $v_2(Y_h-X_h)=1$. Die Subtraktion der gemeinsamen affinen Schritte ergibt

$$
Y_h-X_h=\frac{3^{h-1}(3\delta-1)}{2^{S+1}},\qquad
w:=v_2(3\delta-1)=S+2,\qquad
\lceil(S+1)/2\rceil\le h\le S.
$$

Die letzte Grenze folgt aus $h\le S\le2h-1$. Die Bewertung bestimmt das gemeinsame **Halbierungsbudget**, im Allgemeinen keine Reihenfolge durch bloßes Summieren. Unter bekanntem gemeinsamem Präfix bis Tiefe $i-1$ ist die Gleichheit $w=S_i+2$ mit $S_i$ als Summe der ersten $i$ Ausgänge von $N$ äquivalent zur Abweichung bei $i$, denn Bewertung 1 bedeutet verschiedene Klassen modulo 4. Diese Umkehr nutzt das binäre Alphabet.

## N02 – Zwei gleichzeitig notwendige Teilbarkeiten

**Z, notwendige Synergie aus N01, L05, 02, C08 und M04.** Weiterhin $\delta<N/2$. Schreibe $C=3^h/2^S$. Dann $X_h=CN+e$ und $Y_h=C(N+\delta/2)+e'$, mit $0<e,e'\le5h/6$. Tatsächlich ist jeder transportierte Summand der Form $3^{l-1}/2^H$ für einen Suffix der Länge $l$ und Summe $H$. Sein Dreifaches liegt unter dem wirklichen Verhältnis Ziel zu Start dieses Suffixes, also unter $M/N<5/2$. Für die zweite Bahn liegt die erste Halbierungszahl um eins höher, was den angezeigten linearen Anteil erklärt.

Am ersten Unterschied ist ein Start ein Anstiegsstart und der andere ein Abstiegsstart. Folglich $X_h\le(2M-1)/3$ und $Y_h\ge(4N-1)/3$, unabhängig von der Zuordnung. Bei $C>4/3$ folgt $(C-4/3)N<2\delta/3$. Bei $C<4/3$ folgt

$$
(4/3-C)N\le 2\delta/3+5h/6+1/3<2\delta.
$$

Hier gilt $h\le S=w-2\le\delta$, da $2^{\delta+2}>3\delta-1$ für positive ganze $\delta$ durch Induktion. Gleichheit $C=4/3$ ist wegen der Primfaktoren unmöglich. Daher

$$
\frac1{3\cdot2^S}\le |C-4/3|<\frac{2\delta}{N},
\qquad
N<\frac32\delta\,2^{v_2(3\delta-1)} .
$$

Gleichzeitig gilt $N\le4\delta\,3^{v_3(\delta)}$ aus M04. Bei $M/N\to2$ müssen also **beide** Bewertungen unbeschränkt wachsen und gegen unendlich gehen. Bei festem $j=v_3(\delta)$ und $w=v_2(3\delta-1)$ liegt $\delta$ in einer von genau zwei Klassen modulo $3^{j+1}2^{w+1}$, denn modulo $3^{j+1}$ bleiben $3^j,2\cdot3^j$ und modulo $2^{w+1}$ gilt $3\delta\equiv1+2^w$. Der chinesische Restsatz macht dies äquivalent zu den beiden Bewertungen, nicht zur Existenz der Wege.

**Schwache Rückrichtung.** Ist eine der Bewertungen durch $B$ beschränkt, ist $\delta/N$ in dieser Zone mindestens $1/(4\cdot3^B)$ bzw. größer als $2/(3\cdot2^B)$. Die Umkehr von wachsender Bewertung zu kleinem Verhältnis folgt im reinen Kongruenzmodell nicht. Man kann beliebig große exakte Bewertungen über die beiden Klassen wählen und unabhängig davon $N=\delta$ setzen. Das Beispiel prüft nur den Informationsgehalt der Restklassen.

## N03 – Eine nahezu lineare additive Schranke

**Z und F, notwendige Synergie aus M04 und einem externen Satz.** Verwendet wird die reelle Fassung des Satzes von Matveev in [Ddamulira, Gómez und Luca, Theorem 2, S. 4–5](https://arxiv.org/pdf/1707.07519#page=4). Für die rationalen Basen 2 und 3, Körpergrad 1 und Höhen $\log 2,\log 3$ liefert sie für positive ganze $a,b$ und $B\ge\max(a,b)$

$$
|2^a3^{-b}-1|>(\mathrm e B)^{-\kappa},
\qquad \kappa=\frac75\,30^5\,2^{9/2}\log 2\log 3 .
$$

Beide Höhen übersteigen die im Satz geforderte Mindesthöhe 0,16. Die Form verschwindet wegen eindeutiger Primfaktorzerlegung nie. Es werden keine experimentellen Schranken eingesetzt.

Bei $\delta<N/2$ liefert der [Beweis M04](COLLATZ_NEUE_VORAUSSETZUNGEN_RUNDE_9.md) für $j=v_3(\delta)$ die rationale Steigung $C_j=2^{m_j}/3^j$ mit $m_j\le2j$, da die ersten $j$ Rückwärtsschritte höchstens zwei Halbierungen pro Schritt rückgängig machen. Zur Kontrolle der benutzten oberen Grenze erhält man an der ersten Abweichung $p_j=C_j(N-\epsilon_j)\le(3M+1)/4$ und $q_j=C_j(N+\delta/2-\epsilon_j)\ge(3N+1)/2$. Wegen $0<\epsilon_j\le j/3\le\delta/3$ und $C_j<3$ folgt auf beiden Seiten $|C_j-3/2|\le2\delta/N$. Also

$$
(\mathrm e(2j+1))^{-\kappa}
< |2^{m_j+1}3^{-(j+1)}-1|
\le\frac{4\delta}{3N}.
$$

Damit gilt für **alle** Z, einschließlich des trivialen Zweigs $\delta\ge N/2$,

$$
\boxed{\delta>\frac{3N}{4[\mathrm e(1+2\log_3 N)]^\kappa}} .
$$

Im kleinen Zweig ist $j\le\log_3\delta<\log_3 N$. Im großen Zweig liegt die rechte Seite unter $N/2$. Für jede feste reelle Zahl $\eta>0$ gilt deshalb bei $N\to\infty$

$$
\frac{M-2N}{N^{1-\eta}}\longrightarrow\infty .
$$

Denn $N^\eta$ dominiert jede feste Potenz von $\log N$. Die Konstante ist sehr groß. Für ein konkretes $N$ ist das Maximum mit K02 und M04 zu nehmen. Aus der asymptotischen Verschärfung folgt kein fester relativer Abstand, da der bewiesene relative Mindestwert selbst gegen null geht.

**Zweite Anwendung.** Mit $a=A,b=k,B=2k$ liefern G01 und G09 unmittelbar $(2\mathrm e k)^{-\kappa}<R-1\le k/(3N)$ und damit $N<k(2\mathrm e k)^\kappa/3$. Das verbessert die exponentielle Obergrenze für $N$ aus H02 asymptotisch. Umgekehrt reicht eine solche Größenordnung nicht einmal für $D>0$, wenn $A$ fehlt.

## N04 – Phasen und Tiefe am selben Extrempaar

**Z und F, bedingte Gegebenheit aus M05, N01, N02, M04.** Gelten $4M<9N+5$ und $M-1<(4/3)^3(N-1)$, sind nur isolierte Anstiege und ein oder zwei Abstiege in Folge möglich. Die erste Ungleichung impliziert $\delta<N/2$ bei $N\ge7$. Auf jedem Abschnitt von $n$ Ausgängen liegen zwischen $\lfloor n/3\rfloor$ und $\lceil n/2\rceil$ Einsen, weil jede Dreiergruppe eine und jede Zweiergruppe höchstens eine enthält. Also

$$
2h-\lceil h/2\rceil\le w-2\le 2h-\lfloor h/3\rfloor,\qquad
2j-\lceil j/2\rceil\le m_j\le2j-\lfloor j/3\rfloor.
$$

Aus N02 und M04 folgen gleichzeitig die Näherungen
$$
|3^h/2^{w-2}-4/3|<2\delta/N,\qquad |2^{m_j}/3^j-3/2|\le2\delta/N .
$$
Bei $\delta/N\to0$ folgt durch Logarithmieren $h\log_2 3-(w-2)\to\log_2(4/3)$ und $m_j-j\log_2 3\to\log_2(3/2)$. Beide Differenzen beziehen sich auf dieselbe Periode. Die Phasenanzahl erfüllt zugleich M05. Die Gruppenzählung allein erkennt verbotene Nachbarschaften nicht, wenn man nur eine einzige Länge betrachtet.

## N05 – Exakte Verteilung über mehrere Schwellen

**Z, Identität mit notwendiger Verschärfung aus J02, L01–L04 und V4.** Für sortierte Zustände $y_i$ sei $\pi(i)$ der Nachfolgerrang, $\beta_j$ der eingehende Exponent und $g_i=y_{i+1}-y_i$. Für $0\le h,t\le k$ setze

$$
W_{ht}=\min(h,t)-\#\{i\le t:\pi(i)\le h\}.
$$

Zählt man in der Vorgängermenge der unteren $h$ Ziele die Werte oberhalb von $y_t$ und zieht die entsprechende Zahl in der unteren Gruppe ab, so ist die Differenz genau $W_{ht}$. Für jede Funktion $f$ auf der Menge gilt damit durch Zerlegen in Ranginkremente

$$
\sum_{j\le h}(f(y_{\pi^{-1}(j)})-f(y_j))
=\sum_{t<k,\ t\ge1}W_{ht}(f(y_{t+1})-f(y_t)).
$$

$W_{hh}=c_h$. Bei wachsendem $t$ ändert sich der Eintrag um 0 oder 1 bis zur Diagonalen und dann um 0 oder $-1$. Das gilt auch spaltenweise. Somit
$$
W_{ht}\ge\max(0,c_h-|h-t|,c_t-|h-t|).
$$
Das Maximum nutzt zwei Diagonaleinträge gleichzeitig. Bei $f(y)=\log(3y+1)$ ersetzt in L02 die Summe $\sum_t W_{ht}g_t$ das bisherige $T_h$. Schon die angegebene Untergrenze verbessert den alten Koeffizienten strikt, wenn $c_t>c_h$ und $c_t>|h-t|$. Da benachbarte Schwellen sich um höchstens eins ändern, wird diese Verbesserung etwa bei einem Schritt von 1 auf 2 erreicht.

**Rückrichtung.** Die vollständige Matrix bestimmt die Permutation. Setze $F_{ht}=\min(h,t)-W_{ht}$. Die gemischte erste Differenz $F_{ht}-F_{h-1,t}-F_{h,t-1}+F_{h-1,t-1}$ ist genau $\mathbf1_{\pi(t)=h}$. Die Diagonale allein genügt im Permutationsmodell nicht. Die beiden inversen Dreierzyklen haben dieselbe Diagonale $(1,1)$ im Inneren. Für Collatz muss zusätzlich 01 auf allen Kanten gelten.

## N06 – Ganze Rangintervalle und lokale Ausgleichsbilanzen

**Z, Gegebenheit und Synergie aus N05, J05, L03.** Für $0\le a<b\le k$ hat das Intervall $I=(a,b]$ genau
$$
c(I)=W_{bb}+W_{aa}-W_{ab}-W_{ba}
$$
Eintritte und ebenso viele Austritte. Denn die Zahl interner Kanten ist $F_{bb}-F_{ab}-F_{ba}+F_{aa}$. Für jedes echte nichtleere Intervall muss $c(I)\ge1$ gelten. Für **jede** nichtleere echte Teilmenge gilt analog $\#I-\#\{i\in I:\pi(i)\in I\}\ge1$. Dies ist für Permutationen äquivalent zur Einzyklizität, weil sonst eine Bahn keinen Austritt hätte. Nur Intervalle zu prüfen genügt nicht. Die Permutation $(1\,3)(2\,4)$ hat keine echte nichtleere invariante Rangstrecke.

Ferner folgt für alle inneren Schwellen
$$
P_1-\sum_j(2^{\beta_j}-3)y_j^2
=3\sum_{h,t=1}^{k-1}g_h W_{ht}g_t
\ge3\sum_{h,t=1}^{k-1}w_h w_t\max(0,c_h-|h-t|,c_t-|h-t|).
$$
Hier sind $w_h$ die Paarteiler aus L03. Für den Beweis multipliziere N05 mit $f(y)=y$ am Schnitt $h$ mit $g_h$ und summiere über $h$. Links ergibt sich $\sum_j(y_{\pi^{-1}(j)}-y_j)(M-y_j)=\frac12\sum_j(y_{\pi^{-1}(j)}-y_j)^2$. J05 liefert die Gleichung. L04 behielt nur die Diagonale. Sobald $c_h\ge2$ ist, trägt mindestens ein benachbarter Nebendiagonalterm strikt positiv bei. Bei reiner Diagonalbetrachtung geht diese Information verloren.

## N07 – Diskrete Verteilung der Zusatzhalbierungen auf ganze Phasen

**Z, Synergie aus K03–K06 und M03.** Schreibe $T_i=(4/3)^{h_i}$ und $e_i$ für die Zusatzhalbierungen einer Abstiegsphase. K04 und M03 liefern
$$
M-1\ge 2^{e_i}T_i(N-1)+\tfrac43(2^{e_i}-1),
\quad e_i\le b_i:=\left\lfloor\log_2\frac{M+1/3}{T_i(N-1)+4/3}\right\rfloor.
$$
Damit $E\le\sum b_i$. Dieselbe Summenschranke gilt für die Zusatzhalbierungen jeder Auswahl dieser Phasen, insbesondere getrennt für die beiden Wege in K03, da die globalen Extrema Phasengrenzen sind. Für jedes $i$ muss $b_i\ge0$ gelten.

Setze $\phi(e)=\log_{4/3}((M-1)/(M-1-4(2^e-1)/3))$. Für $E=sq+r_0$, $0\le r_0<s$, ersetzt
$$
(s-r_0)\phi(q)+r_0\phi(q+1)
$$
die untere Verlustgrenze $s\phi(E/s)$ in M03. Der zweite Term entfällt bei $r_0=0$. Wegen strikter Konvexität vermindert der Austausch $(a,b)\mapsto(a+1,b-1)$ für $b\ge a+2$ die Summe strikt. Die erreichte ausgeglichene Liste minimiert sie ohne Kapazitätsgrenzen. Unter den Grenzen $b_i$ ist bei $0\le E\le\sum b_i$ die Summe der $E$ kleinsten Werte aus der Multimenge $\{\phi(t)-\phi(t-1):1\le t\le b_i,\ 1\le i\le s\}$ exakt das Minimum der abstrakten Verlustsumme. Jede gewählte Stufe verlangt alle früheren derselben Phase, deren Kosten strikt kleiner sind. Das beweist die Zulässigkeit der Auswahl ohne Suche. Die Nenner sind bis zur jeweiligen Kapazität positiv nach der ersten Ungleichung mit $e_i=b_i$ als rein algebraischer Grenze.

Die Kapazitätssumme genügt umgekehrt zur abstrakten ganzzahligen Verteilung, da jede Phase alle Stufen von 0 bis $b_i$ zulässt. Ein tatsächlicher Transport mit passenden Tälern, Restklassen und erlaubten Eingängen verlangt mehr als diese Verteilung. Ein reales Minimum der Verlustsumme erfordert keine Gleichverteilung der beobachteten Bahn.

## N08 – Vollständige gewöhnliche Periode und Wertintervalle

**Z, Gegebenheit mit Äquivalenz aus B06, G05, J01 und 01.** Die gewöhnliche Periode ist die disjunkte Vereinigung der Schichten $2^h y_j$ mit $0\le h\le\beta_j$. Verschiedene ungerade Kerne sichern Disjunktheit. Daher gilt für $0<u<v$
$$
\#\{z:u<z\le v\}=\sum_{h=0}^{\max\beta_j}\#\{j:\beta_j\ge h,\ u/2^h<y_j\le v/2^h\}.
$$
Insbesondere bestimmt die Häufigkeit $n_h$ der Bewertung $h$ die Zahl der Exponenten genau $h$ durch $n_h-n_{h+1}$ für $h\ge1$. Umgekehrt bestimmen die Exponentenzahlen alle $n_h$ durch Restsummen und $n_0=k$. Diese Äquivalenz betrifft nur Häufigkeiten. Mit den konkreten gewöhnlichen Werten kann man sogar $\beta_j$ als höchste Schicht des Kerns $y_j$ lesen. Die Rangbindung geht bei bloßen Häufigkeiten verloren.

Für jede Schwelle $N\le t<3M+1$ gilt außerdem
$$
\#\{i:(t-1)/3<x_i\le t\}=\#\{z\ {\rm gerade}:t<z\le2t\}\ge1.
$$
Die linke Seite zählt alle aufsteigenden gewöhnlichen Kanten über $t$, die rechte alle absteigenden. Ein geschlossener Umlauf durch beide Seiten erzwingt Gleichzahl und Positivität. Folglich ist für benachbarte gewöhnliche Werte $z<z'$ in sortierter Ordnung $z'\le2z$. Für benachbarte **ungerade** Werte gilt separat $y_{i+1}\le(3y_i+1)/2$ durch eine aufsteigende Querung aus J02. Gleichheit erzwingt die direkte Kante $y_i\to y_{i+1}$ und $c_i=1$, denn kleinere Starts erreichen die obere Seite nicht. Eine einzelne Querung allein erzwingt kein scharfes Größenverhältnis.

## N09 – Mehrschrittige Nachbarschaften und gemeinsame Ränge

**Z, notwendige Synergie aus M01, M02, C06, E07, L03 und N05.** An jedem Zentrum erzwingt das Vergangenheitswort $u$ der Länge $m$ mit Summe $H$ die Klasse $2^H y\equiv B(u)\bmod 3^m$ mit genau einer verbotenen Hebung. Die Zukunft $v$ der Länge $l$ mit Summe $G$ erzwingt eine Klasse modulo $2^{G+1}$. Die Intervalle aus M01 gelten gleichzeitig für jedes Präfix und jeden Suffix. Für mehrere Zentren mit demselben Kontext erhält man zusätzlich folgende Aussage zur **gesamten Wanderung der Gruppe**.

Schreibe $a<b$ für die äußersten Zentren und $d=b-a$. Für jeden Zeitversatz $t$ zwischen $-m$ und $l$ sei $\rho_t$ die Steigung der gemeinsamen Abbildung vom Zentrum zur Stelle $t$. Sie ist $3^t/2^{S_t}$ für $t\ge0$ mit der Präfixsumme von $v$, rückwärts $2^{H_t}/3^{-t}$ mit der Summe des entsprechenden Suffixes von $u$. Dann ist die Spanne dort genau $\rho_t d$ und die Reihenfolge bleibt erhalten. Enthält das geschlossene Bildintervall $n_t$ Zustände der gesamten Periode, so gilt wegen C03
$$
c\le n_t\le 1+\left\lfloor(\rho_t d+1)/3\right\rfloor
$$
für eine Gruppe der Größe $c$. Für die obere Grenze nutze die Zweischrittweite 6 und die Mindestlücke 2 auch bei inneren Startpunkten.

Bei jedem Übergang mit Exponent 1 überqueren alle $c$ Bilder gemeinsam jede Schwelle zwischen dem größten Start einschließlich und dem kleinsten Ziel ausschließlich, falls diese Grenze höher liegt. Für einen Abstieg gilt entsprechend das Intervall vom größten Ziel einschließlich bis zum kleinsten Start ausschließlich. An allen betroffenen Rangschnitten ist somit $c_h\ge c$. Ist die Zahl dieser Schnitte $b_*$, so ist $s\ge c$ bei $b_*>0$ und $\sum c_h w_h^2\ge c\sum_{\rm betroffen} w_h^2$. N06 nutzt zusätzlich deren Nebendiagonalen. Mehrere solche Gruppen dürfen am selben Schnitt nur bei disjunkten Kanten addiert werden. Hohe Schnittzahlen allein identifizieren keinen gemeinsamen Kontext.

## N10 – Geordnete Zusatzbeiträge und ein asymptotischer Rückschluss

**Z und F, Synergie aus F08, G08, N08, C03, G01 und G09.** Vor den Zusatzhalbierungen liegen genau die Werte $2^h y_j$ mit $1\le h<\beta_j$. Jede Schicht enthält $n_{h+1}$ verschiedene Kerne. Sortiert sind diese mindestens $N+2i$ für $0\le i<n_{h+1}$. Die Teleskopierung in G08 ergibt daher
$$
R\le\prod_{h=1}^{\max\beta_j-1}\prod_{i=0}^{n_{h+1}-1}
\left(1+\frac1{2^h(N+2i)+1}\right).
$$
Die Abschätzung nutzt die feste Einheit in der verschobenen Koordinate $x+1$. Sie verbessert G08 strikt, wenn eine Schicht mehrere Kerne enthält oder eine Schicht $h\ge3$ vorkommt. Die getrennten Minima müssen nicht gleichzeitig erreichbar sein.

Außerdem gilt für jede gedachte Familie mit beschränktem $M/N$ die **Äquivalenz**
$$
k/N\to0\iff R\to1\iff A-k\log_2 3\to0.
$$
H04 liefert die Hinrichtung. Umgekehrt ist $R>(1+1/(3M))^k\ge1+k/(3M)$ nach G01 und Bernoulli. Also $k/M\to0$ und mit beschränktem $M/N$ auch $k/N\to0$. Ohne diese Zusatzannahme ist nur der Rückschluss auf $k/M$ auf diesem Weg bewiesen. Die letzte Äquivalenz folgt aus Stetigkeit von Logarithmus und Exponentialfunktion. Ein Grenzwert von $A/k$ allein kontrolliert die absolute Abweichung nicht.

## Gegenprüfung und Grenzen

**WIDERLEGT** ist die Rekonstruktion einer Permutation allein aus ihren Schwellenzahlen im abstrakten Modell N05. Auch die Übertragung der Teilmengenprüfung auf ausschließlich zusammenhängende Rangintervalle als hinreichender Transitivitätstest scheitert in N06. Beide Gegenbeispiele sind Permutationen, keine behaupteten Collatz-Bahnen.

**Keine zusätzliche Einschränkung** entsteht durch bloßes Gleichsetzen von F05, G02 und dem Produkt auf einem echten Weg. Die Zählung derselben Kante in zwei überlappenden Gruppen aus N09 erzeugt keinen zweiten Beitrag. Eine Umkehr allein aus einer notwendigen Größenabschätzung ist ohne Rückgewinnung der verworfenen Daten unbelegt. Die Einzelprüfung vermerkt diese Daten je ID. Jede bewiesene Implikation erlaubt unter denselben Nebenannahmen ihre Kontraposition.

**OFFEN.** Ob die simultanen Restklassen aus N02 mit den Phasenregeln aus N04 einen festen relativen Abstand erzwingen, bleibt offen. Ebenso offen bleiben eine universell zu große Rangbelastung, eine vollständige Basis von Bedingungen sowie die Existenz eines weiteren positiven ganzzahligen Zyklus.

## Gemeinsame Prüfung nach Forschungsbereichen

Die folgende zweite Anwendung der Ergebnisse prüft, welche Größen derselben Bahn tatsächlich zusammengeführt werden dürfen. Die Ketten sind zusätzliche Auswertungen der angegebenen IDs. Sie werden nicht als weitere unabhängige Bedingungen gezählt.

| Gemeinsame Eingaben | Weiterverwendung | Was nicht folgt |
|---|---|---|
| A05 + B04 + C08 + E06 + I05 | Vor dem Abstandsvergleich wird für die Verbindung zweier Stellen das Verhältnis $2^h/3^t$ geprüft. Endet sie am Minimum oder beginnt sie am Maximum, ist die untere Grenze 1 strikt erfüllt. | Die obere Grenze $R$ ist damit noch nicht gesichert. |
| A04 + B01 + C01 + D01 + M04 | Am ersten verschiedenen Rückwärtseingang entscheidet der Rest modulo 3 im binären Fall genau zwischen Anstieg und Abstieg. Mit dem Ausgang ist nach L01 der lokale Extremtyp bestimmt. | Ohne gemeinsamen Vergleich des Ausgangs ist die Klassifikation als Hoch- oder Tiefpunkt unvollständig. |
| C03 + D05 + E07 + I01 + J08 + L03 + M02 | Für eine identische Kontextgruppe gilt am Zentrum das Maximum der Klassen- und Paargrenzen. N09 überträgt es in alle gemeinsamen Bildintervalle, N06 auf querende Kanten. | Dasselbe Lückenstück darf nicht mehrfach als unabhängige Strecke gezählt werden. |
| F03 + F07 + G02 + I06 + M03 | Die günstigste formale Zusatzposition kann bei einem Rest aus zwei Schritten nur dann tatsächlich schließen, wenn auch die Exponentenkongruenz I06 und die Startklasse 03 passen. | Eine Verlagerung bei festem Gesamtbudget bewahrt im Allgemeinen weder die Startklasse noch den Zähler. |
| D02 + F08 + G08 + H01 + K06 + M05 | Im engen Bereich gibt es nur die Zusatzschicht $h=1$. Ihre Größe ist $d=A-k$, die Zahl der Anstiege ist $s=2k-A$. N10 hat dann nur einen äußeren Faktorblock. | Das Grenzmittel $A/k$ allein erzwingt diese Schichtstruktur nicht. |
| B06 + G05 + J02 + L05 + N08 | Im untersten Bereich sind die ungeraden Werte Täler. Für $N\le t<2N$ liegen keine geraden Zustände unter oder auf $t$. Jede gewöhnliche Aufwärtsquerung startet daher an einem ungeraden Wert höchstens $t$, dessen Ziel mindestens $3N+1$ ist. N08 liefert dort genauso viele gerade Werte in $(t,2t]$. | Oberhalb der Schwelle $2N$ bleibt die Gleichheit der Querungszahlen, aber die Begründung über fehlende gerade Werte entfällt. |
| D06 + G06 + I03 + K04 + L01 | Die Höhe der unteren Extremzone fixiert dort $c_h=h$. Schon ihre ersten $m$ Ränge verbrauchen $\sum_{h=1}^m h g_h$ des positiven Gesamtgewinns. Der Rest muss nach L03 für die anderen Schwellen reichen. | Das ist ein Verbrauch desselben Gesamtgewinns wie in I03, kein zweiter addierbarer Gewinn. |
| G01 + H02 + H04 + H06 + N03 | Bei $k/N\to0$ muss $R-1$ gegen null gehen, bleibt aber größer als $(2\mathrm e k)^{-\kappa}$. H06 übersetzt die logarithmische Abweichung mit relativem Fehler höchstens $1/(6N)$ in die Kehrwertsumme. | Die beiden Grenzen erzwingen keinen Widerspruch. |

### Explizites lokales Kriterium für eine gemeinsame Schwelle in N09

Sind $a<b$ die äußersten Gruppenmitglieder unmittelbar vor einem gemeinsamen Schritt mit Exponent $e$, so ist für $e=1$ genau dann mindestens eine gemeinsame Aufwärtsgrenze vorhanden, wenn $2b<3a+1$. Für $e\ge2$ ist die entsprechende Bedingung $3b+1<2^e a$. Das folgt in beiden Richtungen durch Vergleich des letzten Starts mit dem ersten Ziel bzw. des letzten Ziels mit dem ersten Start. Bei Gleichheit gibt es keine gemeinsame Schwelle, weil das Ziel auf der Schwelle nicht zur oberen Gruppe zählt. Mit $d=b-a$ wird daraus $2d<a+1$ bzw. $3d<(2^e-3)a-1$. Damit lassen sich vor jedem Übergang in N09 die aus V2 und M02 erzwungenen Mindestabstände mit der maximalen Breite einer vollständig querenden Gruppe vergleichen. Das ist eine prüfbare Zusatzvoraussetzung für die Verwendung der Schranke $s\ge c$.
