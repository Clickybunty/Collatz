# Strategie zur Abstimmung · Runde 36

**Empfehlung.** Zuerst eine allgemeine Eliminationsregel aus dem [66943-Zertifikat](FORSCHUNGSBERATUNG_RUNDE_36.md) gewinnen. Dann Randwerte mit derselben Regel filtern, zwei Fenster verbinden und den verbliebenen Schnittwert gegen das globale Höhen- und Produktbudget prüfen. Eine große Wortsuche würde ich erst nach diesen Schritten freigeben. Dieses Dokument ist ein Vorschlag. Es startet keine Forschungsrunde.

## P5 · Welche Kombinationen noch lohnen

Die [517 benannten Theoreme](COLLATZ_RUNDE35_LEAN_PRUEFUNG.md) sind keine 517 unabhängigen Bedingungen. Der [Graph](COLLATZ_ABHAENGIGKEITSGRAPH.md) dokumentiert formale und sachliche Abhängigkeiten. Er sagt nicht, welche Kombination logisch minimal ist. Aus den bisher dokumentierten Tests erscheinen mir folgende Verbindungen besonders wenig ausgeschöpft.

| Zu verbinden | Gemeinsame Variable | Zusätzlicher Test |
|---|---|---|
| V2, Tiefen, Restphasen, Nullmoment | zwei innere Listenindizes | Passt der erzwungene Differenzrest in den tatsächlich verfügbaren Bereich? |
| V3, V4, Randprojektion | fester Schnittwert y | Kann gerade dieser y noch Teil einer injektiven Belegung mit ausreichender Masse und zulässigem Produkt sein? |
| Exakte Endstücke, Vorwärts- und Rückwärtsklassen | gleicher Anker und Rotation | Bleibt nach dem CRT-Schnitt genügend Platz für alle verbotenen Kollisionen? |
| Lokale Momente, Transport und globales C−F | gleiche Fehler und Zustände | Stimmen Randterme und verbleibende Restbudgets nach einmaliger Zählung überein? |
| Ganzzahlige Schließbarkeit und lokale Klassen | gemeinsamer Nenner und gerichtete Reste | Nur echte Teilmoduln oder kurze Blöcke als Vergleich einsetzen. Vollständiges G03 separat kennzeichnen |
| Asymmetrie und logarithmische Bilanz | derselbe Vektor x | Eine gute Summe und ein gutes Produkt auf verschiedenen Vektoren genügen nicht |

**Eigener Vorschlag zur Reduktion.** Einen Schnittwert so behandeln, als wäre er ein zusätzlicher Anker. Nach Fixierung von y seine Spalte aus allen fremden Listen entfernen und erneut eine injektive Zuordnung prüfen. Für eine Positionsmenge I mit genau $|I|$ verfügbaren Werten sind diese vollständig reserviert. Gehört y dazu und liegt die Schnittstelle außerhalb I, scheidet y aus. Bei weniger Werten scheitert die Packung schon vorher. So können selbst breite Randprojektionen durch entfernt liegende Engpässe getrennt werden. Der Beweis ist ein Zählargument. Die neue Anwendung ist die Rückgabe des globalen Ausschlusses an eine konkrete lokale Randrelation.

Beispiel mit verschiedenen Stellennummern und Listen $\{5,7\},\{5,7\},\{7,11\}$. An der letzten Stelle ist 7 lokal möglich und global verboten. Eine Projektion auf $\{7\}$ scheitert sofort. Das Beispiel prüft nur die Zuordnungslogik. Bereits vollständig injektiv optimierte Belegungen enthalten dieses Argument implizit.

### Minimale Konfliktgruppen

Fixiere zuerst den Hintergrund aus Definitionsgleichungen, Domänen, Wort, Rotation und Anker. Variiere nur ausdrücklich benannte Gruppen. Trenne unbedingte Folgerungen, bedingt aktive Nebenbedingungen und reine Vergleichsfilter. Beim Entfernen einer Voraussetzung müssen auch ausschließlich daraus hergeleitete Einschränkungen neu berechnet werden. Andernfalls bleibt die entfernte Bedingung verdeckt aktiv.

Beginne mit der in der Beratung angegebenen Vierergruppe bei 66943. Ergänze danach jeweils eine Nachbarrelation, eine Reservierung oder einen Produktvergleich. Entferne Bedingungen einzeln bis zum Fixpunkt. Für jede verbleibende Gruppe verlange beim Weglassen einen vollständig rekonstruierten gemeinsamen Zeugen im gleichen Hintergrund. Inklusionsminimalität garantiert keine kleinste Kardinalität. Für eine Behauptung über die kleinste Gruppe braucht es zusätzlich eine Untergrenze oder alle kleineren Fälle. Gleiche Mechanismen anhand des reduzierten Gleichungssystems und der Restphasen vergleichen. Die bloße Zahl gefundener Wörter ist wenig aussagekräftig.

## Sieben Kandidaten für den späteren Auftrag

### K1 · Allgemeine Phasenregel für 1221

Für beliebige ganze Basiskonstanten $E_0,G_0,H_0,J_0$ und ganze Indizes a,b,c,d,f gelte
$$E=E_0+4b-3a,\quad G=G_0+8c-6b,\quad H=H_0+4d-6c,\quad J=J_0+4f-3d.$$
Unter $E=J,\ G=H,\ t=-(E+G)$ folgt
$$4t\equiv10(c-b)+K\bmod48,\quad
K=-4(E_0+G_0)+12(J_0-E_0)+3(G_0-H_0).$$
Denn $a-d\equiv J_0-E_0\bmod4$ und $4d=14c-6b+G_0-H_0$. Dies liefert durch Einsetzen die Behauptung. Bei ungeradem K gibt es gar keinen gebundenen Weg. Sonst muss für $t=0$ die Differenz $c-b\equiv-5K/2\bmod24$ gelten. Für die Konstanten $(-1,2,2,-1)$ ist $K=-4$.

Ziel ist ein kurzer allgemeiner Lean-Satz über ganze Zahlen mit gap35 als Anwendung. Die Eingabeform setzt die Gitterweiten 12,24,24,12,24 und ganzzahlige Fehler in Zwölfern voraus. Eine andere Ausgangstiefe nach dem Fenster kann die letzte Weite ändern. Die Regel ist notwendig. Eine passende Phase allein liefert keinen Weg. Der unbeschränkte Gegenzeuge in der Beratung zeigt, weshalb die Höhen wesentlich sind.

### K2 · Zertifikate für beliebige Tiefenfolgen

Für jedes ganzzahlige System $Au=b$ aus Transport- und Momentenzeilen mit ganzzahligem Indexvektor u in endlichen Intervallen sei $m\ge2$ und p eine ganzzahlige Zeilenkombination. Gilt $p^\top A\equiv v^\top\bmod m$, dann muss $v^\top u\equiv p^\top b\bmod m$ gelten. Liegt die Restklasse außerhalb des aus den Intervallen berechneten Bildbereichs, gibt es keinen Lift. Bei mehreren möglichen Zielmomenten dieselbe Regel je Ziel anwenden. Rationelle Zeilen zuerst nennerfrei machen und den Modul bei Division korrekt mitführen.

Die Prüfung benötigt nur Multiplikation, Addition und ganzzahlige Schranken. Hermite- oder Smith-Normalform können Kandidaten liefern. Zuerst dünne v mit ein oder zwei aktiven Indizes suchen. Eine große Intervallhülle kann trotz leerem diskreten Bild alle Reste treffen. Dann in nachweislich vollständige Restfälle verzweigen. Für die unbeschränkte Gitterlösbarkeit reicht die Normalform, für die Box im Allgemeinen nicht. Anschluss an thread, pathBalance und die arithmetischen Gitterkerne. Keine Nichtnullheit als Eingang.

### K3 · Ausschluss unproduktiver Fenstersuchen

Für alle positiven r,s und nichtleeren exakten Randprojektionen mit den einfachen V1-Klassen, denselben Nahttiefen und nur Intervallhöhen gelten die beiden Schrittweiten aus der Beratung. Enthält der Hüllenschnitt mehr gemeinsame CRT-Vertreter als insgesamt durch innere oder gegenseitige Kollisionen verbotene Parameter, existiert ein gemeinsamer injektiver exakter Weg, sofern keine weiteren Bedingungen gelten.

Jede Position ist eine affine Funktion des Nahtwerts mit rationaler positiver Steigung. Für unterschiedliche Positionen sind die Steigungen verschieden, da kein positiver Quotient $3^r/2^A$ eins ist. Jedes Positionspaar verbietet höchstens einen Parameter. Bei n Positionen genügt daher mehr als $\binom n2$ gemeinsame Treffer. Die Naht wird nur einmal gezählt. Zusätzliche feste Fremdwerte können separat gezählt werden. Mit weiteren nichtlinearen Verboten entfällt die Garantie. Anschluss an distinctSlope, gridPoint und V1. Das Lemma dient der Vorauswahl. Es schließt eine Konfliktform aus und beweist keinen Zyklus.

### K4 · Wirklicher diskreter Nahtkonflikt

Offene Existenzfrage. Gibt es ein primitives positives Bilanzwort, einen ungeraden dreierfreien Anker $N>900+h$, $h\in\{14,20\}$, exakte V2-Endstücke und zwei benachbarte innere Viererfenster mit mindestens einer freien Kante je Seite, die alle folgenden Anforderungen erfüllen?

1. Beide Hälften jedes Fensters sind gemischt, jede der zwei Tiefen tritt pro Fenster zweimal auf. Die Listen stammen aus derselben V2-Konstruktion. Die Einzelprojektionen P sind nichtleer.
2. Die Projektionen Z aus der Beratung sind disjunkt und ihre konvexen Hüllen schneiden sich. Die stärkere Variante fordert auch überlappende P-Hüllen.
3. Ein gemeinsamer injektiver Weg mit nichtnegativen Fehlern erfüllt alle deklarierten Transportbindungen einschließlich der aktiven Nahtbindungen. Die Z-Projektionen werden ohne Vorzeichen gebildet.
4. Eine zweite Kontrollstufe verlangt die unabhängigen [Vergleichsfilter aus Runde 35](COLLATZ_RUNDE35_PROTOKOLL.md). Diese sind kein Bestandteil der logischen Nahtregel.

Die Schlussregel $Z_A\cap Z_B=\varnothing$ verbietet die gemeinsame exakte Belegung, weil derselbe Nahtwert in beiden liegen müsste. Bei gleicher gefüllter Progression und überlappenden Hüllen scheitert die Existenzfrage. Ein solcher negativer Struktursatz wäre ebenfalls wertvoll. Ohne ein konkretes Beispiel bleibt der unendliche Transfer offen. Einen einzelnen alten Treffer bei 66943 darf man hier nicht einsetzen, denn schon sein eigenes Nullmoment fehlt.

### K5 · Schnittgedächtnis und lange Ketten

Für jedes endliche geordnete System von Fensterrelationen mit endlichen Domänen, lokalen Zeilen, Gleichheitsbindungen und globaler Injektivität genügt folgende Signatur nach einem Schnitt. Sie enthält alle zu beiden Seiten gelesenen Variablenwerte, einschließlich offener Fehlerbindungen, die früher verwendeten Werte aus der Vereinigung künftiger Domänen und die erforderlichen Startdaten für den Ringschluss. Abgeschlossene Bedingungen sind bereits geprüft. Positionen im Überlapp werden derselben Variablen zugeordnet. Für zusätzliche additive Budgets sind die bisher aufgelaufenen Summen mitzuführen.

Zwei partielle Wege mit derselben Signatur besitzen genau dieselben zulässigen Fortsetzungen. Jede künftige Bedingung liest aus der Vergangenheit nur gespeicherte Daten. Induktion über die Zahl der Fenster liefert die korrekte Komposition. Beim Ringschluss ist die wiederholte Anfangsposition keine zweite injektive Position. Ohne Wertegedächtnis liefert bereits eine Wiederverwendung einer längst verlassenen Zahl ein Gegenmodell. Ohne Startdaten droht der Bit-Tausch aus der Beratung. Das Verfahren kann exponentiell werden. Daher zuerst nach einem beweisbar kleinen gemeinsamen Variablenbereich suchen. Lean-Ziel ist zunächst die sichere äußere Projektion und erst später die Äquivalenz.

### K6 · Gemeinsame Preisprüfung für Masse und Produkt

Für jede endliche injektive Zuordnung $x_j\in X_j\subset\mathbb N_{>0}$ eines möglichen Umlaufs sei $d_j(x)=1+(3-2^{a_{j-1}})x$, mit zyklischem Vorgänger, und $r(x)=(3x+1)/(3x)$. Notwendig sind $\sum d_j(x_j)=0$ und $\prod r(x_j)=2^A/3^k=\rho$. Für ganze p,q und rationale Basis $B>1$ folgt
$$\prod_j B^{p d_j(x_j)}r(x_j)^q=\rho^q.$$
Man kann zusätzlich einen Randwert fixieren und dessen Spalte reservieren. Gibt es positive rationale Zeilenpreise $U_j$ und Wertpreise $V_x\ge1$ mit
$$B^{p d_j(x)}r(x)^q\le U_jV_x\quad(x\in X_j),\qquad
\prod_j U_j\prod_{x\in\cup X_j}V_x<\rho^q,$$
ist keine solche Belegung möglich. Multiplikation und Injektivität genügen. Negative p,q prüfen die Gegenrichtung. Für große Exponenten sind faktorisierte oder rigoros eingeschlossene Vergleiche nötig. Auch eine kleine rationale Basis nahe eins ist möglich.

Das ist die multiplikative Entsprechung von assignmentDual und cycleMass. Sie verbindet lineare Kompensation und logarithmische Masse auf derselben Zuordnung ohne Fließkommaannahme. Die Identitäten selbst sind bekannt. Interessant wäre ein Fall, in dem alle Einzeltests bestehen und erst ein gemischtes Preiszertifikat trennt. Eine konvexe Mischung im Raum der logarithmierten Kosten kann jede solche strikte Trennung verhindern. Dann muss K2 oder eine Restaufteilung helfen. Keine Behauptung, dass der Test notwendig erfolgreich ist.

### K7 · Gemeinsame Translation und Familien

Für jede endliche verkettete Vorlage mit Positionsmengen $X_j$, Tiefen $a_j$ und Verschiebungen $v_j\in\mathbb Z$ gelte $2^{a_j}v_{j+1}=3v_j$ auf jeder verwendeten Kante. Wenn die neuen Listen exakt $X_j+tv_j$ sind, bleiben sämtliche Fehler, Bindungen und Teilmomente $D^*$ unverändert. Die Randprojektionen verschieben sich am gemeinsamen Schnitt um denselben Betrag, solange die Injektivitätsentscheidungen erhalten bleiben. Das folgt durch Einsetzen und inverse Translation. Bei verschiedenen Steigungen treten für endlich viele ursprüngliche Wertpaare nur endlich viele neue Kollisionsparameter auf. Ursprüngliche Gleichheiten an verschiedenen Positionen können sich jedoch auflösen. Deshalb entweder von vornherein disjunkte Streifen benutzen oder zuerst ohne Injektivität trennen und positive Zeugen separat übertragen.

Der [Streifentransfer](COLLATZ_RUNDE35_STREIFENTRANSFER.md) liefert die Methode für einzelne Vorlagen. Neu zu prüfen wären eine gemeinsame Phase für alle neun Positionen, beide Außenkontexte, Mindestbreiten, Randreserven und die vollständige Wortergänzung. Die beiden Fenster unabhängig zu verschieben wäre unzulässig. Auf einem geschlossenen positiven Bilanzwort erzwingt die homogene Gleichung $v_k=v_0$ bereits $v_0=0$. Daher ist ein lokaler Transfer grundsätzlich von einer geschlossenen Translation zu trennen.

## P6 · Perspektive auf Überdeckung

**Offene starke Hypothese H.** Ich würde die folgende ausreichend starke, bewusst angreifbare Aussage zur Diskussion stellen. Sie ist kein Ergebnis von Runde 35.

Für jedes $k\ge2$, jedes primitive Wort $a\in\mathbb N_{>0}^k$ und jedes ungerade $N>1$ mit $3\nmid N$ und
$$3^k<2^A\le(3+1/N)^k,\qquad A=\sum_{i<k}a_i,$$
setze $h=\lfloor k/8\rfloor$. Prüfe in der festgelegten Minimumsrotation h Schritte von N vorwärts und h von N rückwärts. Scheitern geforderte Tiefen, Ganzzahligkeit, Parität, Dreierfreiheit, Mindesthöhe $N+2$ an inneren Stellen oder gemeinsame Verschiedenheit, ist das Wort an diesem N erledigt. Sonst bilde die endlichen Listen X nach [V2](COLLATZ_RUNDE35_V2_VERANKERUNG.md) samt alten B-Höhen und den gerichteten Ein- und Ausgangsklassen, mit den exakten Endstellen als Singletons und $X_k=X_0=\{N\}$. Für h=0 sind beide Anker N.

Für jede innere Stelle j definiere $Y_j$ aus $X_j$ durch Entfernen aller y, für die es nach Fixierung $x_j=y$ keine injektive Zuordnung der k Stellen gibt oder ein K6-Zertifikat mit beliebigen ganzen p,q und rationalem $B>1$ existiert. Das wiederholte Ende k zählt dabei nicht mit. Setze $Y_0=Y_k=\{N\}$.

**Behauptung H.** Für alle obigen Daten mit bestandenen Endtests ist mindestens eine Liste Y leer oder es existiert ein zusammenhängender Abschnitt $[u,v]\subseteq[h,k-h]$ mit
$$1\le v-u\le\min(\lceil\sqrt k\rceil,k-2h-1),$$
auf dem es keine injektive Belegung aus Y mit verschwindenden Teilbilanzen auf den folgenden Blöcken gibt. Zerlege ab u in Viererblöcke und höchstens einen kürzeren Schlussblock. Gleiche Tiefen bis Abstand drei innerhalb des Abschnitts haben gleiche Fehler, auch über Blockgrenzen. Vorzeichen werden nicht verlangt.

**Warum das genügen würde.** Jeder echte primitive Zusatzzyklus in Minimumsrotation liefert für jede Stelle eine gemeinsame injektive Wahl, erfüllt beide K6-Gleichungen und hat auf sämtlichen Blöcken Fehler null. Er verletzt H. Für k=1 erzwingt $(2^a-3)N=1$ bereits N=1. H würde daher alle Zusatzzyklen ausschließen. Die Forderung lässt mindestens eine innere Kante außerhalb des lokalen Tests. Die Listen und Preise dürfen globale Informationen verwenden, aber keine exakte Offsetrechnung über die Lücke. Die Zahlen 1/8 und $\sqrt k$ sind vorgeschlagene Prüfgrenzen ohne bewiesene Optimalität. Vergleichsregeln wie maximal sechs Einsen oder N über 900 sind bewusst nicht in H enthalten.

**Wo ich H angreifen würde.** Ein Gegenmodell braucht ein bestimmtes Wort und einen Anker, bei dem jeder kurze Abschnitt eine eigene Belegung findet. Zum Nachweis des Überlebens der Preisprüfung genügen je verwendeter Stelle und Wert injektive Zuordnungen, deren Punkte $(\sum d,\log(\prod r/\rho))$ den Ursprung in ihrer konvexen Hülle enthalten. Dann kann keine gemeinsame lineare Gewichtung strikt trennen. Rationale Mischungen sind mit Produktpotenzen und exakten Vergleichen kontrollierbar. Der Nachweis darf verschiedene Zeugen je Abschnitt verwenden. Ein solches Gegenmodell wäre keine Collatz-Schleife. Die Breitenargumente aus V1 machen ein Scheitern von H in breiten Innenlagen plausibel.

**Strategischer Kern.** Ein ausweichendes Wort muss zugleich die Randklassen halten, genügend unterschiedliche Höhen bereitstellen, alle verwendeten Schnittwerte gegen globale Preisgrenzen schützen und in jedem kurzen Abschnitt die passenden Phasen treffen. Im breiten Bereich werden lokale Nullwege leichter, zugleich kann eine hohe erzwungene Belegung das verfügbare logarithmische Produkt verringern. Im engen Bereich werden Restphasen empfindlich. Gesucht ist ein quantitativer Satz, dass jede durchgehend lokal verträgliche Höhenverteilung an mindestens einem Schnitt eine globale Budgetverletzung erzwingt. Diese Dichotomie ist offen. Die Anzahl übertragener Beispiele liefert dafür keine Dichteschranke. Bei Scheitern von H zuerst die kürzeste benötigte Kettenlänge und das notwendige Schnittgedächtnis messen.

## Formale Strategie

1. **Priorität vor weiteren numerischen Treffern.** Für cost_gaplink vom konkreten Wort und N zu den beiden Schranken für b,c gelangen. Die Daten als prüfbare Listen mit Index 103 und h=14 einlesen bzw. explizit definieren. Tiefensummen und Randwerte durch bewiesene Auswertung bestimmen. Mit Cycle.step, Periodizität, Minimum, Injektivität und R35.anchor beide Hüllen herleiten. Klassen aus eingehender und ausgehender Kante beweisen. Danach K1 auf die Indexdarstellungen anwenden. Nur die tatsächlich benötigten Listen vollständig ableiten.
2. Einen Satz der Form „für jedes Cycle dieses konkreten Wortes mit Minimum 66943 bei Index null folgt False“ anstreben. Die Eindeutigkeit der Vorwärts- und Rückwärtswerte aus den jeweiligen Gleichungen begründen. Keine vorberechnete Liste als zusätzliche Hypothese im Endsatz belassen. Den direkten Präfixwiderspruch separat halten, damit die Abhängigkeiten den beabsichtigten Fensterbeweis zeigen.
3. Anschließend strict35, window20B und die übrigen ausgewählten Wörter mit demselben geprüften Listenverfahren verbinden. Bei 20A die ursprüngliche und die plus-Datei unterscheiden. Für K2 sind modular geprüfte Zeilen einfacher als ein verifizierter Optimierer. Bei K4 reicht eine bewiesene vollständige Obermenge pro Rand für den Ausschluss. Für positive Kontrollzeugen müssen die Listenbedingungen tatsächlich erfüllt sein.
4. K5 zunächst als Kompositionslemma für Relationen und danach mit endlichem Gedächtnis. K6 mit endlichen Produkten positiver rationaler Zahlen. K7 zunächst algebraisch, die asymptotische Wortergänzung separat.
5. Mit vollständigem Build, Typausgaben, transitivem Axiomenscan einschließlich privater Theoreme und Graphprüfung abschließen. Bisherige zulässige Basis propext, Classical.choice und Quot.sound. Keine externen Solverergebnisse als Axiome und keine ungeprüfte native Auswertung als Ersatz für den Kernelbeweis. Rocq und Isabelle/HOL bleiben langfristige Optionen.

## Prioritätenmatrix und unabhängiges Urteil

H, M und G bedeuten hoch, mittel und gering. Neuheit bezieht sich ausschließlich auf das Repository. Unabhängigkeit meint zusätzliche Trennkraft gegenüber bisherigen Relaxationen. Bei Risiko ist G günstig. Tragfähigkeit bewertet die mathematische Begründung des Ansatzes, nicht die Wahrscheinlichkeit eines universellen Beweises.

| Rang und Richtung | Tragfähigkeit | Neuheit | Unabhängigkeit | Verallgemeinerung | Lean | sofortige Kraft | Zirkelschlussrisiko |
|---|---|---|---|---|---|---|---|
| 1 K1/K2 Phasen und Boxen | H | H | M | H | H | H | G |
| 2 K3/K4 Randkonflikt | H | H | M | H | H | M | G |
| 3 Reservierungen und K6 | H | H | H | H | M | M | G |
| 4 K5 längere Ketten | H | M | M | H | M | M | M |
| 5 H und Gegenmodelle | M | H | H | H | G | G | H |
| 6 K7 Familien | H | M | G | H | M | M | G |
| 7 weitere positive Normierungen | H | G | G | G | H | G | H |

Die erste Zeile erklärt einen schon geprüften Konflikt besonders kurz. Die zweite kann gegenüber Einzeltests gewinnen. Die dritte könnte auch bei breiten Listen wirken, hat aber noch keinen nachgewiesenen gemischten Treffer. Lange Ketten benötigen potenziell exponentielles Gedächtnis. H verdient eine frühe Gegenprüfung, obwohl ein Beweis erheblich schwerer wäre. Familien erst nach einer wiederverwendbaren lokalen Form konstruieren.

### Antworten an die wissenschaftliche Leitung

1. **Stärkster Vorschlag.** Die Verbindung von diskreter Nichtnullheit mit Randrelationen. Sie bietet einen konkret prüfbaren Mechanismus.
2. **Widerspruch zu ChatGPT.** Beliebig lange Verkettung würde ich nicht als selbständigen Fortschritt zählen. Ohne nachgewiesene Kompression nähert sie sich der vollständigen Bahnsuche.
3. **Widerspruch zur Projektleitung.** Die gemeinsame Richtung ist richtig. Die Erwartung, das Vorzeichen selbst müsse eine Nullstelle ausschließen, trägt die rationale Kontrolle nicht. Entscheidend sind die zulässigen ganzzahligen Phasen.
4. **Überschätzt.** Die absolute Größe 24 und die Anzahl formaler Sätze als Maß für Nähe zur Lösung. Die Phase relativ zur Box ist aussagekräftiger.
5. **Unterschätzt.** Unmöglichkeitssätze für Suchprofile, entfernte Wertreservierungen und die Unterscheidung zwischen getrennten und gemeinsamen Zeugen.
6. **Eigene Ergänzung.** Fixierte Nahtwerte an globale Zuordnungs- und Produktpreise zurückgeben. Eine verletzte Ungleichung kann eine ganze Familie lokaler Wege auf einmal entfernen.
7. **Mindestergebnis.** Ein allgemeines K1-Zertifikat, eine durchgehende Lean-Anwendung auf 66943 und ein bewiesenes K3-Abbruchkriterium. Ein positiver 4+4-Treffer ist ein Forschungsziel mit offenem Ausgang.
8. **Reihenfolge.** Bestehenden Fall formalisieren, zulässige Phasen klassifizieren, kleine Nahtmodelle prüfen, globale Preisprüfung und Gegenmodelle zu H untersuchen, erst dann Ketten und Transfer erweitern.
9. **Beste Aussicht auf einen allgemeinen Satz.** Eine quantitative Verbindung zwischen unvermeidbarer lokaler Mindestbreite und globalem Produktbudget. Die aktuell stärkste belastbare Aussicht auf einen allgemeinen Teilsatz liegt bei K2 und K3.
10. **Publikationsfähigkeit.** Ein geprüfter Satz über modulare Teilmomentlücken mit scharfen Gegenzeugen, ein nachweisbarer Vorteil gegenüber festgelegten Vergleichstests und eine sauber begrenzte unendliche Familie wären als Methodenbeitrag prüfenswert. Für eine Publikation fehlen noch eine unabhängige Literaturabgrenzung, reproduzierbare Vergleichskosten und eine Begutachtung der gesamten Familienargumentation. Allgemeine CRT-, Zuordnungs- und Relationsregeln für sich begründen keinen Neuheitsanspruch.

## Vorschlag für die spätere Freigabe

* **Stufe A.** K1 mit Weglassproben und Cycle-Brücke. K2 auf 1221, 2112, 2121 und 1212 prüfen. Erst die geringste benötigte Zahl von Indexgrenzen bestimmen.
* **Stufe B.** K3 vor jeder Suche anwenden. 1+1 und 2+2 als Kontrollen, 4+4 als Hauptversuch. Zuerst die vorhandenen 306er-Wörter als feste Daten, danach nur vorab protokollierte Erweiterungen. Vorab h, Ankerbereich, Zahl der Versuche, Ressourcen, Vergleichsfilter und Abbruchregeln festlegen. Schmale Listen und breite Gegenkontrollen getrennt ausweisen.
* **Stufe C.** Bei Treffern vollständige Randlisten, gemeinsame positive Zeugen, Weglassproben und exakte Vergleichskosten liefern. Bei Fehlschlag zwischen Strukturhindernis und Budgetende unterscheiden. Prüfgröße, Suchzeit und Zertifikatslänge getrennt berichten.
* **Stufe D.** Schnittwerte gegen Reservierungen und K6 testen. H zuerst zu widerlegen versuchen. K5 nur bei nachweislichem Informationsverlust der Einzelprojektionen erweitern. K7 auf stabile Vorlagen beschränken.
* **Abschluss.** Formale Abhängigkeiten bis Cycle, negativer Kontrollbestand, verbleibende Wortklassen und Reichweite jeder Aussage offenlegen. Kein allgemeiner Ausschluss ohne vollständige Überdeckung. Selbst ein solcher Ausschluss ließe unbeschränkte nichtperiodische Bahnen offen.
