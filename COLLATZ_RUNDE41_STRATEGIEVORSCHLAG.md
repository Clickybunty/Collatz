# Strategieentwurf · Runde 41 zur Abstimmung

**Status am 18. Dezember 2026** · Beratung auf Basis von main bei 69ef413c0afb59eb50d60b3572d0fa56f1e783b9. Keine Freigabe zur Durchführung vorausgesetzt. [Wissenschaftliche Begründung und Antworten A bis L](FORSCHUNGSBERATUNG_RUNDE_41.md).

## 1 · Forschungsentscheidung

Leitfrage ist, ob sich eine Rückkehrfamilie schon durch die arithmetischen Kosten des ersten kontrahierenden Präfixes und durch die gemeinsamen Zustandsbindungen an dessen Ende ausschließen lässt. Die zentrale Unterscheidung ist die zwischen einem echten inneren Endpunkt und dem Abschluss der Periode.

|Priorität|Aufgabe|Erkenntnisgewinn|Hauptrisiko|
|---|---|---|---|
|1|Erster Koeffizientenschnitt, unabhängige Untergrenze für N, exakter Überschusstest|Ein Familienbeweis kann einen ganzen Typ von Minimumsrotationen entfernen|Der einzige Schnitt liegt erst bei k|
|2|Gleichheitsfall beim letzten Schritt, unvollständige binäre und ternäre Rekonstruktion|Prüft die eigentliche Ganzzahligkeitsbarriere|Vollständige Dekodierung kann D-Teilbarkeit lediglich nachrechnen|
|3|Gemeinsame Schnittwerte, erste und zweite Momente für Blockfamilien|Messbar, wie viel bei Gruppierungen verloren geht|Ein festes Wort oder ein fester Start macht den Test oft redundant|
|4|Erzwungene Bildpaare, Restdefizite, H3-Anschluss|Stärkere und kleinere überprüfbare Zertifikate|Eine Rekonstruktion allein schließt keinen Zyklus aus|
|5|Klar begrenzte Potential- und Graphversuche|Ungeeignete Funktionsklassen früh erkennen|Strikter Abstieg könnte bereits das Gesamtziel voraussetzen|

Die Reihenfolge priorisiert Beweise über unbeschränkte Familien vor einer Erweiterung endlicher Tabellen. Es wird keine Wahrscheinlichkeit für einen Durchbruch angegeben.

## 2 · Gemeinsame Definitionen und logische Kontrolle

Arbeite mit $x_0=N$, $x_{i+1}=U(x_i)$, $a_i=v_2(3x_i+1)$, $A_0=B_0=0$, $A_{i+1}=A_i+a_i$, $B_{i+1}=3B_i+2^{A_i}$. Definiere $D_j=2^{A_j}-3^j$ über $\mathbb Z$ und $R_j=B_j-D_jN$. Erst bei nachgewiesenem $D_j>0$ ist die natürliche Subtraktion gefahrlos. Alle Vergleichstests lassen sich durch Kreuzmultiplikation durchführen.

**Kontrollsatz L0.** Zeige in Lean die Äquivalenz zwischen R39.ClassicalGoal und dem Fehlen einer endlichen nichtleeren vorwärts abgeschlossenen Teilmenge ungerader natürlicher Zahlen über eins. Beweise auch die Fassung mit Mengengleichheit. Die Richtung von der abgeschlossenen Menge zur Wiederholung kann die Argumentation von [supportCycle](formal/lean/CollatzFormal/Phase40.lean) ohne die vorgelagerte Primrekonstruktion übernehmen. Umgekehrt liefert das Bild der ersten k Iterierten eines periodischen Punktes eine solche Menge. Enthielte der Umlauf 1, würde er ab dort konstant 1 sein.

Bei einem kürzesten hypothetischen Zyklus ist Minimalität eine explizite Annahme aus der Wahl des kleinsten k unter der Gegenannahme. Sie liefert keine Ordnung fremder Kandidaten nach Höhe und berechtigt nicht zur Anwendung der Nichtexistenz auf eine zweite Belegung gleicher Länge.

## 3 · Hauptversuch L1 · Wie groß muss der erste Überschuss sein?

### 3.1 Exakte Vorrechnung für die Auswahl der Forschungsfrage

Sei $\ell$ die erste positive Länge mit $D_\ell>0$. Eine solche Länge wird nur auf einem Prüfwort oder innerhalb eines angenommenen Zyklus verlangt. Für $0<i<\ell$ gilt $2^{A_i}<3^i$, denn Gleichheit ist durch Primzerlegung ausgeschlossen. Deshalb ist schon $x_i>N$. Setze

$$c=\frac{B_\ell}{3^\ell}=\frac13\sum_{i=0}^{\ell-1}\frac{2^{A_i}}{3^i},\qquad d=\frac{D_\ell}{3^\ell}>0.$$

Dann $0<c\le\ell/3$, strikt rechts bei $\ell>1$, und

$$x_\ell-N=\frac{c-dN}{1+d}.$$

Bei $\ell<k$ in einer ersten Minimumsperiode gilt $c-dN\ge2(1+d)$. Bei $\ell=k$ gilt $c=dN$. Daraus folgen drei preiswerte Kontrollen.

- Ein innerer erster Schnitt setzt $\ell>6$ und $d(N+2)<\ell/3-2$ voraus.
- Ist $2^{A_\ell}\ge2\cdot3^\ell$ und $\ell\le3N$, kann der erste Schnitt kein innerer Anstieg sein. Für $\ell>1$ wäre sogar $c<dN$.
- Die Vorzeichenbilanz kann direkt gegen die gewichtete Formel aus [Runde 40](COLLATZ_RUNDE40_FEHLERFORTPFLANZUNG.md) geprüft werden. Keine der beiden Rechnungen liefert einen zweiten unabhängigen Rest.

Bei späteren Schnitten ist Vorsicht nötig. Wendet man die Regel ab einer anderen Stelle an, muss deren Endwert nicht über dem dortigen Start liegen. Der Abstand zwei bleibt bei verschiedenen Enden bestehen, das Vorzeichen kann wechseln.

### 3.2 Zuerst anzugreifendes offenes Lemma

Für jedes positive endliche Tiefenwort u der Länge $\ell\ge1$ mit $D_i<0$ für $0<i<\ell$ und $D_\ell>0$ betrachte folgende **ohne Rückkehr definierte** Menge zulässiger Starts.

- $N\ge7000$, ungerade, dreierfrei, $N\equiv3\bmod4$.
- Die ersten $\ell$ Tiefen stimmen exakt mit u überein. Alle Zustände bis einschließlich $\ell$ sind verschieden. Es gibt keine Forderung $x_\ell>N$.
- In einer zweiten, engeren Fassung existieren k und ein positives primitives Ergänzungswort mit $\ell<k$, $k>10\,\mathrm{bitlength}(N)$, globaler Produktklammer und den beiden exakten Randstücken aus [H2](COLLATZ_RUNDE38_STRATEGIEVORSCHLAG.md). Die Randstücke müssen einander und u an ihren Überlappungen entsprechen. Die unbekannte Mitte wird nicht als exakt geschlossen vorausgesetzt.

**Hypothese L1, offen.** Für jeden so zugelassenen Start gilt

$$B_\ell-D_\ell N<2^{A_\ell+1}.$$

Wegen der diskreten Schrittgleichung und Verschiedenheit hieße dies $x_\ell<N$. Die weite Fassung ist ein anspruchsvoller Satz über erste Koeffizientenschnitte. Sie verlangt keine Existenz eines solchen Schnittes für jede Bahn. Die engere Fassung benötigt nur die angegebenen notwendigen Kandidatenfilter. Eine echte innere Schnittstelle eines Zyklus würde beide Fassungen widerlegen. Ein Gegenbeispiel zur weiten Fassung muss die enge Fassung nicht treffen.

**Prüfplan.** Zuerst gezielt nach einem Gegenzeugen suchen. Für festes u gilt

$$3^\ell N+B_\ell\equiv 2^{A_\ell}\pmod{2^{A_\ell+1}}.$$

Da 3 invertierbar ist, bestimmt das eine einzige Startklasse. Sie ist hinreichend für die Tiefen. Das Endergebnis ist ungerade ganz, die rückwärts berechneten Zwischenwerte haben ungerade Nenner und sind zweieradisch ungerade. Vorwärts haben sie nur Zweiernenner, sind folglich ungerade ganz. Alternativ die positive Startklasse unmittelbar mit uniqueStep nachprüfen.

Der Rest $B_\ell-D_\ell N$ fällt mit N. Es genügt zum Ausschluss, den kleinsten Vertreter einer **Obermenge** der zulässigen Starts zu prüfen. Bei einem Treffer in der Obermenge sind dagegen alle Nebenbedingungen zu prüfen. Im weiten Modell genügt für mögliche Gegenzeugen das endliche Intervall

$$7000\le N\le\left\lfloor\frac{B_\ell-2^{A_\ell+1}}{D_\ell}\right\rfloor.$$

Ein negativer Zähler bedeutet Leere. Wer direkt den kleinsten tatsächlich zulässigen Vertreter bestimmt, muss bei kollidierenden inneren Werten die ausgeschlossenen Ausnahmen behandeln. Für festes u sind die Steigungen $3^i/2^{A_i}$ paarweise verschieden. Eine Gleichheit zweier Zwischenwerte verwirft daher höchstens einen Start pro Paar. Bei variablen Ergänzungen ist die Existenz eines passenden k hingegen kein automatisch endlicher Test.

**Familienziel.** Bündele Wörter nach Länge, Tiefensumme, kurzem binärem Anfang, ternärem Ende und Obergrenzen für c. Sind $A_i$ durch $\widehat A_i$ nach oben und N durch L nach unten beschränkt, genügt

$$\sum_{i<\ell}3^{\ell-1-i}2^{\widehat A_i}<D_\ell L+2^{A_\ell+1}.$$

Dies setzt festes $A_\ell$ voraus. Für die freien Präfixe ist $\widehat A_i=\lfloor\log_2(3^i)\rfloor$ eine erste Schranke. Verfeinere sie durch verbleibende Mindestsummen, gemeinsame Ränge und unmögliche Tiefenfolgen. Für algebraisch genaue Rechnungen genügt die Bitlänge von $3^i$. Bei Misserfolg die erste Stelle einer tatsächlich verschiedenen möglichen Schranke aufspalten. Ein unendlicher Familienbeweis braucht eine Invariante oder eine gleichmäßige Abschätzung über die Längen. Erfolg bis zu einer Rechengrenze allein ist kein solcher Beweis.

### 3.3 Abgrenzung zur Aufenthaltszeit

Die Regel prüft erst nach einem **vollständigen** ungeraden Block. Ein erster Koeffizientenschnitt innerhalb einer Kette klassischer Halbierungen kann früher liegen. Die 559 Schritte aus [Drop40](formal/lean/CollatzFormal/Drop40.lean) widerlegen eine bestimmte obere Grenze für den ersten tatsächlichen Abstieg. Sie belegen für sich weder L1 noch dessen Gegenteil. Insbesondere keine Identifikation verschiedener Stoppzeiten ohne Übersetzung.

## 4 · L2 · Der erste Schnitt ist die Rückkehr

Dieser Zweig ist ebenso wichtig wie L1. Ist $\ell=k$, sind alle echten Anfangsstücke im reinen Faktor expansiv. Ein rationaler Fixpunkt ist dann automatisch striktes Minimum seiner Rotation. Das Wort 113 mit $19/5$ gehört genau hierher. Eine Abschätzung, die nur einen positiven Überschuss von mindestens zwei verhindert, lässt den Rest null zu.

**Vorschlag.** Wähle $h=\lfloor k/8\rfloor$. Gruppiere primitive Wörter mit gleicher Länge k, gleichem A und gleichen beiden Rändern. Verwende die [binäre Längenschranke](formal/lean/CollatzFormal/Length39.lean) und die Randkongruenzen, um einen gemeinsamen kleinen Kandidaten N zu verlangen. Bei Widerspruch ist die Gruppe leer. Bei Übereinstimmung setze $T=(2^A-3^k)N$. Prüfe in dieser Gruppe die diskreten Offsets B der freien Mitte.

Für das zusammengesetzte Wort $u v w$ mit festem Anfang u und Ende w gilt

$$B(uvw)=3^{|v|+|w|}B(u)+3^{|w|}2^{A(u)}B(v)+2^{A(u)+A(v)}B(w).$$

Damit wird T zu einem einzigen ganzzahligen Ziel für $B(v)$, sofern der Rest durch den mittleren Koeffizienten teilbar ist. **Kontrolle gegen Redundanz:** Die kleine Zweier- und Dreierprüfung in dieser Division kann bereits aus den Randgleichungen folgen. Nach exakter Berechnung der Randzustände lautet das Ziel direkt $2^{A(v)}x_{uw}-3^{|v|}x_u$, wobei $x_u$ das vordere Ende und $x_{uw}$ den Anfang des hinteren Stückes bezeichnet. Beide Formeln müssen übereinstimmen.

**Teilziel L2, offen für ganze Familien.** Finde eine unbeschränkte Klasse kompatibler Ränder, bei der das Mittelziel innerhalb der äußeren Offsetgrenzen liegt, aber im Inneren durch gemeinsame Rest-, Höhen- und Rangbedingungen fehlt. Als konkrete erste Familie untersuche Mittelteile mit Tiefen in $\{1,2\}$, fester Länge und fester Summe bei variabler Reihenfolge. Die Bedingung $D_i<0$ an allen echten Gesamtpräfixen bleibt erhalten. Vergleiche mit [run12](formal/lean/CollatzFormal/Length39.lean) und den wiederholten Blöcken aus [Runde 28](COLLATZ_RUNDE28_P3_TEILBARKEIT.md). Homogene oder bereits wegen der Ränder ausgeschlossene Beispiele zählen nicht als zusätzlicher Gewinn.

Ein benachbarter Tausch 12 nach 21 vergrößert den Offset eines Mittelteils um $2·3^s2^p$, mit s nachfolgenden Schritten und p vorangegangenen Halbierungen. Die beiden lokalen Offsets sind 5 und 7. Die Gesamttiefe bleibt fest. Das ist eine gerichtete Ordnung von **Wörtern**. Der Tausch ist keine zulässige Manipulation einer schon festgelegten Bahn. Die neue Wortklasse erfordert eine neue Realisierungsprüfung. Ein brauchbarer Versuch besteht darin, den ersten erzwungenen Tausch mit der maximal möglichen Kompensation aller späteren Tausche unter denselben Randklassen zu vergleichen. Ohne Residuen genügt Monotonie auf dieser partiellen Ordnung nicht.

**Redundanztest.** Bei festem N und festem k ist die Vorwärtsbahn eindeutig. Ein Verfahren, das alle Wörter einzeln dekodiert, muss gegen direktes Iterieren gemessen werden. Der angestrebte Mehrwert ist eine gemeinsame Schranke vor Dekodierung aller Einzelwörter.

## 5 · L3 · Welche Information tragen zwei Momente?

**Kurze Vorrechnung zur Methodenwahl.** Auf einer festen Wortposition i seien endlich viele zulässige ganze Werte mit rationalen Gewichten $w_{i,x}\ge0$ und $\sum_x w_{i,x}=1$ gegeben. Schreibe $T_i(x)=r_i x+s_i$, $r_i=3/2^{a_i}$, $s_i=1/2^{a_i}$. Fordere zyklisch

$$\sum_y w_{i+1,y}y^m=\sum_x w_{i,x}T_i(x)^m,\qquad m=1,2.$$

Dies sind lineare Gleichungen der Gewichte. Die Varianzen $V_i$ erfüllen $V_{i+1}=r_i^2V_i$ durch Ausmultiplizieren. Also $V_0=(3^k/2^A)^2 V_0$, wegen $3^k\ne2^A$ folglich $V_0=0$. Jede Schicht ist auf einen einzigen Wert konzentriert. Die erste Momentengleichung erzwingt die exakte Kante, falls die Zellen tatsächlich ihre verlangte Tiefe besitzen. Umgekehrt liefert jede exakte geschlossene Belegung Punktgewichte. Für feste k und Tiefen ist somit keine Annahme stochastischer Unabhängigkeit nötig. Die erste Periode und das Minimum sind gesondert zu prüfen.

**Wichtige Einschränkung.** Ist die Startschicht schon auf N fixiert, erzwingen die ersten Momente allein die affine Endgleichung $DN=B$. Bei exakter Tiefenrealisation und passender Listenabdeckung hat die zweite Gleichung dann keinen zusätzlichen Ausschlusswert für das Wort. Ohne fixiertes N können Mittelwerte zwischen benachbarten Gitterpunkten liegen. Bei frei gemischten Tiefen bricht die Varianzrekursion zusammen. Das ist die eigentliche Forschungsstelle.

**Vorschlag für gemischte Blöcke.** Betrachte einen Schnitt mit möglichen ganzen Ein- und Austritten x,y und kontrahierenden Blockabbildungen $y=(1-\lambda)x+\lambda z$, $0<\lambda<1$, $z=B/D$. Die Blöcke dürfen verschiedene Längen und Tiefen haben. Bei gleicher Summe der ersten und zweiten Momente von x und y mit denselben Gewichten w gilt für jede Referenz c

$$\sum w\lambda[(z-c)^2-(x-c)^2]
=\sum w\lambda(1-\lambda)(z-x)^2.$$

Dies folgt durch Ausmultiplizieren von $(y-c)^2$. Bei verschiedenen ungeraden Enden ist jeder Summand rechts mindestens $4w(1-\lambda)/\lambda$. Nullkanten müssen gesondert bleiben. Ein oberer Wert der linken Seite unter dieser unteren Grenze schließt die betreffende gemeinsame Wahl aus. Dazu müssen die Blöcke tatsächlich einen Umlauf partitionieren. Eine beliebige Sammlung überlappender Fenster liefert die Momentengleichheit nicht.

**Mögliche Zerlegung.** Ab N schneide jeweils beim ersten Präfix des Restes mit reinem Faktor kleiner eins. Bis zum Ende ist stets ein solcher Schnitt verfügbar. Der gesamte Rest von einem echten inneren $x_i>N$ bis N hat wegen des positiven Offsets Steigung kleiner als $N/x_i<1$. Das letzte Stück kann die gesamte Periode sein. Diese freie Zerlegung verlangt keine vorausgewählten festen Teilstücke wie beim [Gegenmodell 2123](COLLATZ_RUNDE29_ABSCHLUSS.md). Bei mehreren Stücken sind die Randwerte verschieden, bei einem Stück gibt es gerade den offenen Gleichheitsfall L2.

**Abnahmetest.** Vergleiche im selben gelockerten Modell mit erster Bilanz allein, mit beiden Bilanzen und mit den vorhandenen Produktpreisen. Prüfe, ob die neue quadratische Ungleichung bereits Linearkombination zugelassener Preise ist. Bei voller zweiter Bilanz ist sie eine Identität. Eine Verbesserung muss aus billigeren unabhängigen Grenzen für die linke Seite und dem diskreten Abstand rechts kommen. Ein negatives Ergebnis verhindert unnötige Optimierungsarbeit.

## 6 · L4 · Erzwungene Paare, Permutationen und Restrekonstruktion

1. Unterscheide die Liste der möglichen Werte je Position von einer vollständigen Wahl. Ein Paar ist nur dann erzwungen, wenn es in jeder noch zulässigen gemeinsamen Fortsetzung vorkommt. Bei bekanntem Quellwert ist sein Bild bestimmt. Ein Ziel kann mehrere mögliche Vorgänger haben.
2. Streiche bei voller Multimengengleichheit auf beiden Seiten genau je ein Vorkommen desselben Wertes. Bei reiner Resthäufigkeit darf man auf beiden Seiten gleiche Restbeiträge subtrahieren. Daraus folgt noch keine exakte Kante. Bei bloßer Trägerabdeckung ist solches Subtrahieren ohne zusätzlichen Nachweis unzulässig.
3. Kontrahiere die verifizierten exakten Wege. Bei zwei offenen Übergängen prüfe beide möglichen Zielordnungen durch $2^{a_i}y=3x_i+1$ mit ungeradem y. Für eine feste Wahl bleibt höchstens eine Zuordnung. Wenn sie zwei getrennte echte Kreise ergibt, widerspricht sie der angenommenen kürzesten Gesamtlänge. Bleibt ein einziger Kreis, ist keine Widerlegung gelungen. Bei mehreren offenen Übergängen verwirft ein echter kleinerer Teilkreis eine minimale Gesamtlänge, eine bloße abstrakte Teiltour genügt nicht.
4. Übertrage die [Höhenherleitung aus P9](COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md) einschließlich der nichtleeren Zeile q−1 in Lean. Setze danach [reconstruct und supportCycle](formal/lean/CollatzFormal/Phase40.lean) ein. In Gegenrichtung liefert eine echte Belegung ihre Restzeugen. Bei vollen Häufigkeiten rechne die [gekürzte Koeffizientengrenze](COLLATZ_RUNDE40_EIGENE_ANSATZE.md) für die Restlisten neu.
5. Miss vor und nach jeder Streichung offene Quellen, offene Ziele, Zahl der möglichen Werte, gemeinsame Restdefizite und die Größe des benötigten Modulprodukts. Eine fallende Zahl offener Plätze bei festem k begründet keine Induktion über alle k.

## 7 · Grenzen globaler Potentiale

Ein auf jeder Kante streng fallender Wert ist hinreichend. Ist er natürlichzahlig und gilt die Abnahme bis zum Eintritt in 1, wäre sogar unendliches Ausweichen ausgeschlossen. Das ist stärker als das hier verlangte Ziel. Ein bloßes Vorzeichen auf einzelnen Zweigen oder eine insgesamt positive Wegsumme reicht nicht.

**Gegenprobe für die Planung.** Ein überall streng fallendes reelles Zustandspotential kann auf der Klasse $x\equiv-1\bmod m$ für keinen festen positiven Modul m ab einer Schwelle monoton in x sein. Dies betrifft insbesondere schließlich monotone Polynome oder rationale Funktionen je Restklasse. Die folgende elementare Begründung lässt sich unabhängig nachprüfen.

Schreibe $m=2^e3^t q$ mit $\gcd(q,6)=1$. Für beliebig große $x=2mn-1$ gilt $U(x)=3mn-1$ bei zusätzlicher Wahl von n gerade. Beide liegen in der Klasse −1, das Bild ist größer. Damit scheidet ein nichtfallendes Potential auf dieser Klasse aus.

Für die andere Richtung verwende das Tiefenwort $1^L2^H1^T$ mit $L\ge\max(1,e)$ und $T\ge\max(1,t)$. Modulo q sind $f_a(x)=(3x+1)2^{-a}$ Permutationen. Wähle H als positives Vielfaches der Ordnung von $f_2$ auf den Resten modulo q, so groß, dass $(3/2)^{L+T}(3/4)^H<1$. Bei q=1 genügt jedes hinreichend große H. Da $f_1$ den Rest −1 fixiert, kehrt dieser Rest modulo q wieder. Fordere am Eingang $x\equiv-1\bmod 3^t q$ und am Ausgang $y\equiv-1\bmod 2^{\max(e,1)}$. Die affine Wortgleichung bestimmt für den Ausgangstest eine Startklasse modulo $2^{A+\max(e,1)}$, da $3^{L+H+T}$ invertierbar ist. Der chinesische Restsatz liefert beliebig große Starts. Der ungerade Endwert sichert die Tiefen wie in L1.

Die ersten L Einser implizieren $2^L\mid x+1$, die letzten T Einser $3^T\mid y+1$, jeweils aus $2(f_1(x)+1)=3(x+1)$. Somit gehören beide Enden zur Klasse −1 modulo m. Bei ausreichend großem Start ist $y<x$ und jeder Zwischenwert oberhalb jeder vorher festgelegten Schwelle, da nur endlich viele affine Funktionen positiver Steigung vorkommen. Strikter Abfall längs des Wegs widerspricht nun einem nichtsteigenden Potential in dieser Klasse.

**Reichweite.** Das Argument betrifft eine feste Restpartition und eine strikte Regel an sämtlichen großen ungeraden Zuständen. Es verbietet keine Potentiale mit wachsender Wortinformation, keine bedingten Tests auf Minimumskandidaten und keine nichtmonotonen Funktionen innerhalb der Klassen. Ein gerichteter Verlauf zwischen zwei verschiedenen Werten derselben Klasse ist kein Zyklus. Im Forschungsauftrag sollte dieser Grenztest jeder breiten Potentialsuche vorausgehen.

Spektrale Verfahren auf einem endlichen exakten Wertegraphen können Umläufe über die Adjazenzmatrix erkennen. Ein azyklischer endlicher Graph hat eine verschwindende hinreichend hohe Matrixpotenz, ein Kreis liefert beliebig lange Wege. Bei einem Quotientengraphen ist die Rückhebung die offene Aufgabe. Ergodische Aussagen über fast alle Starts lassen einzelne endliche Perioden zu. Beide Richtungen würde ich nur bei einem konkret nachweisbaren Gewinn gegenüber der direkten Graphprüfung vertiefen.

## 8 · Rückkopplungen, Gegenproben und Lean

|Beobachtung|Nächste Entscheidung|
|---|---|
|L1 scheitert an einem echten ganzzahligen Überschuss|Tiefen, Minimalität bis zum Schnitt, Dreierfreiheit und Randkompatibilität getrennt prüfen. Den Gegenzeugen auf die tatsächlich widerlegte Fassung begrenzen.|
|Alle untersuchten Kandidaten haben nur einen Schnitt|L2 vorziehen. Die Varianzgrenze für verschiedene Schnittwerte ist hier wirkungslos.|
|Ein Vertreter ist erzwungen|In den gemeinsamen Listen reservieren, beide Anker und Restpreise neu berechnen.|
|Eine komprimierte Wahl überlebt|Zusammenhängende Anhebung verlangen. Bei Fehlschlag die erste verlorene Kopplung identifizieren.|
|Ein Test trennt nur freie Modelle|Reichweite so dokumentieren. Keine Hochstufung auf V2 oder exakte Wege.|
|Ein universeller Widerspruch erscheint|Definitions- und Quantorenprüfung, Gegenprüfung gegen 1 und 113, unabhängige Herleitung, Anschluss an R39.target und vollständiger Neuaufbau mit transitivem Axiomaudit.|

**Lean-Reihenfolge nach Freigabe.** Zuerst L0 über Finset und Iteration, L1 über relPath, Nat-Parität und skalierte ganze Differenzen. Danach die rationale Varianzrechnung mit endlichen Summen und nichtnegativen Gewichten, das Streichen über Multiset, die Zweiwege-Aufteilung mit expliziten Gleichungen, anschließend konkrete H3-Höhen. Die universellen Teile von L1 und L2 bleiben Hypothesen, bis ein Beweis vorliegt. Die Prüfer müssen zwischen einem Satz über alle Belegungen, der Auswertung eines Zertifikats und der Vollständigkeit seiner Erzeugung unterscheiden.

**Unverzichtbare Negativkontrollen.** 1 mit Tiefe zwei, 22 als Wiederholung, rationales 113, 2123, 29 und 46, Randkollision 7279, der 559-Schritte-Start, die Dreierliste aus [Runde 40](COLLATZ_RUNDE40_WIDERSPRUCHSMATRIX.md) und die [Gegenfamilie mit festen Primtests](COLLATZ_RUNDE39_EIGENE_ANSATZE.md). Keine Kontrolldatei darf als zusätzliche ungeprüfte Beweisannahme dienen.

## 9 · Empfohlener Wortlaut für die spätere Freigabe

> Untersuche am Minimum eines hypothetischen kürzesten Zusatzzyklus den ersten vollständigen ungeraden Block, dessen reiner Multiplikationsfaktor unter eins fällt. Trenne den inneren Schnitt mit erzwungenem positivem ganzzahligem Überschuss vom abschließenden Schnitt mit exakter Gleichheit. Suche zuerst Gegenbeispiele und anschließend Familienbeweise auf unabhängig definierten Wort- und Restklassen. Behalte bei allen Projektionen dieselben Zustandsvariablen. Vergleiche die Aussagekraft gemeinsamer Momenten-, Rest- und Höhenbedingungen mit direkter Iteration und den bisherigen Filtern. Prüfe jede mögliche Permutation an der tatsächlichen U-Abbildung. Formalisiere die tragenden Implikationen und dokumentiere die kleinste verbleibende Lücke.

Als Fortschritt zählen auch ein belastbares Gegenmodell, eine nachweisbare Redundanz oder eine neue Grenze einer ganzen Methodenklasse. Die eigentliche Runde 41 setzt die gemeinsame Auswertung dieses Entwurfs voraus.
