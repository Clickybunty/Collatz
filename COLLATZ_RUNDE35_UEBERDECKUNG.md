# Überdeckung und unbeschränkt wachsender exakter Rand

**Einordnung nach der Rückkopplung.** Dies ist die erste, schwächere Konstruktion. Der [zweite Beweis](COLLATZ_RUNDE35_STREIFENTRANSFER.md) erreicht jedes genügend große h und wachsende Reserve. Die folgenden Grenzen der ersten Variante betreffen allein diese Variante.

**Satz.** Für eine unbeschränkte Folge von h gibt es bei jedem dieser h in beiden Trennungsarten primitive vollständige Wörter mit $N>h+900$, positiven korrekten Endstücken, dem ursprünglichen V7-Filter einschließlich positionsweiser D03 im alten Profil und einem echten Wechsel vom alten Nullweg zum neuen L4-Konflikt. Die exakten Randstücke bestehen sogar die acht Reserveschritte. Die Aussage gilt für eine Folge, nicht nachgewiesen für jedes vorgegebene h. Sie verlangt weder V2-D03 an allen äußeren Stellen noch eine positive globale L2-Kette. Die Variable k wächst und ist nicht auf 306 festgelegt.

Dies ist ein mathematisches Fortsetzungsargument. Der [Kontrollcode](modelle_runde35.py) prüft seine endlichen Konstanten. Er generiert keine riesigen vollständigen Wörter. Die globalen Ergänzungen bauen auf dem [Blockargument aus Runde 34](COLLATZ_RUNDE34_L5_TRANSFER.md) auf.

## 1. Exaktes Präfix mit fast unveränderter homogener Höhe

Schreibe $\alpha=\log_2 3$. Sie ist irrational, denn keine positive Dreierpotenz ist eine Zweierpotenz. Wähle beliebig große $h>4380$ mit $1<T_h=3^h/2^{\lfloor h\alpha\rfloor}<1+1/2000$. Solche h existieren nach Dichtheit der irrationalen Rotation. Zur Erinnerung liefert das Schubfachprinzip positive Vielfache mit Abstand zur nächsten ganzen Zahl beliebig klein. Die aufeinanderfolgenden Vielfachen dieses kleinen Schrittes bilden bis zur Umrundung in positiver oder negativer Richtung ein beliebig feines Netz. Auch jeder verschobene Rest der Folge ist dicht. Dasselbe gilt für $3\alpha$.

Setze $S_j=\lfloor j\alpha\rfloor$ bis h, die Differenzen sind 1 oder 2. Zwei aufeinanderfolgende Einsen sind unmöglich, weil $2\alpha>3$. Der letzte Schritt ist eine Zwei, denn bei einer Eins wäre $T_h\ge3/2$. Für die exakte Bahn liegen alle Werte nach dem Start strikt über N, da $T_j>1$ für $1\le j\le h$.

## 2. Ein altes Fenster hinter den neuen Anfang verschieben

Verwende pro Typ den festen Anfang des früheren [A-Worts](research/round34/A.json) bzw. [B-Worts](research/round34/B.json) bis einschließlich Ausgangskontext. Lokaler Beginn r ist 75 bzw. 80, Länge $p=r+5$, alter Anker $n=37103$ bzw. 16367. Lokale Präfixsummen heißen $s_j$ und lokale homogene Faktoren $t_j=3^j/2^{s_j}$. Alle $t_j>1$ für $1\le j\le p$. Beide Abschnitte enden mit einer Zwei.

Fordere an der neuen Präfixendstelle $X=x_h$ nur
$$X\equiv n\bmod 2^{s_p+1}.$$
Die Rückwärtshebung der Zweierklassen wie in V1 liefert dafür eine Klasse von N modulo $2^{S_h+s_p+1}$. Die Klasse ist ungerade und garantiert alle h exakten Präfixtiefen. Zusätzlich fordere $N\equiv1\bmod3^{h+9}$. Der chinesische Restsatz erlaubt beliebig große solche N. Insbesondere braucht X nicht den alten Dreierrest von n. Die Stellen des Fensters liegen mindestens einen Schritt später und ihre Verschiebungen $t_j(X-n)$ sind durch 3 und durch $2^{a_{h+j}+1}$ teilbar. Genau diese Beobachtung vermeidet eine Kollision mit der letzten Präfixtiefe zwei.

Für festes h gilt $X=T_hN+O_h(1)$. Die vordere V2-Hülle lautet lokal $[Xt_j,Xt_jB^j]$ mit $B=1+1/(3N)$. Nach Abzug von $t_j(X-n)$ hat die untere Grenze den Wert $nt_j$, die obere konvergiert für wachsende N gegen $t_j(n+T_h j/3)$. Die folgende endliche Prüfung gilt an allen fünf Stellen je Fall
$$\left\lfloor t_j(n+j/3)\right\rfloor=
\left\lfloor t_j(n+(1001/1000)j/3)\right\rfloor=
\left\lfloor nt_j(1+1/(3n))^j\right\rfloor.$$
Der Grenzwert liegt strikt zwischen den ersten beiden ungerundeten Zahlen. Daher stabilisiert sich der Boden für hinreichend großes N. Die Mindesthöhe ist unwirksam. Die alte B-Hülle enthält die neue vordere, weil das Präfix exakt ist. Einsetzen von $2^{a_{h+j}}t_{j+1}=3t_j$ zeigt, dass jede Belegung einschließlich ihrer Fehler unverändert übertragen wird. Die zwölf richtigen lokalen Anfangsschritte werden mittransportiert. Auch die frühen falschen Tiefen bei lokalem Index 13 bzw. 12 bleiben erhalten.

## 3. Suffix und positive Bilanz

Schließe mit $H=h+8$ Zweien. Die Rückwärtswerte sind $1+(4/3)^j(N-1)$ für $1\le j\le H$. Sie sind ungerade, dreierfrei, strikt wachsend und größer als N. Für $q=k-h$ folgt
$$x_q/T_q=\rho[N-1+(3/4)^h],\quad \rho=2^A/3^k.$$
Wähle $k=h+p+3m+816+128+H$, $A=\lceil k\alpha\rceil$ und m beliebig groß mit $1.01<\rho<1.02$. Das ist wegen der Dichtheit von $3\alpha$ modulo eins möglich. Beide Dezimalgrenzen bezeichnen exakte rationale Zahlen. Bei festem h und hinreichend großem N liegt die rückwärtige obere Normgrenze über sämtlichen vorderen Fenstergrenzen, die nach Division durch das jeweilige globale T gleich $(X/T_h)B^j=N+O_h(1)$ sind. Die normierte rückwärtige Untergrenze geht für festes N bei wachsendem m wegen $B^{q-h-j}$ gegen null. Damit greift keine hintere Einschränkung im Fenster. Zugleich gilt $\rho<B^k$. Die Wahlreihenfolge ist h, dann N, dann m. Eine gemeinsame Verschiebung beider Endhüllen stünde im Widerspruch zu ihren verschiedenen Steigungen.

## 4. Die verbleibenden Tiefen

Vom Gesamtbudget ziehe $S_h+s_p+34\cdot36+384+2H+4m$ ab und schreibe den Rest $3v+d$ mit $0\le d<3$. Es gilt $v/m\to\alpha-4/3\in(0,1)$. Setze nach den beiden Anfangsteilen zunächst $m-v$ unabhängig gewählte Blöcke 112 oder 121 und danach v Blöcke 223 oder 232. Es folgen 34 Korrekturblöcke der Länge 24. Typ I ist zwölfmal 12, Typ II ersetzt das erste Paar durch 21. Die Aktionen modulo 35 sind x bzw. x+8, geprüft mit [familie_runde34.py](familie_runde34.py). Danach folgen 128 Dreier mit erstem Wert $3+d$ und das festgelegte Zweiersuffix. Wähle 0 bis 34 Blöcke vom Typ II, diese jeweils zuerst. Weil 8 invertierbar und der letzte Abschnitt modulo 35 bijektiv ist, fixiert eine Wahl N modulo 35. Keine volle affine Schließung ist nötig.

Die Einsenläufe bleiben höchstens sechs. Die steigende Blockphase erhöht T je Block um den Faktor 27/16 und fällt auch innerhalb der Blöcke nie unter ihre Anfangslage. Die zweite Phase sinkt. An ihrem Ende gilt
$$T= \rho^{-1}(4/3)^H\,2^{384+d}3^{-128}(8/9)^{408}>2.$$
Die korrigierenden Paare haben Faktor 9/8 mit höchstens vorübergehendem Faktor 3/4. Danach sinkt die homogene Höhe bis $1/\rho$ am Ende. Die letzte innere Höhe ist $4/(3\rho)>1$. Somit gilt V1 am alten Fenster einschließlich seines Folgezustands. Wegen $i=h+r>4380$ besitzt das alte Profil einen gemeinsamen Nullweg.

## 5. Positionsweise D03, Packung und echte Lücken

Die Präfixanstiege sind exakt. Der Anstieg ab h ist mit X exakt, weil die ersten zwölf lokalen Tiefen stimmen. An jedem späteren Anstiegsbeginn j der Länge $l\le6$ wähle den ersten Vertreter $x\ge\max(N+2,NT_j)$ mit $x+1\equiv2^{l+1}\bmod2^{l+2}$. Er liegt weniger als 258 über $NT_j$. Sein Ende $y=(3/2)^l(x+1)-1$ ist der verlangte ungerade Endwert. Der normierte Überschuss am Beginn ist höchstens 258, am Ende höchstens 259, weil $T_j\ge1$. Beide passen in die alten B-Intervalle mit normierter Breite mindestens $j/3>1460$. Die festgelegten rückwärtigen Stellen sind reine Abstiege. Keine Phase überbrückt die Randnähte unkontrolliert.

Für jedes feste h,N wähle
$$L=h+p+944+H+3\lceil4\log_2 k\rceil+12.$$
Für große m gilt $L<k/2$. Bei jeder festen Korrektur enthält ein erstes L-Stück mindestens $\lceil4\log_2 k\rceil$ vollständige freie Blöcke. Untersuche zwei verschiedene Starts, richte sie mit Abstand zwischen 1 und $k/2$ aus und entrolle ab dem ersten. Die letzte Stelle jedes vollständigen freien Blocks unterscheidet seine beiden gleichwahrscheinlichen Möglichkeiten. Ihre Vergleichsstelle liegt später außerhalb dieses Blocks. Beim Aufdecken von hinten kostet jede Übereinstimmung einen Faktor 1/2. Überlappungen stören nicht, da die Gesamtlänge unter k bleibt. Die Vereinigungsgrenze für alle Starts und alle 35 Korrekturen ist höchstens $35k^2 k^{-4}<1$. Eine Wahl vermeidet sämtliche Wiederholungen dieser Länge, also auch jede kleinere Periode des Worts. Jeder wiederholte Kontext hat Länge unter L. Bei maximaler Tiefe fünf bleiben seine M02-Kosten unter $4k\,2^{5L}3^L$, polynomial in k bei festem h. Die Gipfelhöhe wächst mindestens mit $(27/16)^{m-v}$, also exponentiell. Dies beweist die geforderte globale M02-Prüfung.

Links vom Fenster liegen r Schritte. Lokale Mehrdeutigkeit folgt auch für die vordere V2-Hülle an einer Kante fern der Reserveschritte. Für zwei benachbarte lokale Tiefen $a_j,a_{j+1}$ ist die exakte Startweite $3\cdot2^{1+a_j+a_{j+1}}$. Bei genügend breiter vorderer Hülle passen zwei Vertreter, die am nächsten Index wegen der Faktorgrenze wieder in der Hülle liegen. Die endlichen konkreten Stellen werden im [Prüfer](modelle_runde35.py) bestimmt. Rechts wachsen die Breiten in der steigenden Blockphase unbeschränkt und die hintere Obergrenze liegt dort in normierten Einheiten über $N+0.009N$ für großes N. Wähle eine hinreichend hohe, aber nach Festlegung von h,N feste Blocknummer, dann m groß. Die hintere Untergrenze wird dort unwirksam. Zwei verschiedene Vertreter nahe der vorderen Untergrenze passen somit an beiden Enden einer Kante. Das garantiert lokale Offenheit, keine zwei vollständigen exakten Bahnen vom selben N.

## 6. Was damit überdeckt ist

Die ausgeschlossenen Klassen umfassen für jede der beiden lokalen Formen alle Ergänzungen mit den beschriebenen verschobenen Boxen. Der Nachweis gibt unbeschränkt viele zulässige Prüflängen und vollständige Vergleichswörter. Beim kontrollierten h=4655 ist $S_h=7378$. Der CRT-Test arbeitet dort mit 14898 bzw. 14906 Bit langen Ankern. Er prüft die Anfangsrechnung, keine konkrete astronomische Komplettdatei.

**Die Ungenauigkeit bleibt relativ zum Rand begrenzt.** Bei fortgesetzter exakter Prüfung scheitern die Konstruktionen bei h+13 bzw. h+12. Die Familie vermeidet feste absolute Frühfehler, verschiebt aber einen bekannten relativen Fehler mit dem Prüfende. Weder beliebig große beidseitige Sicherheitsabstände noch eine Überdeckung sämtlicher Wörter sind bewiesen.
