# Runde 30 · Trennfamilie mit unbeschränkt vielen Treffern

**MATHEMATISCH BEWIESEN.** Es gibt unendlich viele primitive positive Tiefenwörter mit rationalem Minimum über 900 und $h=k-1$, für die bei der rationalen Breite W alle paarweisen Laufkoeffizienten aller Verschiebungen und alle Kontextgrenzen M02 für angenommene Ganzzahligkeit in die Breite passen. Schon die vorzeichenbehaftete Nullsumme der Extremverschiebung lässt keine gemeinsame ungerade ganzzahlige Belegung innerhalb dieser Breite zu. Hier werden nur obere Breiten benutzt. Der Ausschluss benutzt weder die Ankerbedingung noch eine Teilbarkeitsprüfung von G.

**Abgrenzung.** Das trennt die [P1-Gleichungen](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md) von der genannten Gruppe lokaler Tests. Es trennt sie nicht von allen früheren Verfahren. Insbesondere D03 im [Katalog](COLLATZ_BEDINGUNGSKATALOG.md) erkennt diese Familie ebenfalls.

## Konstruktion und Existenz

Potenzen von Buchstaben bezeichnen hier Wiederholungen. Wähle große k, $A=\lceil k\log_2 3\rceil$, $\rho=2^A/3^k$ mit
$$10^{-4}<\rho-1<10^{-3}.$$
Betrachte
$$
w=1^p\,2\,1^{p-3}\,m\,1^\ell\,a,\qquad
\ell=k-2p,\qquad a=A-k+1-m,
$$
wobei m ein einzelner Exponent ab 3 aus einer festen endlichen Menge ist. Wähle m und p so, dass
$$
0.670<\frac{2^a}{3(\rho-1)3^p}<0.680. \tag{F}
$$

Beide Wahlen sind möglich. Für irrationales $\theta$ treffen die positiven Vielfachen modulo eins jedes offene Intervall unendlich oft. Zum Nachweis teile den Einheitskreis in n gleiche Intervalle und betrachte $0,\theta,\ldots,n\theta$. Zwei liegen im selben Intervall. Ein positives Vielfaches hat also einen vorzeichenbehafteten Schritt mit Betrag zwischen 0 und $1/n$. Dessen sukzessive Vielfache bis zur ersten vollen Umdrehung bilden ein Netz mit Lücken höchstens $1/n$. Man kann dieses endliche Netz beliebig verschieben, insbesondere hinter jede vorgegebene Startzahl. Irrationalität von $\log_2 3$ und $\log_3 2$ folgt aus eindeutiger Primfaktorzerlegung.

Die erste Wahl verlangt einen offenen Bereich der Bruchteile von $k\log_2 3$. Für (F) setze $T=(A-k+1)\log_3 2-1-\log_3(\rho-1)$. Gesucht ist $T-m\log_3 2-p$ im festen Intervall $(\log_3 0.670,\log_3 0.680)$. Wähle einmal ein endliches Netz der negativen Vielfachen mit Indizes $m\ge3$ und maximaler Lücke kleiner als diese Intervalllänge. Die Verschiebung um T trifft es modulo eins, p hebt den Punkt ins Intervall. Damit ist m gleichmäßig beschränkt und
$$
p/k\to 1-\log_3 2,\qquad \ell/k\to2\log_3 2-1.
$$
Wegen $3^3<2^5$ und $2^3<3^2$ gilt $3/5<\log_3 2<2/3$. Folglich wachsen p, $\ell$ und $p-\ell$ linear (die Differenz hat Grenzverhältnis $2-3\log_3 2>0$). Schließlich $a>m>2$, $\ell<p-3$. Die Summe ist A, und das einmalige a erzwingt Primitivität.

## Rationale Höhen und Treffer

Der rationale Fixpunkt am Wortanfang ist $X=B/G$, $G=2^A-3^k$. Die Rotationszähler sind ungerade, die Tiefen also exakt. Die ersten p Terme von $B/3^k$ summieren sich zu $1-(2/3)^p$. Im übrigen Präfix vor a beträgt der Zusatz zur Summe der Einsen höchstens m. Der Rest ist damit höchstens $2^m(2/3)^p$. Daher $X=(1+o(1))/(\rho-1)$ gleichmäßig in der endlichen Auswahl. Insbesondere ist $X>900$ für hinreichend große k. Der Fehler ist absolut klein, weil $\rho-1>10^{-4}$.

Für $0\le j<k$ folgt aus der offenen Affinformel
$$x_j\ge (3/2)^j X/2^m,\qquad x_j+1\le(3/2)^j(X+1).$$
Die erste Einsenfolge wächst, danach sind alle Werte ab j=p größer als X für große k. Die letzte Einsenfolge wächst ebenfalls und übertrifft am Ende alle früheren Spitzen, denn $\ell\to\infty$ und m bleibt beschränkt. Also $N=X$, $M=x_{k-1}=(2^a X-1)/3$. Nach (F) und der gleichmäßigen Fehlergrenze gilt schließlich
$$
\tfrac23\,3^p<W<0.685\cdot3^p .
$$
Für $t=k-1$ ist $d_j=a-a_{j-1}$ bei $1\le j<k$, also schließlich $h=k-1$.

## Vollständiger lokaler Breitenvergleich

Ein gemeinsames nichtleeres Stück verschiedener Starts enthält nur Einsen, da die drei anderen Buchstaben je einmal vorkommen. Für L gemeinsame Einsen beträgt der größte Laufkoeffizient $2^{m_R}3^L$. Endet nur eine Kopie am Sonderbuchstaben, ist $m_R=1$ und $L\le p-1$. Enden die beiden längsten Einsenfolgen gleichzeitig im Vergleich, gilt $m_R=2$, $L\le p-3$. Bei Beteiligung der kürzesten und beidseitigem Sonderbuchstaben gilt $2^{m_R}3^L\le2^m3^\ell=o(3^p)$. Einzellaufstellen haben ebenfalls $m_R\le m$. Damit bestehen alle paarweisen Tests, auch für über den Schnitt gelesene Abschnitte.

Für [M02](COLLATZ_BEDINGUNGSKATALOG.md) mit einem gemeinsamen Kontext der Länge L ist der größte Bedarf $2\cdot3^L P(c)$ mit $P(c)=3\lfloor(c-1)/2\rfloor+((c-1)\bmod2)$ für die c Vorkommen von $1^L$. Andere nichtleere Wörter haben höchstens ein Vorkommen. Bei $L\le\ell$ genügt $3k3^\ell=o(3^p)$, einschließlich leerem Kontext. Für $\ell<L\le p$ setze $d=p-L$. Dann $c=d+1+\max(0,d-2)$. Für d=0,1,2 gilt $P(c)=0,1,3$. Für $d\ge3$ ist $P(c)=3(d-1)\le3^{d-1}$, wie Induktion zeigt. Der Bedarf bleibt höchstens $2\cdot3^{p-1}$. Das erfasst auch I01 und den Zwischenabstand aus Runde 29 bei $q=F=1$.

## Globaler Widerspruch

Lies die Extremverschiebung −1 in umgekehrter Richtung, also mit umgekehrten Vorzeichen als +1. Dies permutiert die Kanten und ändert keinen Betragszwang. Ein Lauf von r aufeinanderfolgenden Einsen liefert für die r positiven Differenzen bei Verschiebung +1 die Koeffizienten $2^{r-i}3^i$, $0\le i<r$ (nächste Tiefe verschieden, Minimum eins). Das Vorzeichen folgt aus $x>1$. Die Summe muss wenigstens $2(3^r-2^r)$ betragen. Die drei übrigen Differenzen sind negativ und können zusammen höchstens $3W$ ausgleichen. Schon zwei positive Läufe verlangen
$$
3W\ge 2(3^p-2^p+3^{p-3}-2^{p-3}).
$$
Nach Division durch $3^p$ ist links weniger als $2.055$, rechts im Grenzwert $56/27>2.055$. Das widerspricht für alle hinreichend großen gewählten k der Nullsumme. Hier wird keine vollständige Zerlegung in kontrahierende Stücke verwendet.

**Unabhängige Kontrolle und Grenze.** D03 ergibt am Anfang einer Folge von p Einsen $2^{p+1}\mid X+1$ für einen ganzzahligen Start, unmöglich bei dem hier beschränkten X. Auch die Teilweggrenze aus P2 erfasst schon den langen Anstieg. Eine Erstentdeckung gegenüber allen bekannten Ausschlüssen wird daher ausdrücklich nicht behauptet. Offen bleibt eine unbeschränkte Familie, die zusätzlich diese stärkeren früheren Tests besteht und gerade an der Kopplung verschiedener Bahnen scheitert.

**NUMERISCH GEPRÜFT als einzelner Zeuge.** [Prüfprogramm](pruefe_runde30.py) mit $(k,p,\ell,m,a)=(971,347,277,28,541)$ liefert $h=970$, $\lfloor N\rfloor=1021$ und $\lfloor1000W/3^p\rfloor=673$. Die Existenz beliebig großer Beispiele folgt aus dem Netzargument.
