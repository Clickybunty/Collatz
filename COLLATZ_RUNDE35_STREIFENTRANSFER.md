# Verstärkung · Wachsende Reserve an beiden Enden

**Mathematischer Satz.** Für jedes hinreichend große ganzzahlige h gibt es sowohl für A als auch B vollständige primitive Vergleichswörter mit den V7-Kriterien, exaktem Anfang bis mindestens $4h$ und exaktem Rückweg bis mindestens $2h$. Das Fenster beginnt bei $i=5h+1$. Beide Hüllen verwenden nur h Schritte je Seite. Das alte Profil hat einen gemeinsamen Nullweg. Die verankerten Listen liefern genau die Fehlerprojektion eines festen Trennungsbeispiels. D03 gilt sogar mit den V2-Intervallen, und sämtliche V2-Stellengitter sind nichtleer. Die Folgerung betrifft eigenständige lokale D03-Zeugen, keine vollständige globale L2-Kette. Die Länge k und der Anker dürfen mit h wachsen.

Das verstärkt die [erste Konstruktion](COLLATZ_RUNDE35_UEBERDECKUNG.md). Dort war die relative Reserve am Anfang beschränkt. Hier wird die Reserve vor der ersten falschen Tiefe selbst unbeschränkt. Es handelt sich um eine Existenzkonstruktion für falsche Wörter, keine Konstruktion von Zyklen.

## 1. Fünf feste Fenster als verschobene Intervalle

Setze $p=h,\ q=k-h,\ a=x_h/T_h,\ b=x_q/T_q$. In normierten Einheiten $s_j=x_j/T_j$ lauten die beiden V2-Intervalle
$$[a,aB^{j-h}]\quad\text{und}\quad[b/B^{q-j},b],\qquad B=1+1/(3N).$$
Bei genügend großen Abständen bleibt der konstante Schnitt $[a,b]$. Dies gilt, wenn $aB^{j-h}\ge b$ und $b/B^{q-j}\le a$. Die alte obere B-Grenze liegt dann über b, weil $x_h$ exakt ist. Die alte untere liegt bei N und die Mindesthöhe wird unten eigens geprüft.

Die folgende Tabelle benutzt lokal $t_j=T_{i+j}/T_i$, also $t_0=1$, und enthält die Eingangstiefe links sowie die Ausgangstiefe nach den vier Schritten. Die Zahlen L,U bezeichnen Grenzen in der Koordinate des Fensterstarts.

| Vorlage | Kontext | L | U |
|---|---|---:|---:|
|20A|3 (2121) 2|414872|414945|
|20Bplus|3 (2112) 1|101404|101499|
|cost_plain|3 (2121) 2|134728|134853|
|cost_strictlink|4 (2112) 3|451164|451283|
|cost_gaplink|3 (1221) 2|318715|318838|

Für jedes der fünf lokalen Gitter mit erstem Wert x, letztem Wert y und Weite d prüft [streifen_runde35.py](streifen_runde35.py)
$$x-d<t_j(L-1/4)<t_j(L+1/4)\le x,\quad
y\le t_j(U-1/4)<t_j(U+1/4)<y+d.$$
Außerdem ist $3072t_j$ durch d teilbar. Damit genügen
$$|aT_i-(L+3072z)|<1/4,\qquad |bT_i-(U+3072z)|<1/4$$
für dieselbe ganze Zahl z. Alle fünf Zustandslisten verschieben sich dann um $3072zt_j$. Die zwei Transportgleichheiten und sämtliche Fehler bleiben erhalten. Die Teilbilanzdifferenz bleibt wegen $D^*=-\sum e_j$ ebenfalls erhalten. Für die drei Kostenvorlagen verschieben sich F und die randkorrigierte Kapazität um dieselbe Konstante. Die getrennten Summenschnitte bleiben deshalb bestehen.

## 2. Der exakte Anfang und die Phase des unteren Randes

Für $j\le h$ setze $S_j=\lfloor j\log_2 3\rfloor$. Danach folgen h Blöcke 112. Dieses gesamte Präfix bis $4h$ wird exakt gehalten. Alle inneren homogenen Faktoren sind größer eins. Während der h Blöcke wächst T je Block um $27/16$. Der zusätzliche normierte Anstieg zwischen h und $4h$ ist kleiner als
$$\frac13(1+2/3+4/9)\frac{27}{11}<2.$$
Hier ist $T_h\ge1$ benutzt. Auch der letzte Anstieg vor dem Blockbeginn darf mit dem ersten zusammenlaufen. Insgesamt entstehen höchstens drei Einsen in Folge.

Für $i=5h+1$ setze $s=S_i=\lfloor i\log_2 3\rfloor-2$. Dann $4<T_i<8$. Zwischen $4h$ und $i-1$ stehen h Tiefen aus 2 und 3. Die Zahl der Dreien ist $s-S_{4h}-a_{i-1}-2h$. Ihr Quotient durch h strebt gegen $4\log_2 3-6\in(0,1)$, also ist die Wahl möglich. Der Schritt $i-1$ hat die Eingangstiefe der Vorlage. Alle diese Schritte verringern T bis zur gewünschten Fensterlage. Die fünf Tiefen ab i werden gemäß Tabelle gesetzt.

Wähle die eindeutige ungerade Präfixklasse modulo $2^{S_{4h}+1}$ und zusätzlich $N\equiv1\bmod3^{2h+1}$. Die zulässigen Anker sind eine Progression der Weite $Q=2^{S_{4h}+1}3^{2h+1}$. Bei N-Erhöhung um Q ändert sich $aT_i$ um $3^i Q/2^s$. Der Zähler ist nach Kürzung eine reine Dreierpotenz und der Nenner $2^{s-S_{4h}-1}$. Modulo $3072=3\cdot2^{10}$ ergibt sich eine verschobene äquidistante Menge der Weite
$$3/2^{s-S_{4h}-1}.$$
Die Weite fällt gegen null. Eine Restphase innerhalb 1/4 des vorgegebenen L ist damit erzwingbar. Unter Erhaltung dieser Phase bleiben beliebig große N. Der ganzzahlige Verschiebungsparameter z ist jetzt für das gewählte N fest. Die Programme kontrollieren den konkreten CRT-Schritt bei h=256,1024,5000. Der Beweis verwendet nur das Anwachsen des Exponenten.

## 3. Oberer Rand und Suffix

Schließe mit $H=2h$ Zweien. Die Rückwärtswerte $1+(4/3)^j(N-1)$ sind für $1\le j\le2h$ ungerade, dreierfrei und größer N. Alle geforderten Randwerte können paarweise verschieden gewählt werden. Je zwei affine Randformen haben verschiedene Steigungen $3^j/2^{S_j}$ bzw. $(4/3)^\ell$, außer dem gemeinsamen N am Periodenschnitt. Entferne die endlich vielen kollidierenden Anker. Diese endliche Ausnahmebehandlung ändert die Phase nicht.

Bei $\rho=2^A/3^k$ gilt $b=\rho[N-1+(3/4)^h]$. Setze $k=i+5+3m+816+128+H$ und $A=\lceil k\log_2 3\rceil$. Das offene Zielintervall für $\rho$ mit Mittelpunkt
$$(U+3072z)/(T_i[N-1+(3/4)^h])$$
und Radius $1/(4T_i[N-1+(3/4)^h])$ liegt für hinreichend großes N bei festem h in $(1,1.02)$. Denn $a\ge N$, $a-N\le h/3$ und $U-L>1$. Die Dichtheit der irrationalen Rotation um $3\log_2 3$ liefert für dieses **feste** positive Intervall beliebig große m. Der Nenner des Ziels wird nicht nachträglich verändert. Damit gelten die beiden Phasenbedingungen und $8<b-a<32$. Auch $\rho<B^k$ gilt schließlich.

## 4. Kontrollierte Breite über den gesamten Mittelteil

Für $4h\le j\le k-2h$ betragen beide Abstände zu den Verankerungen mindestens h. Aus $a\ge N$ und Bernoulli folgt $aB^h\ge a+h/3>b$ für hinreichend großes h. Der Schnitt ist genau $[a,b]$ in normierter Höhe. Von $4h$ bis i ist T mindestens $T_i$. Die fünf folgenden Faktoren einschließlich Folgestelle erfüllen nach der endlichen Tabelle
$$\min_{0\le j\le5}t_j(U-L-1/2)>50.$$
Damit ist die reale Breite an jeder dieser Stellen größer als 50. Auch die Mindesthöhe ist unwirksam, da $T_i>4$ und das kleinste vorkommende $t_j$ mindestens $243/512$ ist.

Nach dem Fenster setze die freien 112/121- und 223/232-Blöcke sowie die 34 Korrekturblöcke und 128 Dreier aus [Abschnitten 4 und 5 der ersten Konstruktion](COLLATZ_RUNDE35_UEBERDECKUNG.md) ein. Für die Zahl v der sinkenden Blöcke verwende
$$3v+d=A-S_{i+5}-4m-34\cdot36-384-2H,\quad d\in\{0,1,2\}.$$
Wieder ist $v/m\to\log_2 3-4/3$. Die steigende Phase bleibt mindestens auf ihrer Anfangshöhe. Der Endwert der fallenden Phase ist $\rho^{-1}(4/3)^H 2^{384+d}3^{-128}(8/9)^{408}$. Er übertrifft für große h jede feste Fensterschwelle. Die Korrekturpaare fallen intern höchstens um den Faktor 3/4. Die anschließende reine Abstiegsstrecke bleibt bis einschließlich $k-2h$ mindestens bei $\rho^{-1}(4/3)^{2h}$. Die Breite bleibt damit im Mittelteil größer als 50. Die Lage darf am Ende des Korrekturteils von der gewählten Restkorrektur abhängen, die Grenzen gelten für alle Varianten. Der Korrekturtest modulo 35 und das Wiederholungsargument gelten mit fester Außenlänge $i+5+944+H$ statt der alten Außenlänge. Die längste Einsenphase bleibt höchstens drei, auch an der Naht nach dem Fenster.

**Stellengitter.** Für j im Mittelteil mit Folgestelle noch im Mittelteil ist die Breite $T_j(b-a)=2^{a_j}T_{j+1}(b-a)/3>6\cdot2^{a_j}$. Somit passt die kombinierte Dreier- und Zweierklasse hinein. Am letzten Mittelindex ist die Breite wegen des hohen Zweierblocks selbst größer als die dortige Weite 24. Vor $4h$ kann der exakte Präfix benutzt werden. Er bleibt nach h wegen des zusätzlichen normierten Anstiegs unter 2 im rückwärtigen oberen Budget, die hintere Untergrenze ist für großes m kleiner als a. Ab $k-2h$ passen die exakten Suffixwerte bis q durch Rückwärtsrechnung in die hintere Hülle. Für $0\le\ell\le2h$ gilt exakt $s_{k-\ell}=\rho[N-1+(3/4)^\ell]$. Diese Werte liegen zwischen $\rho(N-1)>b-2>a$ und $\rho N$. Bis q liegen sie höchstens bei b, danach mindestens bei b. Die vordere Obergrenze übertrifft selbst $\rho N$ für genügend großes m bei festem N und h. Die alte B-Hülle ist jeweils mit erfüllt.

**D03.** Vor dem Mittelteil benutze den exakten Anfang. Er endet mit einer Zwei. Im Mittelteil wähle für eine maximale Anstiegsphase der Länge l den kleinsten Vertreter $x\ge aT_j$ mit $x+1\equiv2^{l+1}\bmod2^{l+2}$. Es gilt $x+1-aT_j<33$, denn $l\le3$. Der Anfang und das Ende $(3/2)^l(x+1)-1$ liegen im Streifen, da die Anfangsbreite größer als 50 ist und die Endbreite mit $(3/2)^l$ wächst. Es gibt keine Einsen im letzten Zweierblock. Damit gilt auch die verschärfte D03-Bedingung. Die hohen Bereiche unmittelbar nach $4h$ sowie nahe dem Gipfel rechts erlauben zwei verschiedene exakte Kantenbelegungen in derselben Box, da dort die Breite unbeschränkt wächst und die Zweierweiten beschränkt sind. Wähle die beiden Startvertreter nahe der unteren Grenze, damit der normierte Zuwachs noch hineinpasst.

## 5. Reichweite und Gegenprüfung

V1 greift für genügend großes h im alten Fenster. Im neuen Profil gelten dagegen exakt die tabellierten Gitterverschiebungen. Der kontrollierte Transfer betrifft damit alle fünf lokalen Ergebnisse, auch die diskrete Null-Lücke bei zugleich überlebenden lokalen Vorzeichen. Es wird keine globale nichtnegative Kette mittransportiert. Die konkrete Kapazität des Gesamtwortes und die globale Zuordnung sind getrennte Fragen.

Anders als die ersten numerischen Wörter erzwingen diese Familien keine feste erste Fehlposition hinter h. Ein falscher Schritt muss spätestens im oder vor dem Konfliktfenster auftreten, aber die ersten $4h$ sind korrekt. Die Konstruktion braucht sehr große N und anschließend noch freie k. Sie erfasst weder beliebige gegebene N noch alle Wörter. Insbesondere beweist sie keine Möglichkeit eines Zusatzzyklus. Die Lean-Sätze commonStrip, stripStable und distinctSlope sichern algebraische Kerne. Der gesamte Existenzbeweis einschließlich der Dichtheits- und Wiederholungsargumente ist mathematisch, nicht vollständig in Lean formalisiert.
