# Strategievorschlag für Runde 38 · Reservierung, Produktpreise und Primphasen

Beratung vor Freigabe. Die [wissenschaftliche Stellungnahme](FORSCHUNGSBERATUNG_RUNDE_38.md) enthält den neuen lokalen Paarbeleg, zwei diskrete Restproduktlücken und den vollständigen kleinen Prüfcode. Die folgende Agenda ist ein Vorschlag für die spätere Durchführung.

## P6 · H2 mit vollständigen Quantoren

Die [bisherige Hypothese H](COLLATZ_RUNDE36_HYPOTHESE_H.md) soll mit ihrer gesamten Einzelpreisprüfung erhalten bleiben. Im [Vorschlag nach Runde 37](COLLATZ_RUNDE37_FEHLENDES_LEMMA.md) war diese Verknüpfung nicht explizit. Ein bloßer Austausch der gemischten Einzelpreise gegen reine gemeinsame Produktpreise hätte keine unmittelbare Dominanzgarantie.

**Eingaben.** Für jedes ganze $k\ge2$, jedes positive Tiefenwort $a=(a_0,\ldots,a_{k-1})$ ohne echte kürzere Rotationsperiode und jedes ungerade ganze $N>1$ mit $3\nmid N$ setze
$$S_i=\sum_{j<i}a_j,\quad A=S_k,\quad h=\lfloor k/8\rfloor,\quad q=k-h,\quad
L=\min(\lceil\sqrt k\rceil,k-2h-1).$$
Verlange $3^k<2^A\le(3+1/N)^k$. Die gewählte Rotation setzt das Minimum an Stelle 0. Aus $x_0=x_k=N$ bestimme die ersten h und letzten h Schritte exakt durch $2^{a_i}x_{i+1}=3x_i+1$. Betrachte nur bestandene Endtests mit positiven ganzen ungeraden dreierfreien Zuständen, den verlangten Tiefen, inneren Werten mindestens N+2 und paarweiser Verschiedenheit aller Randwerte nach Identifikation von 0 und k. Für h=0 sind beide Anker N.

**Listen.** Sei $T_i=3^i/2^{S_i}$ und $\beta=1+1/(3N)$. Endstellen sind Singletons. Für $h<i<q$ seien $P=x_hT_i/T_h,\ W=x_qT_i/T_q$. Nimm alle ganzen x in
$$[\max(N+2,NT_i,P,W/\beta^{q-i}),\ \min(NT_i\beta^i,P\beta^{i-h},W)].$$
An allen Stellen i<k fordere ungerades x, $2^{a_{i-1}}x\equiv1\bmod3$ mit zyklischem Vorgänger und $3x+1\equiv2^{a_i}\bmod 2^{a_i+1}$. Das gibt X mit $X_k=X_0$. Leere oder unzulässige feste Listen sind unmittelbare Ausschlüsse. Ein tatsächlicher Zyklus liegt in diesen Hüllen durch Multiplikation der Faktoren zwischen den Ankern.

**Einzelprüfung.** Auf $I=\{0,\ldots,k-1\}$ fixiere für jedes $0<j<k$ und $y\in X_j$ diese Zeile auf y und entferne y aus allen übrigen Listen, jeweils ausgehend von X. Behalte y in $Y_j$ genau dann, wenn eine vollständige injektive Zuordnung existiert und kein folgender Preis existiert. Für $p,t\in\mathbb Z$, rationales $B>1$, rationale $U_i>0$ und $V_s\ge1$ auf der endlichen Wertemenge der fixierten Listen fordere für jeden erlaubten Eintrag s der Zeile i
$$B^{p[1+(3-2^{a_{i-1}})s]}\left(1+\frac1{3s}\right)^t\le U_i V_s,\qquad
\prod_i U_i\prod_s V_s<(2^A/3^k)^t.$$
Setze $Y_0=Y_k=\{N\}$ nach bestandener Ankerprüfung. Die Aussage quantifiziert über alle Preise, auch wenn ein konkreter Prüfer nur eine Teilmenge zur Ablehnung verwendet.

**Abschnitte.** Für alle $h\le u<v\le q$ mit $1\le v-u\le L$ sei $J=\{i\bmod k:u\le i\le v\}$. Dabei ist $v-u<k$, also gibt es keine doppelte Stelle. Wähle eine injektive Belegung z von J mit $z_i\in Y_i$, zyklisch gelesen. Für $u\le i<v$ setze $e_i=2^{a_i}z_{i+1}-3z_i-1$. Fordere $e_i=e_j$ für alle $u\le i<j<v$ mit $j-i\le3$ und $a_i=a_j$. Für jedes ganze $b\ge0$ mit $u+4b<v$ fordere Summe null über die Kanten von $u+4b$ bis ausschließlich $\min(v,u+4b+4)$. Keine Vorzeichenauflage. Diese lokalen Wahlen bilden $\mathcal L_J$.

**Gemeinsame Reservierung.** Für jedes $z\in\mathcal L_J$ sei $\mathcal F_J(z)$ die Menge aller injektiven Abbildungen des Komplements $I\setminus J$ in die positiven ganzen Zahlen mit $x_i\in X_i\setminus z(J)$. Verwende außen ausdrücklich X. Setze $f(x)=3+1/x$, $Q=2^A/\prod_{i\in J}f(z_i)$ und $P(x)=\prod_{i\notin J}f(x_i)$. Bei leerem Komplement gibt es genau die leere Wahl mit Produkt eins. Behalte in $\mathcal L^2_J$ nur z mit nichtleerem $\mathcal F_J(z)$ und $\min P\le Q\le\max P$ über dieser Menge.

**H2 behauptet** für jede der obigen Eingaben mit bestandenen Randtests
$$\big(\exists i\in I:\ Y_i=\varnothing\big)\quad\lor\quad
\big(\exists u,v\text{ wie oben}:\ \mathcal L^2_J=\varnothing\big).$$
H ersetzt darin $\mathcal L^2_J$ durch $\mathcal L_J$. Für k=2 ist L=1. Bei h=0 wird die letzte Kante mit dem ursprünglichen Minimum verrechnet. Die einzige ungerade Fixstelle mit N=1 fällt außerhalb der Eingaben. Ein weiterer positiver Fixpunkt würde $(2^a-3)N=1$ verlangen.

### Logische Richtung und Gegenproben

* $\mathcal L^2_J\subseteq\mathcal L_J$ beweist H ⇒ H2. Als hinreichendes Ziel ist H2 logisch schwächer, seine Zeugenprüfung kann teurer sein. Der endliche H-Befund bis 50 überträgt sich nur in diesem Bereich.
* H2 ⇒ Ausschluss zusätzlicher primitiver positiver Zyklen. Rotiere einen kleinsten Umlauf zum Minimum. Die tatsächlichen ungeraden Werte sind verschieden und dreierfrei. Ein kürzer periodisches Tiefenwort hätte an zwei Stellen denselben Fixpunkt der affinen Periodenabbildung mit Steigung kleiner eins. Das widerspricht der Verschiedenheit. Das Produkt liefert beide Schranken, die wirklichen Werte überstehen jede Einzelprüfung durch Injektivität, additive Bilanz und Produkt. Jedes J hat die Einschränkung des Zyklus als Nullweg und sein Komplement als Matching mit P=Q. Das widerspricht H2.
* Die lokale Umkehrung scheitert an [25,26] in Zeile 21. **Die globale Umkehrung bleibt ungeklärt.** Für eine strikte Unterscheidung pro Eingabe müssen alle Y nichtleer und alle H-Abschnitte besetzt sein, aber ein H2-Abschnitt leer. Selbst dies wäre keine Widerlegung einer Implikation zwischen zwei universell geschlossenen Aussagen ohne Beweis der Antezedens. Ein Gegenmodell zu H2 verlangt für jedes Fenster einen eigenen überlebenden Weg. Die Wege dürfen zwischen Fenstern wechseln. Ein echter Zyklus folgt daraus nicht.
* Adaptive Wahl der Reihenfolge ist frei. Ein einziger zulässiger leerer Abschnitt genügt. Die Länge eins bewirkt bereits einen lokalen Zusatzgewinn. Eine universell ausreichende Länge ist unbekannt. Längere Abschnitte mit neu beginnenden Viererblöcken sind nicht automatisch monoton stärker. Gemeinsame Reservierung getrennter Fenster, gemischte gemeinsame Preise, Außenlisten Y oder exakte Produkterreichbarkeit sollten eigene Varianten bleiben.

## Lemmakandidaten und Prüfwege

### R1 · Zwei Verbrauchsgrenzen ohne Wertkonkurrenz

Für jede endliche Familie positiver paarweise disjunkter nichtleerer Listen und jede Teilwahl u ist die untere Extremgrenze genau das Produkt der festen Faktoren mal der Faktoren der übrigen Maximalwerte. Oben gilt die umgekehrte Wahl. Eine minimale Überschreitung der unteren Grenze liegt genau vor, wenn die Summe der in der Stellungnahme definierten Mehrkosten das Budget übersteigt und nach Entfernung der kleinsten Mehrkosten passt. Beweis durch Monotonie und Nichtnegativität. Bei gleicher verfügbarer Wertemenge kann Hall die Extremwahl verhindern. Redundanz mit K6 bei identischer Fixierung, neuer Nutzen durch gleichzeitige Fixierung. Lean über Finset.prod_le_prod, positive Division und R36.productDual. Kontrolle mit dem konkreten Paar 1607,2411.

### R2 · Exakte Produktgrenzen durch geordnete Matchings

Für jede endliche Außeninstanz mit vollständigem Matching und rein wertabhängigem f ordne alle verschiedenen erlaubten Werte aufsteigend. Nimm einen Wert auf, wenn die bisher gewählten Werte einschließlich des neuen injektiv in zulässige Positionen gematcht werden können. Frühere Zuordnungen dürfen umgelegt werden. Stoppe bei voller Größe. Dieses Verfahren maximiert das Produkt, die umgekehrte Ordnung minimiert es.

Die auf Positionen matchbaren Wertemengen bilden ein Transversalmatroid. Für zwei matchbare Mengen unterschiedlicher Größe liefert die symmetrische Differenz ihrer Matchings einen augmentierenden Weg von einem zusätzlichen Wert zur freien Position. Damit gilt Austausch. Der geordnete Aufbau erreicht auf jedem Präfix dessen maximalen Rang und dominiert so die sortierten Werte jeder anderen Basis koordinatenweise. Siehe [Goemans, Matroid Optimization, Satz 4.2](https://math.mit.edu/~goemans/18433S11/matroid-notes.pdf). Eine unwiderrufliche Zuordnung von 5 zur ersten Zeile bei {5,7} und {5} scheitert. Positionsabhängige Mischpreise oder zusätzliche Übergangsbindungen liegen außerhalb der Voraussetzung. Lean zunächst über ein vollständiges Matching plus rationale Dualpreise oder Hall-Zeugen, später über die Rangfolge. Methodischer Gewinn durch Berechnung ohne logarithmische Rundung.

### R3 · Vollständigkeit des gemischten Einzelpreistests

Für jede feste endliche Instanz mit mindestens einem vollständigen Matching x betrachte die Punkte
$$\left(D(x),\log\frac{\prod_i f(x_i)}{2^A}\right).$$
Ein strikter K6-Preis existiert genau dann, wenn der Ursprung außerhalb ihrer konvexen Hülle liegt. Die Vorwärtsrichtung folgt durch Multiplizieren der Preiszeilen und Logarithmieren. Für die Rückrichtung trenne die endliche Hülle strikt. Schon B=2 genügt, denn positive Vielfache von Richtungen $(p\log2,t)$ mit ganzen p,t approximieren jede Richtung. Der strikte Abstand schützt die Approximation. Für die gewählte Richtung ist die maximale Summe ein gewichtetes bipartites Zuordnungsproblem. Die Zeilengleichungen haben freie Dualvariablen, die Wertkapazitäten nichtnegative. Integrale Extrempunkte folgen aus dem Matchingpolytop, siehe [Goemans, Bipartite Matching](https://math.mit.edu/~goemans/18433S13/matching-notes.pdf). Alternativ mit Dummyzeilen zur quadratischen Zuordnung ergänzen. Exponentiere eine optimale duale Lösung und runde sämtliche Faktoren geringfügig nach oben zu rationalen Zahlen. Wegen der strikten Lücke bleibt das Endprodukt klein genug.

Der Satz betrifft die vollständige Preisfamilie, nicht eine willkürliche Liste kleiner Exponenten. Liegt der Ursprung auf einer Verbindung zweier Punkte mit D=0, ist strikte Trennung unmöglich. Zeile 21 liefert zwei solche Einzelfixierungen. Für allgemeinere Gegenzeugen mit entgegengesetztem D kann man die beiden Produkte mit den absoluten jeweils anderen D-Werten potenzieren und so die Seite des Schnitts mit D=0 rational prüfen. Zwei Schnittpunkte auf verschiedenen Seiten oder ein Nulltreffer genügen. Lean zuerst diese kleine Gegenzeugenregel über positive Potenzen. Vollständige LP-Dualität ist aufwendiger. Das Redundanzrisiko liegt im erneuten Suchen nach Preisen trotz eines nachgewiesenen Hüllentreffers.

### R4 · Primzahlzeugen und gemeinsame Bewertungsschnitte

Für jede nichtleere Außeninstanz, jedes positive rationale Ziel Q und jede endliche Primmenge S bilde je erlaubter Zelle den Vektor $v(s)=(\nu_p(f(s)))_{p\in S}$. Eine Produktlösung verlangt $\sum v(x_i)=v(Q)$. Jedes ganzzahlige Gewicht auf diesen Koordinaten liefert einen notwendigen Matchingbereich. Alternativ reduzieren wir die gewichtete Summe modulo m≥2 und erhalten eine endliche Menge möglicher Phasen. Fehlt die Zielphase selbst in einer sicheren Obermenge, ist das Fenster erledigt. Beweis durch Additivität der Bewertungen. Sind alle Nenner und Zähler zugelassen, liefert eine feste Primzahl ohne Träger keine Information. Unabhängige Koordinatentreffer können verschiedene Matchings benutzen.

**Eigener Vorschlag.** Zuerst über die konstanten Primbeiträge aller Zeilen hinaus die variablen Beiträge von einem Referenzmatching abziehen. Alle Änderungen anderer vollständiger Matchings zerfallen in alternierende Kreise und Wege zwischen austauschbaren Wertknoten. Das von deren Bewertungsdifferenzen erzeugte Gitter enthält jede erlaubte Gesamtdifferenz. Ein trennender Restcharakter kann schon vor Enumeration einzelner Produkte genügen. Für ein leicht prüfbares Zertifikat ergänze Dummyzeilen mit Nullkosten zu einer quadratischen perfekten Zuordnung. Finde Gewichte und Zeilen- bzw. Spaltenreste, deren Summe auf **jeder** erlaubten Kante der gewichteten Bewertung modulo m entspricht. Jedes perfekte Matching hat dann dieselbe Gesamtphase. Ein abweichendes Ziel ist ausgeschlossen. Dummyzeilen sind entscheidend, da im rechteckigen Modell nicht alle Spalten benutzt werden. Übereinstimmung beweist keine Existenz. Anschluss an R36.modularCut und productDual, aber mit additiver modularer Summation. Für einen Zusatzgewinn gezielt Fälle nach allen einfacheren Prim-, Preis- und Nachbarschaftstests verlangen.

### R5 · Keine absolute Konfliktschranke in freien Listen

Für jedes r≥2 seien r Positionen mit jeweils privater Alternative und einem verschiedenen Wert $s_i$ gegeben. Eine weitere Position erlaubt genau $s_1,\ldots,s_r$. Alle r Reservierungen auf die jeweiligen $s_i$ zusammen scheitern, jede echte Teilmenge lässt einen freien Wert für die letzte Position. Dies ist ein minimaler Hall-Konflikt beliebiger Größe. Ein allgemeines Helly-Argument für beliebige diskrete Listen kann deshalb keine konstante Zahl einzelner Fixierungen garantieren. Ein einzelner zusammengesetzter Hall-Beleg kann denselben Konflikt kurz beschreiben. Die Größe hängt von der zugelassenen Sprache der Bedingungen ab. Keine Folgerung auf die wirklichen V2-Wörter ohne Einbettung. Lean über Finset.card und explizite Injektionen. Als Kontrolle auch r=2,3,4 prüfen.

### R6 · Sprungtest für kurze Einsläufe

Für jeden unendlichen T-Zweig bezeichne $b_j$ die Zahl der Einsen vor j und $B_j$ den affinen Präfixzähler. Sei $L_j$ eine unabhängig notwendige Untergrenze für den Zustand an j. Dann erzwingt
$$\sup_j\frac{2^jL_j-B_j}{3^{b_j}}=+\infty$$
unendlich viele Sprünge der kleinsten positiven Startvertreter. Denn jeder natürliche Start n müsste jede dieser Schranken erfüllen. Verwende etwa die kleinste positive Dekodierung eines längeren Folgemusters ab j, geschnitten mit notwendigen Vergangenheitsresten. Schon kurze Einsläufe können so ein großes Mindestniveau ergeben. Eine große Schranke an nur einer Stelle reicht nicht. Werden nur die vollständigen verschachtelten Startklassen zurückgerechnet, droht eine Umschreibung von M5. Interessant sind gleichmäßige Untergrenzen für ganze Klassen ohne Dekodierung jedes Zweiges. Lean über affine Pfade, T-U-Anschluss und Schedule.stableIff sowie jumpsIff.

## P5 · Katalog und Konfliktgröße

Die 290 Datensätze sind keine 290 unabhängigen booleschen Variablen. Zuerst Identitäten, Definitionen und bereits widerlegte Aussagen aus dem Suchraum herausnehmen. Nach Anker, Rotation, Positionen, Preisraum, Gitter und implizierten Tests gruppieren. Fachlich getrennte Gruppen sind strukturelle Eingangsdaten, Höhen und Reste, Injektivität, lokale Summen, Bindungen, additive Masse, Produkt und Primphasen. Die volle Rekursion impliziert mehrere Gruppen. Unabhängigkeit ist immer relativ zur benannten Relaxation zu belegen.

Für ein festes Hintergrundmodell zuerst einen Widerspruch erzeugen, anschließend jede Gruppe probeweise entfernen. Bei monotonen Konjunktionen liefert wiederholtes Entfernen redundanter Bedingungen eine inklusionsminimale Gruppe. Das garantiert keine kleinste Kardinalität. Für mehrere Gruppen gezielt über Gegenzeugen und minimale Treffermengen fortsetzen. Jeder Zeuge muss auf denselben Variablen leben. Bei wechselnden Listen den Operator als eigene Prämisse dokumentieren. Alleinige Zeitüberschreitung zählt nicht als Unerfüllbarkeit. Für Transfer auf Progressionen müssen Phasen, Injektivität, Listenabdeckung und die strikte Preisrichtung auf der ganzen Familie gelten. Eine begrenzte Konfliktgröße bei Collatz bleibt offen.

## P7 und P8 · Rückwirkung und Wachstum

* **M1 und M2.** Bei festem Horizont können verworfene Wörter das Maximum gemeinsamer Gegensuffixe nur verkleinern, sofern die Seitenmarkierungen gleich bleiben. Neue Reservierungen können gleichzeitig mehr Zustandsinformation erfordern. Speichere Positionen, noch konkurrenzfähige Werte, offene Fehlerbindungen, Restprodukte und Primreste zusammen. Zusammenfassung nur bei gleicher Zukunft oder dokumentierter Oberapproximation.
* **M3 und M4.** Nach jeder wirksamen Preisstreichung den lokalen Mittelschnitt erneut prüfen. Ein dauerhaft abgeschnittener Ast verlangt einen Beweis für alle erlaubten Fortsetzungen und Ziele. Bei affinen Hebungen Phasen auf einer Unterprogression fixieren. Für einen festen lokalen Kostenvergleich Nenner positiv halten, die resultierende Polynomungleichung und alle Listenwechsel prüfen. Ein fixes Gesamtbudget gilt nicht automatisch für weitere Wortlängen.
* **M5.** Wenn auf allen verbleibenden Hebungen der bisher kleinste Startvertreter aus notwendigen Gründen ausscheidet, muss der Zweig beim nächsten entsprechend verfeinerten Modul springen. Aus dem Scheitern einer vorgegebenen Rückkehrzeit folgt dies für eine beliebige natürliche Bahn nicht.
* **Wachstum.** Eine unbeschränkte positive Bahn darf keinen Wert wiederholen, verlässt jedes endliche Intervall dauerhaft und besitzt beliebig späte strikte Zukunftsminima. Ihre dekodierten Startvertreter müssen dennoch stabilisieren. Ab jedem solchen Minimum gelten offene affine Höhen- und Restbedingungen. Bei schließlich nur isolierten T-Einsen hätte jeder späte U-Schritt Tiefe mindestens zwei und würde oberhalb von 1 strikt absteigen. Für beschränkte längere Läufe bleibt R6 zu prüfen. Aus $\log(x_k/x_0)=k\log3-S_k\log2+\sum b(x_i)$ folgt bei Flucht wegen $b(x_i)\to0$ die notwendige Grenze $\limsup S_k/k\le\log_2 3$. Bei summierbaren Kehrwerten muss der reine multiplikative Gewinn gegen unendlich gehen. Ohne diese Zusatzannahme bleibt die Korrektur offen. Keine Gleichsetzung mit einer geschlossenen Zyklusbilanz.

## P9 · Lean und Zertifikate

Der [geprüfte Bestand](COLLATZ_RUNDE37_LEAN_PRUEFUNG.md) umfasst 568 benannte Theoreme. Insbesondere sind die booleschen Tabellen bei 29, cycle29, cycle25727, die Gegenbeispiele zu M, jointPrice und jointCut sowie der abstrakte Schluss coverExcludes vorhanden. Die Tabellenberechnung und der semantische Vollständigkeitsbeweis sind verschiedene Aussagen.

1. Zuerst einen hypothetischen H-Überlebenden präzise definieren und beweisen, dass seine Existenz die Ablehnung durch [H29.row](formal/lean/CollatzFormal/HTable37.lean) ausschließt. Induktionsinvariant sind Enden, Hüllen, kumulierte Tiefe, erneutes vollständiges Öffnen der richtigen Progression und die Existenz wechselnder Einzelzeugen mit den jeweils erforderlichen gemeinsamen Paaren. Prüfe Tiefensättigung, Restlänge, beide Rückwärtsgrenzen und die Ableitung des inneren Produktbandes aus den reinen Preisen. Die Kontraposition mit allRows liefert die eigentliche H-Aussage bei 29. Mittlerer bis hoher Aufwand, großer Vertrauensgewinn.
2. H2 über endliche Positionen und Mengen, Set.InjOn und Einschränkung einer vollständigen Belegung formulieren. Die eigentliche Zyklusimplikation kann direkt die Minimumsrotation aus [Cover36](formal/lean/CollatzFormal/Cover36.lean) verwenden. Für eine Wiederverwendung des dortigen Cover mit reinen Positionslisten muss zuerst eine Brücke zur gekoppelten Relation bewiesen werden. Ein leeres gemeinsames Matching bedeutet nicht notwendig eine leere Einzelprojektion.
3. Kleine Zertifikate zuerst. Hall-Defizit als explizite Positionsmenge, Produkte durch ganzzahlige Kreuzmultiplikation, optimale Außenpreise über Primallösung und passende duale Schranke, K6-Gegenzeugen über zwei Zuordnungen und Primphasen durch geprüfte Divisionen. Eine bloße Liste erfolgloser Preise genügt nicht.
4. Für 2…50 muss jede Grobschicht auch ihre Vollständigkeit belegen. Aus jedem zugelassenen Anker alle Kinder erzeugen oder ihr Fehlen begründen. Jede Hüllenvereinigung muss ihre Vorgänger enthalten. Jede Preisstreichung braucht den korrekten Fixierungskontext. Bei 46 alle 33 Restabschnitte samt Erzeugung prüfen. Oberhalb 41 deckt verify37.py die Restzertifikate und Ankerzahlen ab, nicht den gesamten Suchgraphen. Hoher Aufwand, geringer unmittelbarer mathematischer Neuheitsgewinn. Vollständige Builds und erneuter transitiver Axiomenscan erst nach Freigabe.

## Bewertungsmatrix

H, M und G bezeichnen hoch, mittel und gering. Neuheit und Zusatzwirkung beziehen sich auf das Projekt. Aufwand und Risiko sind Kosten.

|Rang|Ansatz|Tragfähigkeit|Neuheit|Zusatzwirkung|Transfer|Lean-Eignung|Aufwand|Zirkelschlussrisiko|
|---|---|---|---|---|---|---|---|---|
|1|Gemeinsame Fixierung mit K6-Gegenzeugen|H|H|H lokal|H|H|M|G|
|2|Primphasen nach Preis- und Nachbarschaftstest|H|H|offen|H|H|M|M|
|3|H-Semantik bei 29|H|M|G|H|H|H|G|
|4|Geordnete Matchings und Restintervalle|H|M|M|H|H|M|G|
|5|H2 und Suche nach Wortgewinn|M|H|offen|H|M|H|M|
|6|Minimale Konflikte und Hebung|H|M|M|M|M|H|M|
|7|Kurze Einsläufe und R6|M|M|offen|H|M|H|H|
|8|Isolierte logarithmische Umformung|H|G|G|H|H|G|H|

## Vierzehn Entscheidungen für die Projektleitung

1. Am stärksten ist die Kombination eines nachweislich einzeln zulässigen Weges mit gemeinsamer Reservierung und diskreten Außenphasen.
2. ChatGPTs R ist korrekt. Ich widerspreche jeder Wertung als eigenständige Verschärfung ohne zusätzliche Restriktion der Restwahl.
3. Der Projektleitung widerspreche ich bei einer unmittelbaren ursächlichen Gleichsetzung des Überschusses mit dem Fehlbetrag gegenüber 4x. Die beiden lokalen Größen laufen bei größerem x in entgegengesetzte Richtungen.
4. Fraglich sind eine konstante Konfliktgröße aus bloßer Endlichkeit der Listen und eine automatische Gleichwertigkeit aller Einzel- und gemeinsamen Preise.
5. Transversalmatroide, Matchingdualität, konvexe Trennung, ganzzahlige Gitter und minimale unerfüllbare Teilsysteme sind besonders geeignet.
6. Mein zusätzlicher Ansatz ist die modulare Bewertung alternierender Matchingänderungen mit prüfbaren Zeilen- und Spaltenresten.
7. Eine allgemeine endliche Theorie der Restproduktlücken ist realistisch. Eine universell kleine Primmenge oder ein stets kurzer Beweis ist unbegründet.
8. Die Notwendigkeit gemeinsamer Reservierung ist allgemein beweisbar. Die Existenz eines leeren Abschnitts in jedem Wort ist der schwere Teil.
9. Unterschätzt werden positive Gegenzeugen gegen sämtliche K6-Preise und die genaue Reichweite schon geprüfter Nachbarkanten.
10. Redundant sind erneute Zweier- und Dreierbewertungen auf vollständig gerichteten Gittern sowie Innenbewertungen eines bereits exakten Gesamtwegs.
11. Mindestziel ist der formale lokale Paargewinn samt Einzelpreisüberleben und diskreter Produktlücke sowie die H-Semantik bei 29.
12. Ich würde mit der kleinen Kontrolle beginnen, die formale Brücke schließen und dann neue Kandidaten nach Aussagekraft auswählen.
13. Das dringendste mathematische Lemma ist ein zusätzlicher gemeinsamer Ausschluss nach vollständigen Einzelpreisen **und** nach sämtlichen bisherigen zulässigen lokalen Abschnitten auf derselben Eingabe. Schon ein einziges solches Wort wäre ein klarer Fortschritt.
14. Ein Methodenbeitrag könnte die strikte lokale Trennung, rationale Positiv- und Negativzertifikate, die Klassifikation redundanter Primphasen und eine reproduzierbare Kostenstudie verbinden. Externe Neuheit wäre vor einer Veröffentlichung gesondert zu prüfen.

## Empfohlener Auftrag nach Freigabe

Zuerst die kleine Rechnung der Beratung mit unabhängig aufgebauten V2-Listen und Lean prüfen. Danach die beiden minimalen Preisfälle und die 15 Dreierabschnitte als Kontrollen verwenden. Pro Belegung getrennt protokollieren, ob Einzelmatching, vollständige Einzelpreise, gemeinsames Matching, gemeinsame Extremwerte, gemischte Preise und Primphasen entscheiden. Den 29er-Brückenbeweis vor Ausweitung des Tabellenbestands bearbeiten.

Für die anschließende Suche k>50 zuerst einen engen Pilotbereich und Ressourcen verbindlich festlegen. Protokolliere drei Erfolgsstufen getrennt. Stufe eins entfernt einen Weg, Stufe zwei leert ein bisher besetztes Fenster, Stufe drei schließt eine H-überlebende Eingabe aus. Die Beratung erreicht Stufe zwei lokal. Für Stufe drei müsste dieselbe Eingabe H widerlegen. Deshalb zusätzlich den praktisch leichteren Vergleich mit einer vorab begrenzten, genau benannten Teilprüfung vorsehen. Keine Gleichsetzung mit H. Für H2-Gegenmodelle alle zulässigen Abschnitte einzeln bezeugen. Bei Fehlschlägen offene Bereiche und Kosten ausweisen. Die Wachstumsfrage bleibt ein separater Nebenauftrag.
