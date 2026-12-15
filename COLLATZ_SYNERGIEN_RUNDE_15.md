# Runde 15 · Synergien, Spannweite und gemeinsame Erfüllbarkeit

[Prüfung R06–R09](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md) · [Nennertests S01–S04](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_15.md)

In R sei $X=M-N$, $q=D/\gcd(D,B)$ und $z_i=qx_i$. In Z gilt $q=1$. Alle Längen beziehen sich auf ungerade Schritte, alle Logarithmen ohne Basisangabe sind natürlich. Es gibt keine Rechengrenze für N oder k.

## S05 · Gemeinsamer Teiler, Spannweite und tatsächliche Übergänge

**BEWIESEN in R.** Setze $T=\gcd_{i<j}|z_i-z_j|$ aus P10. Für
$$
 l=1+\lfloor\log_3(qX/T)\rfloor
$$
sind alle k rückwärts endenden Fenster verschieden. Insbesondere
$$
 qX\ge (T/3)k^{1/\theta(\rho)}
$$
mit den Funktionen aus R06. Schreibe $n_a$ für die Häufigkeit des Exponenten a und $n_{ab}$ für die seiner unmittelbaren Folge $(a,b)$. Setze
$$
 H_0=\sum_a(n_a/k)\ln(k/n_a),\qquad
 H_1=\sum_{a,b}(n_{ab}/k)\ln(n_a/n_{ab}),
$$
wobei nur positive Häufigkeiten summiert werden. Dann gilt zusätzlich
$$
 \ln k\le H_0+(l-1)H_1,\qquad
 qX\ge T\exp((\ln k-H_0)\ln3/H_1)\quad(H_1>0).
$$

**Beweis.** Bei identischer Vergangenheit der Länge l gilt $2^H\Delta z_{\rm Ende}=3^l\Delta z_{\rm Anfang}$. Division beider Differenzen durch T ergibt ganze Zahlen, also $3^lT\mid\Delta z_{\rm Ende}$. Dies benutzt keine Teilerfremdheit von T und 3. Nach Definition von l ist das unmöglich. Die AM–GM-Rechnung aus R06 gilt jetzt mit T statt 2.

Gewichte ein Fenster in Vorwärtsleserichtung am Anfang mit $n_a/k$, danach pro Übergang mit $n_{ab}/n_a$. Jede Zeilensumme ist 1, auch am Periodenrand. Alle Wörter zusammen haben Gewicht 1, die k verschiedenen tatsächlichen Fenster höchstens 1. Ihre Gewichte sind positiv. Jede Position liest einmal das ganze zyklische Wort, jede innere Nachbarschaft einmal alle zyklischen Paare. Das geometrische Mittel ist folglich $\exp(-H_0-(l-1)H_1)$. AM–GM und $l-1\le\log_3(qX/T)$ geben beide Grenzen.

**Vergleich mit R06.** Es gilt $H_1\le H_0<\ln F(\rho)$. Denn für positive Gewichte $p_b$ mit Summe 1 und Vergleichsgewichte $w_b$ mit Summe höchstens 1 auf demselben Träger folgt $\sum p_b\ln(w_b/p_b)\le\sum(w_b-p_b)\le0$ aus $\ln t\le t-1$. Wende das pro besetzter Zeile auf $p_b=n_{ab}/n_a$, $w_b=n_b/k$ an und summiere mit $n_a/k$. Die Spaltensummen sind $n_b$. Für die zweite Ungleichung verwende $p_a=n_a/k$ und die geometrischen Gewichte aus R06 mit $t=(\rho-1)/\rho$. Auf dem endlichen Träger fehlt positive Masse, daher ist die zweite Ungleichung strikt. Die diskrete Fenstergrenze wird so verfeinert. Die gerundete Mindestlänge muss sich dadurch nicht ändern.

**Gegenprüfung.** Bei $H_1=0$ erzwingt die erste logarithmische Grenze $H_0\ge\ln k$. Wegen $H_0=\ln k-\sum(n_a/k)\ln n_a$ kommt dann jeder Buchstabe nur einmal vor. In Z ist dies nach Q01 unmöglich. Die Werte hängen vom Wort ab. Eine feste Verbesserung des asymptotischen Exponenten für alle Alphabete ist damit nicht bewiesen. Die Rechnung ist eine endliche Gewichtsidentität, keine Annahme über typische Übergänge.

**Ausschluss vor der Teilbarkeitsprüfung.** Bei mindestens einer Eins im Wort ist $T\ge2$ wie allgemein aus der Parität. Aus 00 hat jede Rotation mit $W=\max(S_i-i\rho)-\min(S_i-i\rho)$ Präfixsummen höchstens $j\rho+W$. Daher
$$
 M\le 2^W3^{k-1}D^{-1}\sum_{j<k}(2^A/3^k)^{j/k}
 <2^W k2^A/(3D).
$$
Die Schranke gilt auch ohne Eins. Ist die rechte Seite höchstens $2\exp((\ln k-H_0)\ln3/H_1)$, ist $q=1$ bei $H_1>0$ ausgeschlossen, weil $X<M$. Dieser Test benötigt nur Wortdaten. Es wird keine vollständige Abdeckung durch ihn behauptet.

## S06 · Örtliche Fassung an einer gemeinsamen Schwelle

**BEWIESEN in R mit $N>1$.** Seien I mindestens zwei beliebige Zeitstellen, $X_I$ ihre Spannweite und $l_I=1+\lfloor\log_3(qX_I/T)\rfloor$. Bezeichne $\rho_I$ die mittlere Exponentenhöhe über die $|I|$ direkt vor diesen Stellen endenden Fenster der Länge $l_I$, mit Mehrfachzählung. Dann
$$
 |I|\le F(\rho_I)^{l_I},\qquad F(1):=1.
$$
Für die $c_h\ge2$ aufwärts querenden Starts am Schnitt $y_h<y_{h+1}$ folgt
$$
 \frac{T}{3q}\,c_h^{1/\theta(\rho_I)}
 \le X_I\le y_h-\frac{2y_{h+1}-1}{3}.
$$

**Beweis.** Die Differenzrechnung von S05 gilt für dieselben Stellen mit ihrer kleineren Spanne. Somit sind die gewählten Fenster verschieden. AM–GM wie in R06 benutzt jetzt die tatsächliche Summe ihrer Exponenten. Bei $\rho_I=1$ wären sämtliche Fenster reine Einsen, was bei zwei verschiedenen Stellen unmöglich ist. Die obere Grenze folgt aus $x\le y_h$ und $(3x+1)/2\ge y_{h+1}$. Die untere entsteht wie in R06.

**Mehrstufige Anwendung in Z.** Q05 liefert einen maximalen Schnitt mit $C\ge r\ln(3/2)/\ln((M+1)/(N+1))$. Dort gilt bei $C\ge2$ gleichzeitig
$$
 \max\{V(C),\ (T/3) C^{1/\theta(\rho_I)}\}
 \le X_I\le(y_h+1-2g_h)/3,
$$
mit $g_h=y_{h+1}-y_h$ und $V(C)=4[3\lfloor(C-1)/2\rfloor+((C-1)\bmod2)]$ aus Q03. Die Bilder derselben Starts belegen mindestens $3X_I/2$ oberhalb des Schnitts. R05 zählt dort Verbindungen mit vollständigem Nenner, sofern seine Untergrenze positiv ist. S03 kann dagegen eine andere Schwelle belegen.

**Gegenprüfung.** Die globale Mittelhöhe $A/k$ darf hier nicht ohne Nachweis für $\rho_I$ eingesetzt werden. Kennt man nur das Gesamtbudget, liefert die Nichtnegativität aller Zusatzkosten über 1 die sichere Abschätzung $\rho_I\le1+(A-k)/|I|$, weil jede relative Fensterposition eine Teilmenge liest. Die lokale Schranke ist nicht immer stärker als die Gitterpackung. Identische Paare aus Q01 müssen nicht in I beginnen.

## S07 · Enger Bereich mit den wirklichen Phasenhäufigkeiten

**BEWIESEN für Z mit $4M<9N+5$.** Setze $s=u+v$, $u=2A-3k$, $v=5k-3A$ und $p=u/s$. Beide Zähler sind positiv nach R08. Definiere
$$
 H(p)=-p\ln p-(1-p)\ln(1-p),\quad
 \eta(p)=\frac{H(p)}{(2+p)\ln3}.
$$
Dann gilt
$$
 k\le12(X/2)^{\eta(p)},\qquad \eta(p)\le\sigma
$$
für die Konstante aus R09. Für eine hypothetische Familie im engen Bereich mit $k\to\infty$ gilt sogar
$$
 \limsup\frac{\ln k}{\ln N}\le
 \eta\!\left(\frac{2\log_2 3-3}{2-\log_2 3}\right)<\sigma.
$$

**Beweis der endlichen Grenze.** Schreibe das zyklische Wort als Folge der Teile $(1,2)$ und $(1,2,2)$. Markiere jeden Teil durch seinen ersten Buchstaben. Setze $l=1+\lfloor\log_3(X/2)\rfloor$. Nach R08 ist $X\ge48$, also $l\ge3$. Nach R06 sind alle k Fenster der Länge l verschieden.

Lies jedes Fenster chronologisch von Position 1 bis l. Für jede Eins an einer Position bis einschließlich $l-2$ kennt man ihren Typ, weil die beiden nächsten Stellen sichtbar sind. Gewichte den kurzen Typ mit $1-p$, den langen mit p und multipliziere nur die so erkannten Typen. Die Summe der Fenstergewichte ist höchstens 12. Hier ist die Randbehandlung wesentlich.

1. Die erste Eins hat Position 1, 2 oder 3. Fixiere diese Position. Davor stehen nur Zweien.
2. Lies die Typen bis erstmals die nächste Startposition größer als $l-2$ ist. Sie ergibt sich aus der fixierten Position und den bisherigen Längen 2 oder 3. Auch die leere Typfolge ist erlaubt, wenn bereits die erste Eins zu spät liegt. Die verschiedenen so beendeten Typfolgen sind präfixfrei. Ihre Gewichtssumme ist höchstens 1 durch Verteilung auf die beiden Kinder.
3. Bei festem Beginn und fester Typfolge sind alle Stellen bis $l-2$ bestimmt. Höchstens vier binäre Endungen bleiben für die letzten beiden Positionen. Deshalb ergibt sich insgesamt der Faktor $3\cdot4$. Überlappungen der zyklischen Fenster und mehrfache Umläufe stören diese Zählung nicht.

Jede der $l-2$ ausgewerteten Positionen sieht über alle Startstellen genau u lange und v kurze Teile beginnen. Somit gibt AM–GM
$$
 k\exp(-(l-2)sH(p)/k)\le12.
$$
Wegen $k=(2+p)s$ und $l-2\le\log_3(X/2)$ folgt die Grenze.

**Vergleich und strikte Verbesserung im Grenzwert.** Die beiden Gewichte $9^{-\sigma},27^{-\sigma}$ summieren sich zu 1. Der Logarithmusvergleich von S05 liefert $H(p)\le(2+p)\sigma\ln3$, mit Gleichheit nur bei $p_*=27^{-\sigma}$. Hier gilt $p_*^2=(1-p_*)^3$. Dagegen ist $p_* > 5/12$, denn $300<343$ nach Multiplikation der beiden Seiten bei $5/12$ mit $12^3$, und $p^2-(1-p)^3$ wächst strikt. Mit $\alpha=\log_2 3$ gilt $\alpha<46/29$ wegen $3^{29}=68630377364883<70368744177664=2^{46}$. Daher
$$
 p=(2\rho-3)/(2-\rho)\longrightarrow (2\alpha-3)/(2-\alpha)<5/12
$$
nach R07. Stetigkeit, $X<(5N+5)/4$ und die endliche Schranke liefern den Limes superior. Insbesondere gibt es einen festen Exponenten kleiner als $\sigma$, etwa $\tau=(\sigma+\lim\eta(p))/2$, mit $k=O(N^\tau)$.

**Gegenprüfung.** Die Konstante 12 wird nicht mit der Konstante aus R09 gleichgesetzt. Die strengere Aussage betrifft den Exponenten entlang wachsender Familien. Die Typen werden nicht als unabhängig verteilt vorausgesetzt, ihre Anzahlen werden exakt über dieselben Fenster summiert. Ein bloß binäres Wort muss diese Phasensprache nicht besitzen.

## Gemeinsame Reichweite und Abdeckung der 140 Alt-IDs

Ausgangspunkt ist [807920e](https://github.com/Clickybunty/Collatz/tree/807920e9d3f4a70df02aee0a823eb2e9d1f744cd). Die folgende Zuordnung erfasst die vollständigen ID-Bereiche mit ihrer Rolle in dieser Runde. Für den Einzelnachweis gelten [Audit](COLLATZ_KATALOG_AUDIT_RUNDE_12.md), [Reanalyse](COLLATZ_REANALYSE_121_BEDINGUNGEN_RUNDE_13.md), [Aktivierungen](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_13.md) und die beiden Berichte der Runde 14. Nur R06–R09 wurden in dieser Runde vollständig neu bewiesen.

| IDs | Gemeinsame Prüfung und Grenze |
|---|---|
| 00–04 | Affine Rotationen, primitive Indizes und echte Abschnitte bilden die Basis von S01–S07. 03 und R01 erlauben wechselnde offene Starts, keine freie Wahl innerhalb einer Periode. |
| A01–A07 | Minimum, erste und letzte Kante und Anfangsläufe sichern den Bereich von R08. A05 und A06 bleiben am richtigen Extremstart zu prüfen, nicht an jedem Teststart. |
| B01–B07 | S03 bindet den größten Anstiegsstart an M. B03 begrenzt das Alphabet im engen Zweig. B07 mit E06 liefert S05 eine obere Grenze. Die gewöhnliche Höhe B06 ist nicht M. |
| C01–C08 | Restklassen bilden die Gitter. Kollisionsfreiheit und dieselbe Rangpermutation erlauben die Intervalle von S03 und S06. C02 ist keine Aussage über den ggT zweier Abstände. |
| D01–D07 | Die vollständige Phasenzählung in R08 erlaubt S07. Für allgemeine Phasen bleibt die Zerlegung in S02 und S03 gültig. Eine Einzelgrenze für d ersetzt keine zeitliche Lage. |
| E01–E08 | S05 verfeinert das Gewicht aus E05 mithilfe der Paare und E04. E07 sichert die gemeinsame Differenzrechnung. E08 verlangt Unausgeglichenheit, nicht einen bestimmten Wiederholungsort. |
| F01–F08 | Die feste Eins gibt in S02 die Konstanten 1 und 5. F03 bis F05 liefern keine weitere unabhängige Rückkehr. F07 ist ein Vergleich zwischen verschiedenen Wörtern. |
| G01–G10 | Produkt und Ganzzahligkeitskriterium sichern R07. Summen und Produkte werden in S03 auf Anstiegsstarts eingeschränkt. G04–G07 gelten am selben Zeugen, bestimmen aber nicht die in S04 benötigten Flanken. |
| H01–H06 | Endliche und asymptotische Aussagen bleiben getrennt. R07 aktiviert H04 bei beschränkter Höhe. Ohne diese Zusatzannahme bleibt die absolute Produktannäherung hier offen. |
| I01–I06 | S05 und S06 koppeln Packung und Übergänge. I02 und I06 sind Resttests am selben Wort. Für I05 fehlt weiterhin ein Beweis der Resonanz der ausgewählten Verbindung. |
| J01–J09 | S03 und S06 nutzen dieselbe Schwellenliste. J03–J05 und J08 können deren Gewichte und Produkte begrenzen. Sie erzwingen allein nach dieser Rechnung keinen Laufgraphen. J06 wird für die Kontrollfassung von R08 entbehrlich. |
| K01–K06 | Der enge Zweig braucht weder K01 noch K02 erneut. K03–K06 beschränken Höhe und Phasenzahl weiter, ohne freie Wahl der Extrema. |
| L01–L05 | Schnittverlauf und Eingangssummen bleiben am realen Rang. Bei der Schwelle aus S03 mit mindestens B gemeinsamen V-Querungen gilt $c_h\ge B+1$. In L04 trägt diese Lücke daher mindestens $3(B+1)g_h^2$ zum unteren Verlustterm bei. |
| M01–M05 | M01 und M02 trennen offene Kongruenzklassen von geschlossener Belegung. M03 betrifft Zusatzhalbierungen, die im engen Zweig verschwinden. M04 und M05 liefern keinen Ersatz für den Vollnennertest. |
| N01–N10 | Die engen Zeitvergleiche setzen ihre Höhenhypothesen voraus. N05–N06 kodieren die Ränge von S03, N09 begrenzt gemeinsame Bilder. N07–N08 und N10 bleiben an die tatsächlichen Schichten gebunden. Externe Schranken aus N03 werden nicht verwendet. |
| P01–P10 | Überlappungsregeln P01–P05 bleiben bedingt, P06–P07 beschränken die Matrix. P08 und P09 gestatten keine Zuordnung anderer Täler. P10 liefert T für S05. |
| O01–O04 | Widerlegte Aussagen und offene Existenzthesen werden nicht als Prämissen geführt. |
| Q01–Q04 | Wiederholte Paare liefern S04 Kanteninformationen nur mit identischen Flanken. Q02 und R02 messen unterschiedliche Dinge, nämlich die Skalierung und den Kürzungsfaktor. Q03 greift in S06. Q04 kann T auf 2 festlegen. |
| Q05–Q10 | S03 wählt eine Schwelle nach Testverbindungen, S06 nach allen Anstiegen. Q06 bleibt in R07 aktiv. Q07 und S01 prüfen verschiedene Teiler. Q08 trägt R08, Q09 bindet T an die Höhe und Q10 die Schnittlage. |
| R01–R05 | R02 wird zum gemeinsamen Test S01. R03 liefert Markierungen, R04 erhält mit S04 eine Erweiterung auf beliebige Alphabete unter Graphenbedingungen. R05 und S03 zählen auf verschiedenen Wegen. |
| R06–R09 | Alle vier bestätigt. S05–S07 ergänzen die Wirkungen der Übergangsverteilung und der Lage der betroffenen Zustände. |

## Zusammenspiel und offene Fälle

**Beschränkte Höhe.** Bei festem $M/N\le L_0$ und $k\to\infty$ gelten R07 und die lineare Schnittbelegung Q05 zugleich. S06 verlangt dort genügend Platz, während S05 die global benötigte Spanne erhöht. Für $4M<9N+5$ greift zusätzlich S07. Große N können die oberen Platzgrenzen mitwachsen lassen. Eine gemeinsame Realisierung in Z folgt daraus nicht.

**Ohne feste Höhe.** S01–S06 gelten mit ihren jeweiligen lokalen Annahmen ohne feste Schranke für $M/N$ oder einzelne Exponenten. R07 erzwingt auch dann $X/k\to\infty$. Auf Teilfolgen mit $k/N$ von null weg beschränkt muss die Höhe relativ zu N divergieren. Hält man nur die Untergrenzen für X ein, fehlen immer noch die Teilbarkeit, die Belegung der Ränge und die Konsistenz der Phasen. Der enge Satz S07 ist hier nicht universell einsetzbar.

**Lokale Verträglichkeit** liefert R01 für endliche Wiederholungen. **Algebraische Verträglichkeit und rationale Schließung** folgen bei primitivem Wort und positivem D aus den Rotationen. Das Gegenbeispiel $(1,1,3)$ aus R02 hat $q=5$ und einen ganzzahligen Abstand. **Unverträglich mit Z** sind etwa ein Teilerkonflikt aus S02 bei gemischten Nachbarn oder eine Verletzung der S05-Grenze mit $q=1$. **OFFEN** ist eine Überdeckung aller Wörter durch solche Konflikte. Das exakte Kriterium G03 ist weiterhin äquivalent zur Zyklusfrage bei Quantifikation über alle primitiven Wörter. Über nichtperiodische unbeschränkte Bahnen ist damit nichts entschieden.
