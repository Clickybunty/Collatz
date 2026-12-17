# L5 · Von zwei Fenstern zu vollständigen Vergleichswörtern

**Mathematischer Satz, nicht formalisiert als Ganzes.** Für beide [L4-Zertifikate](COLLATZ_RUNDE34_L4_VORZEICHENTRENNUNG.md) gibt es unbeschränkt wachsende Anker und primitive vollständige Wörter wachsender Länge, die alle [vorab gewählten Filter](COLLATZ_RUNDE34_VERGLEICHSGRUNDLAGE.md) bestehen. Der jeweilige innere Konflikt bleibt erhalten. Der Satz betrifft ausdrücklich diese Filter mit globaler Breite. Die Wörter scheitern auch an einem kurzen längeren Präfixtest.

## A und B · Anker und lokale Belegungen

Fixiere das jeweilige Präfix bis einschließlich Tiefe $a_{i+4}$, also Länge $p=i+5$ (80 oder 85). Beide enden mit Tiefe 2. Für die fünf Stellen j wähle
$Q=3\cdot2^{S_{i+4}+1+\max_{i\le j\le i+4}a_j}$ und $N=N_0+tQ$ für natürliche t. Bei jedem j ist $QT_j$ ganzzahlig und durch $3\cdot2^{a_j+1}$ teilbar. Die untere Schranke verschiebt sich um $tQT_j$, denn $N_0T_j\ge N_0+2$ und $T_j>1$.

Nach Abzug des verschobenen Anteils ist die obere reelle Grenze
$$T_j\left(N_0+j/3+\sum_{h=2}^j {j\choose h}3^{-h}N^{1-h}\right).$$
Sie fällt schwach gegen den Ausdruck ohne Summe. Die Böden an beiden Enden stimmen an allen zehn Stellen überein, durch ganzzahligen Vergleich in [check](pruefe_runde34.py) geprüft. Das gilt auch bei ganzzahligem Grenzwert. Daher werden die Boxen bijektiv verschoben. $D_jT_{j+1}=3T_j$ lässt jeden Fehler unverändert, auch bei der inversen Verschiebung. Alle Einzelzeugen, Gleichheiten, Vorzeichen und konvexen Aussagen bleiben erhalten. Dies sind unendlich viele Fensterinstanzen bei zwei festen Tiefenmustern.

Die ersten zwölf Tiefen bleiben erhalten, weil $2^{S_{12}+1}\mid Q$. Induktiv beträgt die Verschiebung am Schritt j genau $tQT_j$, gerade bis einschließlich 12. Dasselbe Argument bis einschließlich des ersten falschen Ausgangstests (mit Teilbarkeit durch $2^{S_{j+1}+1}$) bewahrt auch diesen Fehlschlag. Für ein festes vollständiges Wort scheitert die Bilanz schließlich an $\rho>1$.

## C · Fortsetzung bei wechselnder Länge

Für jeden solchen Anker wähle m beliebig groß, $k=p+3m+816+128$, insbesondere $k>3N$. Setze $S=\lceil k\log_2 3\rceil$. Dann $1<2^S/3^k<2< (1+1/(3N))^k$ durch den linearen Binomialterm. Die Fortsetzung hat drei Teile.

1. Schreibe $S-S_p-4m-34\cdot36-384=3v+r$, $0\le r<3$. Da $v/m\to \log_2 3-4/3\in(0,1)$, sind schließlich $0<v<m$. Setze zuerst $m-v$ unabhängige Dreierblöcke 112 oder 121, danach v Blöcke 223 oder 232. Die Summen sind 4 und 7.
2. Füge 34 Blöcke der Länge 24 und Summe 36 an. Typ I ist zwölfmal 12, Typ II beginnt stattdessen mit 21 und hat danach elfmal 12. Modulo 35 sind die Aktionen $x$ und $x+8$ (direkt nachgerechnet in [familie_runde34.py](familie_runde34.py)). Mit 0 bis 34 Blöcken vom Typ II sind alle Reste möglich.
3. Schließe mit 128 Dreiern, deren erster um r erhöht ist. Diese Abbildung ist modulo 35 bijektiv. Wähle die Zahl der Typ-II-Blöcke so, dass am Ende N modulo 35 steht. Dies benutzt ausschließlich die vereinbarten beiden Resttests. Die Summe ist S. Die letzte Tiefe bleibt 3 und $N\equiv N_0\bmod3$. Die zusätzliche Dreierfreiheit des letzten Vorgängers bleibt bei Bedarf für $3\mid t$ erhalten.

Die Einsenläufe haben Länge höchstens sechs, auch über die Nähte. Die erste Phase erhöht T um den Faktor $27/16$ je Block. Die zweite vermindert T um $27/128$ als Faktor. Am Ende der zweiten Phase ist T mindestens $2^{384-128\log_2 3-1}(8/9)^{408}>1$ (die 408 gemischten Paare haben Faktor 9/8). Die vollen Abstiegsschritte sinken, die Anstiegsblöcke 112 und 121 unterschreiten ihren Start nicht. Innerhalb des Korrekturteils verliert ein Paar höchstens vorübergehend einen Faktor 3/4. Die letzten Dreier sinken zum Endwert größer 1/2, der vorletzte Wert ist größer 1. Damit bleibt die homogene Mindestlage innen gewahrt. Der feste Anfang wurde separat geprüft.

## Warum M02 und Primitivität gleichzeitig möglich sind

Setze $L=p+944+3\lceil 4\log_2 k\rceil+12$. Für große m gilt $L<k/2$. Wähle die Dreierblöcke unabhängig fair. Betrachte zunächst eine feste der 35 Korrekturvarianten (alle Typ-II-Blöcke zuerst). Bei zwei verschiedenen zyklischen Starts kann man die Richtung so wählen, dass der zweite um $d\in[1,k/2]$ später beginnt. Entrolle ab dem ersten Start. Das erste L-Stück enthält mindestens $\lceil4\log_2 k\rceil$ vollständige zufällige Blöcke, da höchstens $p+944$ feste Stellen und höchstens zwei angeschnittene Dreierblöcke verloren gehen.

Vergleiche jeweils die **letzte** Stelle jedes vollständigen Zufallsblocks mit der um d verschobenen Stelle. Sie unterscheidet die beiden Optionen in beiden Phasen. Die Vergleichsstelle liegt strikt später, außerhalb desselben Blocks. Bei rückwärts aufgedeckten Blöcken ist sie schon fest. Auch bei zyklischer Naht gibt es keine zweite Kopie eines verwendeten vollständigen Blocks, denn $L+d<k$. So kostet jede dieser Gleichheiten einen Faktor 1/2, selbst für überlappende Stücke. Die Wahrscheinlichkeit irgendeiner Wiederholung für irgendeine Korrektur ist höchstens $35k^2 k^{-4}<1$. Es gibt daher eine Wahl ohne Wiederholung, die auch nach Anpassung des Endrestes funktioniert.

Das schließt jede kleinere Periode aus. Jeder mehrfach auftretende M02-Kontext hat Länge unter L. Bei maximaler Tiefe $a_*$ (konstant beschränkt) ist sein Bedarf höchstens $4k\,2^{a_* L}3^L$, polynomial in k. Dagegen ist $M-N\ge\lfloor NT_p(27/16)^{m-v}\rfloor-N$ exponentiell in m. Damit gilt M02 schließlich für alle Kontexte zugleich. Für D03 genügt nach dem ersten Anstieg der nächste Vertreter $x\ge N$ mit $x+1\equiv 2^{r'+1}\pmod{2^{r'+2}}$ bei Lauflänge $r'\le6$. Sein Ende liegt unter $(3/2)^6(N+257)$ und damit unter M. Der erste Anstieg ist durch das Präfix gesichert.

## D · Reichweite

Für jedes hinreichend große m je Anker existiert mindestens eine Ergänzung. Man kann m streng wachsend mit t wählen. **Alle** Wörter mit dem jeweiligen festen Präfix und dieser Ankerprogression sind durch das lokale Zertifikat ausgeschlossen, unabhängig vom weiteren Verlauf. Dies überdeckt zwei explizite Klassen. Die Existenzkonstruktion belegt, dass die Vergleichsfilter diese Klassen nicht leeren. Sie belegt keine Fortsetzbarkeit in einem strengeren Modell mit positionsweisen D03-Zeugen, einer engen globalen Breite oder beliebig langem bestandenem Anfang. Insbesondere gibt es keine Überdeckung sämtlicher primitiver Wörter.
