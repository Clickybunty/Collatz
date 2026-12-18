# P1 · Kleinere Einmündungen und eine Sperre für feste Tiefen

## Äquivalenz A

Für ungerades $n>1$ bezeichne J(n) die Existenz eines ungeraden $0<z<n$ und zweier Indizes $i,b\ge0$ mit $U^b z=U^i n$. [joinIff](formal/lean/CollatzFormal/Inverse42.lean) zeigt $\mathrm{full}\iff\forall n>1$ ungerade, J(n). Bei voller Rückkehr wähle z=1 und b=0. In der starken Induktion wird ein gerades n halbiert. Beim ungeraden n reicht die Induktionshypothese für z, weil Erreichbarkeit entlang beider Wege äquivalent ist. Erreicht der Weg eine unabhängig abgesicherte Menge, ersetzt deren Rückkehrbeweis den Größenvergleich. Ohne eine solche Absicherung darf ein äußerer Resttreffer nicht als Induktionsbasis dienen.

## Hauptsatz A · Kein festes Fenster genügt

[Barrier42.noShortJoin und unbounded](formal/lean/CollatzFormal/Barrier42.lean) zeigen für alle $I,R,L\ge0$ die Existenz eines ungeraden $n>L$ mit
$$\forall i\le I\ \forall b\le i+R\ \forall z<n\text{ ungerade},\quad U^b z\ne U^i n.$$
Es gibt keine Schranke für die einzelnen Halbierungstiefen im Satz. Er sperrt auch sämtliche Verfahren mit endlich vielen festen Paaren (i,b), beliebigen Modulen und beliebiger Wahl der Tiefen. Die Reihenfolge der Quantoren ist entscheidend. Verschiedene Fenster dürfen verschiedene Gegenzeugen besitzen.

**Stärkere punktweise Fassung.** Beginnt n mit i Tiefen eins und gilt $3^{\max(b-i,0)}\mid n$, dann ist jeder ungerade Start z mit $U^b z=U^i n$ mindestens n. Es folgen die Beweisschritte.

1. Gegeben $v(x)=1$, eine ungerade Quelle y, $v(y)=a$, $m\ge1$ und $mU(x)\le U(y)<m(U(x)+1)$. Dann gilt $dx\le y<d(x+1)$ mit $d=2^{a-1}m$. Das folgt durch Einsetzen beider Gleichungen. Unten bleibt nach Multiplikation der nichtnegative Zusatz $d-1$. Dies ist bandStep.
2. Beginne beim gemeinsamen Wert mit m=1 und trage das Band rückwärts, solange beide Wege reichen. Sind zuerst die Schritte ab z verbraucht, liegt z mindestens beim verbleibenden Wert der steigenden Einserbahn und damit mindestens bei n.
3. Andernfalls bleiben $r=b-i>0$ Schritte ab z und $mn\le U^r z<m(n+1)$. Setze K=mn. Gleichheit links ist unmöglich, weil $3^r\mid K$, ein U-Bild aber dreierfrei ist. Es gilt $K<U^r z$ und $nU^r z<(n+1)K$.
4. Bei einem Rückschritt mit Tiefe a ersetze K durch $K'=2^aK/3$. Die Restteilbarkeit nimmt um eine Stufe ab. Aus dem ganzzahligen Abstand mindestens eins folgt $K'<y$, weil $2^a-1>0$. Auch $ny<(n+1)K'$ bleibt erhalten. Am Ende ist $K_{\rm end}<z$ und $nz<(n+1)K_{\rm end}$. Damit $n<K_{\rm end}<z$. Dies ist excess.
5. Erzwinge $2^{I+1}\mid n+1$ und $3^R\mid n$. Die erste Bedingung liefert durch $2(Ux+1)=3(x+1)$ mindestens I Einser. Die beiden Bedingungen sind teilerfremd. Lean wählt $n=2^{hk}-1$ mit $2^h\equiv1\bmod3^R$ und hinreichend großem k.

**Quantitative Folge B.** Für $I=R=r\ge1$ erfüllt der kleinste positive CRT-Vertreter $3^r\le n<2\cdot6^r$. Jedes Zeugnis benötigt $\max(i,b)>r>\log_6(n/2)$ oder, genauer, $i>r$ oder $b>i+r$. Die Vertreter wachsen unbeschränkt. Ein Beispiel für r=6 ist 16767. Das widerlegt auch gleichmäßig sublogarithmische Suchfenster. Eine logarithmische Obergrenze mit größerem Faktor ist dadurch nicht bewiesen oder widerlegt.

## Erweiterung B · Auch auf einer ungeraden Progression

Sei P eine feste unendliche Progression ungerader positiver Zahlen. Für jede feste Schranke D gibt es beliebig große $x\in P$, für die kein kleineres $z\in P$ mit $i,b\le D$ einmündet. Der Zusatz **in P** ist wesentlich. Auf $n\equiv2\bmod3$ gibt es sofort einen kleineren Vorgänger, der die Klasse verlassen kann.

**Schritt 1.** Für beliebig große Fenster I,R konstruiere den obigen Sperrstart n und einen Punkt $x\in P$ mit $U^d x=U n$ und $x\le Cn$, wobei d,C nur von P abhängen. Schreibe den Modul als $2^s3^e q$ mit $\gcd(q,6)=1$. Wähle einen festen positiven Vertreter a und dessen erste s U-Tiefen u mit Summe A und Offset B, also $2^A U^s a=3^s a+B$. Für großes I,R ist $y=U n=(3n+1)/2$ modulo $3^{e+s+1}$ gleich $1/2$. Wähle einen festen positiven ungeraden Exponenten v mit
$$2^v y\equiv3U^s a+1\pmod{3^{e+s+1}}.$$
Das geht, weil $4$ die Einheiten kongruent eins modulo 3 durchläuft, wie aus $v_3(4^j-1)=1+v_3(j)$ folgt. Setze $w=(2^v y-1)/3$ und $x=(2^Aw-B)/3^s$. Dann ist x für große n positiv ganz, $x\equiv a\bmod3^e$ und wegen $A\ge s$ auch $x\equiv a\bmod2^s$. Beide w und $U^s a$ sind ungerade, also gilt die binäre Kongruenz sogar modulo $2^{A+1}$. Die verbleibende Bedingung modulo q ist eine invertierbare affine Kongruenz für n, mit Steigung $2^{A+v-1}/3^s$ im Restklassenring. Sie ist mit beiden Sperrbedingungen per CRT verträglich. Somit gilt $d=s+1$ nach maskIff und $x\le Cn$ mit C unabhängig vom Fenster. Ein endlicher Anfang der Progression kann ausgelassen werden.

**Schritt 2.** Angenommen, jedes genügend große x in P hätte einen solchen kleineren Nachbarn in P. Bilde für eine später festgelegte Zahl L eine strikt fallende Kette $x_0=x,\ldots,x_L$. Nach j Reduktionen gilt $U^{p_j}x_j=U^{q_j}n$ mit $p_j\le d+jD$, $q_j\le1+jD$, durch Addieren der beiden Einmündungszeiten. Auch $U^t x_j$ für $0\le t\le D$ mündet mit Zeiten $p_j,q_j+t$ ein. Wähle $I\ge1+(L+1)D$ und $R\ge d+LD$. Der Sperrsatz gibt für alle diese Werte die Untergrenze n. Insbesondere bleibt die Kette oberhalb der angenommenen Schwelle, sodass jeder nächste Schritt existiert.

**Schritt 3.** Aus $x_j\le Cn$ und $U^t x_j\ge n$ folgt für $t\le D$ die Tiefensummenbeschränkung $2^{A_t}\le4^D C$ durch Multiplikation von $3z+1\le4z$. Es gibt nur endlich viele Wortpaare, unabhängig von L und n. Jede Reduktion ist eine feste affine Abbildung. Für genügend große n fallen alle Steigungen über eins weg. Die Steigungen unter eins verkleinern gleichmäßig um einen Faktor höchstens $\rho<1$ nach Aufnahme der endlich vielen Konstanten. Solche Schritte gibt es höchstens so oft, wie $C\rho^j\ge1$ gilt. Fehlen sie, ist diese Anzahl null.

**Schritt 4.** Bei Steigung eins stimmen beide Wortlängen und beide Tiefensummen überein, durch Primzerlegung. Benachbarte Punkte haben dasselbe Bild nach D U-Schritten. Ein ganzer Block solcher Schritte hat also ein einziges D-Bild. Für dieses Bild liefert jedes der endlich vielen möglichen D-Wörter höchstens einen Start. Der Block ist gleichmäßig kurz. Zusammen ergibt sich eine Schranke für L allein aus C und D. Wähle L größer und erst dann I,R und n. Widerspruch.

Dies ist eine methodische Grenze für interne Induktion nach Größe mit beschränkten U-Zeiten. Sie schließt weder variable Zeiten noch andere Ränge noch vollständige Progressionsbeweise über unabhängige Hilfssätze aus. Die Erweiterung auf Progressionen ist ein Papierbeweis, der allgemeine Sperrsatz ist formalisiert.
