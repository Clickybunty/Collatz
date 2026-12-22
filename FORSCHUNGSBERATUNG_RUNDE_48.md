# Wissenschaftliche Forschungsberatung zur Runde 48

Stevan Menicanin und ChatGPT · Anti-Gravity Codex · 22. Dezember 2026
Ausgangsstand 94ab851f603686cfd9aad1a0b997332abedb4285 · Ausschließlich Beratung. Keine Eröffnung der Forschungsrunde.

**Empfehlung.** Zuerst prüfen, wie viele verschiedene niedrige **Nachfolger** die vorgeschriebenen virtuellen Treffer gemeinsam belegen können. Der entscheidende Vergleich ist der Mehrgewinn gegenüber der besten bereits bekannten gemeinsamen Fensterzählung, der Produktgrenze und den früheren Belegungsprüfungen. Der bloße Wechsel vom Fensterende zur Mitte liefert bei gleichem Gesamtwort exakt denselben normierten Abstand.

[Mathematische Anlage mit Beweisen und Kontrollcode](COLLATZ_RUNDE48_MATHEMATISCHE_ANLAGE.md) · [Prioritäten, Lemmaplan und Auftragsentwurf](COLLATZ_RUNDE48_STRATEGIEVORSCHLAG.md)

## 1. Was der Ausgangsstand trägt

|Status|Befund und Reichweite|
|---|---|
|Bereits formal bewiesen|Für Cycle mit Minimum am Index null gelten die normierten Erstpaare 12/19, 17/27, 29/46 unter der erreichbaren Höhenschwelle, $E=c+r$, die 665er-Schranke ab vier Millionen, Endrang, $4625740E>20863k$ und $E\ge35$. Damit scheidet ein Umlauf ausschließlich aus elementaren echten 12/19- und 17/27-Abschnitten aus, denn er hätte E=0.|
|Mathematisch hergeleitet und rechnerisch gestützt|3792 hohe Quellen im Vergleich bei den zwei in R47 untersuchten ganzzahligen Testhöhen mit k=47468 und b=11. Davon zu trennen sind 3791 aus der Dreierformel. Keine allgemeine absolute Hochquote.|
|Mathematisch hergeleitet mit separater endlicher Prüfung|$k\ge79335,E\ge358$, damit auch $E\ge141$. Die unbedingte Verkettung im Kernel steht aus.|
|Vorläufig bestätigt|Drei rationale Modelle mit $E=227,r=0$ und sehr unterschiedlichem Höhenprofil. Die neuen Zählungen stehen in Anlage §5.|
|Offen|Positives r für alle ganzzahligen Zusatzperioden, allgemeine Kompensationslücke, allgemeiner Ausschluss.|

Dabei ist $N=\min x$, $x=2^hy$ mit $N\le y<2N$, $u=\#\{x\ge2N\}$. Virtuelle Treffer liegen bei $20y\le21N$, echte bei $20x\le21N$. Ihre Zahlen sind v und m, $r=v-m$. c zählt virtuelle 29er, $E=8k-5A-m$. Die Stufen sind durch x und N bestimmt. Überlappende Fenster sehen dieselbe Quelle wiederholt. Wer aus mehreren Beschreibungen einer Quelle zusätzliche Quellen macht, setzt den gewünschten Widerspruch bereits voraus.

## 2. A–I im direkten Vergleich

**A, B, C · mathematisch hergeleitet, teilweise redundant.** [Projektkatalog M01, M02, N09, C05, Q01, R06 und S05](COLLATZ_BEDINGUNGSKATALOG.md) enthält bereits beidseitige Gitter, die stärkere Mehrfachpackung, Bildintervalle, gemeinsame Nachfolger und Ansätze zum Preis der Wortvielfalt. [Runde 30](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md) koppelt vorzeichenbehaftete Differenzen über Verschiebungen. [Runde 47](COLLATZ_RUNDE47_HOEHENBEDARF.md) zählt sogar alle zulässigen offenen guten Starts unter den genannten Intervallauflagen. Eine neue Bezeichnung derselben offenen Wege verbessert diese Zahl nicht. Die mechanische Zuordnung zum selben ganzzahligen Wert über mehrere Wege, zyklische Anschlussfähigkeit und gemeinsame Preise können dagegen echte Zusatzbedingungen an eine gelockerte Liste stellen. Gegenüber den vollständigen Zyklusgleichungen sind sie Folgerungen.

Die Zahl 7 739 670 528 stimmt. Der stärkere Spezialfall mit nachgewiesener erster Abweichung ist in [ShiftRuns.lean](formal/lean/CollatzFormal/ShiftRuns.lean) formalisiert. Ausdehnen bis zur ersten Abweichung und Abschwächen liefert die gewünschte Formel. Einen eigenen allgemeinen Lean-Satz in genau der angefragten Form ohne Abweichungshypothese und mit M02-Mehrfachzählung habe ich im geprüften Bestand nicht identifiziert. [Height47.separate](formal/lean/CollatzFormal/Height47.lean) behandelt den Endabstand, [Mask.lean](formal/lean/CollatzFormal/Mask.lean) den exakten Weg. Dateinamen sind keine Behauptung über Lean-Namensräume.

**D · mathematisch hergeleitet und offen.** Das Schubfachprinzip gibt Bedarfe, die kombinatorische Worttheorie den Mindestumfang des Faktorspektrums. Die periodische Fortsetzung erlaubt das direkte Wachstumsargument in Anlage §2. Aus Morse–Hedlund allein folgt keine Aperiodizität eines primitiven endlichen Wortes. Symbolische Dynamik und De-Bruijn-Graphen modellieren konsistente Randhäufigkeiten. Für empirische Wahrscheinlichkeiten $p_w=t_w/k$ gilt durch Subadditivität $H_b\le bH_1$. Bei $t_w\le C$ gilt $H_b\ge\ln(k/C)$ durch Einsetzen in die Entropiesumme. Ein periodisches Wort hat für festes k Entropierate null, da $H_b\le\ln k$. Große Trägermenge allein erzwingt keine annähernde Gleichverteilung. Der Preis $F_b$ in der Anlage ist ohne Verteilungsannahme gültig. Ganzzahlige Optimierung soll die Kapazitäten und Flussgleichungen gemeinsam prüfen. Eine flächendeckende Lücke zwischen Wiederholung und Vielfalt ist unbewiesen.

**E · aussichtsreiche Forschungshypothese.** Hall charakterisiert exakt die freie injektive Listenwahl. [R36 K6](COLLATZ_RUNDE36_K6_GLOBALE_KAPAZITAET.md) hatte vier Fälle mit erfolgreichem Matching und dennoch unzureichendem Produkt. [Pair38](formal/lean/CollatzFormal/Pair38.lean) prüft konkrete Nachbarwerte, [Flow39](formal/lean/CollatzFormal/Flow39.lean) nutzt Potentiale. Ein neuer Versuch muss sich an diesen Kontrollen messen. Besonders interessant ist die simultane Bepreisung der Ausgangswerte und ihrer Bilder mit demselben gewählten Start. Anlage §3 zeigt einen strikten Unterschied für abstrakte Listen. Ob er nach allen bisherigen Filtern bleibt, ist offen.

**F · mathematisch hergeleitet.** Unter den überlappenden Masken aus Anlage §4 ist der Defekt durch $2^{a+S+1}3^{p+1}$ teilbar. Ohne die passende vergangene Kante rechts darf man den zusätzlichen Faktor drei nicht einsetzen. Hohe Teilbarkeit und kleine Intervalle erlauben eine exakte lokale Kante. Erst eine gemeinsame Wahl über die Naht realisiert den Umlauf. Ausschluss braucht eine bewiesene Unmöglichkeit dieser Wahl.

**G · vorläufig bestätigt und mathematisch begrenzt.** Bei III scheitert der reine Abstand erstmals bei acht Schritten, bei I und II bei neun. Die 23 773 460 Paare von III bei zwanzig Schritten sind durch die geringe Zahl von nur 63 Worttypen und die gesamte Spannweite erklärbar. Die zusätzliche Zukunft verschärft einen festgehaltenen kurzen Vergangenheitsfilter, wenn sie das Wort verlängert und passende Kopien verbleiben. Bei gleicher Gesamtlänge entstehen durch Verschieben keine neuen Paarzahlen. Anlage §6 liefert ein anderes rationales Modell und eine Familie für beliebige feste Testhorizonte. Die Hypothese, reine Mindestabstände bis zu einer festen Länge erkannten jedes rationale Gegenmodell, ist damit **widerlegt**. Die Familie fällt bereits an der alten Extremgrenze J06.

**H und I · mathematisch hergeleitet, allgemeine Folgerung offen.** Für hohe Werte innerhalb einer festen Schale fällt der Verlust mit x. Der Schritt von größerer Spannweite zu höherem Q braucht daher eine erzwungene Schalenbelegung oder eine präzise Optimierung. Das Maximum der gültigen Schranken in Anlage §3 verhindert Doppelzählung. Die lokale lineare und die normierte akkumulative Asymmetrie sind Umformungen der Schritte. Die Logbilanz prüft Rückkehr auf einem tatsächlichen Weg. Der Zusatznutzen liegt im Vergleich mit einer unabhängig vergrößerten Menge erlaubter ganzzahliger Belegungen. Das dritte Modell trennt hohe Zustände von erhöhten Treffern. Es widerlegt keine Implikation, die ausdrücklich natürliche Ganzzahligkeit voraussetzt.

## 3. J · formaler Befund und kürzerer Verifikationsweg

**Bereits formal bewiesen laut [Audit 47](COLLATZ_RUNDE47_LEAN_PRUEFUNG.md) und überprüften Quelltypen.** [Cycle](formal/lean/CollatzFormal/Definitions.lean) enthält groß, ungerade, Schritt, Periodizität und Injektivität auf der Grundperiode. Die Minimumslage ist eine zusätzliche Indexwahl. Für eine Aussage über beliebige Präsentationen zum Minimum rotieren, dabei Periodizität, Injektivität, Tiefensumme und Trefferzahl transportieren. Alternativ alle Endtheoreme explizit mit Minimum an null formulieren. Die folgenden Angaben beziehen sich auf diese Normalisierung.

|Baustein|Vorhanden|Ausstehend|
|---|---|---|
|[ThirtyFive47](formal/lean/CollatzFormal/ThirtyFive47.lean), Small47, Quota47|64 Blöcke zu 16384 Starts, Abstieg unter vier Millionen, relative Schranke und 35|Kein weiterer Höhenparameter für 35|
|[historical](formal/lean/CollatzFormal/Quota47.lean)|141 bei $N\ge206178386$ und $k>20000$|Beide Voraussetzungen oder direkt die stärkere Route über 214|
|[intervalQuota](formal/lean/CollatzFormal/Interval47.lean)|Bei $N\ge1008755705$ schon 214 und entweder $(47468,75235)$ oder $k\ge79335,E\ge358$. Potenzvergleiche und Nachbarbruchrechnung sind enthalten.|Große Abdeckung reicht für 141. Für die beiden Endziele zusätzlich Einzelpaar ausschließen.|
|[Rank47](formal/lean/CollatzFormal/Rank47.lean), [Phase47](formal/lean/CollatzFormal/Phase47.lean)|Rangschranke für jedes b, Phasenbelegung, lokale Markenrechnung|Schärfere Hochlaufdeckung und Kehrwertsumme an tatsächliche Cycle-Quellen anbinden|
|Layer47, Split47, Jump47|Normierung, Zerlegung, Sprungzählung mit vorgegebener periodischer Trefferliste|Sortierte Liste aus Prädikat nur bei Nutzung der Sprungzählung nötig. Für die unten vorgeschlagene Route entbehrlich.|

**Vereinfachung für das Einzelpaar · mathematisch hergeleitet.** Man kann die exakte 3792-Zählung, die Dreierverfeinerung und eine feine Logarithmusapproximation aus dem formalen Minimalweg weglassen. Setze $H=1008755705,\ R=1050000000$. Der kontrollierte ganze Vergleich
$$10^9(2^{75235}-3^{47468})>10929\cdot2^{75235}$$
impliziert $K>10929/10^9$ über $-\ln(1-s)>s$. Für $N\ge R$ ist $C_{\max}<0$, für $N\ge H$ gilt $C_{\max}<1189$. Bei $H\le N<R$ und b=11 liefert die gute Startzählung aus rankPack höchstens $12+2963=2975$ Starts. Hier muss man die Zwischenabschätzung für gute Starts exponieren, die Endformel rankedHeight allein reicht für die Laufverfeinerung nicht.

Seien g die Hochlaufanfänge und t die übrigen hohen Stellen. Jeder Anfang deckt höchstens zwölf Fenster, jede Fortsetzung höchstens ein zusätzliches. Somit $44493\le12g+t$. Die erste hohe Quelle ist kleiner als $3N$ und kostet mindestens $1/3$, jede weitere mindestens $1/4$. Daher
$$Q\ge g/3+t/4\ge(12g+t)/36\ge44493/36>1235.$$
Das übertrifft 1189. Formal kann man jedes schlechte Fenster seinem ersten hohen Punkt zuweisen. Liegt er nicht am Fensteranfang, muss er Hochlaufanfang sein. So entfällt eine eigene Laufdatenstruktur. Diese Vereinfachung ist noch kein Lean-Beweis.

**Arbeitsschätzung · vorläufig**, in konzentrierten Personentagen, ohne garantierte Rechenzeiten.

|Paket|Prüfpflicht|Aufwand|
|---|---|---:|
|Abdeckung|[coverage.py](tools47/coverage.py) durch prüfbare Restklassenzerlegung modulo $2^{20}$ ersetzen. Abstieg unter Anhebung, vollständige 27328 offene Klassen, 26290183 Vertreter unter H, Abstieg bis 395 Kurzschritte, Brücke vom Kurzschritt zum Zyklusminimum. Nat-Arithmetik oder bewiesene Überlauffreiheit.|8–20|
|141|Nach der Abdeckung intervalQuota und Abschwächung. Alternativ kleinere Abdeckung plus unabhängige Längengrenze für historical.|unter 1 zusätzlich auf dem gemeinsamen Weg|
|Kapazität|Geordnete 665 Marken, $1001042869/10^9$ und $10001/10000$ aus [P6](COLLATZ_RUNDE47_KEHRWERTBILANZ.md), geometrische Summe <480, zyklische Summation, Produkt und Logarithmus, Q und Schalen.|6–12|
|Einzelpaar und Verbindung|Obige ganzzahlige Ungleichung, Fensterzuweisung, Hochkosten, Rotation, Fallunterscheidung, beide Endtheoreme.|3–7|
|Unabhängiger Audit|Frischer Build mit festgeschriebenen Abhängigkeiten, Axiominventar, vollständiger Export der Endwurzeln samt Zertifikaten, zweiter Kernel und negative Kontrollen, semantischer Abgleich.|2–5|

Größtes Risiko ist der Speicher- und Exportbedarf der Abdeckung. Vor Hochrechnung einen repräsentativen Block messen. Keine ungeprüfte Übernahme eines Bool-Ergebnisses aus Python. Die beiden Nanoda-Läufe von R47 deckten zusammen 105 neue Theoreme ab. Sie zertifizieren weder die große Abdeckung noch die neue Verkettung. In dieser Beratung wurden keine neuen Kernelprüfungen ausgeführt. Empfehlung für eine eigene Verifikationsrunde, mit der kurzen Paarroute als Spezifikation.


## 4. Internationaler Abgleich · vorläufiger Literaturbefund

Gezielte Suche nach rational cycles, parity vectors, forward/backward CRT, 3-adic Syracuse, cycle bounds, factor complexity, Hall matching und Lean. Die Suche stützt eine Einordnung, keinen internationalen Erstanspruch.

* [Lagarias, The set of rational cycles for the 3x+1 problem, Satz 2.1](https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf#page=3) behandelt die eindeutige rationale Realisierung periodischer Paritätsdaten. Die Tiefenwörter bündeln Kurzschritte. Die rationale Fixpunktmethode ist etablierter Hintergrund.
* [Tao, Almost all orbits of the Collatz map attain almost bounded values](https://arxiv.org/abs/1909.03562) untersucht unter anderem Syracuse-Iterate über 3-adischen zyklischen Gruppen. Aussagen über logarithmisch fast alle Starts liefern keine uniforme Schranke für jeden hypothetischen Zyklus.
* [Hercher, On Collatz m-cycles, besonders Satz 16](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.pdf) verbindet Zyklusparameter und Kehrwerte. Sein m zählt lokale Minima. [Barina, Improved verification limit](https://link.springer.com/article/10.1007/s11227-025-07337-0) berichtet eine weit größere rechnerische Abdeckung. Projektinterne Zahlen sind als eigenständige Beweiskette zu bewerten.
* [Morse–Hedlund](https://mathworld.wolfram.com/Morse-HedlundTheorem.html) und [Goemans, Bipartite matching, Satz 1.5](https://math.mit.edu/~goemans/18433S13/matching-notes.pdf#page=6) liefern die jeweiligen klassischen Bezugspunkte. Die konkrete periodische Variante und das Preiszertifikat sind in der Anlage direkt begründet.
* [Eliahou-Bounds in Lean](https://github.com/tangentproofs/eliahou-collatz-bounds/blob/main/Collatz/README.md) und [Hercher-Lean, Cycles.lean](https://github.com/azadveersingh/hercher-lean/blob/main/formal/Collatz/Cycles.lean) sind Vergleichsquellen für Zyklusbegriff und Produktabschätzungen. Vor Übernahme wären Schrittzählung, Minimalperiode, Voraussetzungen und Axiome zu vergleichen. Kein externer Build oder importierter Beweis.
* Thematisch nahe Online-Manuskripte zu [Block-CRT](https://rstation.ai/problems/collatz/papers/17) und [Differenzteilbarkeit](https://rstation.ai/problems/collatz/papers/314/v1) sind Recherchehinweise. Ihre stärkeren Behauptungen werden hier nicht verwendet. Eine explizite frühere internationale Formulierung genau der angefragten B-Formel konnte ich nicht verlässlich zuordnen. Als elementare Folgerung bekannter Affin- und Restklassenrechnung und angesichts von M01/M02 rechtfertigt sie allein keinen Neuheitsanspruch.

**Antwort an die Projektleitung.** Bei gelockerten Belegungen ist die Trennung von Einzelprüfungen und gemeinsamer Realisierung beweisbar. Für hypothetische Zusatzzyklen bleibt das universelle Scheitern offen. Die vier gewünschten Widersprüche lassen sich präzise unterscheiden. Ein nichtverschwindendes Δ verwirft den konkreten Rückkehrkandidaten. Ein weiterer Zustand muss als verschieden von allen k erzwungen werden. Eine Kapazitätsgrenze genügt bereits bei Gleichheit mit der strikten Obergrenze. Ein Hall-Defizit in vollständigen Obermengen verwirft die Belegung, in niedrigen Teillisten erzwingt es zunächst nur Ausweichen. Gerade diese letzte Unterscheidung macht die ursprüngliche Idee quantitativ prüfbar.
