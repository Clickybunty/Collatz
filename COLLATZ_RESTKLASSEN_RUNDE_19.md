# Runde 19 · Längere erzwungene Wege

Die Extrema N und M sind ungerade. Schreibe $\delta=M-2N$. Die drei folgenden Zusatzannahmen werden getrennt benutzt.

| Bereich | Annahme | Konsequenz |
|---|---|---|
| Weiter | $27M+37<64N$ | $M\equiv161\bmod256$, $N\equiv199\bmod324$ |
| Eng | $4M<9N+5$ | $N\equiv61435\bmod82944$, $M\equiv3233\bmod20736$, $\delta\equiv4779\bmod20736$ |
| Innerer Bereich | $243M+557<512N$ | $\delta\equiv336555\bmod497664$, $N\ge3145517$ |

**BEDINGT BEWIESEN.** Die zweite und dritte Zeile sind vollständig [formal verifiziert](formal/lean/CollatzFormal/Longer.lean). In der ersten Zeile sind die verwendeten Weggleichungen formal verifiziert und die Reduktionen unten mathematisch ausgeführt. Innen impliziert eng. Eng impliziert die weitere Annahme nach `lowOfTight` aus Runde 18. Die Implikationen gelten hier unter den Zyklusannahmen.

## 1. Regelsystem

Aus $2^{a_i}N\le3M+1$ sind im weiteren Bereich nur 1 und 2 möglich. Vier strikte Tests genügen, jeweils unter dieser Binärannahme.

| Stelle x | Bedingung | Zwingender Schritt |
|---|---|---|
| Ausgang | $3x+1>2M$ | 2 |
| Ausgang | $3x+1<4N$ | 1 |
| Eingang | $2x<3N+1$ | 2 |
| Eingang | $4x>3M+1$ | 1 |

Bei Gleichheit bleibt die jeweils berührte Extremstelle zulässig. Die Tests beruhen auf den Intervallgrenzen der konkreten Kanten. Für größere Alphabete muss ein Eingangsexponent b die Bedingungen $3N+1\le2^b x\le3M+1$, $2^bx\equiv1\bmod3$, $2^bx\not\equiv1\bmod9$ erfüllen. Beim Ausgang muss $(3x+1)/M\le2^b\le(3x+1)/N$ gelten und der Quotient ungerade sein. Diese Tests gelten ohne Höhenbeschränkung.

Für einen erzwungenen Vorwärtsblock mit Länge l, Summe H und Zähler Q gilt $3^lx+Q\equiv2^H\bmod 2^{H+1}$. Das bestimmt x eindeutig modulo $2^{H+1}$. Ein erzwungener Vorgängerblock mit Summe L, Länge s und Zähler R liefert $2^Lx\equiv R\bmod3^s$. Der älteste Vorgänger muss zusätzlich dreierfrei sein. Die Module beider Richtungen sind teilerfremd. Eine neue Stelle verschärft das System nur, wenn sie nicht bereits enthalten ist. Bei zeitlicher Überlappung sind die gemeinsamen Indizes zu identifizieren.

## 2. Vorwärtsrechnungen

Setze $u_j=U^j(N)$ und $v_j=U^j(M)$. Im weiteren Bereich erzwingt die obere Grenze zuerst zwei Abstiege ab M. Der dritte Schritt muss wegen $27M+37<64N$ steigen und der vierte wieder fallen, weil $3v_3+1>2M$. Damit
$$
v_1=(3M+1)/4,\quad v_2=(9M+7)/16,\quad
v_3=(27M+37)/32,\quad v_4=(81M+143)/128 .
$$
Ungeradheit von $v_4$ gibt $81M\equiv-15\bmod256$. Weiter gelten im selben Bereich `terminalClass` und `lowerSource` aus Runde 18. Somit $N\equiv3\bmod4$, $128N\equiv119\bmod81$ und $N\equiv199\bmod324$. Dies erweitert die Methode auch auf $4M\ge9N+5$ bei weiterhin $27M+37<64N$.

Im engen Bereich ist $N\ge19963$ aus Runde 18. Die Ausgänge ab N sind 1,2,1,2,1,2. Der erste folgt aus Minimalität, der zweite aus $4M<9N+5$. Danach lauten die Werte
$$
u_2=(9N+5)/8,\quad u_3=(27N+23)/16,\quad
u_4=(81N+85)/64,\quad u_5=(243N+319)/128,\quad
u_6=(729N+1085)/512.
$$
Konkret liegen $3u_2+1$ und $3u_4+1$ unter $4N$ wegen $5N>23$ und $13N>319$. Für $u_3,u_5$ liegt $3u_j+1$ über $2M$ nach der engen Annahme. Der letzte ungerade Quotient erzwingt $729N\equiv-573\bmod1024$.

Die vierten Vorgänger l von N und d von M erfüllen nach [Runde 18](COLLATZ_SYNERGIEN_RUNDE_18.md)
$$
128N=81l+119,\qquad64M=81d+119 .
$$
Die Kombination mit den Vorwärtsklassen liefert Zeile zwei durch den chinesischen Restsatz. Zur direkten Prüfung genügen Einsetzen der angegebenen Reste und $82944=81\cdot1024$, $20736=81\cdot256$. Die neue N-Klasse reduziert sich auf $1819\bmod2592$, die Differenz auf $4779\bmod5184$. Von den alten Hebungen bleiben für N eine von 32 und für die Differenz eine von vier übrig.

## 3. Dieselbe Grenze in beiden Zeitrichtungen

Im engen Bereich entscheidet der Ausdruck
$$
R=243M+557-512N=128(3v_4+1-4N)=81(3M+1-4l)
$$
gleichzeitig über zwei Tests. Außerdem $R=384(v_4-y)=324(v_1-l)$ mit $y=(4N-1)/3$. Da alle verglichenen Zustände ungerade sind, ist $R$ durch $\operatorname{kgV}(768,648)=20736$ teilbar. Bei $R=0$ wäre $v_4=y$ und $v_5=N$. Da $v_1,\dots,v_4>N$ nach den Formeln und J06, beträgt der Weg dann genau fünf Schritte. Gleichheit ist durch das Gitter allein nicht ausgeschlossen.

Für $R<0$ muss $v_4$ steigen und l einen Anstieg als Eingang besitzen. Der fünfte Vorgänger von M steigt ebenfalls zu d, denn $4d>3M+1$ folgt aus $13M>557$. Für die beiden fünften Vorgänger a und b folgt
$$
256N=243a+319,\qquad128M=243b+319.
$$
Damit $243\mid\delta$. Nach dem Anstieg von $v_4$ ist $v_5=(243M+557)/256$ und $3v_5+1>2M$, also $v_6=(729M+1927)/1024$. Insbesondere
$$
1024(v_6-u_6)=243(3\delta-1).
$$
Die linke Seite ist durch 2048 teilbar. Mit $243\mid\delta$ ergibt sich $\delta\equiv336555\bmod497664$ mit $497664=243\cdot2048$. Die innere Annahme ist $243\delta+557<26N$, woraus $N\ge3145517$ folgt. Der Grenzfall $R>0$ kehrt keine der beiden Implikationen automatisch um.

**MATHEMATISCH BEWIESEN als weitere Folgerung.** Dieselben vier Gleichungen ergeben einzeln $N\equiv227323\bmod248832$ und $M\equiv293537\bmod497664$. Einsetzen prüft jeweils die Zweier- und Dreierklasse, deren Produkt das angegebene Modul ist. Daher $N\ge227323+12\cdot248832=3213307$. Diese letzte Aufrundung ist nicht Teil von `innerClass`.

## 4. Verträglichkeit und Ausschlusskraft

Die inneren Klassen widersprechen den äußeren nicht. Selbst die Größenbedingungen und die verbesserte Lücke sind auf Ebene dieser Kongruenzen gemeinsam möglich. Wähle symbolisch $N=227323+248832t$ und $\delta=336555+497664j$ für nichtnegative ganze Parameter. Dann hat $M=2N+\delta$ die angegebene innere Klasse. Für hinreichend großes t kann man $\delta$ in das offene Intervall
$$
336555cN<\delta<(26N-557)/243
$$
legen, da $336555c\le1/J<1/64<26/243$ und die Intervalllänge schließlich über 497664 liegt. Dies ist eine Aussage über projizierte Daten. Ein konsistentes vollständiges Wort ist damit nicht konstruiert. Die hergeleiteten Ausschlüsse betreffen alle Längen und erfordern keine Suche.
