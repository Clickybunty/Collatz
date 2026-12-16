# Runde 28 · P1 · Eine Blocklänge genügt für den Anstieg

## A · LEAN-VERIFIZIERT

Für positive Tiefenwörter w der Länge l mit Summe H seien $S_j$ die Summen vor Position j und $B(w)=\sum_{j<l}3^{l-1-j}2^{S_j}$. Schreibe $T_{l,H}=\sum_w B(w)$, $C_{l,H}$ für die Anzahl und $V_{l,H}=\sum_{j\ge l}C_{j,H}$. Für $l,H\ge1$ gilt
$$
T_{l,H}+2^H V_{l,H}\le 3\cdot4^{H-1}.
$$
Das beweist insbesondere A. In [OffsetMass](formal/lean/CollatzFormal/OffsetMass.lean) zählen die Argumente von W, mass und tail ab 0, also $l-1,H-1$. readSpec identifiziert die in umgekehrter Reihenfolge gespeicherten Listen mit dem Projekt-Offset. memW, countW und tailDiff geben die Mitgliedschaft, $\binom{H-1}{l-1}$ und die Differenz der Anzahlen. Die Interpretation von tail als endliche Restsumme folgt auch durch seine Rekursion mit verschwindendem Wert für $l>H$.

**Endlicher Beweis.** Setze $R=T+2^H V$. Beim Übergang von H zu $H+1$ entsteht ein Wort der Länge $l+1$ entweder durch Erhöhen seiner letzten Tiefe oder durch Anhängen einer 1. Ersteres lässt den Offset unverändert, letzteres ergibt $3B+2^H$. Die Fälle sind disjunkt und eindeutig umkehrbar. Damit
$$
T_{l+1,H+1}=T_{l+1,H}+3T_{l,H}+2^H C_{l,H},\qquad
V_{l+1,H+1}=V_{l+1,H}+V_{l,H}.
$$
Wegen $V_{l,H}-V_{l+1,H}=C_{l,H}$ folgt $R_{l+1,H+1}=R_{l+1,H}+3R_{l,H}$. Für Länge 1 ist $R_{1,H}=1+2^H2^{H-1}$ durch freie Wahl der H−1 Schnitte, also höchstens $3\cdot4^{H-1}$. Bei $H=1$ sind längere Wörter unmöglich. Induktion über H beendet den Beweis. Bei $l=H$ gibt es nur Einsen mit Offset $3^H-2^H$. Bei $l>H$ ist die Summe leer.

## Alternative und asymptotische Schärfe · MATHEMATISCH BEWIESEN

Mit $F=z/(1-z)$ und $D=z/(2-z)$ ergibt die Aufteilung nach der Länge t des verbleibenden Suffixes
$$
\sum_{H\ge l} T_{l,H} z^H/2^H
=\sum_{t=1}^l 3^{t-1}F^{l-t}D^t
=\frac{1-z}{1-2z}\big((3D)^l-F^l\big).
$$
Die ersten Teile liefern jeweils F, die letzten t jeweils D wegen der Division durch ihre Zweierpotenzen. Multiplikation mit $3D-F$ bestätigt die Teleskopierung. Der Vorfaktor hat Koeffizienten höchstens $2^j$. Weglassen des subtrahierten Terms ergibt $T_{l,H}/2^H<2^H(3D(1/2))^l=2^H$ durch den positiven Rest oberhalb H.

Genauer gilt $\lim_{H\to\infty}\max_l T_{l,H}/4^H=1/2$. Dies betrifft die asymptotische Konstante. Setze $z=s/2$. Die Potenzen werden zu erzeugenden Funktionen der Summen $Y_p$ von l unabhängigen geometrischen Wartezeiten mit Erfolgschance p auf den positiven ganzen Zahlen, für $p=3/4$ bzw. $1/2$. Das ist eine Identität für Kompositionsgewichte ohne Zufallsannahme für Bahnen. Der Vorfaktor ist $(1+1/(1-s))/2$. Also ist die normierte Masse die halbe Differenz der Werte $\Pr(Y_p\le H)+\Pr(Y_p=H)$ für die beiden p. Die Punktmasse bei $3/4$ ist gleich $3/4$ mal der Binomialmasse bei $l-1$ in $H-1$ Versuchen. Sie geht gleichmäßig gegen null. Denn durch den Quotienten benachbarter Terme liegt das Maximum bei $\lfloor 3H/4\rfloor$ (ggf. mit Nachbar), wo die Stirlingformel $O(H^{-1/2})$ gibt. Dies liefert die obere Grenze. Für $l=\lfloor3H/5\rfloor$ gehen die beiden Verteilungsfunktionen gegen 1 bzw. 0 durch Tschebyscheff mit Mittel $l/p$ und Varianz $l(1-p)/p^2$. Diese Wahl erfüllt sogar $3^l<2^H$ wegen $27<32$.

**NUMERISCH GEPRÜFT.** Eine unabhängige Rekursion über alle nächsten positiven Tiefen bis H=10 (insgesamt 1023 Wörter) fand keine Verletzung. Bei H=3 ergeben sich für die Längen 1 bis 3 die Summen 1,12,19, bei H=5 die Summen 1,42,188,326,211. Kein Startzahlenscan.

## Vom Wort zu den Randwerten

Sei das gesamte positive Tiefenwort primitiv, $k>1$, $G=2^A-3^k>0$. Es definiert über die Rotationsquotienten einen rationalen Umlauf. Nach [G03 und Normalisierung](formal/lean/CollatzFormal/IntegerClosure.lean) sind alle Werte $Z/q$ mit gemeinsamem gekürztem Nenner $q=G/\gcd(G,B_k)$, ungeraden positiven Zählern und ungeradem q. Die Gleichung $2^{a_i}Z_{i+1}=3Z_i+q$ erzwingt die exakte Zweierbewertung. Gleiche Zähler würden alle künftigen Tiefen gleich machen, entgegen Primitivität. Bei $q=1$ erhält man die beschleunigte ganzzahlige Bahn. Diese Übertragung der Voraussetzungen ist MATHEMATISCH BEWIESEN.

Zerlege zyklisch in m nichtleere Blöcke mit gemeinsamer Summe H. Beginne an der kleinsten **Blockgrenze** L, die nicht das globale Minimum sein muss. Schreibe $P=2^H$, $Q_i=3^{l_i}$, $b_i=B(w_i)$ und $X_i$ für die Randzähler. Dann gilt durch Iteration
$$
P X_{i+1}=Q_i X_i+q b_i.
$$
Bei gleichem Wort folgt $2P\mid X_i-X_j$ wegen der ungeraden Zielzähler und des ungeraden Q. Die ungeraden Ziele liefern den zusätzlichen Faktor 2. Die Distanz im rationalen Wert beträgt mindestens $2P/q$. Rotation um eine Blockgrenze erhält die Voraussetzungen. Bei einer Verschiebung des Schnitts ins Blockinnere müssen sie neu geprüft werden.

## C · LEAN-VERIFIZIERT für die Randgleichungen

Sei $Q_i<P$ für alle i, und sei $\mathcal D$ die Menge der tatsächlich verschiedenen Blöcke. Bei Wiederholung folgt
$$
2P^2<q\sum_{w\in\mathcal D} B(w).
$$
Denn die Spannweite erreicht dann mindestens $2P$. Bis zur ersten Stelle t mit $X_t\ge L+2P$ sind alle vorher gestarteten Blöcke verschieden. Summiere $P(X_{i+1}-X_i)=q b_i-(P-Q_i)X_i<q b_i$ für $0\le i<t$. Das liefert C mit strikt positivem Nenner. Schon A schließt für $q=1$ Wiederholungen bei höchstens zwei Längen aus. Die leere Wiederholungsannahme bei m=1 ist unmöglich.

## B für beliebig viele Längen · LEAN-VERIFIZIERT für die Randgleichungen

**Satz.** Bei $q=1$ und $Q_i<P$ für alle i sind sämtliche Blöcke verschieden. Somit
$$
m=r\le\sum_{l\ {\rm verwendet}}\binom{H-1}{l-1}.
$$
Die Injektivität und die Einzelanzahlen sind formal geprüft. Das Zusammenzählen der disjunkten Längenklassen ist eine unmittelbare mathematische Folgerung.

**Beweis.** Sei d die größte Länge. Für jedes nichtleere Wort gilt $2b<QP$. Allgemeiner gilt dies auch für das leere Wort mit $b=0,Q=P=1$. Beim Anhängen einer Tiefe ist $2b'=6b+2P<3QP+2P\le6QP\le Q'P'$.

Für jede kürzere Länge gilt $3Q_i\le3^d<P$. Also $X_{i+1}< X_i/3+P/6\le\max(X_i,P/4)$. Ein längster Block liefert $X_{i+1}<X_i+b_i/P$. Falls es eine erste Überschreitung wie bei C gibt, sind die vorherigen Blöcke verschieden. Iterieren der beiden Abschätzungen liefert
$$
X_t\le L+P/4+T_{d,H}/P\le L+P.
$$
Das widerspricht $X_t\ge L+2P$. Insbesondere ist danach die Schranke $X_i\le L+P$ für alle Randwerte gültig. Im formalen Beweis beschränkt packing die kumulierten Kosten auf der Bildmenge. Kürzere Blöcke kosten dort null, die längsten $4b_i$. Die Grundreserve ist $P^2$ bei Skalierung $4P$. Damit entfällt die Beschränkung auf zwei Längen vollständig.

## Abgrenzung, Gegenprüfung und Reichweite

**BEDINGT BEWIESEN.** Ein primitives Wort mit positiver Potenzdifferenz, einer solchen Zerlegung und mindestens einer Wiederholung hat $G\nmid B_k$. Die Beschränkung kommt aus Startabstand und Gesamtmasse, ohne Nichtteilbarkeit vorauszusetzen. [C11](BEWEISVERSUCH_NULL_KONSTRUKTION.md) erfasst bei gleicher Länge gleiche Nachbarn und doppelte geordnete Nachbarpaare. Für die Blockfolge $u,v,u,w$ mit $u=113,v=122,w=131$ sind alle Paare verschieden und ohne Schleifen. Hier ist $H=5$, $d=3$, $32>27$. Die drei Dreien stehen an Positionen 3,9,11 ab 1, also ist das Wort keine dritte Potenz und wegen der Anzahl der Dreien primitiv. B verwirft es. Es ist kein neuer Längenrekord. Auch der alte [Austauschtest](BEWEISVERSUCH_NICHT_NULL.md) kann bei einzelnen Wörtern greifen. Neue Reichweite gegenüber der Nachbarbedingung ist nachgewiesen, erstmaliger Ausschluss gegenüber allen früheren Verfahren oder der Literatur wird nicht beansprucht. G03 selbst entscheidet ohnehin jedes einzelne konkrete Wort.

**WIDERLEGT** ist der Schluss von globaler auf lokale Kontraktion. Die fünf Blöcke 11,2,2,2,2 haben alle H=2 und zusammen $1024>729$. Der lange Block expandiert wegen $9>4$. Ob B ohne Kontraktionsannahme für ganzzahlige Zyklen gilt, bleibt OFFEN.

**WIDERLEGT** ist eine universelle Zerlegung aller primitiven rationalen Wörter mit Minimum über 1. Beim Umlauf 113 aus Runde 27 ist A=5 prim und m höchstens 3. Sogar mit variablen Summen benötigt jeder kontrahierende Block die einzige Tiefe 3. Allgemein gilt dies für $1^{k-1}a$ mit nur einer größeren Tiefe. Solche Wörter können bereits durch andere Sätze ausscheiden.

### Eine unendliche Familie außerhalb der Voraussetzungen von C11 · BEDINGT BEWIESEN

Für gerades $m\ge4$ wähle beliebig $m-1$ Blöcke aus 11222 und 12122 und hänge 1124 an. Die einzige 4 erzwingt Primitivität. Alle Blöcke haben H=8 und $3^5<256$. Die Länge $k=5m-1$ und die Summe $A=8m$ sind teilerfremd, denn k ist ungerade und zu m teilerfremd. Eine nichttriviale Zerlegung mit gleicher Länge **und** gleicher Summe ist somit bei keiner Rotation möglich. C11 scheidet als Beweisweg aus. In der gewählten Zerlegung wiederholt sich aber mindestens ein langer Block. Daher verbietet B die ganzzahlige Schließung.

Auch die rationalen Minimalwerte liegen hier wirklich über 1. Jeder lange Block hat Offset mindestens 283 und bildet x auf mindestens $(243x+283)/256$ ab. Vom Testwert 1 aus erhält man nach einem langen Block mehr als 2, nach zwei mehr als 3, und weitere lange Blöcke erhalten die Schranke 3. Der letzte Block bildet x auf $(81x+73)/256$ ab und liefert für $x>3$ mehr als 1. Die gesamte affine Abbildung hat positive Steigung unter 1 und bildet 1 oberhalb von 1 ab. Ihr rationaler Fixpunkt liegt also über 1. Auch innerhalb jedes Blocks gilt für alle echten nichtleeren Präfixe $3^j>2^{S_j}$ durch direktes Einsetzen. Damit fällt kein innerer Wert auf oder unter 1. Dies vergleicht den neuen Test mit C11 und der rationalen Mindesthöhe, nicht mit jedem denkbaren Ausschlussverfahren.

**BEDINGT BEWIESEN für variable Summen.** Sei $P_i=2^{H_i}$, $P_0^\ast=\min_i P_i$, alle $Q_i<P_i$. Dann erzwingt eine Wiederholung $2P_0^\ast<q\sum_{\mathcal D} B(w)/2^{H(w)}$ durch denselben ersten Durchgang mit Schwelle $2P_0^\ast$. Der Abstand für ein wiederholtes Wort benutzt dessen eigene Summe. Weitere Verschärfungen in [P2](COLLATZ_RUNDE28_P2_E08.md), [P3](COLLATZ_RUNDE28_P3_TEILBARKEIT.md) und [P4](COLLATZ_RUNDE28_P4_HOEHENVERTEILUNG.md).
