# Runde 14 · Von der Wortstruktur zur erforderlichen Spannweite

[Modelle und Schließungstests R01–R05](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md) · [Vorarbeiten zu Differenzen](FORSCHUNG_GLOBALE_ZYKLUSDIFFERENZEN.md)

## R06 · Eine breitenabhängige Nennergrenze für alle Wörter

**BEWIESEN.** Für jede primitive rationale Schleife R mit $k>1$ und $D>0$ sei $X=M-N$ und $\rho=A/k>1$. Setze
$$
 F(\rho)=\frac{\rho^\rho}{(\rho-1)^{\rho-1}},\qquad \theta(\rho)=\frac{\ln F(\rho)}{\ln3}.
$$
Dann gilt
$$
 k\le F(\rho)^{1+\lfloor\log_3(qX/2)\rfloor},
 \qquad qX\ge \frac23 k^{1/\theta(\rho)} .
$$
Die zweite Grenze mit $q=1$ ist notwendig für Z. Ist die rationale Spanne kleiner als die rechte Seite, ist die ganzzahlige Schließung ausgeschlossen.

**Beweis aus E04, E05 und I01 mit veränderten Gewichten.** Die normierten Zähler $z_i=qx_i$ sind verschieden und ungerade, also $qX\ge2$. Gleiche zurückliegende Exponentenfenster der Länge l mit Summe H liefern durch Subtraktion
$$
 2^H(z_i-z_j)=3^l(z_{i-l}-z_{j-l}).
$$
Daher wären die beiden Enden mindestens $2\cdot3^l$ voneinander entfernt. Wähle $l=1+\lfloor\log_3(qX/2)\rfloor$. Dann sind sämtliche k Vergangenheitsfenster verschieden, auch wenn l über einen Umlauf hinausreicht.

Für $0<t<1$ gewichte den Buchstaben a mit $(1-t)t^{a-1}$, ein Fenster mit dem Produkt seiner Gewichte. Die Summe über alle positiven Buchstaben ist 1, damit ist die Summe über die k verschiedenen Fenster höchstens 1. Das geometrische Mittel ihrer Gewichte ist wegen E04 genau $(1-t)^lt^{l(\rho-1)}$. Die arithmetisch-geometrische Mittelung liefert
$$
 k\le[(1-t)t^{\rho-1}]^{-l}.
$$
Die logarithmische Ableitung $-1/(1-t)+(\rho-1)/t$ wechselt bei $t=(\rho-1)/\rho$ von positiv zu negativ. Einsetzen ergibt die erste Schranke. Wegen $l\le1+\log_3(qX/2)$ folgt die zweite. Die Gewichte dienen einer deterministischen Summenabschätzung. Es wird keine Häufigkeitsvermutung verwendet.

**Gegenprüfung.** Die ursprünglichen Gewichte aus E05 entsprechen $t=1/2$ und geben $2^\rho$ statt $F(\rho)$. Bei $\rho<2$ ist die Verbesserung strikt. Das allein garantiert $F(\rho)<3$ noch nicht für jede zulässige endliche Größe. Der Faktor q darf erst bei geprüfter Ganzzahligkeit entfallen. Die endgültige Ausschlussrichtung kann auch nur mit der Wortschranke B07 aus Runde 7 verwendet werden, sofern diese das tatsächliche rationale Maximum nach oben begrenzt.

## R07 · Folge für breite und beschränkt hohe Familien

**BEWIESEN für hypothetische Familien von Z mit $k\to\infty$ oder $N\to\infty$.** Nach H02 wachsen dann beide Größen. Bei beschränktem k gibt es nur endlich viele Wörter wegen G01, bei beschränktem N nur endlich viele deterministische Perioden. Nach H01 ist $\rho\to\alpha=\log_2 3$. Die Funktion F ist streng wachsend, denn $(\ln F)'=\ln(\rho/(\rho-1))>0$. Es gilt $\alpha<8/5$ wegen $3^5<2^8$. Ferner
$$
 F(8/5)^5=\frac{8^8}{5^5\,3^3}<3^5
$$
wegen $8^8<5^5 3^8$. Mit $\theta_0=\ln F(8/5)/\ln3<1$ folgt schließlich aus R06
$$
 M-N\ge\tfrac23 k^{1/\theta_0},\qquad (M-N)/k\longrightarrow\infty.
$$
Sogar $\liminf\ln(M-N)/\ln k\ge1/\theta(\alpha)$. Bei beschränktem $M/N$ folgt $k=O(N^{\theta_0})$ und damit zwingend
$$
 k/N\to0,\quad R_{\rm prod}=2^A/3^k\to1,\qquad A=\lceil k\log_2 3\rceil\quad\text{schließlich}.
$$
Denn $0<\ln R_{\rm prod}<k/(3N)$ nach G01. Der positive Abstand $A-k\log_2 3$ liegt schließlich unter eins. Q06 liefert zugleich verschwindende Summe der Talkehrwerte. Q05 verlangt trotzdem eine gemeinsame Schwelle mit linear in k wachsender Zahl von Querungen. Auf jeder Teilfolge mit $k/N\ge c>0$ folgt umgekehrt $M/N\to\infty$ durch Division der Spannengrenze durch N.

**Gegenprüfung.** Die Familie muss nicht existieren. Der Schluss über die Aufrundung gilt nicht pauschal für einen einzelnen Zyklus. Aus Höhenflucht allein folgt keine untere Schranke für $k/N$. R07 aktiviert H04 unter der Höhenannahme und verstärkt damit den bisherigen Äquivalenzbefund N10.

## R08 · Gitter für die beiden Arten von Tälern

**BEWIESEN in Z unter $4M<9N+5$.** Setze $L=(2M-1)/3$, $u=2A-3k$, $v=5k-3A$. Alle Anstiegsstarts sind Täler im Intervall $[N,L]$. Q08 erzwingt v einfache und u doppelte Abstiegsphasen, beide Zahlen positiv. Dann gelten
$$
 N+384(v-1)\le (8L-5)/9,\qquad
 (32N-23)/27+1536(u-1)\le L .
$$

**Beweis.** Jeder Talstart x hat vorher Exponent 2 und beginnt mit $(1,2)$. Also $x\equiv1\bmod3$ nach C01. Weil $(9x+5)/8$ ungerade ist, gilt $x\equiv11\bmod16$. Zusammen ist das $x\equiv43\bmod48$. Der nächste Talwert y ist nach 02
$$
 y=(9x+5)/8\quad\text{oder}\quad y=(27x+23)/32 .
$$
Bei der ersten Art ist $x\le(8L-5)/9$. Für zwei solche Starts ist $9\Delta x=8\Delta y$, und $48\mid\Delta y$ gibt $128\mid\Delta x$. Zusammen mit $3\mid\Delta x$ folgt $384\mid\Delta x$. Bei der zweiten Art ist $x\ge(32N-23)/27$ und $27\Delta x=32\Delta y$ gibt $512\mid\Delta x$, also $1536\mid\Delta x$. Packen der jeweiligen Starts ergibt beide Ungleichungen.

**Gegenprüfung.** Die Dreierbedingung am Start wird separat benutzt. Ein Faktor 9 oder 27 darf nicht ohne Kürzung aus einer Kongruenz entfernt werden. Die beiden Intervalle können überlappen und ihre benötigten Breiten werden nicht addiert. Beide Gitter gelten an den Anstiegsstarts des gemeinsamen Schnitts aus R05.

## R09 · Beliebig tiefe Talvergangenheit

**BEWIESEN unter denselben Bedingungen wie R08.** Sei $\sigma>0$ die eindeutige Lösung von $9^{-\sigma}+27^{-\sigma}=1$. Sie existiert wegen Stetigkeit und striktem Abfall von 2 auf 0, und $\sigma<1/3$, da $9^{-1/3}<1/2$ und $27^{-1/3}=1/3$. Für $s=2k-A$ gilt
$$
 s\le \left(\frac{27(L-N)}{48}\right)^\sigma .
$$
Damit ist $k<3s=O(N^\sigma)$ im engen Zweig, stärker als die allgemeine Familiengrenze R07.

**Beweis.** Wegen $u,v>0$ gibt es mindestens zwei Täler, also $Y=(L-N)/48\ge1$. Lies von jedem Tal die vorherigen vollständigen Talphasen rückwärts. Ordne einfacher und doppelter Abstiegsphase die Faktoren 9 und 27 zu. Haben zwei Täler dieselbe Vorgeschichte mit Faktorprodukt P, liefert wiederholte Subtraktion der Formeln R08
$$
 2^H\Delta x_{\rm Ende}=P\Delta x_{\rm Anfang}
$$
mit H als Summe der Halbierungen. Der Endabstand ist durch P und durch 16 teilbar. Für den vollen Faktor $48P$ ist zusätzlich die Dreierklasse am Anfang nötig. Tatsächlich gilt $48\mid\Delta x_{\rm Anfang}$, also $3P\mid\Delta x_{\rm Ende}$, und $16\mid\Delta x_{\rm Ende}$ folgt aus der gemeinsamen Talrestklasse. Somit ist der Endabstand mindestens $48P$.

Stoppe bei jedem Tal erstmals bei $P>Y$. Dann $Y<P\le27Y$. Zwei Täler können kein identisches gestopptes Wort besitzen. Auch kann kein gestopptes Wort ein echtes Präfix eines anderen sein, weil die Stoppregel nur die gelesenen Zeichen verwendet. Am Wurzelknoten beginne mit Gewicht 1. Die Kinder eines Knotens teilen dessen Gewicht mit Faktoren $9^{-\sigma}$ und $27^{-\sigma}$ auf. Daher ist die Gewichtssumme der präfixfreien Wörter höchstens 1, jedes wiegt mindestens $(27Y)^{-\sigma}$. Dies ergibt die Behauptung. Schließlich $s=2k-A>k/3$ und $L-N=O(N)$ aus der engen Höhe.

**Gegenprüfung.** Die Wörter werden in Leserichtung der Vergangenheit verglichen. Das Produkt bleibt unter Umkehr unverändert, die Abbruchstelle jedoch nicht. Gleiche Gesamtkosten allein reichen nicht für die Subtraktion. Die Formel nutzt die Ganzzahligkeit an beiden Enden. Sie beweist weder das Auftreten des engen Zweigs noch dessen Unmöglichkeit.

## Reichweite im Gesamtsystem

| Modell | Nachweis | Grenze |
|---|---|---|
| Offene echte Strecke | **BEWIESEN VERTRÄGLICH** mit beliebig vielen endlichen Wiederholungen, R01 | Der Start kann wechseln. |
| Rationaler Schluss | **BEWIESEN VERTRÄGLICH** mit einzelnen ganzzahligen Abständen, R02 | Ein unsichtbarer Nennerfaktor kann genau den untersuchten Abstand kürzen. |
| Z mit Verletzung einer der anwendbaren Schranken | **BEWIESEN UNVERTRÄGLICH** durch R06 bzw. R08–R09 | Keine vollständige Überdeckung der Wörter. |
| Primitive positive rationale Schleife mit $q=1$ | **ÄQUIVALENT ZUM URSPRUNGSPROBLEM** bei Quantifikation über alle Wörter | **OFFEN**, ob ein solches Wort existiert. |

Der neue Abstandstest ersetzt die globale Teilbarkeit durch eine andere exakte Messung am selben Zeugen. Die Packungsgrenzen liefern eigene notwendige Ungleichungen. Keine der beiden Methoden schließt in dieser Runde alle unbeschränkten Höhenverhältnisse und Periodenlängen aus. Unbeschränkte nichtperiodische Bahnen bilden eine gesonderte Frage.
