# Was das +1 über positive Collatz-Zyklen verrät

Prüfbericht zum Projekt von Stevan Menicanin · 13. Dezember 2026
Geprüfter Ausgangsstand [5ee6b68](https://github.com/Clickybunty/Collatz/tree/5ee6b6884f77d0a63987547cbe5da3fa9431df67) · [Rechenkontrolle](pruefe_plus_eins.py)

**Urteil.** Bei 1 ist der Beitrag des +1 relativ am größten. Genau dort reicht er aus, um aus dem Faktor 3 den Faktor 4 zu machen. Das erklärt den bekannten Zyklus und schließt jede vergrößerte Kopie aus. Mit Ganzzahligkeit folgt sogar, dass es keinen anderen Zyklus mit genau einer ungeraden Zahl gibt.

**Der erste unbelegte Übergang** ist der von „jeder einzelne Faktor ist kleiner als 4“ zu „kein Produkt dieser Faktoren ist eine Zweierpotenz“. Für $k$ ungerade Schritte müssen insgesamt $A$ Halbierungen ausgeglichen werden. Für einen anderen positiven Zyklus wäre sogar $A<2k$ nötig. Drei rationale Faktoren aus dem vorgeschlagenen Test ergeben exakt $32$, obwohl jeder kleiner als $4$ ist. Für ganze Zahlen entscheidet eine zusätzliche Teilbarkeitsfrage (§ 3).

**Die Vermutung zur Annäherung lässt sich präzise bestätigen.** Über wechselnde ungerade Starts kommt die Bahn relativ beliebig nahe an ihren Start zurück, sogar bei Starts, deren exakte Rückkehr sich ausschließen lässt. Für die Distanz der Projektarbeit gilt $\liminf d(n)/n=0$, selbst wenn man nur ungerade Starts zulässt (§ 6). Damit entfällt auch eine erst ab sehr großen Zahlen vermutete positive relative Untergrenze. Die Frage nach weiteren ganzzahligen Zyklen bleibt offen.

## 1. Was genau ist zu zeigen?

Sei $\mathbb N_+=\{1,2,\ldots\}$ und $O$ die Menge der positiven ungeraden ganzen Zahlen. Wir verwenden

$$
C(n)=\begin{cases}n/2&n\ \text{gerade},\\3n+1&n\ \text{ungerade},\end{cases}
\qquad U(x)=\frac{3x+1}{2^{a(x)}},\quad a(x)=v_2(3x+1),\quad x\in O.
$$

$v_2(m)$ ist der größte Exponent $a$ mit $2^a\mid m$. Hier ist das die genaue Anzahl aufeinanderfolgender Halbierungen bis zur nächsten ungeraden Zahl. Ein $U$-Schritt entspricht $1+a(x)$ Schritten von $C$. Jeder positive $C$-Zyklus enthält eine ungerade Zahl, da reine Halbierung streng absteigt. Weglassen bzw. Wiedereinfügen der geraden Zwischenwerte übersetzt deshalb die Zyklusfrage in beide Richtungen. Wir zählen mit $k$ die ungeraden Schritte, bei einer *kleinsten* Periode also die verschiedenen ungeraden Werte.

| Aussage | Status | Begründung | Fundstelle oder fehlendes Lemma |
|---|---|---|---|
| Für alle $x\in O$ mit $x>1$ sind beide +1-Anteile kleiner als bei 1. | Bewiesen | Beide Nenner wachsen streng. | § 2 |
| Für alle $x\in O$ gilt $U(x)=x\iff x=1$. | Bewiesen | Das ganzzahlige Produkt $(2^a-3)x$ muss 1 sein. | § 2 |
| Für alle $x\in O$, $k\ge1$ gilt $U^k(x)=x\Rightarrow x=1$. | Offen | Eine Periode kann Auf- und Abstiege kombinieren. | Teilbarkeitslemma in § 3, endliche Schranke in § 4 |
| Für alle $n\in\mathbb N_+$ gibt es $t\ge0$ mit $C^t(n)=1$. | Offen | Auch eine unbeschränkte Bahn müsste ausgeschlossen werden. | § 7 |
| Es gibt $c>0,N$ mit $d(n)/n\ge c$ für alle $n\ge N$. | Widerlegt | Ganze Starts mit beliebig genauer relativer Annäherung. | §§ 5–6 |
| Zu jedem $\varepsilon>0,N$ gibt es $n\in O$, $n>N$, $k\ge1$ mit $0<1-U^k(n)/n<\varepsilon$ und ohne jede spätere Rückkehr zu $n$. | Bewiesen | Konstruktion mit $3\mid n$. | § 6 |
| Das Scheitern des Ansatzes zeige die Unbeweisbarkeit der Collatz-Vermutung. | Ungültiger Schluss | Keine Aussage über alle Beweise in einem bestimmten Axiomensystem. | § 7 |

**Begriffe.** Asymmetrie meint hier den Bruch der Skalierung durch die feste Addition und ihre Wirkung auf die Teilbarkeit. Gleichgewicht heißt, dass der gesamte Multiplikationsfaktor eines Abschnitts 1 ist. Rückkehr meint dieselbe Zahl nach positiver Zeit. Eine Annäherung braucht zusätzlich Ziel, Abstand und eine Angabe, was variiert. Insbesondere unterscheiden wir den Start $n$ vom Ziel $2n$ der Projektarbeit.

## 2. Der Einzelschritt und seine Grenzen

Für die ungerade Eingabe $x$ ist der Anteil am Ergebnis $p(x)=1/(3x+1)$, die Erhöhung gegenüber $3x$ ist $q(x)=1/(3x)$. Beide fallen streng mit dem Argument gegen 0. Bei 1 sind das $1/4=25\,\%$ und $1/3=33\frac13\,\%$. Die absolute Addition bleibt 1.

Für $F(x)=3x+1$ gilt $F(cx)-cF(x)=1-c$ (als ungerader Zweig nur für passende Paritäten). Die Halbierungen skalieren dagegen exakt. So ergibt $100\to50\to25\to76$ eine Lücke von $24$ zum Ziel $100$. Tatsächlich folgt $76\to38\to19$. Für eine skalierte Kopie wäre $(3x+1)/4=x$ nötig, also $x=1$.

Allgemein erfordert eine Rückkehr in einem $U$-Schritt

$$
(2^a-3)x=1,\qquad x\in O,\quad a\in\mathbb Z_{\ge1}.
$$

Für $a=1$ ist der linke Faktor negativ, für $a=2$ ist er 1 und für $a\ge3$ mindestens 5. Einzige Lösung ist $a=2,x=1$, mit $v_2(4)=2$. Auch eine Wiederholung dieses Schritts bleibt dieselbe Bahn.

| $x$ | $3x+1$ | $p(x)$ | $q(x)$ | $a(x)$ | $U(x)$ |
|---:|---:|---:|---:|---:|---:|
| 1 | 4 | 1/4 | 1/3 | 2 | 1 |
| 5 | 16 | 1/16 | 1/15 | 4 | 1 |
| 7 | 22 | 1/22 | 1/21 | 1 | 11 |
| 25 | 76 | 1/76 | 1/75 | 2 | 19 |

Für $x>1$ bedeutet $a=1$ Wachstum und $a\ge2$ Abstieg, denn $3x+1<4x$. Genau $x\equiv3\bmod4$ hat $a=1$. Allgemein ist $a(x)=a$ äquivalent zu $3x+1\equiv2^a\bmod 2^{a+1}$, einer eindeutigen Restklasse für $x$, weil 3 invertierbar ist. Beide Richtungen kommen somit noch bei beliebig kleinen Anteilen vor. Ein *exakter* Anteil bestimmt natürlich $x$ und damit indirekt auch $a$. Die Größenordnung allein entscheidet die Richtung nicht. Auf $3\to5\to1$ unter $U$ fällt $p$ zunächst von $1/10$ auf $1/16$ und steigt dann auf $1/4$. Eine zeitliche Monotonie wäre eine zusätzliche, falsche Annahme.

**Beliebig starke Teilbarkeit.** Für jedes ganze $r\ge1$ ist

$$
x=\frac{4^r-1}{3}=1+4+\cdots+4^{r-1}
$$

positiv, ganz und ungerade. Es gilt $3x+1=4^r$, $a=2r$, $U(x)=1$, $p=4^{-r}$ und $q=1/(4^r-1)$. Die Addition bringt das ungerade $3x$ genau auf eine Zweierpotenz. Die relative Änderung geht gegen 0, die Zahl der Halbierungen gegen unendlich. Für $r>1$ sind dies Vorläufer der 1.

## 3. Die vollständige Rückkehrgleichung

Schreibe $x_{i+1}=U(x_i)$, $a_i=a(x_i)$, $S_0=0$, $S_j=\sum_{i=0}^{j-1}a_i$, $A=S_k$. Division von $2^{a_i}x_{i+1}=3x_i+1$ durch $x_i$ und Multiplikation über $0\le i<k$ liefern durch Kürzen

$$
2^A\frac{x_k}{x_0}=\prod_{i=0}^{k-1}(3+1/x_i)
=3^k\prod_{i=0}^{k-1}\left(1+\frac1{3x_i}\right).
$$

Erst bei Rückkehr entfällt $x_k/x_0$. Unabhängig davon setze $Y_j=2^{S_j}x_j$. Dann $Y_0=x_0$ und $Y_{j+1}=3Y_j+2^{S_j}$. Nach $j$ Schritten wird die bisherige Summe also mit 3 multipliziert und der neue Summand mit Exponent $S_j$ angefügt. Induktion ab der leeren Summe ergibt

$$
2^Ax_k=3^kx_0+B,\qquad B=\sum_{j=0}^{k-1}3^{k-1-j}2^{S_j}.
$$

Im Endwert $x_k$ hat das $j$-te +1 das Gewicht $3^{k-1-j}/2^{A-S_j}$ (Zählung ab 0). Das erste Gewicht im Zähler ist $3^{k-1}$, das letzte $2^{S_{k-1}}$. Kontrolle an $7\to11\to17$ mit $(1,1)$ ergibt $4\cdot17=9\cdot7+3+2$ und $(22/7)(34/11)=4\cdot17/7$. Bei $(2,2)$ ab 1 gilt $16=9+3+4$ und $4\cdot4=16$.

**Exaktes Kriterium.** Für eine vorgegebene Folge positiver Exponenten $w=(a_0,\ldots,a_{k-1})$ sei $D=2^A-3^k$. Die Rückkehr erfordert

$$
D x_0=B.
$$

$D$ ist ungerade, also ungleich null, und wegen $B>0$ muss $D>0$ sein. Die Ungleichheit der reinen Potenzen lässt gerade Platz für die Summe der Additionen. Bei $D>0$ gibt es genau einen positiven rationalen Kandidaten $B/D$.

Hier reicht tatsächlich **die eine Teilbarkeit $D\mid B$** für Ganzzahligkeit und exakte Halbierungszahlen. Zum Beweis sei $B_i$ die Summe $B$ für die bei $a_i$ beginnende zyklische Verschiebung von $w$, also $B_0=B_k=B$. Alle $B_i$ sind ungerade, denn nur der erste Summand ist ungerade. Direktes Verschieben ergibt

$$
3B_i+D=2^{a_i}B_{i+1}.
$$

Dabei hebt $-3^k$ den ersten Summanden von $3B_i$ auf, $2^A$ liefert den neuen letzten Summanden nach Ausklammern von $2^{a_i}$. Aus $D\mid B_i$ folgt $D\mid B_{i+1}$, da $D$ ungerade ist. Daher sind alle $x_i=B_i/D$ positive ungerade ganze Zahlen und $3x_i+1=2^{a_i}x_{i+1}$ hat exakt die geforderte Bewertung. Dieselbe Identität liefert ohne Teilbarkeit rationale Werte mit ungeradem Zähler und Nenner. Diese Unterscheidung ist wesentlich.

**Fehlendes Lemma, notwendig und hinreichend.** Für jedes $k\ge1$ und jedes $w\in\mathbb Z_{\ge1}^k$ mit $D>0$ müsste gelten

$$
D\mid B(w)\quad\Longrightarrow\quad w=(2,\ldots,2).
$$

Die Rückrichtung folgt durch Iteration von 1. Eine Bahn durch 1 bleibt unter $U$ dort. Sonst sind alle Faktoren strikt zwischen 3 und 4, also $k\log_2 3<A<2k$. Es genügt, in diesem Bereich Folgen zu behandeln, die keine Wiederholung einer kürzeren Folge sind, denn eine kleinste Periode mit wiederholtem Exponentenmuster hätte wegen der eindeutigen rationalen Lösung für die verschobene Folge schon nach dem kürzeren Block denselben Start.

### Die vorgeschlagene rationale Gegenprobe

Bei Brüchen mit ungeradem Nenner wird am Zähler halbiert. In der Tabelle ist jeweils die letzte Spalte das Ergebnis nach *allen* Halbierungen.

| $x$ | $3x+1$ | $a$ | $p(x)$ | $q(x)$ | nächster Wert |
|---:|---:|---:|---:|---:|---:|
| 19/5 | 62/5 | 1 | 5/62 | 5/57 | 31/5 |
| 31/5 | 98/5 | 1 | 5/98 | 5/93 | 49/5 |
| 49/5 | 152/5 | 3 | 5/152 | 5/147 | 19/5 |

Hier gilt $(S_0,S_1,S_2)=(0,1,2)$, $B=9+6+4=19$, $D=32-27=5$. Tatsächlich $(62/19)(98/31)(152/49)=32$. Die Anteile sind sämtlich kleiner als bei 1, und die korrigierten Faktoren schließen exakt. Das widerlegt den rein größenbasierten algebraischen Ausschluss. **Kein Gegenbeispiel zur ganzzahligen Collatz-Vermutung**, denn $5\nmid19$.

## 4. Was die Prozentidee für längere Zyklen leistet

Für einen Zyklus mit Minimum $m$ und Maximum $M$ ergibt Logarithmieren der Produktformel

$$
0<k\log(1+1/(3M))\le A\log2-k\log3
=\sum_{i=0}^{k-1}\log(1+1/(3x_i))
\le k\log(1+1/(3m))<\frac{k}{3m}.
$$

Hier bezeichnet $\log$ den natürlichen Logarithmus. Die letzte Abschätzung folgt durch Integration von $1/(1+t)<1$ für $t>0$. Die Summe kleiner Beiträge hängt von $k$ ab. Die linke Seite der Gleichung ist $\log(2^A/3^k)$, also ein **relativer** Potenzvergleich. Eine ganzzahlige Differenz von mindestens 1 liefert dafür keine feste positive Lücke. § 6 konstruiert sogar positive logarithmische Lücken gegen 0.

**Nutzbare Schranke.** Die Produktformel beschränkt das Minimum für jedes konkrete Paar mit $2^A>3^k$ durch

$$
3^k<2^A\le(3+1/m)^k,\qquad
m\le\frac{1}{2^{A/k}-3}.
$$

Für festes $k$ genügt schon die kleinste Zweierpotenz über $3^k$, um eine endliche Obergrenze für $m$ zu erhalten. So wird aus der Beobachtung ein Verfahren zum Ausschluss vorgegebener Längen.

**Konkrete Folgerung mit endlicher Rechenkontrolle.** Alle 24.999 ungeraden Starts von 3 bis 49.999 erreichen 1 in höchstens 323 gewöhnlichen Schritten. Ein anderer Zyklus hätte somit $m\ge L=50\,001$. Sei $a_*(k)$ die Bitlänge der ganzen Zahl $3^k$, also der kleinste Exponent mit $2^{a_*}>3^k$. Das Programm prüft ausschließlich mit ganzen Zahlen

$$
2^{a_*(k)} L^k>(3L+1)^k\qquad (1\le k\le305).
$$

Somit hat ein anderer positiver Zyklus **mindestens 306 verschiedene ungerade Zahlen**. Das ist die Reichweite dieser kleinen Rechnung, kein Anspruch auf eine Rekordschranke. Bei $(306,485)$ versagt genau dieser Test. Weder ist damit ein Zyklus gefunden, noch müssen alle Exponentenfolgen mit diesen Summen dieselbe Teilbarkeit haben.

**Nächster Beweisschritt.** Man kann das Wort am kleinsten Wert beginnen lassen. Dann gilt für jede echte Präfixlänge $1\le j<k$ in einer kleinsten Periode

$$
2^{S_j}<2^{S_j}x_j/x_0=\prod_{i<j}(3+1/x_i)\le(3+1/L)^j.
$$

Für die so eingegrenzten Folgen wäre ein Restklassenargument zu suchen, das jeweils eine Primzahlpotenz $p^e\mid D$ mit $p^e\nmid B$ erzwingt. Das würde das fehlende Lemma beweisen. § 6 zeigt dies mit 5 für eine unendliche Familie. Die Schwierigkeit besteht darin, alle zulässigen Anordnungen und unbeschränktes $k$ zu erfassen. Schon $(1,1,3)$ und $(1,2,2)$ haben beide $D=5$, aber $B=19$ bzw. $23$. Die Nähe der Potenzen erfasst nur die Summenparameter.

## 5. Abgleich mit den Projektdaten

### Welche Entfernung wurde gemessen?

[Deutsche Fassung, Z. 280–302](27JanuarCollatzSchrankeDe.TeX#L280-L302) und [englische Fassung, Z. 267–286](27JanuarCollatzSchrankeEn.TeX#L267-L286) definieren die absolute Distanz zum Doppelten. Wir nehmen den Start mit auf und betrachten die ganze Bahn:

$$
d(n)=\min_{t\ge0}|C^t(n)-2n|,\qquad g(n)=d(n)/n.
$$

Das Minimum existiert durch Wohlordnung der nichtnegativen ganzzahligen Abstände, selbst für eine unbeschränkte Bahn. Für einen konkreten Wert $y=C^t(n)$ sind zu unterscheiden

| Maß | Formel für Ziel $2n$ | Bedeutung |
|---|---|---|
| Absolut | $\lvert y-2n\rvert$ | Ganzzahlig, bei Verfehlung mindestens 1 |
| Relativ zum Start | $\lvert y/n-2\rvert$ | Minimum entspricht `growth` in der README |
| Relativ zum Ziel | $\lvert y/(2n)-1\rvert$ | Genau die Hälfte des vorigen Maßes |
| Logarithmisch | $\lvert\log(y/(2n))\rvert$ | Vergleicht Faktoren, kann ober- und unterhalb des Ziels anders ordnen |
| Exakt | $y=2n$ | Alle vier Abstände sind null |

Für die direkte Rückkehr ist das Ziel $n$ und $t>0$. Bei **festem** $n$ kann keine Folge von Fehlversuchen den relativen Abstand zum Start unter $1/n$ drücken. Bei wechselnden Starts fällt diese Mindestauflösung. Eine nahe gerade Zahl $y$ bei $2n$ liefert im nächsten Schritt $y/2$ mit halbem absoluten Fehler zu $n$. Bei ungeradem $y$ entfällt dieser Schluss, etwa bei $n=7,y=13$.

**Warum das Ziel $2n$ sinnvoll ist.** Für ungerade $n$ gilt $d(n)=0$ genau dann, wenn $n$ selbst periodisch ist. Aus $2n$ folgt sofort $n$. Umgekehrt kann der Vorgänger eines ungeraden $n$ im Zyklus nur $2n$ sein. Daher wäre $d(n)>0$ für alle ungeraden $n>1$ bereits äquivalent zum Ausschluss anderer Zyklen. Ein strenger positiver *relativer* Mindestabstand ist viel mehr als nötig. Im bekannten Zyklus gilt $d(1)=d(2)=0$, während $d(4)=4$ ist. Die Richtung $2n\to n$ ist stets möglich, fraglich ist $n\leadsto 2n$.

### Wo die frühere Argumentation ansetzt

- [README, Z. 112–146](README.md#L112-L146) meldet die Unterschreitung vom 13. Februar 2025 und enthält darunter noch die weitergehenden Aussagen aus Version 3.1. Die früheren Texte und Datensätze bleiben unverändert.
- [DE, Z. 91–138](27JanuarCollatzSchrankeDe.TeX#L91-L138) untersucht bereits $1/(3n)\to0$ und behauptet gleichzeitig Wachstum von $d(n)$. [DE, Z. 201–212](27JanuarCollatzSchrankeDe.TeX#L201-L212) erwähnt wechselnde Restklassen. Die vollständige Folge der $a_i$ fehlt in der anschließenden Schlussfolgerung. [DE, Z. 549–565](27JanuarCollatzSchrankeDe.TeX#L549-L565) präzisiert die Normierung auf $n$. Das absolute $d$, die Rate $g$ und der Faktor $y/n$ sind drei verschiedene Größen. Selbst ein positiver Grenzwert würde endlich viele Ausnahmen offenlassen.
- In [DE, Z. 146–197](27JanuarCollatzSchrankeDe.TeX#L146-L197) und [EN, Z. 158–189](27JanuarCollatzSchrankeEn.TeX#L158-L189) fehlen die gewichteten Additionen im Potenzmodell. Selbst im vereinfachten Modell ergibt $3^u2^{-h}=2$ für $h>0$ nur $u/h=(1+1/h)\log2/\log3$. Der dort angegebene Quotient $\log2/(\log3-\log2)$ folgt daraus nicht und beträgt zudem rund $1{,}710$, statt der gedruckten $1{,}261$. Für echte Abschnitte mit $u$ ungeraden Schritten und $h$ Halbierungen gilt $y/n=3^u/2^h+B'/(2^h n)$, wobei die $u$ Gewichte in $B'$ jeweils die bis zur Addition schon ausgeführten Halbierungen zählen (dieselbe Rekursion wie in § 3). Das Verhältnis $u/h$ allein legt den Zielwert nicht fest.

### Was die CSV bestätigt

Die [CSV, Z. 1–29807](filtered_collatz_results.csv) enthält 29.806 verschiedene, ausschließlich ungerade Starts von 3 bis 49.996.683. Direkte Iteration bestätigt in jeder Zeile $2n$, `closest_value` und $d(n)$. Insgesamt 9.341.290 gewöhnliche Schritte bis zur ersten 1, maximal 690 pro Start. Nur 14 nächste Werte liegen unter $2n$, die übrigen darüber.

**Herkunft der Zahl 0,00418.** In 29.788 Zeilen tritt der nächste Wert nach $u=53$, $h=83$ auf. Damit ist $u/h=53/83\approx0{,}639$ und

$$
\frac yn-2=\underbrace{\frac{3^{53}}{2^{83}}-2}_{\approx\,0{,}004180628082172345}
+\frac{B'}{2^{83}n}.
$$

Der positive Zusatz erklärt die Lage oberhalb dieser Zahl in genau dieser Gruppe. Andere Schrittzahlen liefern andere Werte. Die Daten zeigen keine strenge Monotonie. So ist $d(5)=2>d(7)=1$. Auch $d(49\,996\,681)=4\,148\,810$ fällt beim nächsten ungeraden Start auf $d(49\,996\,683)=209\,032$ ([CSV, Z. 2](filtered_collatz_results.csv#L2)).

[DE, Z. 329–378](27JanuarCollatzSchrankeDe.TeX#L329-L378) führt sieben Ausschlüsse auf. Alle sieben stehen in der Datei ([Z. 29793–29799](filtered_collatz_results.csv#L29793-L29799)). Genau diese unterschreiten $g=209/50\,000=0{,}00418$. Das Minimum aller Zeilen liegt bei $2/4617$, mit nächstem Wert 9232 statt 9234. Die übrigen 29.799 Zeilen ergeben folgende Kontrolle.

| Größe nach Ausschluss | Reproduktion, gerundet |
|---|---:|
| Minimum ([Z. 790](filtered_collatz_results.csv#L790)) | $203474/48670143\approx0{,}004180673970898339$ |
| Erstes Quartil / Median / drittes Quartil | 0,004180899015304310 / 0,004181081014697286 / 0,004181546493252649 |
| Mittelwert | 0,004204996649785303 |
| Lineare Regression von $d$ auf $n$ mit Achsenabschnitt | $d\approx0{,}004180622623318672\,n+11{,}7164493194$ |
| $R^2$ / mittlerer absoluter Fehler | 0,999999992306006 / 4,206894888214 |

Das dritte Quartil weicht in der letzten angegebenen Stelle und der absolute Fehler um etwa $4{,}5\cdot10^{-12}$ vom Tabellenwert ab. Für „innerhalb 1 %“ fehlt die Bezugsdefinition. Mit $\lvert d-\widehat d\rvert\le d/100$ ergeben sich 29.742 statt 29.799 Fälle. Die hohe Anpassungsgüte auf der gefilterten Auswahl ist keine Schranke für alle Startwerte.

### Die große Zahl aus der README und die Rolle der Rundung

Sei $N$ die **146-stellige** Eingabe aus [README, Z. 118–128](README.md#L118-L128). Ihr nächster Wert ist exakt der dort gedruckte. Die erste 1 kommt bei $t=3604$.

| $t$ | ungerade Schritte | Halbierungen | $C^t(N)/N$ gerundet |
|---:|---:|---:|---:|
| 136 | 53 | 83 | 2,00418062808217235 |
| 790 | 306 | 484 | 1,99795656635304407 |
| 791 | 306 | 485 | 0,998978283176522037 |

Bei $t=790$ ist der Wert $2\bmod4$, also folgt tatsächlich ein ungerader Wert bei $t=791$. Das ist $U^{306}(N)$. Im selben Lauf sieht man zunächst den alten Faktor und später eine engere Annäherung von unten. Der absolute Abstand $d(N)=2N-C^{790}(N)$ ist

```text
87961133278093377746880238172822006189513574606310445414650967917745311187808987219509261981798846046663195211996137313750180619906703912917412
```

Die Rate $d(N)/N\approx0{,}00204343364695592555$ stimmt auf alle 100 angezeigten signifikanten Stellen mit der README überein. Bereits der exakte Vergleich $50\,000d(N)<209N$ widerlegt die punktweise Schranke. Der relative Rückkehrfehler bei $t=791$ ist $d(N)/(2N)$. Die Unterschreitung ist kein Rundungsartefakt.

Die [ältere README, Commit 2a927f8, Z. 10–14](https://github.com/Clickybunty/Collatz/blob/2a927f8/README.md#L10-L14) erwähnt eine 145-stellige Zahl und gleiche Raten in einer Umgebung von $\pm500\,000$. Die Identität der damals gemeinten Zahl mit $N$ ist dort nicht belegt. Für das später veröffentlichte $N$ lässt sich beides trennen:

- $d(N-2)=d(N)-1$ und $d(N+2)=d(N)-2$. Beide Nachbarn erreichen ihr Minimum ebenfalls bei 790. Alle drei Quotienten erscheinen auf 100 signifikante Stellen gleich.
- Exakte Gleichheit mit $g(N)$ ist für **jeden anderen** Start in diesem Fenster unmöglich. Wegen $\gcd(d(N),N)=19$ hat der gekürzte Bruch Nenner $N/19$. Dieser müsste jeden Start mit gleichem Quotienten teilen. Zwei verschiedene Vielfache dieses Nenners liegen mehr als 500.000 auseinander. Dieses Argument deckt die ganze Umgebung für die Gleichheitsfrage ab. Wie viele Dezimalausgaben dort übereinstimmen, wurde nicht ausgezählt.

Eine Gleitkommazahl mit 53 Bit Genauigkeit kann bei dieser Größenordnung $N$ und $N+2$ nicht mehr trennen. Schon [CSV-Zeile 790](filtered_collatz_results.csv#L790) erreicht während der Bahn 10.642.362.925.876 und überschreitet damit 32 Bit. Die Prüfung verwendet ganze Zahlen beliebiger Länge und rationale Brüche. Die ursprüngliche Implementierung ist nicht überliefert, daher lässt sich ihr kein konkreter Überlauf zuschreiben.

## 6. Beliebig genaue Annäherung mit garantierter Verfehlung

Ein einzelner großer Messwert widerlegt keine Aussage über einen Grenzwert. Dafür folgt hier eine allgemeine Konstruktion. **Dasselbe Muster von Halbierungen** erzeugt eine exakte rationale Rückkehr und bei geeignetem ganzzahligem Start eine beliebig gute relative Annäherung. Der Start wechselt dabei. Die Konstruktion behauptet keine unendliche Folge immer besserer Rückkehrversuche zu einem festen Start.

### Schritt 1. Zweierpotenzen dicht über Dreierpotenzen

Setze $\alpha=\log_2 3$. Diese Zahl ist irrational, denn andernfalls wären positive Potenzen von 2 und 3 gleich. Wir benötigen wachsende $k$ und $A$ mit

$$
k\equiv3\pmod4,\qquad A\equiv1\pmod4,\qquad 0<A-k\alpha\longrightarrow0.
$$

Zum Nachweis sei $\beta=(5-3\alpha)/4\in(0,1)$, da $3^3<2^5$ und $\alpha>1$. Die Bruchteile $\{s\alpha\}$ für positive ganze $s$ kommen $\beta$ beliebig nahe von unten. Hier ist ein kurzer Beweis. Verteile die $Q+1$ Bruchteile von $0,\alpha,\ldots,Q\alpha$ auf $Q$ gleich lange Teilintervalle von $[0,1)$. Zwei liegen im selben Intervall. Für eine positive Indexdifferenz $u$ ist $\{u\alpha\}$ damit entweder $\delta$ oder $1-\delta$ mit $0<\delta<1/Q$. Im zweiten Fall liefert das $\lfloor1/\delta\rfloor$-Fache den positiven Bruchteil $1-\lfloor1/\delta\rfloor\delta<\delta$ (Irrationalität). Mit einem so gewonnenen kleinen positiven Bruchteil $\eta<\beta$ trifft das $(\lceil\beta/\eta\rceil-1)$-Fache das Intervall $[\beta-\eta,\beta)$. Solche Indizes $s$ sind unbeschränkt, da die Annäherung strikt von unten erfolgt. Wähle eine wachsende Teilfolge und setze

$$
k=4s+3,\qquad A=4\lfloor s\alpha\rfloor+5.
$$

Dann ist $A-k\alpha=4(\beta-\{s\alpha\})$. Folglich $2^A/3^k\to1$ von oben. Auch die positive logarithmische Lücke geht gegen 0.

### Schritt 2. Ein unendlicher Spezialfall des Teilbarkeitslemmas

Für $b=A-k\ge1$ benutze das Wort mit $k-1$ Einsen und letztem Exponenten $b+1$. Weil $S_j=j$ für $0\le j<k$, ist die geometrische Summe

$$
B=3^k-2^k,\qquad D=2^A-3^k>0.
$$

Modulo 5 haben 2 und 3 jeweils vierte Potenz 1. Daher $D\equiv2-3^3\equiv0$ und $B\equiv3^3-2^3\equiv4\pmod5$. Ein ganzzahliger Zyklus dieses Musters ist ausgeschlossen. Die Rechnung gilt für **alle** Paare mit den angegebenen Restklassen und $D>0$, insbesondere für das Nutzerbeispiel $(3,5)$.

Rational schließt sich das Wort nach § 3 exakt bei $z=B/D$. Wegen des einzigen Exponenten größer als 1 kann die Periode nicht kürzer sein. Jeder rotierte Zähler $B_i$ ist mindestens $3^{k-1}$. Auf der Folge aus Schritt 1 gilt daher

$$
\min_i\frac{B_i}{D}\ \ge\ \frac{1}{3(2^A/3^k-1)}\ \longrightarrow\ \infty.
$$

Somit können **sämtliche** relativen +1-Beiträge auf einer exakten rationalen Periode gleichzeitig beliebig klein sein. Gerade der Rest modulo 5 trennt diese Beispiele von einer ganzzahligen Lösung.

### Schritt 3. Echte ganzzahlige Bahnen mit demselben Wort

Wähle eine positive ganze Zahl $q$ mit

$$
3^kq\equiv1+2^b\pmod{2^{b+1}},\qquad 2^kq\equiv1\pmod3,\qquad n=2^kq-1>z.
$$

Die erste Bedingung bestimmt eine Klasse, weil $3^k$ ungerade ist. Durch Addition von $2^{b+1}$ an $q$ durchläuft man modulo 3 alle Klassen, danach kann man um Vielfache von $3\cdot2^{b+1}$ vergrößern. Also gibt es beliebig große Lösungen. Der Start $n$ ist ungerade und durch 3 teilbar.

Für $0\le j<k$ gilt $U^j(n)=2^{k-j}3^jq-1$. Tatsächlich liefert $(3x+1)/2$ aus diesem Ausdruck den nächsten mit Index $j+1$, der für $j+1<k$ ungerade ist. Beim letzten Schritt steht nach der ersten Halbierung $3^kq-1$, laut Kongruenz mit genau $b$ weiteren Zweierfaktoren. Also

$$
y=U^k(n)=\frac{3^kq-1}{2^b}=\frac{3^kn+B}{2^A},\qquad
0<1-\frac yn=\frac{D-B/n}{2^A}<1-\frac{3^k}{2^A}\longrightarrow0.
$$

Die linke strikte Ungleichung benutzt $n>B/D$. Der Wert $2y$ kommt unmittelbar vor $y$ unter $C$ vor. Nach dem ersten Schritt liegt die Bahn nie wieder in der Klasse 0 modulo 3, denn $3x+1\equiv1\bmod3$ und Halbieren erhält die Nichtteilbarkeit durch 3. Damit werden weder $n$ noch $2n$ jemals wieder getroffen. Dies sagt nichts darüber, ob später andere Werte wiederholt werden.

Beispiel für $(k,A)=(3,5)$ mit $q=23$ ist $183\to275\to413\to155$ unter $U$. Die rationale Bahn schließt bei $19/5$. Für $(147,233)$ beträgt $1-y/n$ im Programm rund $0{,}00726015$. Das zusätzliche Testpaar $(306,485)$ veranschaulicht dieselbe Konstruktion mit rund $0{,}00102172$ außerhalb der gewählten Modulo-5-Familie.

### Konsequenz für die alte Schranke

Da $0<d(n)/n\le2(1-y/n)$, ist der untere Grenzwert über ungerade Starts null. Für jedes ungerade $n$ liefert bereits $C^2(n)=(3n+1)/2$ die Obergrenze $d(n)\le(n-1)/2$. Bei $n=(4^r-1)/3$, $r\ge2$, ist dies exakt das Minimum. Der erste Sprung liegt um $n+1$ über $2n$, danach folgen ab $C^2(n)$ nur noch kleinere Werte bis 1 und der bekannte Zyklus. Somit

$$
\boxed{\liminf_{\substack{n\to\infty\\n\ {\rm ungerade}}}\frac{d(n)}n=0,\qquad
\limsup_{\substack{n\to\infty\\n\ {\rm ungerade}}}\frac{d(n)}n=\frac12.}
$$

Über alle Startwerte ist der obere Grenzwert bei unserer Konvention sogar 1, da $t=0$ stets $d(n)\le n$ gibt und $n=2^j\ge4$ Gleichheit realisiert. Ein Grenzwert wie in [DE, Z. 520–534](27JanuarCollatzSchrankeDe.TeX#L520-L534) existiert also nicht. Damit scheitert die Methode einer einheitlichen positiven relativen Trennung. Punktweise Teilbarkeit bleibt eine eigenständige Frage.

## 7. Vom Zyklenausschluss zur vollen Vermutung

**Beschränktheit.** Eine beschränkte Bahn in $\mathbb N_+$ hat endlich viele mögliche Werte. Zwei Zeiten müssen denselben Wert haben. Determinismus bewirkt von da an dieselbe Zukunft, also schließliche Periodizität. Umgekehrt ist jede schließlich periodische Bahn einschließlich ihres endlichen Anfangs beschränkt. Eine unbeschränkte Bahn könnte somit keinen Wert wiederholen und müsste jede endliche Menge schließlich verlassen. Einzelne Abstiege wären dabei möglich.

Zusätzlich zum Ausschluss neuer Zyklen wäre daher für jedes $n$ eine Schranke $H(n)$ mit $C^t(n)\le H(n)$ für alle $t\ge0$ zu beweisen. Alternativ reicht ein direkter Abstiegsbeweis $\forall n>1\ \exists t>0:C^t(n)<n$. Starke Induktion ab 1 ergibt dann die volle Vermutung. Umgekehrt impliziert das Erreichen von 1 diesen Abstieg für $n>1$.

[DE, Z. 395–447](27JanuarCollatzSchrankeDe.TeX#L395-L447) vergleicht im Anfang $1<4$, obwohl ein Abstieg unter 1 unmöglich ist. Im ungeraden Fall ist die Zahl der Halbierungen durch $v_2$ festgelegt, etwa $7\to22\to11$ ohne Abstieg unter 7. Der Verweis auf empirisch genügend Schritte liefert die fehlende Existenzaussage nicht. Auch die Halbierung einer geraden Zahl endet zunächst beim ungeraden Anteil, etwa $6\to3$ ([DE, Z. 254–264](27JanuarCollatzSchrankeDe.TeX#L254-L264)). Ein gemeinsames $k$ für alle Starts wie in [DE, Z. 481–489](27JanuarCollatzSchrankeDe.TeX#L481-L489) wäre schon wegen $C^k(2^{k+3})=8$ falsch. Eine allgemeine logarithmische Laufzeitschranke ist hier ebenfalls nicht bewiesen.

**Beweisbarkeit.** Vier verschiedene Aussagen sind auseinanderzuhalten.

1. In diesem Argument fehlt das allgemeine Teilbarkeitslemma.
2. Dass ein Beweis bislang fehlt, beschreibt einen Kenntnisstand.
3. Die konkrete Methode einer positiven einheitlichen Schranke für $g$ ist durch § 6 widerlegt. Daraus folgt keine Grenze für alle Methoden, die das +1 untersuchen.
4. Für den formalisierten Collatz-Satz $P$ würde Unbeweisbarkeit etwa in der Peano-Arithmetik $\mathrm{PA}\nvdash P$ bedeuten. Unabhängigkeit verlangte zusätzlich $\mathrm{PA}\nvdash\neg P$. Dafür wäre ein metamathematischer Nachweis über formale Beweise oder Modelle nötig. Weder die Prozentrechnung noch ein Unentscheidbarkeitsresultat für eine ganze Klasse anderer Iterationsprobleme liefert das.

**Primzahlen.** Als Vergleich kann die Analogie fragen, ob nach jeder endlichen Suche noch größere Kandidaten möglich bleiben. Für Primzahlen gibt es zu jeder endlichen Liste $p_1,\ldots,p_s$ einen Primteiler von $p_1\cdots p_s+1$, der nicht auf der Liste steht, weil der Rest bei jedem gelisteten Teiler 1 ist. Mit der Liste aller Primzahlen bis zu einer Grenze beweist das die Existenz einer größeren. Auch dort kann das +1 relativ winzig und für Teilbarkeit entscheidend sein. Für Collatz bräuchte man eine entsprechende Restaussage über $B$ und $D$. Der Primzahlbeweis liefert weder weitere Zyklen noch deren Ausschluss oder Unbeweisbarkeit.

## 8. Nachrechnen und Quellen

Im Projektstamm mit Python 3.13.6 getestet, ohne Fremdpakete. Die Rechenkontrolle verändert keine Eingabedateien.

```powershell
python pruefe_plus_eins.py
git show 2a927f8:README.md
git ls-tree -r --name-only 5ee6b68
git log 5ee6b68 --name-only --format= | Sort-Object -Unique
```

- [Programm](pruefe_plus_eins.py), `orbit` und `nearest`. Startzeit 0, erster Treffer bei Gleichstand, Stopp bei der ersten 1, Abbruch mit Fehler, falls nach 10.000 Schritten noch keine 1 erreicht ist. Dieser Fall trat nie ein. Für $n\ge3$ kann der anschließende Zyklus die Distanz nicht verbessern. Bei $n\ge4$ liegt selbst 4 höchstens auf Starthöhe, bei 3 schlägt der zuvor erreichte Wert 5 den Wert 4.
- `check_readme` und `check_csv` prüfen die oben genannten Einzelstarts und sämtliche Datenzeilen. Die Quartile interpolieren linear zwischen den sortierten Werten an den nullbasierten Positionen $p(s-1)$ bei Stichprobengröße $s$. Für das Mittel werden die Einzelquotienten auf 24 Nachkommastellen abgerundet. Beide Enden der so erhaltenen Fehlerschranke runden auf dieselben 18 signifikanten Stellen. Regression und Schwellwerttests rechnen exakt.
- `check_word` und `check_examples` prüfen die angegebenen Wörter durch direkte Schritte, einschließlich jeder Halbierung, und vergleichen Produkt und gewichtete Summe. Die drei konstruierten Paare werden jeweils genau $k$ Schritte verfolgt. Die Wahl von $q$ endet bei Erfüllung der Bedingungen in § 6. `check_short_cycles` prüft alle ungeraden Starts von 3 bis 49.999 und danach die Produktgrenze für $k=1,\ldots,306$, bis zum ersten nicht ausgeschlossenen Paar. Keine Suche über beliebig lange Wörter.
- In der von `5ee6b68` erreichbaren Historie sind README, zwei TeX-Quellen mit PDFs und die gefilterte CSV vorhanden. Ein Auswertungsprogramm oder eine vollständige Liste der bis 50 Millionen untersuchten Starts liegt dort nicht vor. Die Auswahl der CSV vor den sieben dokumentierten Ausschlüssen bleibt unbekannt. Die Prüfung reproduziert die gespeicherten Befunde und beansprucht keinen erneuten Gesamtlauf bis 50 Millionen.

### Literatur und Übersetzung der Varianten

- Jeffrey C. Lagarias, [*The 3x+1 Problem: An Overview*, § 1, PDF-S. 1](https://arxiv.org/pdf/2111.02635#page=1), unterscheidet $C$ von $T$ mit eingebauter erster Halbierung. Das $T$ in [DE, Z. 60–69](27JanuarCollatzSchrankeDe.TeX#L60-L69) entspricht dagegen unserem $C$. [PDF-S. 16](https://arxiv.org/pdf/2111.02635#page=16) behandelt die Grenzen einer Übertragung von Unentscheidbarkeit verallgemeinerter Probleme. Überblick zur Einordnung.
- Lorenz Halbeisen und Norbert Hungerbühler, [*Optimal Bounds for the Length of Rational Collatz Cycles*, §§ 1–2, S. 1–3, Gl. (1)–(4), Lemmata 1–2](https://people.math.ethz.ch/~halorenz/publications/pdf/collatz.pdf). Brüche mit ungeradem Nenner, affine Formel und zyklische Verschiebungen. Bei ihnen wird der ungerade Schritt sofort einmal halbiert. Unser $a_i$ entspricht einer 1 gefolgt von $a_i-1$ Nullen. Ihre Wortlänge ist $A$, ihre Anzahl Einsen ist $k$, die gewöhnliche $C$-Länge ist $A+k$. Die dortige Summe $\varphi$ wird damit genau $B$.
- Terence Tao, [*Almost all orbits of the Collatz map attain almost bounded values*, Theorem 1.3 und Remark 1.4, S. 3](https://arxiv.org/pdf/1909.03562#page=3), [§ 1.2, Gl. (1.1) und Theorem 1.6, S. 4](https://arxiv.org/pdf/1909.03562#page=4). Für jede gegen unendlich gehende Funktion $f$ liegt das Bahnminimum für logarithmisch fast alle Starts $N$ unter $f(N)$. Seine Syracuse-Abbildung ist unser $U$. Weder die Konstante 1 als wachsende Schranke noch der Quantor „alle Starts“ ist durch dieses Resultat gedeckt.

**Direkte Antwort.** Das +1 erklärt die einmalige Rückkehr mit einer ungeraden Zahl und beschränkt bei jeder vorgegebenen Länge das mögliche Zyklusminimum. Über alle Längen entscheidet, ob $2^A-3^k$ die geordnete Summe $B$ jemals bei einem anderen positiven Muster als lauter Zweien teilen kann. Für einen vollständigen Collatz-Beweis bleibt außerdem die Beschränktheit jeder Bahn zu zeigen.
