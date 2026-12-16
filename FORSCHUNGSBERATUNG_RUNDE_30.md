# Forschungsberatung vor Runde 30

**Entscheidungsvorschlag für Projektinhaber und ChatGPT · 16. Dezember 2026**

Ausgangsstand [bc77a68](https://github.com/Clickybunty/Collatz/commit/bc77a68c93f787287bb4660c2eb9592a2f16e03f). Diese Beratung enthält kleine Gegenrechnungen und Beweisskizzen. Die Durchführung von Runde 30 steht zur gemeinsamen Entscheidung aus.

## 1. Was ich zuerst prüfen würde

Ich würde die **ganzzahligen Abstände aller konstanten Abschnitte des Differenzprofils gemeinsam** betrachten. Ein solcher Abschnitt kann aus Treffern, neutralen Stellen oder Verlusten bestehen. Die Abstände innerhalb des Abschnitts haben einen gemeinsamen ganzzahligen Faktor. Zugleich müssen sich vorzeichenbehaftete Abstände entlang jeder Bahn der Verschiebung vom Minimum zum Maximum zu null summieren. Diese beiden Bedingungen sollte man gleichzeitig testen.

Der Grund ist ein Informationsverlust beim Zählen. Zwei gleich lange Trefferfolgen können einmal dieselbe Folge von Halbierungstiefen auf beiden Seiten erzwingen und einmal an jeder Stelle verschiedene Tiefen haben. Entscheidend ist, ob der Vorsprung konstant bleibt. Die Anzahl h unterscheidet diese Fälle nicht.

**Meine Reihenfolge der fünf Vorschläge**

| Rang | Richtung | Erwarteter Gewinn und Abbruchkriterium |
|---|---|---|
| 1 | C · Gemeinsame Abschnitte | Die Zwischenabstände aus Runde 29 auf alle konstanten Läufe anwenden und die ganzzahligen Faktoren koppeln. Keine feste Trefferzahl, keine vollständige Zerlegung in kontrahierende Blöcke. Der Test muss über einzelne Breitenvergleiche hinausgehen. |
| 2 | B · Viele Treffer | Aus dem Produktvergleich Vorzeichen und zeitliche Ketten ableiten. Das liefert Eingaben für C. Eine nur für einen engen Höhenbereich geltende obere Dichte reicht für das Gesamtziel nicht aus. |
| 3 | A · Lean-Abschluss | Eigenständige Qualitätssicherung mit festem Zielsatz. Die mathematische Eingangskontrolle gehört vor alle weiteren Schlüsse. Die vollständige Formalisierung darf unabhängig von C und B fortschreiten. |
| 4 | E · Teilbarkeit | Bei einem konkret gescheiterten ganzzahligen Abstandstest prüfen, welcher Nenner nötig wäre. Ohne solchen Zeugen fehlt ein Grund, warum gerade ein Primfaktor übrig bleiben müsste. |
| 5 | D · Schnittgraph | Nur aktivieren, wenn die ausgewählten Stücke disjunkt eingebettet werden können und die Restlücken sowie die Kosten kontrolliert sind. Der Existenzbeweis für eine solche Überdeckung ist das Hauptproblem. |

Der **sechste Ansatz** ist die gemeinsame Prüfung der Abstände auf den einzelnen Verschiebungsbahnen. Ich würde ihn unmittelbar als Verbindung von C und B einsetzen. Damit ändere ich den Schwerpunkt gegenüber dem Vorschlag, zuerst eine allgemeine obere Schranke für h zu suchen.

## 2. Belastbarkeit von Runde 29

[Runde 27](COLLATZ_ABSCHLUSS_RUNDE_27.md) trennt lokale Asymmetrie und ganzzahlige Schließung. [Runde 28](COLLATZ_RUNDE28_ABSCHLUSS.md) liefert unter anderem cycleTwo und cycleBlocks. Aus [Runde 29](COLLATZ_RUNDE29_ABSCHLUSS.md) übernehme ich die Unterscheidung zwischen formal kontrollierten Bausteinen und dem zusammengesetzten Satz.

**LEAN-VERIFIZIERT im bestehenden Projekt.** Das [Typ- und Axiomprotokoll](formal/lean/AXIOMS29.txt) enthält insbesondere neutralGap, lengthL, weightL, cyclicProduct, density und segmentWidth. Die genaue Ganzzahlform von cyclicProduct vermeidet Probleme mit negativen Exponenten. weightL verwendet die grobe Trefferobergrenze. Der Übergang zum halben Gewicht benötigt zusätzlich den Nachweis, dass beide Vorsprünge höchstens zwei sind. Ein einzelner Lean-Satz für den gesamten Ausschluss fehlt. In dieser Beratung erfolgte kein neuer Lean-Build.

**MATHEMATISCH BEWIESEN mit endlicher exakter Kontrolle nach dem dokumentierten Beweisstand.** Bei der gezielten Gegenprüfung von [P1](COLLATZ_RUNDE29_P1_E08.md) und [P2](COLLATZ_RUNDE29_P2_HOEHEN.md) fand ich keinen Fehler, der $h\ge3$ infrage stellt. Die beiden Endkontrollen teilen Voraussetzungen. Eine Wiederholung des gleichen Python-Laufs würde diese nicht absichern.

### Kontrolle der Übergänge

Es seien $D=3^k$, $E=2^A$, $G=E-D$, $\rho=E/D$, $r=M/N$, $\delta=M-2N$. Für den Widerspruchszweig $h=2$ gelten $N\ge7$, $\delta\ge3$. Nach Kürzen der gewichteten Ungleichung gilt
$$
1-1/\rho\le\frac{2M}{(3N+1)\delta}
\le\frac{2(2N+3)}{3(3N+1)}.
$$
Der zweite Schritt benutzt $M/\delta=1+2N/\delta$. Für $k\ge8$ und $r\ge4$ ergibt sich sogar $\rho\le11/9$. Der Exponent $(k-2)/(k-4)$ ist höchstens $3/2$, und $22^3<16\cdot9^3$. Also $r<4$. Mit $\rho\le33/16$ folgt $h+z\le68$. Für die großzügigere Grenze $k<100(2+\log_3(2N))$ genügt schon $M-N<3N$ in der logarithmischen Längenform. Hier wird noch keine Beschränkung der einzelnen Treffer angenommen.

[matveev23](formal/lean/CollatzFormal/Logarithms.lean) verlangt $A\le2k$ und $D<E$. Beides folgt aus dem Zyklusprodukt bei positiven Werten über 1. Für $L=\exp[-\kappa(1+\ln(2k))]$ gilt $0<L<1$ und $\ln\rho>\ln(1+L)\ge L/(1+L)>L/2$. Es wäre unzulässig, direkt $\ln\rho>L$ zu folgern. Mit $\ln\rho\le k/(3N)$ folgt $2N<4k/(3L)<2k/L$. Die Konstante ist bereits mit $(7/5)30^5\cdot23\cdot0.7\cdot1.1<10^9$ abgedeckt. Bei $k=10^{13}$ ist die obere Vergleichsfunktion aus P1 kleiner als $100(34+33\cdot10^9)$, ihre Ableitung danach höchstens $100(1+10^9)/10^{13}<1$. Der Schluss $k<10^{13}$ ist damit global gerechtfertigt.

**NUMERISCH GEPRÜFT mit exakter rationaler Arithmetik als Gegenkontrolle.** Für eine vom [Prüfprogramm](pruefe_runde29.py) abweichende Intervallrechnung verwendete ich $a=\ln(3/2)$ und $b=\ln(4/3)$, also $\log_2 3=(2a+b)/(a+b)$. Für a und b genügen die ersten 40 ungeraden Potenzen in $2\sum t^{2i+1}/(2i+1)$ mit $t=1/5,1/7$. Der Rest ist kleiner als $2t^{81}/(1-t^2)$. Division der äußeren Intervallenden bestätigte für beide gekürzten Brüche
$$
0<p/Q-\log_2 3<1/(KQ),\qquad Q>K.
$$

| K | p | Q | Auch Fehler kleiner als $1/Q^2$? |
|---:|---:|---:|---|
| $10^{13}$ | 630118245525664765 | 397560349370386783 | ja |
| 500 | 1539 | 971 | nein |

Das Nein ist kein Fehler in Runde 29. Für $k\le K$ trennt bereits $1/(KQ)$ die Brüche. Genauer ist $A/k=p/Q$ wegen $Q>k$ ausgeschlossen. Läge $A/k$ darunter, wäre sein Abstand zu $p/Q$ mindestens $1/(kQ)$ und damit zu groß. Also ist $A/k-p/Q\ge1/(kQ)$, folglich $N<kQ/(3\ln2)$. Der zweite Bruch darf erst nach der Reduktion auf $k\le500$ eingesetzt werden.

**NUMERISCH GEPRÜFT als separate endliche Gegenprobe.** Ich habe die Kandidaten unter 400 über die Klassen 7 und 11 modulo 12 ausgewählt und nach jedem ungeraden Schritt einzeln durch zwei geteilt, solange der Wert gerade war. Alle 66 Kandidaten unterschreiten den Start spätestens beim 35. ungeraden Übergang. Der Test ist vollständig, weil am Minimum die Tiefe eins sein muss und der Vorgänger Vielfache von drei ausschließt. Für $N\ge400$ gibt die erste Abschätzung $\rho<2$, somit ist E eindeutig. Für $5\le k<100$ habe ich die erste Potenz $2^j>D$ über $k\le j<2k$ bestimmt und unmittelbar $1200(E-D)<kE$ getestet. Nur 41, 70, 82, 87, 94 und 99 bestehen, jeweils mit $kE\le3358\cdot3G$. Das erfasst auch 5 bis 7. Kleinere Perioden erfasst beyondFour.

**Kontrolle der Fallreihenfolge.** Für $k\ge100$ ergibt die grobe Dichteabschätzung $r<2.33$. Bei $r\le2.05$ genügt $\rho<1.81$, darüber gilt $\delta>20$ und $\rho<1.09$. In beiden Fällen $r^2\rho<8$. Erst jetzt halbiert sich die Trefferobergrenze. Es folgen $r<2.06$ und mit dem Verlust bei null $\rho<1.15$. Für Letzteres ist $1.15(2N+\delta)/(3N+1)<0.15\delta+1/3$ am Rand $\delta=3,N=400$ richtig, dort mit N fallend und für größere $\delta$ links langsamer wachsend. Das gibt $z\le3$, aus $N<10^{38}$ zunächst $k\le410$ und mit dem zweiten Bruch $k\le60$. In der kleinen Tabelle gilt $\rho<1.09$. Zwei grobe Schritte liefern $r<2.39$, der halbe Schritt $r<2.15$. Mit $z\le3$ und $1.15\cdot3357<2\cdot3^7$ folgt $k\le40$. Für die Gegenkontrolle genügt dieser kurze Weg. Die Schleife über 10 000 Längen wurde hier nicht wiederholt.

### Empfehlung zur Formalisierung

**OFFEN als Lean-Gesamtsatz.** Als Abnahmekriterium würde ich für jedes $c:\mathrm{Cycle}\ w$ und Extremstellen u,v mit $\forall i,\ c.x\,u\le c.x\,i\land c.x\,i\le c.x\,v$ unmittelbar $3\le(\mathrm{R29.hits}\ w\ u\ v).\mathrm{card}$ verlangen. Keine externen Mindestlängen, Tabellenannahmen oder Orakel im Typ.

1. Zunächst die Gewichte bei $d_j\le2$, den separaten Nullverlust und die Schranke $2^{d_j}\le r^2\rho$ mit den bestehenden natürlichen Potenzen verbinden. Das nutzt auch Vorschlag B.
2. Das Bruchabstandslemma mit freiem K und die monotone Matveev-Reduktion getrennt formalisieren. Für die festen Brüche reichen beweisbare Logarithmusintervalle. Die Suche nach den Brüchen kann entfallen.
3. Für die 66 Abstiege konkrete Schrittzeugen im Kernel nachprüfen und die 95 kleinen Längen durch endliche Ganzzahlauswertung abdecken. Die reellen Fallgrenzen möglichst durch Kreuzmultiplikation ersetzen. Zum Schluss den tatsächlichen Gesamttyp und seine Axiome prüfen.

Diese Qualitätssicherung ist wertvoll. Die neue Abstandsidee benutzt weder $h\ge3$ noch eine der Tabellen. Deshalb würde ich sie nicht bis zum vollständigen Lean-Abschluss aussetzen. Jeder neu festgestellte Fehler hätte sofort Vorrang.

## 3. Warum eine obere Trefferzahl allein wenig verspricht

Für den Rest seien $x_i$ die periodisch fortgesetzten Zustände einer primitiven Zusatzperiode mit $k>1$ verschiedenen positiven ungeraden Werten, $N=x_u>1$, $M=x_v$ und $2^{a_i}x_{i+1}=3x_i+1$ mit $a_i\ge1$. Schreibe $S_i(j)=\sum_{b<j}a_{i+b}$, $d_j=S_v(j)-S_u(j)$, $J=\{0\le j<k:d_j\ge2\}$, $h=|J|$. Setze $t=(v-u)\bmod k$ mit $1\le t<k$.

**MATHEMATISCH BEWIESEN im bisherigen Stand.** [E08](COLLATZ_RUNDE29_P1_E08.md) bilanziert die Treffer mit positiven Gewichten $1-2^{1-d_j}$ gegen $G(M-2N)$ und die Verluste. Ein Treffer trägt bei gleichem Grundgewicht mindestens die Hälfte und weniger als das Ganze bei. Die Erhöhung von 3 auf 30 vervielfacht diesen Koeffizienten kaum. Außerdem wächst die rechte Seite einer Abschätzung für die gesamte positive Masse mit den Verlusten. Ohne unabhängige Kontrolle der Verluste oder der Lage der Grundgewichte folgt daraus keine kleine allgemeine Trefferobergrenze.

[Der umgekehrte Produktvergleich](COLLATZ_RUNDE29_TREFFERZAHL.md) gibt $4^h\le r^k\rho^h$. Nur für $r\rho<4$ folgt eine obere Dichte unter eins. Für $r$ nahe zwei und $\rho$ nahe eins liegt diese Grenze nahe 1/2. Die bekannte Untergrenze hat dagegen den sehr kleinen Faktor $3\gamma/[10(2+\gamma)]$ und enthält $\min(N,k)$. Selbst eine merkliche Verbesserung des Faktors 1/2 würde bei $k\gg N$ keinen allgemeinen Widerspruch erzeugen.

**WIDERLEGT im rationalen Modell.** Die Schrittgleichungen, E08 und das zyklische Produkt allein erzwingen weder voneinander getrennte Treffer noch viele Verluststellen. Betrachte $k-1$ Einsen und zuletzt $a=A-k+1$ mit $A=\lceil k\log_2 3\rceil$. Das Wort ist für große k primitiv. Sein rationaler Fixpunkt ist
$$
N=\frac{3^k-2^k}{2^A-3^k}=\frac{1-(2/3)^k}{\rho-1}.
$$
Der Zähler folgt durch Summieren der geometrischen Reihe der Präfixe. Die Einsen führen streng aufwärts bis M, die letzte Tiefe schließt. Alle Rotationszähler und G sind ungerade, also gelten die exakten Zweierbewertungen auch im rationalen Sinn. Von der Minimumsposition aus ist $d_0=0$ und $d_j=A-k$ für alle $1\le j<k$. Damit $h=k-1$, nur ein Verlust und keine neutralen Stellen.

Es gibt solche Beispiele mit beliebig großem k und $N>1$. Schon $\{k\log_2 3\}>1/2$ genügt für große k, weil dann $\rho<\sqrt2$. Blieben ab einem Index alle Bruchteile in $[0,1/2]$, so müsste bei jeder Addition von $\log_2 3-1>1/2$ ein Übertrag erfolgen. Der Bruchteil fiele dann jedes Mal um $2-\log_2 3>0$. Das ist unmöglich. Dies ist ein Gegenmodell zur rein reellen Strategie. Es widerlegt keine Aussage, die die ganzzahligen Zustandsabstände tatsächlich benutzt.

**BEDINGT BEWIESEN als kurze Gegenrechnung.** Die Lage ist dennoch verwertbar. Für $y_j=x_{u+j+t}/x_{u+j}$ gilt nach Runde 29 auf J die Schranke $y_j\le r\rho/4$. Entlang $j,j+t,\ldots,j+(s-1)t$ teleskopieren die Quotienten. Bei s Treffern in dieser Reihenfolge gilt
$$1/r\le (r\rho/4)^s.$$
Für $r\rho<4$ folgt $s\le\lfloor\ln r/\ln(4/(r\rho))\rfloor$. Insbesondere verbietet $r^3\rho^2<16$ zwei Treffer im Abstand t. Das ist keine Aussage über den Abstand eins. Für $r\rho\ge4$ entfällt die Wirkung. Auf jeder Bahn der Verschiebung muss bei $r\rho<4$ mindestens ein Nichttreffer liegen. Werden zusätzlich alle Nichttreffer durch $r>2\rho$ zu strikten Anstiegen, braucht jede Bahn auch einen Treffer. Das erzwingt noch keine neutrale Stelle, denn ein Verlust kann den Anstieg liefern.

## 4. Erster Lemma-Kandidat für beliebig viele Treffer

**Status als Projektziel · OFFEN zur unabhängigen Ausarbeitung und Lean-Prüfung.** Die folgende Skizze begründet die erwartete notwendige Bedingung. Die entscheidende weitergehende Vermutung, dass solche Bedingungen jedes Zusatzwort ausschließen, ist offen.

### Gemeinsame ganzzahlige Faktoren und Summen je Verschiebungsbahn

Unter den ganzzahligen Voraussetzungen aus Abschnitt 3 sei
$$
\Delta_j=x_{u+j+t}-x_{u+j},\qquad
\sigma(j)=j+t\bmod k,\qquad W=M-N.
$$
Alle Indizes werden modulo k gelesen. Zerlege die Positionen in maximale zyklische Läufe R konstanten $d_j$, ausdrücklich auch oberhalb eins und unterhalb null. Es gilt $d_{j+k}=d_j$ und $d_{j+1}-d_j=a_{u+j+t}-a_{u+j}$. Ein rundum konstanter Lauf würde das Tiefenwort unter t invariant machen. Ein solches Wort hätte dieselbe affine Schließung an beiden Starts und damit gleiche Zustände, entgegen der Primitivität.

Ein Lauf beginne bei b und enthalte $L+1$ Positionen. Setze $S_i=S_{u+b}(i)$ für $0\le i\le L$, $S=S_L$ und
$$
m_R=\min(a_{u+b+L},a_{u+b+L+t}),\qquad
C_{R,i}=2^{m_R+S-S_i}3^i,\qquad
U_R=\left\lfloor W/\max_i C_{R,i}\right\rfloor.
$$

**Zielaussage.** Zu jedem Lauf gibt es eine einzige vorzeichenbehaftete ungerade ganze Zahl $n_R$ mit $1\le |n_R|\le U_R$, sodass
$$
\Delta_{b+i}=C_{R,i}n_R,\qquad
\sum_R A_{O,R}n_R=0\quad\text{für jede Bahn }O\text{ von }\sigma,
\qquad
A_{O,R}=\sum_{\substack{0\le i\le L\\b+i\bmod k\in O}} C_{R,i}.
$$
Die Gleichungen verwenden denselben Faktor, auch wenn ein Lauf mehrere Bahnen schneidet. Ein aus den Höhen bekanntes Vorzeichen gilt für den ganzen Lauf. Die Position 0 fixiert zusätzlich $\Delta_0=W$. Aus Runde 29 folgen sichere Vorzeichen, positiv bei $r>2^{d_j}\rho$, negativ bei $r\rho<2^{d_j}$. Bei Gleichheit oder unklarem Vorzeichen bleibt die Wahl im Test frei, sofern keine andere Information vorliegt.

**Beweisskizze.** Innerhalb des Laufs stimmen L Tiefen überein. Daher $2^{S_i}\Delta_{b+i}=3^i\Delta_b$. Am letzten Index unterscheiden sich die beiden Tiefen wegen der Maximalität. Die Differenz von $3x+1$ für die beiden Starts dort hat exakt Zweierbewertung $m_R$, da nach Ausklammern der kleineren Zweierpotenz eine ungerade und eine gerade Zahl subtrahiert werden. Somit $v_2(|\Delta_{b+L}|)=m_R$ und $v_2(|\Delta_b|)=S+m_R$. Das gibt die behauptete Darstellung, auch für $L=0$. Alle Werte liegen in einem Intervall der Breite W. In jeder Bahn permutiert $\sigma$ die Positionen, also summieren sich dort die Differenzen zu null. Es gibt $\gcd(k,t)$ Bahnen. Bei teilerfremdem t und k bleibt nur eine Summengleichung.

**Erste praktisch prüfbare Folgerung.** Wenn auf einer Bahn alle Vorzeichen feststehen, muss die Summe der positiven Koeffizienten bei kleinstem Betrag höchstens die Summe der negativen Koeffizienten bei größtmöglichem Betrag sein und umgekehrt. Bei $U_R\ge1$ ist der größte zugelassene Betrag die größte ungerade Zahl $V_R\le U_R$. Für die positiven und negativen Laufmengen P und T ist also insbesondere
$$
\sum_{R\in T} A_{O,R}\le \sum_{R\in P} V_R A_{O,R}.
$$
Ein fehlender Faktor bei $U_R=0$ verwirft den Lauf schon lokal. Ungeklärte Vorzeichen dürfen beim Abschätzen auf der ausgleichenden Seite mit maximalem Betrag zugelassen werden. Für einen allgemeinen Test benötigt man nur eine sicher hergeleitete obere Breite anstelle des exakten W. Die beiden Seiten der Summengleichung bleiben ganzzahlig.

**Warum das über einzelne Abstandstests hinausgehen kann.** Beim rationalen Wort 113 mit den Werten $19/5,31/5,49/5$ ist $t=2$, $W=6$, $d=(0,2,2)$. Die beiden Läufe haben Koeffizienten $(2)$ und $(4,6)$. Alle liegen einzeln innerhalb der Breite. Die Vorzeichen sind $+,-,-$, auch aus $r\rho<4$ für die Treffer und der Extremstellung bei 0. Die einzige Bahn müsste auf der negativen Seite mindestens $4+6=10$ ausgleichen, auf der positiven sind höchstens 6 möglich. Die tatsächlichen rationalen Differenzen sind $6,-12/5,-18/5$. Der zweite Faktor ist $-3/5$. Das ist ein kleiner Trennfall für den kombinierten Test. Das Wort scheitert bereits an anderen Projektbedingungen und belegt keinen neuen Zyklusausschluss gegenüber dem Gesamtprojekt.

**Bezug zum Bestand.** [G07, E07, I01, Q02, P04 und P07 im Katalog](COLLATZ_BEDINGUNGSKATALOG.md) enthalten bereits die globale Nullsumme, Teilbarkeiten, gemeinsame Skalen und Verschiebungsargumente. [neutralGap und segmentWidth](formal/lean/CollatzFormal/Neutral.lean) kontrollieren einzelne Abstände. Der zu prüfende Zusatz ist die simultane Verwendung der exakten letzten Bewertung, der ungeraden Faktoren und der einzelnen Bahngleichungen für ein ganzes Profil. Ob dieser Ansatz in der Literatur bereits vorliegt, wurde hier nicht untersucht. In Lean würde ich zuerst das lokale Lemma für verschiedene Endtiefen und anschließend die ganzzahlige Faktorisierung eines offenen Laufs formulieren. Die bestehenden Nat-Sätze für absolute Abstände ersetzen die Vorzeichenrechnung in ℤ nicht.

**Gegenproben und Risiko.** Ein nichtmaximal abgeschnittenes Stück hat möglicherweise gleiche nächste Tiefen. Dann ist die Behauptung über die exakte Endbewertung unbegründet. Bei über den Nullindex laufenden Stücken muss die periodische Fortsetzung benutzt werden. Bei vielen Einzellängen und großer Breite können sehr viele ungerade Faktoren zugelassen sein. Selbst lösbare Bahngleichungen liefern weder Zustände noch zulässige Folgetiefen. Umgekehrt darf man keine Nichtlösbarkeit allein aus dem Fehlen eines bekannten ganzzahligen Zyklus folgern.

## 5. Reichweite der übrigen Vorschläge

### C und B · Was aus kurzen Stücken folgt

**BEDINGT BEWIESEN aus der skizzierten Faktorisierung.** Bei $r\rho<4$ müssen alle Treffer negative Differenzen tragen. Auf jeder Bahn O ist daher
$$
\sum_{j\in J\cap O} C_j\le |O\setminus J|\,W,
$$
wobei $C_j$ der Koeffizient der Stelle im Lauf ist. Die linke Seite berücksichtigt auch kurze Trefferstücke mit großer letzter gemeinsamer Zweierpotenz im Abstand. Bei kleinen Koeffizienten und großem W wird dieser Test schwach. Gerade dann sollte man die übrigen Vorzeichen und die ungeraden Faktoren beibehalten.

Ein allgemeiner Zwang zu langen gemeinsamen Wörtern besteht in begrenztem Umfang schon durch [E05 und I01](COLLATZ_BEDINGUNGSKATALOG.md). Beispielsweise erzwingt $A<2k$ ein doppeltes Fenster der Länge $\lfloor\log_4 k\rfloor$ für $k\ge4$. Der reine Endabstand $2\cdot3^{\lfloor\log_4 k\rfloor}$ wächst langsamer als k. Schon die verschiedenen ungeraden Werte benötigen mindestens $2(k-1)$ Breite. Man darf daher vom bloßen Existenzsatz für eine Wiederholung keine Verletzung der zulässigen Breite erwarten. Interessant werden ihr **Ort, ihre gemeinsamen Faktoren und mehrere gleichzeitige Bedingungen**. Ein gemeinsames Wort für irgendeine Verschiebung muss zudem keines für die Extremverschiebung t sein. Die Faktorisierung und die Bahnsummen gelten auch für jedes andere $0<t<k$ mit der zugehörigen Differenzfolge. Die Vorzeichen aus dem Extremverhältnis dürfen dann nicht unverändert übernommen werden.

### E · Wann ein Primfaktor tatsächlich erzwungen wäre

Für rationale Umläufe kann man die skizzierte Prüfung auf die ganzzahligen Zähler $Z_i=qx_i$ mit Breite $qW$ anwenden. Der konstante Term q fällt beim Subtrahieren weg. Nach der [Verbindungsrechnung](COLLATZ_RUNDE29_P4_TEILBARKEIT.md) teilt zusätzlich $F_R=\gcd(q,|2^{H_R}-3^{t_R}|)$ den Zählerabstand am Laufstart, wobei $t_R,H_R$ Länge und Summe der Verbindung vom kleineren zum größeren Startzähler sind. F ist ungerade und teilt somit auch den Laufmultiplikator.

Ein Scheitern des notwendigen Tests bei $q=1$ würde für einen rationalen Umlauf mit gesicherten Eingabeschranken $q>1$ erzwingen. Erst wenn ein bestimmter Quotient $q/F_R>1$ gesichert ist, kann man auf einen Primfaktor mit $v_p(q)>v_p(|2^{H_R}-3^{t_R}|)$ schließen. Die Unlösbarkeit einer globalen Summengleichung bei Nenner eins allein benennt keinen solchen Lauf. Rotationen multiplizieren die Zähler modulo G mit Einheiten. Eine erneute Faktorisierung ohne geometrischen Zeugen würde ich zurückstellen.

### D · Wann sich der Schnittgraph lohnt

**WIDERLEGT auf Wortebene** ist bereits die automatische Ergänzbarkeit vorgegebener Wiederholungen durch kontrahierende Restblöcke. Im primitiven Wort 2123 sind die beiden Zweien kontrahierend, die dazwischenliegende Eins expandiert. Ihr Faktor $3/2$ kann kein Produkt von Faktoren unter eins sein. Die Gesamtperiode kontrahiert dennoch, da $3^4<2^8$. Dies widerlegt weder eine andere Schnittwahl noch einen Satz unter zusätzlichen Höhenbedingungen.

Die [variable Kostenbedingung aus Runde 28](COLLATZ_RUNDE28_P1_BLOCKMUSTER.md) lockert schon die gleiche Halbierungssumme. Bei beliebigen vorgegebenen disjunkten Kanten ist jede nichtleere Restlücke als Ganzes auf Kontraktion zu testen. Das Produktargument gibt Notwendigkeit, die Wahl einer Kante je Lücke genügt für die reine Ergänzung. Die Kosten bleiben separat zu beweisen. Bei einem expandierenden Abschnitt der Länge l und Summe H gilt aus der offenen Bahnformel $x_{\rm Start}<M2^H/3^l$. Das beschränkt seine Lage, beseitigt seine Expansion aber nicht.

Die vorgeschlagene Differenzrechnung kommt ohne gleiche Summen, lokale Kontraktion, feste Trefferzahl und vollständige Überdeckung aus. Auch ein Lauf der Länge eins liefert eine Bewertung. Das entfernt Voraussetzungen **für einen notwendigen Test**. Es überträgt den Ausschlusssatz cycleBlocks nicht automatisch auf alle Wörter.

## 6. Vorschlag für die spätere Arbeitsentscheidung

1. **Erstes Ziel nach Freigabe.** Die exakte Darstellung eines maximalen Laufs und die Summen je Verschiebungsbahn unabhängig beweisen. Danach eine explizite, durch Wortdaten und bewiesene Höhengrenzen beschriebene Familie suchen, bei der jeder lokale Breitentest besteht, aber die gemeinsame ganzzahlige Belegung unmöglich ist. Der Trennfall 113 dient nur der Funktionskontrolle. Eine Familie, die bereits wegen kleiner Trefferzahl scheitert, wäre für das Hauptziel unzureichend.
2. **Erfolgskriterium.** Vorrang hat ein Widerspruch für eine Klasse mit unbeschränkter Trefferzahl. Falls sich die Gleichungen allein aus alten Tests ergeben oder ihre ganzzahligen Belegungen bei den interessanten Profilen frei bleiben, die genaue Ursache dokumentieren. Dann keine Serie von Einzelfällen $h=3,4,\ldots$ beginnen.
3. **Rückkopplung nur bei Zusatzinformation.** B liefert ein erzwungenes Vorzeichen oder eine kürzere Trefferkette an C. C liefert bei Verletzung einer Kapazität einen konkreten Nennervergleich an E. D wird bei nachgewiesenen Restlücken und einer prüfbaren Kostengrenze aktiviert. Ein Fehlerbefund aus A unterbricht sofort alle davon abhängigen Schlüsse. Ein unverändertes Ungleichungssystem begründet keinen neuen Durchlauf.
4. **Zurückstellen.** Reine Verbesserungen der kleinen Wachstumskonstante, pauschale Primfaktorsuchen, die automatische kontrahierende Überdeckung und das getrennte Abarbeiten fester Trefferzahlen haben derzeit geringeren erwarteten Nutzen.

**Wichtigste offene Beweislücke.** Es fehlt eine von der Schließung unabhängige Garantie, dass für jedes verbleibende primitive Wort wenigstens eine Verschiebung zu unvereinbaren ganzzahligen Abständen führt oder ein anderes zwingendes Hindernis liefert. Bei großer Breite, kurzen Läufen und freien Vorzeichen kann der vorgeschlagene Test zu viel zulassen. Würde man stattdessen alle Zustände mit ihren exakten affinen Gleichungen wieder einführen, könnte man beim bekannten Kriterium $G\mid B_k$ landen. Die nächste Runde sollte deshalb den zusätzlichen Ausschlusswert der reduzierten Bedingungen messen. Ein universeller Zyklusausschluss bleibt offen, ebenso die gesonderte Frage unbeschränkter Bahnen.

## Git-Nachweis

Der [Beratungscommit 227f64057b0ddd9f89f4a4c2ef8434d3d0715353](https://github.com/Clickybunty/Collatz/commit/227f64057b0ddd9f89f4a4c2ef8434d3d0715353) enthält ausschließlich diesen Bericht. Der Push von main an origin (Clickybunty/Collatz) auf main war erfolgreich. Die direkte Abfrage von refs/heads/main ergab dieselbe SHA wie der lokale HEAD. Der Folgecommit ergänzt allein diesen Nachweis. Die drei bereits vorhandenen unversionierten Dateien blieben unangetastet.
