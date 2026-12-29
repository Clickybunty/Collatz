# Die Eins, das Minimum und die Position der zusätzlichen Halbierungen

14. Dezember 2026 · Synthese zum Repository-Stand `4428511`

## 1. Was hängt wovon ab?

**Berichteter Rechenstand.** [Bařinas Veröffentlichung](https://link.springer.com/article/10.1007/s11227-025-07337-0) belegt die Verifikation unter $2^{71}$. [Göranssons Projektbericht vom 8. Dezember 2026](https://collatz.talonsystems.no/) meldet für $2^{71}\le n<2^{73}$ einen abgeschlossenen ersten Durchlauf und eine laufende unabhängige Zweitrechnung. Die kombinierte Grenze ist $2^{73}=9\,444\,732\,965\,739\,290\,427\,392$. Siebverfahren erledigen ganze Startklassen durch Abstieg unter den Start. Eine explizite Einzeliteration jeder Zahl bis 1 wäre eine stärkere Aussage über den Rechenweg. Kein folgender Beweis setzt eine Rechengrenze voraus.

**BEWIESEN.** Mit $x_0=N$ ungerade, $a_i=v_2(3x_i+1)$, $2^{a_i}x_{i+1}=3x_i+1$, $S_j=\sum_{i<j}a_i$, $A=S_k$ und $D=2^A-3^k$ gilt folgende Abhängigkeitsstruktur.

| Grundlage | Folgerung | Reichweite |
|---|---|---|
| Deterministische Halbierung | Jede Zweierpotenz erreicht 1 | Eine andere Periode muss diese Kette meiden. |
| Ein einzelner Fixpunkt | $(2^a-3)N=1$ ergibt nur $(N,a)=(1,2)$ | Auch die Wiederholung eines einzigen Blocktyps erzeugt keine längere Periode, da die affine Abbildung streng wächst. |
| Striktes Minimum $N>1$ einer primitiven Periode | $a_0=1$, denn $(3N+1)/4<N$. Also $N\equiv3\bmod4$. Kein ungerader Nachfolger ist durch 3 teilbar. | $N\equiv7,11\bmod12$. Die so erhaltene Grenze 7 lässt sich bereits durch den Abstieg $7,11,17,13,5$ ausschließen. |
| Letzter Vorgänger $y>N$ | $y=(2^bN-1)/3$, $b=a_{k-1}\ge2$, $2^bN\equiv1\bmod3$, $2^bN\not\equiv1\bmod9$ | Der letzte gewöhnliche Schritt $2N\to N$ ist zwingend. Für 7 wäre etwa $37\to112\to56\to28\to14\to7$ lokal zulässig. |
| Transport der addierten Einheiten | $2^Ax_k=3^kN+B_k$, $B_k=\sum_{i<k}3^{k-1-i}2^{S_i}$ | Auf echten Wegen sind $B_k=DN$, $x_k=N$ und $\widehat f_0=f_0$ äquivalent. |
| Teleskopieren der Komplementäranteile $1-f_i$ | Bei Schluss $R=2^A/3^k=\prod_i(1+1/(3x_i))$ | $1<R<(1+1/(3N))^k$ für eine neue Periode. Die logarithmische Bilanz ist dieselbe Bedingung. |
| Ungerade Endpunkte | $\Delta=3(N-x_k)/(3N+1)\in6\mathbb Z/(3N+1)$ | Null bleibt enthalten. Die [direkte Verknüpfung der späteren Brüche](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md) prüft eine andere Gleichung. |

Setze $r=\#\{i:a_i=1\}$, $E=\sum_i\max(a_i-2,0)$ und $m=A-k$. Dann $m=k-r+E$. Aus $2^A<(3+1/N)^k<4^k$ folgt exakt $r>E$. Genauer gilt mit $\alpha=\log_2 3$

$$
k(2-\log_2(3+1/N))<r-E<k(2-\alpha).
$$

Dies zählt die Differenz, ohne ihre zeitliche Verteilung festzulegen. Für eine beliebige unendliche Bahn wurde keine entsprechende Langzeitbilanz bewiesen.

## 2. BEWIESEN – Welche Verschiebung isoliert welche Operation?

Im Abstand zur Eins gilt $2^{a_i}(x_{i+1}-1)=3(x_i-1)+4-2^{a_i}$. Damit verschwinden gerade die Beiträge der Zweierblöcke. Diese Darstellung steht bereits im [Versuch zur Nullkonstruktion, § 4](BEWEISVERSUCH_NULL_KONSTRUKTION.md). Die gewichtete Summe ist $B_k-D$, bei Schluss also $D(N-1)$. Daraus folgt allein keine neue Unvereinbarkeit.

Für die Verteilung der Halbierungen eignet sich die zweite Verschiebung $z=x+1$, also der Abstand zu $-1$. Teile jeden ungeraden Block in den zwingenden Schritt $T(x)=(3x+1)/2$ und danach $a_i-1$ einzelne Halbierungen $H(x)=x/2$ auf. Auf $z$ wirken sie durch

$$
T:\ z\mapsto 3z/2,\qquad H:\ z\mapsto(z+1)/2.
$$

Die erste Verschiebung hebt den Fixpunkt von $(3x+1)/4$ hervor. Die zweite hebt den Fixpunkt von $T$ hervor. Nun gibt es genau $m$ additive Beiträge, einen pro zusätzlicher Halbierung. Diese Aufteilung verfeinert die [blockweise Verschiebung aus dem Nichtgleichheitsbericht, § 6](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md).

Nummeriere die zusätzlichen Halbierungen mit $j=0,\ldots,m-1$. Sei $t_j$ die Zahl der vorher ausgeführten $T$-Schritte und $w_j$ der tatsächliche gerade Wert unmittelbar vor dieser Halbierung. Dann steht die Zahl $i+1$ genau $a_i-1$ Mal in der nicht fallenden Liste der $t_j$. Am Minimum gilt $t_0\ge2$, $t_{m-1}=k$, $w_{m-1}=2N$.

### Produktschranke aus Minimum und letztem Schritt

Jeder $H$-Schritt hat auf $z$ den Faktor $(1+1/(w_j+1))/2$. Also ergibt eine Rückkehr

$$
\boxed{R=\prod_{j<m}\left(1+\frac1{w_j+1}\right).}
$$

Die $w_j$ sind verschiedene gerade Zahlen, sonst gäbe es eine Wiederholung vor dem primitiven Schluss. Jeder ist mindestens $2N$, und genau einer ist $2N$. Nach Sortierung gilt $w_{(j)}\ge2N+2j$. Genau $E$ dieser Schritte finden vor der jeweils letzten zusätzlichen Halbierung ihres Blocks statt und haben deshalb $w_j\ge4N$. Folglich gelten gleichzeitig

$$
R\le\prod_{j=0}^{m-1}\left(1+\frac1{2N+2j+1}\right),\qquad
R\le\left(1+\frac1{2N+1}\right)^{m-E}
\left(1+\frac1{4N+1}\right)^E.
$$

Insbesondere $R\le(1+1/(2N+1))^m$, strikt für $m>1$. Bei 1 ist $m=1,w_0=2$ und $R=4/3$. Die Gleichheit der groben Schranke bei $m=1$ liefert für größere Minima keine Ausnahme, da $2^{k+1}>3^k$ schon $k=1$ erzwingt.

**Verbindung mit der Eins.** Für eine neue Periode ist $m<k$. Aus der strengeren der beiden einfachen Gesamtabschätzungen folgt in jedem Fall die notwendige Bedingung

$$
\boxed{\left(\frac{2^A}{3^k}\right)^{1/(A-k)}
<1+\frac1{2N+1}.}
$$

Diese Schranke ist besonders bei kleinem $m/k$ wirksam. Für $m/k\le2/3$ ist sie stärker als die bloße obere Grenze aus den $k$ ungeraden Eingaben, denn durch Ausmultiplizieren gilt $(1+1/(2N+1))^2<(1+1/(3N))^3$. Beide Tests bleiben exakt durch ganzzahliges Potenzieren prüfbar.

### Positionskongruenz

Beim $j$-ten Zusatzschritt liegen $t_j+j$ Divisionen durch 2 hinter uns. Nachher folgen noch $k-t_j$ Verdreifachungen. Deshalb gilt auf jedem echten Abschnitt

$$
2^A(x_k+1)=3^k(N+1)+C,\qquad
C=\sum_{j=0}^{m-1}2^{j+t_j}3^{k-t_j}=B_k+D.
$$

Die letzte Gleichheit zeigt, dass die Koordinatenänderung allein keine stärkere Teilbarkeit erzeugt. Ihr Nutzen liegt in der expliziten Position jeder zusätzlichen Halbierung. Falls $5\mid D$, erzwingt der Schluss

$$
\sum_{j<m}2^j(-1)^{t_j}\equiv0\pmod5,
$$

denn $2/3\equiv-1\bmod5$. Falls $25\mid D$, ist sogar $\sum_{j<m}2^j(-1)^{t_j}(1-10t_j)\equiv0\bmod25$ nötig, da $2/3\equiv9=-(1-10)\bmod25$. Damit lassen sich auch gemischte Exponenten direkt behandeln.

## 3. BEWIESEN – Ausschluss bei einer vorgezogenen Halbierung

Seien $k\ge3$, $m\ge3$, $1\le d\le k-2$. Von den $m$ Zusatzhalbierungen liege eine nach dem $(k-d)$-ten $T$, die übrigen $m-1$ nach dem letzten $T$. Das Exponentenwort hat also genau eine 2, am Ende den Exponenten $m$ und sonst Einsen. Es ist primitiv. Vorausgesetzt sei $D=2^{k+m}-3^k>0$.

**Satz.** Setze $L=\gcd(2^m-1,3^k-2^k)$ und $g=\gcd(k,d)$. Dann gilt exakt

$$
\boxed{\gcd(D,B_k,2^m-1)=\gcd(2^m-1,3^g-2^g).}
$$

Insbesondere verbietet $L\nmid 3^g-2^g$ die Rekonstruktion. Schon $L>1$ und $\gcd(k,d)=1$ genügen.

**Beweis.** Setze in der Formel für $C$ zunächst alle $t_j=k$. Dies ergibt $2^k(2^m-1)$. Nur $t_0$ ändert sich zu $k-d$. Somit gilt

$$
C=2^k(2^m-1)+2^{k-d}(3^d-2^d).
$$

Wegen $D=2^k(2^m-1)-(3^k-2^k)$ ist $\gcd(D,2^m-1)=L$. Daher $\gcd(D,B_k,2^m-1)=\gcd(L,3^d-2^d)$. Auf den Potenzdifferenzen wirkt der euklidische Algorithmus, denn für $u>v$ gilt

$$
(3^u-2^u)-3^{u-v}(3^v-2^v)=2^v(3^{u-v}-2^{u-v})
$$

und der gemeinsame Teiler ist ungerade. Das ergibt die Formel. Bei Rückkehr müsste die linke Seite gleich $L$ sein. Äquivalent muss für $L>1$ die multiplikative Ordnung von $3/2$ modulo $L$ den Abstand $d$ teilen. Dieser Ausschluss nutzt die Reihenfolge, ohne $N$ oder die gesamte Summe $B_k$ zu berechnen.

**Unendliche Teilfamilie.** Bei $10\mid k$ und $20\mid m$ gilt $25\mid L$, weil $(3/2)^2\equiv21\bmod25$ die Ordnung 5 hat und $3/2\equiv-1\bmod5$. Also hat $3/2$ modulo 25 Ordnung 10. Damit ist $10\mid d$ notwendig. Zum Beispiel liefern $k=10s$, $m=20s$ zwar $D>0$, verletzen aber schon $m<k$. Eine Familie innerhalb der engeren Bilanz erhält man durch $k=170s$, $m=100s$, $d=1$ oder $2$ für $s\ge1$. Hier ist $r=k-2$, $E=m-2$, also $r>E$, und $2^{270}>3^{170}$. Die Teilbarkeit scheitert unabhängig von jeder Größenschranke.

**Gegenkontrolle mit konstanten Häufigkeiten.** Bei $k=170,m=100$ wurden die ursprünglichen Präfixsummen und $B_{i+1}=3B_i+2^{S_i}$ direkt nachgerechnet.

| $d$ | $D\bmod25$ | $B_k\bmod25$ | Aussage des Tests modulo 25 |
|---:|---:|---:|---|
| 1 | 0 | 12 | Schluss schon modulo 5 unmöglich |
| 2 | 0 | 5 | Schluss erst modulo 25 ausgeschlossen |
| 10 | 0 | 0 | keine Entscheidung |

Alle drei haben $B_k>D>0$ und $2^{S_j}<3^j$ für $0<j<k$. Vor der vorgezogenen Halbierung ist $S_j=j$, danach bis zum letzten Block $S_j=j+1$ mit $j\ge2$. Damit liegt jeder innere Wert über dem Start. Die Wörter sind als ganzzahlige Abschnitte realisierbar. Die Kongruenz $3^kN+B_k\equiv2^A\bmod 2^{A+1}$ bestimmt eine ungerade Startklasse. Rückwärts folgt aus $Z_j=3^jN+B_j$ und $3Z_j=Z_{j+1}-2^{S_j}$ die Bewertung $v_2(Z_j)=S_j$. Ein möglicher Abstieg am Endpunkt beendet den Versuch. Der Fall $d=10$ belegt ausschließlich die Grenze dieses Modultests.

**Vollständige Entscheidung der drei Einzelbeispiele.** Der euklidische Algorithmus ergibt $L=275$ und für $d=1,2,10$ der Reihe nach $\gcd(D,B_k)=1,5,275$. Alle drei Werte sind kleiner als $D$. Damit scheitert auch $d=10$ an der vollständigen Teilbarkeit. Zur Reproduktion genügen $D=2^{270}-3^{170}$ und $B_k=3^{170}-2^{170}+2^{170-d}(3^d-2^d)$. Auf den drei echten Bahnen mit jeweils kleinstem positiven Vertreter der Startklasse plus $2^{271}$ stimmten alle Bewertungen, und erst der letzte ungerade Wert unterschritt den Start.

## 4. BEWIESEN – Gegenrechnung der beiden früheren Tests

**Exponenten $a_i=1+4u_i$.** In der Positionssumme treten für Block $i$ genau $4u_i$ Zusatzhalbierungen auf. Ihre Summe vor dem Faktor $3^{k-1-i}$ ist $2^{S_i+1}(16^{u_i}-1)$. Da $16^{u_i}-1\equiv15u_i\bmod25$ und $S_i\equiv i\bmod4$, folgt $C/5\equiv3^{k-1}\sum_i(-1)^i u_i\bmod5$. Bei $25\mid D$ erzwingt Schluss das Verschwinden dieser Summe. Damit bestätigt die Einzelzählung den [ersten Test](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md).

**Geordnete Blöcke.** Beim [zweiten Test](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md) seien $U=(1^{16},11)$ und $V=(1^{15},2,10)$ jeweils $5s$ Mal vorhanden. Die affinen Daten modulo 25 sind $\lambda=21$, $u=22$, $v=9$. Für die sortierte Folge $U^{5s}V^{5s}$ ist die Translation $5s(u+v)\equiv5s$, da $\lambda^{5s}=1$ und $\sum_{i<5s}\lambda^i\equiv5s\bmod25$. Jeder Nachbartausch $UV\to VU$ erhöht die Translation um $(\lambda-1)(v-u)\equiv15$. Nachfolgende Faktoren $\lambda$ ändern diese Differenz modulo 25 nicht. Bei $I$ Paaren mit $V$ vor $U$ resultiert $5s+15I$. Damit ist $I\equiv3s\bmod5$ notwendig. Die Gegenrechnung über einzelne Vertauschungen bestätigt das Vorzeichen. Beide Kontrollen sind eigene algebraische Nachrechnungen, keine externe Begutachtung.

## 5. OFFEN – Reichweite der Synthese

Das Minimum liefert die Schranken für die tatsächlichen geraden Werte $w_j$. Die zeitliche Ordnung liefert den Teiler in § 3. Die Definition des Minimums enthält eine Größenordnung und legt von sich aus keine zusätzliche Restklasse für alle ungeraden Primzahlen fest. Ein universeller Ausschluss ist nicht gelungen.

Für beliebige Positionen ist die relevante Differenz zur Endkonzentration exakt

$$
C-2^k(2^m-1)=\sum_{j<m}2^{j+t_j}(3^{k-t_j}-2^{k-t_j}).
$$

Die Referenz dient nur zur Subtraktion zweier algebraischer Ausdrücke. Im Satz blieb ein einziger Term übrig. Bei mehreren vorgezogenen Halbierungen können sich die Terme modulo $L$ aufheben. Zudem kann $L=1$ sein. Dann liefert diese Methode überhaupt keinen Teiler. Selbst bei $L\mid C$ können weitere Faktoren von $D$ fehlen.

Für jedes verbleibende primitive Wort mit $D>0$ und kleinstem Rotationszähler $B_*>D$ fehlt ein Teiler von $D$, der $B_*$ nicht teilt. Dieser Bedarf ist exakt. Die Rotationsgleichung $3B^{(i)}+D=2^{a_i}B^{(i+1)}$ überträgt vollständige Teilbarkeit auf alle Rotationen und garantiert dann positive ungerade ganze Quotienten mit exakten Bewertungen. Gleiche Rotationswerte würden durch Determinismus der Primitivität widersprechen. Eine vorab feste endliche Primzahlliste reicht nach dem [Bericht zur strukturellen Bruchasymmetrie, § 5](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md) für diesen Teilbarkeitstest nicht aus. Auch ein vollständiger Zyklenausschluss würde die Frage unbeschränkter Bahnen getrennt offenlassen.
