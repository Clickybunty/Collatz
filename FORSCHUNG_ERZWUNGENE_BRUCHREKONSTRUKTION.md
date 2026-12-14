# Erzwungene Bruchrekonstruktion – was kann eine Fortsetzung aufheben?

14. Dezember 2026 · [Ausgangspunkt der Fehlerrechnung](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md) · [Direkte Verknüpfung und zyklische Sollgröße](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md)

**BEWIESEN.** Ein einmal durchlaufener geschlossener Weg bleibt geschlossen. Bei einer ersten Rückkehr nach $p$ ungeraden Schritten liegen die Nullstellen des Fehlers genau bei den Vielfachen von $p$. Für die direkte Verknüpfung der späteren Beiträge gilt eine andere Aussage. Schon zwei echte Folgebeiträge übertreffen den Ausgangsbruch nach einem Anstieg strikt (§ 2).

**WIDERLEGT.** Der Betrag des Fehlers wächst nicht monoton. Auch ein verlorener Ausgleich modulo einer Primzahl kann später wiederkehren (§§ 3–4).

**OFFEN.** Eine erste positive Rückkehr für ein Minimum über 1 lässt sich durch das Fortsetzungsargument allein nicht ausschließen. § 5 beweist einen Ausschluss für eine unendliche Klasse geordneter Muster.

## 1. BEWIESEN – Vier verschiedene Gleichheiten

Es gelten ausschließlich $x_0=N$ positiv ungerade, $a_i=v_2(3x_i+1)$, $x_{i+1}=(3x_i+1)/2^{a_i}$, $f_i=1/(3x_i+1)$ und $S_j=\sum_{i<j}a_i$. Ein Schritt bezeichnet hier einen vollständigen ungeraden Block. Für den gewöhnlichen Verlauf werden die Zwischenwerte ausdrücklich angegeben.

| Prüfung | Mathematische Bedeutung |
|---|---|
| Frei gewählte Summe $\sum 1/(3y_i+1)=f_0$ | Gleichheit rationaler Zahlen, ohne zeitliche Bedingung |
| Summe oder $\oplus$ der tatsächlichen unmittelbar folgenden Beiträge gleich $f_0$ | Vergleich von Anteilen eines festen Abschnitts |
| Gemeinsamer Teiler von $B_j$ und $D_j=2^{S_j}-3^j$ | Teilweiser Ausgleich in einer Kongruenz |
| $\widehat f_0^{(j)}=f_0$ für den zyklischen Sollwert | Genau $x_j=N$ auf der echten Bahn |

Die vorgelegte freie Zerlegung ist korrekt. Der gemeinsame Nenner 47740 liefert

$$
\frac1{28}+\frac1{154}+\frac1{310}+\frac1{47740}
=\frac{1705+310+154+1}{47740}
=\frac{2170}{47740}=\frac1{22}.
$$

Die vier angegebenen positiven ungeraden Eingaben stimmen. Schon $U(9)=7$ statt 51 verletzt die angegebene Reihenfolge. Ab 7 ist der erste spätere Wert zwingend 11, der in der Liste fehlt. Auch Umordnen macht diese Liste daher nicht zur anschließenden Strecke. Die freie Identität bleibt für immer wahr. Fügt man ihrer linken Seite einen weiteren positiven Summanden hinzu, vergleicht man eine andere Summe mit demselben Ziel.

Für die folgenden Abschnitte verwenden wir ohne erneute Herleitung die bekannte dynamische Größe mit $Q_j=\prod_{i=1}^{j-1}(1-f_i)$ für $j\ge1$,

$$
\widehat f_0^{(j)}=1-\frac{3^j}{2^{S_j}Q_j},\qquad
\Delta_j=\widehat f_0^{(j)}-f_0=\frac{3(N-x_j)}{3N+1}.
$$

Setze $\Delta_0=0$ als Referenz. Eine Rückkehr zählt erst ab $j=1$.

## 2. BEWIESEN – Der direkte Ausgleich wird spätestens mit dem zweiten Folgebeitrag übersprungen

**Satz.** Für jeden ungeraden Wert $x_i>1$ auf einer echten Collatz-Bahn gilt bei einem Anstieg $a_i=1$

$$
\boxed{ f_{i+1}<f_i<f_{i+1}\oplus f_{i+2}<f_{i+1}+f_{i+2}. }
$$

Bei einem Abstieg $a_i\ge2$ ist bereits $f_{i+1}>f_i$. Daher kann ab einem festen $i$ weder die gewöhnliche Summe noch die direkte Verknüpfung eines nichtleeren, lückenlosen Präfixes der Folge $f_{i+1},f_{i+2},\ldots$ gleich $f_i$ sein. Auslassen oder freies Auswählen ist nicht Teil dieser Aussage.

**Beweis.** Bei $a_i=1$ setze $z=x_{i+1}=(3x_i+1)/2\ge5$ und $y=x_{i+2}$. Dann $f_i=1/(2z)$, $f_{i+1}=1/(3z+1)<f_i$ und $y\le(3z+1)/2$. Die echte Halbierung liefert deshalb $f_{i+2}\ge2/(9z+5)$. Mit $u\oplus v=u+(1-u)v$ folgt

$$
\frac{f_{i+1}\oplus f_{i+2}}{f_i}
\ge 2z\left(\frac1{3z+1}+\frac{3z}{3z+1}\frac2{9z+5}\right)
=\frac{10z}{9z+5}.
$$

Für $z>5$ ist der letzte Ausdruck größer als 1. Bei $z=5$ ist die Abschätzung strikt, weil $3z+1=16$ vier Halbierungen verlangt und $y=1$ ist. Der Unterschied zur gewöhnlichen Summe ist das positive Produkt $f_{i+1}f_{i+2}$. Beim Abstieg gilt direkt $x_{i+1}\le(3x_i+1)/4<x_i$. Beide Arten der Verknüpfung wachsen bei jedem weiteren positiven Beitrag strikt, da der bisherige $\oplus$-Anteil unter 1 bleibt. Damit ist die Aussage für alle Präfixlängen bewiesen.

**Beispiel.** Ab 7 gilt exakt

$$
\frac1{34}<\frac1{22}<\frac1{34}\oplus\frac1{52}=\frac5{104}
<\frac{43}{884}=\frac1{34}+\frac1{52}.
$$

Der [vorige Nachweis über Zweierbewertungen](FORSCHUNG_STRUKTURELLE_BRUCHASYMMETRIE.md) ergab die direkte Nichtgleichheit unter der Minimumsannahme. Hier erhalten wir die Richtung, den genauen Zeitpunkt des Überspringens und zugleich die gewöhnliche Summe, auch ohne globales Minimum. Der Vergleich betrifft die beiden späteren Beiträge. Für eine zyklische Rückkehr müsste stattdessen $f_0\oplus(1-Q_j)=1-3^j/2^{S_j}$ gelten. Diese Zielgröße hängt selbst von der Abschnittslänge ab.

## 3. BEWIESEN – Vollständige lokale Klassifikation der Fehlerbewegung

Schreibe $L=3N+1$, $x=x_j$, $a=a_j$, $y=x_{j+1}$. Die bekannte Differenz $\Delta_{j+1}-\Delta_j=3(x-y)/L$ ist für $x>1$ bei $a=1$ negativ und bei $a\ge2$ positiv. Bei $x=1$ bleibt der Fehler konstant. Für den Betrag gilt die eigene Entscheidung

$$
|\Delta_{j+1}|^2-|\Delta_j|^2
=\frac9{L^2}(y-x)(x+y-2N).
$$

Ein positives Produkt rechts bedeutet Zunahme, ein negatives Abnahme. Gleichheit gilt genau bei $x=y$ oder $x+y=2N$. Ein strikter Vorzeichenwechsel liegt genau bei $(x-N)(y-N)<0$ vor. Der Fehler wird bei diesem Schritt null genau bei $3x+1=2^aN$. Alle Regeln sind auch auf längere Abschnitte anwendbar, wenn man für den Betrags- und Vorzeichenvergleich deren beide Endpunkte einsetzt.

| $j$ | $x_j$ ab 7 | $\Delta_j$ | Änderung des Betrags |
|---:|---:|---:|---|
| 0 | 7 | 0 | Start |
| 1 | 11 | $-6/11$ | größer |
| 2 | 17 | $-15/11$ | größer |
| 3 | 13 | $-9/11$ | kleiner |
| 4 | 5 | $3/11$ | kleiner, Vorzeichenwechsel |

Die Exponenten sind $1,1,2,3$. Der Abstieg auf 5 beendet den Minimumsversuch. Bei $3\to5\to1$ mit Exponenten $1,4$ wechselt der Fehler von $-3/5$ auf $3/5$ bei gleichbleibendem Betrag. Diese offenen Beispiele widerlegen eine universelle Fehlerzunahme. Sie sind keine Perioden.

Für ein striktes globales Minimum gilt vor dem ersten Schluss stets $x_j\ge N+2$, also $\Delta_j\le-6/L$ für $0<j<k$. Ein Vorzeichenwechsel zu positiv würde den Versuch beenden. Am Anfang ist $a_0=1$, denn $(3N+1)/4<N$ bei $N>1$. Vor der Rückkehr muss der ungerade Vorgänger $y=(2^bN-1)/3>N$ mit $b\ge2$ liegen. Er verlangt $2^bN\equiv1\bmod3$ und $2^bN\not\equiv1\bmod9$, weil keine ungerade Zykluszahl durch 3 teilbar ist. Der gewöhnliche Vorgänger ist $2N$. Keine dieser Eigenschaften verbietet den letzten Sprung von einem negativen Fehler auf null.

## 4. BEWIESEN – Was bei der Fortsetzung tatsächlich monoton ist

Aus $B_0=0$ und $2^{S_j}x_j=3^jN+B_j$ folgt

$$
B_{j+1}=3B_j+2^{S_j},\qquad D_{j+1}=3D_j+(2^{a_j}-3)2^{S_j}.
$$

Jeder alte Summand im ungekürzten Zähler verdreifacht sich. Die neue Einheit tritt mit Gewicht $2^{S_j}$ ein. Die $a_j$ Halbierungen ändern den Nenner auf $2^{S_j+a_j}$ und damit das Gewicht der nächsten neuen Einheit. Auf Ebene tatsächlicher Werte wird jeder alte absolute Beitrag mit $3/2^{a_j}$ multipliziert. Eine zusätzliche Halbierung innerhalb dieses Blocks halbiert alle bis dahin entstandenen absoluten Beiträge gleichmäßig. Sie ändert ihre relativen Anteile am aktuellen Wert nicht. Die Anzahl ist durch $v_2$ festgelegt.

Drei Größen verhalten sich verschieden.

* $B_j$ wächst strikt. Ebenso wächst $B_j/3^j$ bei jedem Schritt um $2^{S_j}/3^{j+1}$.
* Der Anteil **aller** seit dem Start addierten Einheiten am Endwert ist $T_j=B_j/(3^jN+B_j)=1-\prod_{i<j}(1-f_i)$. Er wächst strikt mit $T_{j+1}=T_j+(1-T_j)f_j$. Der Anteil einer einzelnen alten Einheit $i$ am Endwert, $f_i\prod_{i<h<j}(1-f_h)$, sinkt dagegen bei jeder weiteren ungeraden Operation strikt.
* Das für Schluss erforderliche Ziel $H_j=1-3^j/2^{S_j}$ verändert sich ebenfalls. Es gilt $H_{j+1}-H_j=(3^j/2^{S_j})(1-3/2^{a_j})$. Bei einer Halbierung fällt es, bei mehreren steigt es. Schon deshalb verbietet die Monotonie von $T_j$ keinen Schnitt mit $H_j$.

**Exakte Teilbarkeit kann verloren gehen.** Ab 17 verläuft die Bahn $17\to13\to5$ mit Exponenten $2,3$. Zunächst ist $D_1=1$ ein Teiler von $B_1=1$. Danach gilt $D_2=23$, $B_2=7$. Der erste Quotient 1 ist der Fixpunkt des ersten formalen Blocks, während der tatsächliche Start 17 ist. Es gab keine Rückkehr zu 17.

**WIDERLEGT – endgültiger Verlust modularer Passung.** Ab 15 entsteht die echte Strecke $15\to23\to35\to53\to5$ mit Exponenten $1,1,1,5$. Die Paare $(B_j,D_j)$ lauten für $j=1,\ldots,4$

$$
(1,-1),\ (5,-5),\ (19,-19),\ (65,175).
$$

Beide Einträge sind bei $j=2$ und $j=4$ durch 5 teilbar, bei $j=3$ nicht. Die letzte Zahl 5 liegt unter 15. Das Beispiel prüft die zeitliche Aussage über Reste auf einer offenen Bahn.

## 5. BEWIESEN – Wann erzwingt die Fortsetzung einen nicht verschwindenden Rest?

**Satz über einen Schnitt im Wort.** Sei $u$ ein Anfangsabschnitt mit $S$ Halbierungen, $v$ seine nichtleere Fortsetzung mit $t$ ungeraden Schritten. Für $M>1$ ungerade mit $M\mid B(u)$ gilt

$$
B(uv)=3^tB(u)+2^SB(v),\qquad
\boxed{\gcd(M,B(uv))=\gcd(M,B(v)).}
$$

Die erste Gleichung folgt aus dem Transport der alten und der neuen Einheiten. Die zweite folgt, weil $2^S$ modulo $M$ invertierbar ist. Insbesondere zerstört der nächste einzelne Schritt jede solche Teilbarkeit vollständig, denn $B(v)=1$ für einen Schritt. Für längere Fortsetzungen entscheidet der Zähler des gesamten Restworts.

Gilt zugleich $M\mid D(uv)$ und $M\nmid B(v)$, dann ist eine ganzzahlige Rückkehr unabhängig vom Start unmöglich. Für den letzten Einzelschritt genügt daher $\gcd(D_k,B_{k-1})>1$. Hier wird der **endgültige** Nenner $D_k$ geprüft. Eine frühere Teilbarkeit durch $D_{k-1}$ allein reicht nicht aus.

**Folgerung für eine letzte Folge von Zweierblöcken.** Bei $v=(2,\ldots,2)$ der Länge $t$ gilt $B(v)=4^t-3^t$ durch die geometrische Summe. Für $M=5$ ist der verlorene Rest genau bei $4\mid t$ wieder ausgeglichen, da $4/3\equiv3\bmod5$ die Ordnung 4 hat. Dies betrifft nur die angegebene Restklasse.

### Ein Ausschluss allein aus ausgewählten Positionen

Sei $k=2s+1$ mit $s\ge1$. Für die ersten $2s$ Exponenten gelte

$$
a_{2i}\equiv1\pmod4\quad(0\le i<s).
$$

Die Exponenten an den ungeraden Indizes sind beliebig positiv. Falls außerdem $A=S_k\equiv-k\bmod4$, ist eine ganzzahlige Rückkehr ausgeschlossen.

**Widerspruchsbeweis.** Jeder Zweierabschnitt $(a_{2i},a_{2i+1})$ hat den Zähler $3+2^{a_{2i}}\equiv0\bmod5$. Die Zusammensetzungsformel ergibt $5\mid B_{k-1}$. Die letzte neue Einheit erzwingt $B_k\equiv2^{S_{k-1}}\not\equiv0\bmod5$. Wegen $3\equiv2^{-1}\bmod5$ gilt zugleich $5\mid 2^A-3^k$. Eine angenommene Periode würde $B_k=D_kN$ erzwingen und widerspricht dem Rest. Somit ist $\Delta_k\ne0$. Der Ausschluss erfordert keine vorab angenommene Fehlergröße.

Die Bedingung lässt gemischte Exponenten zu und greift auch bei $\gcd_i(a_i-1)=1$. Die [frühere Prüfung mit gemeinsamer Exponentenkongruenz](FORSCHUNG_NICHTREKONSTRUIERBARKEIT_AUSGANGSBRUCH.md) verlangte dagegen alle $a_i\equiv1\bmod4$ und $25\mid D$. Der jetzige Satz ist eine direkt erkennbare hinreichende Bedingung für einen Teilbarkeitswiderspruch. Er ist keine zusätzliche notwendige Gleichung neben der Rückkehrbilanz.

### Unendliche Familie mit striktem innerem Minimum

Wähle $s\ge8$, $k=2s+1$ und das Wort aus $s$ Paaren $(1,2)$ mit einem letzten Exponenten $b$. Wähle $A$ als kleinste ganze Zahl mit $2^A>3^k$ und $A\equiv-k\bmod4$, setze $b=A-3s$. Dann ist $b\ge3$, denn $3^k/2^{3s}=3(9/8)^s>4$. Wegen $3^k<2^{2k-4}$ für $k\ge17$ gilt auch $A<2k$. Der letzte Exponent kommt nur einmal vor, also ist das Wort primitiv. Nach jedem Paar wächst schon der homogene Anteil um den Faktor $9/8$, und der erste Schritt eines Paars wächst ebenfalls. Sämtliche inneren Werte liegen daher strikt über dem Start.

Die Wörter sind echt realisierbar. Der Rest $3^kN+B_k\equiv2^A\bmod 2^{A+1}$ bestimmt genau eine ungerade Startklasse. Für $Z_j=3^jN+B_j$ folgt aus $3Z_j=Z_{j+1}-2^{S_j}$ rückwärts $v_2(Z_j)=S_j$. Damit stimmen alle Bewertungen. In dieser Klasse gibt es beliebig große Starts, auch solche ohne Faktor 3. Bei $N>B_k/D_k$ unterschreitet erst der letzte ungerade Endpunkt den Start. Er wird lediglich als Abbruch des Versuchs gewertet.

**Einzelkontrolle.** Für $s=8$ liefert dies $k=17,A=27,b=3$, $D_k=5\,077\,565$ und $B_k=410\,819\,791\equiv1\bmod5$. Der rationale Fixpunkt $B_k/D_k$ ist größer als 1. Beim ganzzahligen Start $301\,989\,883$ waren alle 17 Bewertungen exakt, alle 16 inneren ungeraden Werte größer als der Start und der Endwert $290\,565\,365$. Die allgemeine Unmöglichkeit folgt aus der Positionsbedingung, unabhängig von diesem Kontrollfall.

## 6. BEWIESEN – Die Nullstellen eines echten Rückkehrfehlers

Angenommen, $p>0$ sei der erste Index mit $\Delta_p=0$. Dann ist $x_p=N$. Die Eindeutigkeit von $U$ liefert induktiv $x_{p+j}=x_j$ und damit $\Delta_{p+j}=\Delta_j$ für alle $j\ge0$. Division eines Index durch $p$ mit Rest ergibt

$$
\boxed{\{j\ge0:\Delta_j=0\}=p\mathbb Z_{\ge0}.}
$$

Es gibt also entweder nur den Anfangstreffer oder regelmäßig wiederkehrende Treffer. Für $N>1$ gilt $(2^a-3)N\ne1$, folglich wäre $p>1$ und $\Delta_{p+1}=\Delta_1\ne0$. Der neue Endpunkt verlässt die Null. Das frühere Intervall bleibt geschlossen und wiederholt sich. Für $N=1$ gilt $p=1$, jeder beschleunigte Endpunkt ist 1. Selbst hier verlassen die gewöhnlichen Zwischenwerte 4 und 2 die Eins.

Eine zweite Kontrolle liefert die affine Zusammensetzung. Für ein geschlossenes Wort $w$ mit $P=2^A$, $J=3^k$ und $B(w)=(P-J)N$ gilt für jede Anzahl $h\ge1$ von Wiederholungen

$$
B(w^h)=B(w)\sum_{i=0}^{h-1}P^iJ^{h-1-i}=(P^h-J^h)N.
$$

Der Zähler wächst weiter. Auch der gesamte relative Anteil $T_{hk}=1-(J/P)^h$ wächst strikt, während die Rückkehr an jedem Periodenende exakt bleibt. Das widerlegt den Schluss von weiteren positiven Beiträgen auf nachträgliche Zerstörung einer echten Rückkehr.

**Rationale Gegenprobe.** Die gleiche affine Vorschrift hat mit den Exponenten $(1,1,3)$ die rationale Schleife $19/5\to31/5\to49/5\to19/5$. Die Zweierbewertungen der ungekürzten Ausdrücke $62/5,98/5,152/5$ sind $1,1,3$. Ab $19/5$ ist der Fehler an den Indizes $3,6,\ldots$ null und unmittelbar danach wieder negativ. Dies prüft die algebraische Stabilität unter Fortsetzung. Die Werte sind keine positiven ganzen Collatz-Zustände.

## 7. OFFEN – Die erste Null

Der Satz in § 2 entscheidet die direkte Anteilsfrage vollständig für aufeinanderfolgende Folgebrüche. § 5 erkennt einen unvermeidbaren Rest, wenn ein Teiler des endgültigen $D_k$ den bisherigen Zähler teilt und die verbleibenden Beiträge diesen Rest nicht erneut ausgleichen. § 6 entscheidet das Verhalten nach einem echten Treffer.

Für beliebige primitive Wörter der Länge $k>1$ mit $D_k>0$ fehlt weiterhin der Nachweis $D_k\nmid B_k$. Tatsächlich würde schon $D_k\mid B_k$ positive ungerade ganzzahlige Zustände liefern. Die Rotationszähler erfüllen $3B^{(i)}+D_k=2^{a_i}B^{(i+1)}$. Da $D_k$ zu 6 teilerfremd ist, wären sämtliche Rotationszähler durch $D_k$ teilbar. Ihre ungeraden Quotienten erzwingen die exakten Halbierungen. Die Primitivität verbietet Wiederholungen vor dem Schluss und die Eins könnte wegen ihres Fixpunkts nicht vorkommen. Eine solche Periode hätte daher automatisch ein Minimum über 1.

Ein Teiler, der für jedes solche Wort den letzten oder einen längeren Restabschnitt ausschließt, wurde nicht gefunden. Das Fortsetzungsargument beschreibt, was nach einem Treffer geschehen müsste. Die Existenz des ersten Treffers bleibt davon logisch unberührt.
