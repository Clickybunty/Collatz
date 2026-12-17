# Mathematische Anlage zur Beratung vor Runde 35

[Entscheidungsvorlage](FORSCHUNGSBERATUNG_RUNDE_35.md) · Stand [8ba4437](https://github.com/Clickybunty/Collatz/tree/8ba44370e4ccea25944af1c3355a1fc6dc61effd). Vorrechnungen, Vorschläge und offene Ziele sind getrennt. Keine neue Wortsuche oder Lean-Entwicklung.

## Notation und Reichweite

$N=x_0$ ist das angenommene ungerade Minimum, $D_i=2^{a_i}$, $a_i\ge1$, $S_j=\sum_{i<j}a_i$, $A=S_k$, $T_j=3^j/2^{S_j}$. Die klassischen Schritte erfüllen $D_ix_{i+1}=3x_i+1$. Im Vergleichsmodell steht rechts zusätzlich $e_i$. Echte Schritte haben immer Fehler null. Bei zyklischen Summen ist $x_k=x_0$. Bei Teilwegen sind beide Enden ausdrücklich verschiedene Variablen, soweit nicht vorgegeben. k zählt ungerade Schritte.

## V1 · Wann ein spätes Fenster zwangsläufig einen Nullweg hat

**Vorrechnung mit Beweis.** Dies halte ich für die wichtigste Grenze des ursprünglichen Vorschlags. Benutze genau das [Profil B aus Runde 34](COLLATZ_RUNDE34_VERGLEICHSGRUNDLAGE.md) für die inneren Zustände $i,\ldots,i+r$, mit einer Eingangstiefe vor i und bekannter Ausgangstiefe auch an $i+r$. Keine zusätzlichen gemeinsamen Bedingungen außer der Identifikation von Zuständen und Fehlergleichheiten. Setze $b=i+r$ und für $i\le j\le b$
$$R_j=\sum_{\ell=i}^{j-1}\frac1{3T_\ell},\quad
L=\max_j\left(\max(0,(N+2)/T_j-N)-R_j\right),\quad
U=\min_j\left(N[(1+1/(3N))^j-1]-R_j\right).$$

Ein exakter Teilweg ist vollständig durch $\theta=x_i/T_i-N$ bestimmt. Es gilt $x_j=T_j(N+\theta+R_j)$. Folglich sind sämtliche reellen Höhenbedingungen genau $L\le\theta\le U$. Die ganzzahligen Schritte einschließlich der Ausgangsbewertung an b verlangen **eine** Startklasse modulo $2^{S_b-S_i+a_b+1}$. Die Eingangsklasse $x_i\equiv(-1)^{a_{i-1}}\bmod3$ verdreifacht die Weite. Alle späteren Eingangsklassen folgen automatisch.

Zur Begründung der Zweierklasse setze am Ende einen beliebigen ungeraden Nachfolger an. Rückwärts ergibt jede Tiefe a aus dem Rest des Nachfolgers modulo $2^t$ genau eine Klasse des Vorgängers modulo $2^{t+a}$, da 3 invertierbar ist. Diese Klasse garantiert vorwärts die geforderte Teilbarkeit und den vorgeschriebenen ungeraden Quotientenrest. Beginn mit t=1 nach der letzten Ausgangstiefe. Die Dreierklasse folgt per CRT. Dies verlangt keinen ganzzahligen Rückwärtsweg aus einem vorab festgelegten Endwert.

Sei $x_i\equiv z\bmod m$ diese Klasse. Das exakte Kriterium ist
$$z+m\left\lceil\frac{T_i(N+L)-z}{m}\right\rceil\le T_i(N+U).$$
Insbesondere erzwingt $U-L\ge m/T_i$ unabhängig von der Phase einen gemeinsamen Nullweg. Die normierte Weite vereinfacht sich zu
$$\frac m{T_i}=\frac{6\cdot3^r\,2^{a_b}}{T_b}=\frac{18\cdot3^r}{T_{b+1}}.$$

**Folgerung.** Wenn $T_j\ge1$ auf dem Fenster, gilt $L\le2$. Wegen $R_j\le(j-i)/3$ und Bernoulli gilt $U\ge i/3$. Somit ist L4 unmöglich, sobald
$$i\ge 6+54\cdot3^r/T_{b+1}.$$
Unter der zusätzlichen Annahme $T_{b+1}\ge1$ genügt bei vier Schritten bereits $i\ge4380$. Bei höchstens zwölf Schritten genügt ein endlicher einheitlicher Grenzwert $6+54\cdot3^{12}$. Der Nachweis gibt eine hinreichende Schwelle, keine scharfe. Für i darunter kann schon die konkrete Phase einen Nullweg liefern.

**Bedeutung für P1.** Liegt das Fenster hinter einem wachsenden exakten Anfang, wächst i mit. Die Fortsetzungsstrategie mit durchweg $T\ge1$ aus [Runde 34](COLLATZ_RUNDE34_L5_TRANSFER.md) kann bei beschränkter Fensterlänge im unveränderten B-Profil das Ziel nicht für alle h erreichen. Selbst beliebig große einzelne Tiefen helfen unter der Zusatzannahme am Folgezustand nicht. Aus $x_j\ge N+2$ folgt jedoch keineswegs $T_j\ge1$. Ein Absinken unter eins, eine enge Mindesthöhenschranke oder schärfere lokale Gitter müssen gesondert behandelt werden. Auch Injektivität oder ein zusätzlicher exakter Kontext kann den konstruierten Nullweg entfernen. Der Satz entscheidet das ursprüngliche offene Lemma ohne Zusatzannahmen nicht.

**Redundanz und Zirkelschluss.** Der direkte Nulltest ist stärker als die bloße Prüfung der Vorzeichen. Als Kostenvergleich und als analytische Grenze verwenden. Ein negativer Nulltest darf keinen L4-Treffer begründen. Die Größen $R_j$ beziehen sich nur auf das kurze Fenster. Wird es auf einen ganzen Umlauf ausgedehnt und die Rückkehr gefordert, entsteht wieder G02. Lean-Anschluss über R34.envelope, R32.partialPath, R32.uniqueLift und die offenen Wortklassen aus M01.

**Kontrolle an den vorhandenen Daten.** Die Rückwärtsrechnung für die fünf Tiefen einschließlich Ausgangskontext und die Schnittrechnung für alle fünf Höhen ergeben folgende Werte. Die Intervalle beziehen sich auf den ganzzahligen Start vor Anwendung der Restklasse.

| Fall aus Runde 34 | Startintervall | Klasse | erster Vertreter ab Untergrenze |
|---|---|---|---:|
| [A](research/round34/A.json) | 271659 bis 271841 | 659 modulo 6144 | 277139 |
| [B](research/round34/B.json) | 28438 bis 28483 | 619 modulo 1536 | 29803 |

Beide Vertreter überschreiten das obere Ende. Das reproduziert unabhängig das Fehlen eines gemeinsamen exakten Weges. Die zusätzlichen positiven Einzelzeugen und das Scheitern der gemeinsamen Vorzeichen folgen erst aus der [vollständigen Fehlerprojektion](COLLATZ_RUNDE34_L4_VORZEICHENTRENNUNG.md).

## V2 · Neu verankerte Hüllen und beidseitige Progressionen

**Kandidat mit elementarer Herleitung.** Prüfe zuerst exakt bis p=h und rückwärts bis $q=k-h$. Für $p<j<q$ seien $V=T_j/T_p,\ W=T_q/T_j,\ B=1+1/(3N)$. Für jede tatsächliche Bahn mit Minimum N gilt
$$\max(N+2,Vx_p,x_q/(WB^{q-j}))\le x_j\le
\min(Vx_pB^{j-p},x_q/W).$$
Jeder Faktor $(3+1/x_\ell)/2^{a_\ell}$ liegt zwischen $3/2^{a_\ell}$ und $3B/2^{a_\ell}$. Multiplikation liefert die Hüllen. Zusätzlich mit dem alten B-Profil schneiden. Für ein rein einseitig begründetes Zertifikat nur den jeweiligen Teil benutzen. Ein striktes Ende ist bei positiver Weglänge auf der homogenen Seite zulässig. Keine exakte Offsetaddition über die Lücken.

Die Breite der vorderen Hülle ist $Vx_p(B^{j-p}-1)$. Für festes $j-p$ und beschränktes $Vx_p/N$ bleibt sie bei wachsendem N beschränkt. Genau dies kann die Verbreiterung aus V1 vermeiden. Ohne Kontrolle des Höhenverhältnisses folgt diese Zusage nicht. Beide Seiten schränken dasselbe x ein. Getrennte Belegungen reichen nicht.

**Anker.** Ein festes exaktes Präfix verlangt eine Klasse modulo $2^{S_h+1}$. Beim Suffix der Länge h und Tiefe insgesamt H gilt $2^H N=3^h x_q+P_{\rm suf}$, wobei der Offset mit Startwert null und den lokalen Tiefen aufgebaut wird. Integrale Rückwärtsrechnung entspricht einer Klasse modulo $3^h$. Das folgt durch schrittweises Auflösen von $3y=2^a x-1$ oder sukzessive Reduktion der zusammengesetzten Gleichung. Die Zwischenzustände sind ungerade und alle außer dem ältesten bereits als Nachfolger dreierfrei. Für den ältesten Zustand schließe von den drei Hebungen modulo $3^{h+1}$ diejenige mit $x_q=0\bmod3$ aus.

Damit genügt zur Erhaltung eines gewählten Zweigs
$$Q=\operatorname{kgV}\left(2^{S_h+1},3^{h+1},\{2^{S_j}m_j\}_{j\in J},5,7\right)$$
für feste weitere Zustandsmoduli $m_j$ an den Stellen J und unveränderte Endresttests am selben Wort. Das kgV ist hinreichend und häufig unnötig groß. Zuerst muss überhaupt eine kompatible Klasse existieren. Bei separat geforderten Resten gilt Verträglichkeit modulo jedem gemeinsamen ggT. Variable Primfaktoren von N, Größenvergleiche und Positionshüllen werden dadurch nicht garantiert.

**Wichtige Grenze.** Die nach vorn verschobene Höhe wächst pro Ankerschritt um $QT_j$, die vom exakten Ende rückwärts verschobene um $QT_j/T_k$. Bei positiver Bilanz sind das verschiedene Steigungen. Deshalb darf der alte L5-Transport nicht unverändert auf den Schnitt beider Hüllen angewandt werden. Die relative Drift der beiden homogenen Anteile beträgt $1/T_k-1$. Sie muss mit den Breiten gemeinsam kontrolliert werden. Bei festem Wort endet ohnehin das zulässige Ankerintervall.

**Kontrollkonstruktion.** Ein Anfang aus 12-Paaren (Tiefen 1,2), bei ungeradem h mit abschließender Eins, bleibt oberhalb N. Ein Ende aus h Zweien liefert rückwärts $1+(4/3)^j(N-1)$ für $j\le h$. Mit $N\equiv1\bmod3^{h+1}$ und der Präfixklasse sind beide Enden für beliebiges h gleichzeitig realisierbar. Der lange Zweierlauf ist absichtlich ein schwieriger M02-Test. Dieses Beispiel löst weder lokale D03 noch L4 noch die Gesamtbilanz. Eine unabhängige Familie für beide Enden ist also leicht, deren Verbindung mit einem trennenden Fenster bleibt offen.

**Gegenprobe und Anschluss.** Ein Anker, der die alte falsche Tiefe fixiert, bleibt falsch. Ein Fortsetzungstest ohne Abstand zu p oder q kann das Fenster schon exakt bestimmen. Der Nutzen der Hüllen ist allein durch eine Gegenüberstellung mit alten B-Boxen zu messen. Lean-Anschluss R34.envelope, shift, transferFloor und R33.forward. Für die rückwärtige Hülle sind neue Aussagen nötig.

## V3 · Mindestmasse mit erzwungenen hohen Rängen

**Aussage.** Seien die k Zustände verschieden, ungerade, dreierfrei und mindestens N mit Minimum N. Bezeichne $b_j$ für $j=0,\ldots,k-1$ die aufsteigenden ungeraden dreierfreien Zahlen ab N. Für $N\equiv1\bmod6$ gilt $b_{2t}=N+6t,\ b_{2t+1}=N+6t+4$, für Rest 5 steht am Ende +2. Dann $F\ge\sum(b_j-1)$. Dies ist scharf für genau diese Mengenvorgaben. Der lineare N-Term bleibt, der quadratische Term wächst asymptotisch von $k^2$ auf $3k^2/2$ bei einem Fehler der Ordnung k.

Bei $n_1$ Anstiegen müssen $n_1$ verschiedene Nachfolger mindestens $(3N+1)/2$ erreichen. Setze $m=n_1$ oder als schwächere, allein aus A bekannte Zahl $m=2k-A$. Für die letzten m sortierten Ränge darf man zusätzlich die m kleinsten ungeraden dreierfreien Zahlen ab $(3N+1)/2$ als koordinatenweise Untergrenzen ansetzen und je Rang das Maximum nehmen. Noch schärfer ist für die tatsächlichen Anstiegsnachfolger die Klasse 5 modulo 6. Für den t-ten dieser m Werte ist deren t-ter Vertreter eine Untergrenze auch für den t-ten Wert der höchsten m Ränge. Die höchsten Ränge selbst müssen nicht alle diese Klasse besitzen.

**Beweis.** Die j-te sortierte Zahl kann die j-te erlaubte Zahl nicht unterschreiten. Eine Teilmenge von Größe m wird koordinatenweise von den höchsten m Rängen dominiert. Schließlich $2k-A=n_1-\sum_{a\ge3}(a-2)n_a$. Weitere Schwellen liefern die Quellen von Abstiegen der Tiefe a durch $x_i\ge(2^aN-1)/3$. Überlappende Gruppen nicht addieren. Eine Stelle kann sowohl Anstiegsziel als auch Abstiegsquelle sein.

**Nutzen und Risiken.** M02 gibt eine Spanne, die Summe braucht die ganze Rangfolge. Ein ferner Einzelwert genügt für eine große Spanne. Rangkosten liefern zusätzlich Masseninformation. Gleichheit bei den ersten k zulässigen Zahlen ist kein Zyklusbeispiel. Ohne Injektivität reicht eine konstante Zustandsliste als Gegenmodell zur quadratischen Verstärkung. Der Beweis setzt kein Rückkehrpolynom ein. Lean-Anschluss Cycle.inj, directions und segmentWidth. Die schärfste Grenze bei festgelegten Einzelmengen folgt in V4.

## V4 · Gemeinsame Kapazität statt getrennter Summen

**Aussage.** Fixiere für jeden Index j eine endliche, unabhängig notwendige Menge $X_j$ und die Menge $\mathcal M$ aller injektiven Wahlen $x_j\in X_j$, mit fixiertem Minimum an 0. Sei
$$C(x)=\sum_j (4-D_{j-1})x_j,\qquad F(x)=\sum_j(x_j-1).$$
Leeres $\mathcal M$ ist bereits ein Packungskonflikt. Andernfalls gilt für einen Zyklus
$$\min_{\mathcal M}F\le\max_{\mathcal M}C,\qquad
\min_{\mathcal M}(C-F)\le0\le\max_{\mathcal M}(C-F).$$
Die zweite Forderung impliziert die erste. Bei ganzzahligen Werten kann die Null trotz des Intervalls fehlen. Für die schärfste reine Massengrenze in diesem Modell minimiere F als gewichtetes bipartites Zuordnungsproblem mit Einheitskapazität pro Wert. Kein bloßes Sortieren bei überlappenden Listen.

**Kurzes duales Zertifikat.** Für $w_j=3-D_{j-1}$ gilt $C-F=k+\sum_j w_jx_j$. Finde rationale $u_j$ und $v_s\ge0$ für alle vorkommenden Werte s mit $u_j+v_s\ge w_js$ auf jeder erlaubten Kante. Dann
$$C-F\le k+\sum_j u_j+\sum_s v_s.$$
Ist dies strikt negativ, ist das Profil ausgeschlossen. Für die andere Seite die Zielfunktion negieren, einschließlich der Konstante. Der Beweis summiert die Kanten und nutzt die Einmaligkeit der Werte. Ein vollständiger Optimierer ist für die Prüfung entbehrlich. Bei zwei Stellen mit gemeinsamer Liste {5,11} und Gewichten 1,1 ist die unabhängige Obergrenze 22, die gemeinsame 16. $u_1=u_2=5,v_{11}=6,v_5=0$ belegt sie. Dies ist eine Methodenprobe, kein behauptetes Collatz-Wort.

**Verschärfung.** Ist aus einer unabhängigen Bedingung $F\ge L_*$ bekannt, maximiere für $\lambda\ge0$ den Ausdruck $C-F+\lambda(F-L_*)$. Jede negative Obergrenze genügt. Ist $L_*=\min_{\mathcal M}F$, verbessert dies die exakte Maximierung von $C-F$ nicht. Interessant sind zusätzliche Schnittdaten, etwa eine aus der Logbilanz abgeleitete Massengrenze oder gemeinsame Fensterzeugen. Beschränke in der stärkeren Variante die zulässigen Belegungen eines kurzen Blocks auf seine vollständigen gemeinsamen Tupel, einschließlich der benutzten Zustandswerte. Bei mehreren überlappenden Blöcken ist eine gewöhnliche Zuordnung im Allgemeinen nicht mehr exakt.

**Abgrenzung.** Die Einzelschranke für C nutzt für Tiefe eins die oberen Nachfolgergrenzen und für Tiefe ab drei die unteren. Die negativen Beiträge selbst werden dabei nach oben beschränkt, ihre Beträge nach unten. Für eine untere Grenze von C umgekehrt. Tiefe zwei trägt in C nichts, in $C-F$ aber Gewicht −1. Ihre Werte verbrauchen außerdem Plätze. Ein gemeinsames Intervall um null ist keine Erfüllbarkeitszusage. G04 allein ist alt, die zusätzliche Zuordnung ist der zu prüfende Beitrag. Keine Domäne aus einer bereits vollständig rekonstruierten Rückkehr verwenden. Lean-Anschluss R34.separate, R34.gridCost und Cycle.inj, neu erforderlich ist die gewichtete Summe über eine injektive Abbildung.

## V5 · Teilbilanz mit Rand und Fehlern

**Aussage.** Für $u<v$ und ausschließlich die Fehlerdefinitionen gilt
$$F_{uv}=\sum_{i=u}^{v-1}(4-D_i)x_{i+1}+4(x_u-x_v)+\sum_{i=u}^{v-1}e_i,\qquad F_{uv}=\sum_{i=u}^{v-1}(x_i-1).$$
Für Gewichte $b_i$ ist statt $4(x_u-x_v)$ der Term
$$4\left(b_ux_u-b_{v-1}x_v+\sum_{j=u+1}^{v-1}(b_j-b_{j-1})x_j\right)$$
zu verwenden, alle anderen Summanden mit ihrem jeweiligen $b_i$ multipliziert. Das folgt durch Subtraktion zweier verschobener Summen. Bei Komponenten wird der Fehlerkoeffizient zur Summe der b an ihren Stellen.

**Kandidat für eine Anwendung.** Liefert eine unabhängige Injektivitätsrechnung $F_{uv}\ge L$ und eine äußere gemeinsame Rechnung für Kapazität plus Rand höchstens H, so gilt $\sum_C m_Ce_C\ge L-H$, wobei $m_C$ die Vorkommenszahl ist. Aus L3 komme $\sum_C W_Ce_C\le B$ mit positiven Gewichten. Für nichtnegative Fehler folgt
$$L-H\le B\max_C(m_C/W_C).$$
Bei ganzzahligen Fehlern kann man die rechte Seite durch Maximierung über $e_C\in d_C\mathbb Z_{\ge0}$ verkleinern. Prüfe Restzweige vor der Rundung. Bei unterstellter exakter Bahn genügt schon $L>H$ zum Ausschluss. Der Zusatz mit B misst, wie viel weiter die Relaxation reicht. Er liefert dann keinen zweiten unabhängigen Zyklusausschluss.

**Wichtigster Redundanztest.** Bei vollständigem Umlauf gilt $F=C+\sum e_i$. Fügt man $F=C$ und alle $e_i\ge0$ zugleich hinzu, ist jedes $e_i=0$. Das rekonstruiert alle Schritte. Ebenso wäre der exakte Teilweg mit Randgleichheit und nur nichtnegativen Fehlern bereits vollständig erzwungen. Keine solche Kombination als neue Synergie ausgeben. Ohne Randterm scheitert die Formel schon bei $7\to11$. Lean-Anschluss R32.partialPath, R34.gridCost, R34.separate und R34.exactStep.

## V6 · Lokales gemeinsames c

**Aussage.** Bei $D_i y=3x+c$ mit demselben positiven ungeraden c und unabhängigen endlichen Paarmengen $P_i$ muss
$$c\in\bigcap_i\{D_i y-3x:(x,y)\in P_i\}\cap(1+2\mathbb Z)_{>0}.$$
Für getrennte Kopien ist dies hinreichend, bei gemeinsamen Zuständen nur notwendig. Gewichte über mehrere Schritte ergeben $2^{S_v-S_u}z-3^{v-u}x=cP_{uv}$ mit dem nur lokal berechneten Plus-eins-Offset $P_{uv}>0$. Ein erlaubtes Endpaar liefert somit einen rationalen Kandidaten, zu prüfen auf Ganzzahligkeit, Parität und gemeinsame Erreichbarkeit.

**Beispiel.** Schon $x\equiv3,\ y\equiv7\bmod8$ und D=2 erzwingen $c\equiv5\bmod8$, also $c\ge5$. Die Kante 19 nach 31 erreicht die Grenze. Sie ist eine lokale Kontrolle, keine aus dem Wort allein erzwungene Klasse. Die vollständige Schleife 19,31,49 mit Tiefen 1,1,3 hat $G=32-27=5$, $P=9+6+4=19$. Für die lokale Variante dürfen die Klassen nicht erst aus diesem Fixpunkt gewonnen sein.

**Verbindung.** Gegenüber dem klassischen Modell ist jetzt $e_i=c-1$ auf allen Kanten derselbe gerade Fehler. Ein L4-Ausschluss des gesamten Orthanten schließt auf denselben Boxen auch diesen Strahl aus. Klassische Höhenhüllen und Ausgangsreste dürfen aber nicht für freies c übernommen werden. Neu herleiten mit Faktor $1+c/(3N)$ und $3x+c\equiv2^a\bmod2^{a+1}$. Ein unabhängiger Test für $c>1$ muss insbesondere c=1 aus zulässigen lokalen Daten entfernen. Bei vollständigem Umlauf fällt die Rechnung auf den Nenner zurück. Lean-Anschluss R33.glue, R33.elimCut, canonical und denominator.

## V7 · Offener Existenztest mit messbarem Zusatzgewinn

**Mein erster experimenteller Kandidat.** Es gibt bei h=14 ein primitives Wort mit $2^A>3^k$, ungeradem $N>914$ und den in der [Beratung](FORSCHUNGSBERATUNG_RUNDE_35.md) präzisierten Kontrollen, dessen unveränderte B-Boxen einen gemeinsamen Nullweg enthalten, dessen nach V2 neu verankerte Boxen dagegen alle fünf L4-Anforderungen erfüllen. Beide Hälften sind gemischt, je zwei bis sechs Schritte lang, gleiche Tiefen bis Abstand drei werden verbunden, mindestens zwei Komponenten überqueren den Schnitt. Alle Bedingungen beziehen sich auf dieselbe Rotation. Auf beiden Seiten bleiben echte Lücken.

**Beweisweg.** Zuerst Endklassen und Tiefenbudgets, dann analytische Breite und Restphase, dann zwei exakte Einzelzeugen und ein gemeinsamer entkoppelter nichtnegativer Weg. Erst danach die vollständige gekoppelte Liste erzeugen. Das alte Nullbeispiel darf nicht zur Domänenbildung dienen. Scheitert bereits eine Einzelhälfte, ist der Kandidat für diesen Satz ungeeignet. Ein überlebender gemeinsamer Nullweg in den engeren Boxen beendet diesen Versuch. Die Alternative ohne alten Nullweg ist als schwächerer Erfolg gesondert zu berichten. Das alte B-Profil könnte bei h=14 selbst schon trennen.

**Bedeutung.** Dies würde den Nutzen der neuen Verankerung belegen. Es ist kein Beweis, dass sie schneller als direkte lokale Fortsetzung ist. Für h=20 wiederholen und erst dann eine Folge mit wachsendem h anstreben. Die Vorrechnung V1 begrenzt das alte Verfahren, gibt aber keinen Existenzbeweis für das neue. Lean-Anschluss R34.minimal, projectB, witnessesB, cycleB und envelope.
