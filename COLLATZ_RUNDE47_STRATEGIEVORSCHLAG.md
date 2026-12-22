# Vorschlag zur Entscheidung über Forschungsrunde 47

**Projektleitung Stevan Menicanin · Entwurf vor Freigabe.** Die nachstehenden Arbeitspakete sind Empfehlungen. Runde 47 ist noch nicht begonnen. Grundlage sind [Beratung](FORSCHUNGSBERATUNG_RUNDE_47.md), [Anlage](COLLATZ_RUNDE47_MATHEMATISCHE_ANLAGE.md) und der geprüfte Stand d0dfa6e.

## Entscheidung in Kürze

Ich würde die nächste Runde unter das Thema **„Unterbrechungen nach Höhenstufe und ganzzahlige Belegung“** stellen. Die aussagekräftigste Gegenprobe ist ein periodisches rationales Wort, das die exakten additiven Beiträge, die echte Bandfolge und viele Unterbrechungen gleichzeitig realisiert. Eine weitere Bedingung muss erklären, weshalb diese Möglichkeit bei natürlichen Zahlen verschwindet. Dafür bieten sich geordnete Fenster und gemeinsame Zustandsreservierungen an.

## Gemeinsame Prioritätenmatrix

P0 ist Voraussetzung für die folgenden Schlüsse, P1 bezeichnet den primären Forschungstest, P2 die ergänzende Absicherung und P3 eine nachrangige Richtung. „Mathematisch hergeleitet“ steht hier für die Beratungsargumente vor unabhängiger Prüfung.

|Vorschlag|Status|Rang|Wissenschaftlicher Test|
|---|---|---|---|
|A, Typen der Unterbrechungen|mathematisch hergeleitet|P0|Drei reduzierte Typen, beliebige echte Lücken als Gruppen|
|B, m≤22J≤22E|bereits bewiesen|P0|Zyklische Lean-Brücke ergänzen, kein neuer Papiersatz|
|Eigene Trennung E=c+r|mathematisch hergeleitet|P0|Höhenstufen, Naht und Randwerte unabhängig prüfen|
|D, 53/83 gegenüber 53/84|bereits bewiesen, Normierung redundant|P0|Historische Mindestschranke widerlegt, keine erneute Datensuche|
|D, reduzierte 665er-Phasen|mathematisch hergeleitet|P1|Beidseitige Zählung und Herkunft des unvermeidlichen Überschusses|
|C, ∑H=0|redundant|P3|Nur bei unabhängiger Belegungsgrenze weiterverfolgen|
|F, positive lokale Asymmetrie erzwingt allein Nichtschließung|widerlegt im rationalen Vergleichsmodell|P3|Jede Verstärkung am selben Gegenmodell testen|
|G, jede Korrektur erzeugt eine weitere|offen für natürliche Zyklen|P1|Echte Mehrfachbelegung oder strikt geordnete neue Ressource nachweisen|
|Rationale Modelle mit J=227|vorläufig bestätigt durch exakte Rechenprobe|P0|Unabhängig anhand Rotationszählern wiederholen|
|Höhenfenster gegen Kehrwertkapazität|aussichtsreiche Forschungshypothese|P1|Strikter Gewinn gegenüber allen Einzelgrenzen am selben Parametersatz|
|E, Fehler am abgerundeten Start|Äquivalenz bereits bekannt, Fehlerort hergeleitet|P2|Kurze unabhängige Masken vor der vollständigen Schließungsprüfung|
|H, E≥35|Papier und Rechenprüfung vorhanden|P1|Vollständiger Lean-Satz ohne numerische Annahme|
|H, E≥141|historische Rechenabhängigkeit|P2|Separater formaler Nachweis der Start- und Längenzertifikate|

## Lemmaplan in fachlicher Reihenfolge

Gemeinsamer Bereich ist eine hypothetische primitive positive Zusatzperiode, am Minimum N gedreht, mit k verschiedenen ungeraden Quellen und exakten positiven Tiefen. m,J,E,T,u,v,c,r und λ sind wie in der Anlage definiert. Sofern ein Lemma lediglich positive reelle Schrittgleichungen verlangt, wird das ausdrücklich angegeben. Alle nachstehenden Aussagen sind unabhängig von einer vorgegebenen Höchstlänge. Aufwandsschätzungen betreffen die Formalisierung und sind relativ zum vorhandenen Projekt.

### L1 · Erste reduzierte Rückkehr und Erhaltung des Budgets, P0

**Aussage.** Für positive periodische reelle Schrittgleichungen mit N≥20000 und ganzzahligen positiven Tiefen hat die reduzierte erste Rückkehr ausschließlich die Paare 12/19, 17/27, 29/46. Es gelten E=c+r und für jede echte Lücke Lⱼ−1=cⱼ+rⱼ.

**Weg.** Zuerst eine Stufe durch die eindeutigen Schranken 2^h N≤x<2^(h+1)N definieren. Mit rationalen Höhen oder durch Kreuzmultiplikation arbeiten. Die endlich vielen Paare aus Anlage §3 prüfen. Dann getrennt beweisen, dass 24 kein Ersttreffer sein kann und spätestens bei 29 ein Treffer vorliegt. Die Exponentendifferenzen teleskopieren über die Naht.

**Risiko und Gewinn.** Die Gleichsetzung von reduzierter Höhe mit einer U-Bahn wäre falsch. Ein echter 24er widerlegt die Behauptung, alle echten Treffer seien von den drei Typen. Der Gewinn ist strukturell, weil die preisbestimmenden ausgelassenen Treffer einzeln lokalisiert werden. Lean-Anschluss an R46.path, Leg.append, limits und splice. Effektive Summen zunächst in ℤ. Aufwand mittel bis hoch.

### L2 · Unabhängige Höhe und Kompensation, P1

**Aussage.** Für N≥4000000 und 2^b≥2N gilt

    ceil(k/(b+1))−1 ≤ u,
    u/4+19r/84 < 480k/665−3N(A log 2−k log 3).

**Weg.** Zuerst die in Anlage §5 beschriebene Ordnung aller Präfixsummen guter Fenster beweisen. Die Differenz zweier verschiedener ganzzahliger Quellen darf nicht durch eine Zweierpotenz größer als ihr Abstand teilbar sein. Anschließend die reduzierte Kehrwertmasse mit der tatsächlichen vergleichen. Die Grenze für u verwendet ausschließlich Ordnung und Injektion, die obere Kapazität das Produkt und die Phasen.

**Risiko und Gewinn.** Die rationalen Beispiele zeigen die Notwendigkeit des binären Schritts. Hohe Quellen müssen keine erhöhten Bandtreffer sein. Ein Ausschluss gelingt für Parameter, bei denen bereits die sichere Untergrenze die rechte Seite erreicht. Das ist eine hinreichende, bisher nicht universell ausgewertete Trennung. Vergleiche bei gleichem N,k,A gegen R41, Shell42 und die alte 480er-Grenze. Lean-Anschluss an R42.orderSpan, spread, pack und windows als Beweismuster, an Collatz.uniqueStep sowie R46.path. Aufwand hoch. Ziel ist eine unabhängige Kapazität, keine weitere reine Längenverbesserung.

### L3 · Lokale Herkunft einer Belastung, P1

**Aussage.** Für jeden echten Abstand gilt cⱼ≤1+floor(rⱼ/2) bei cⱼ>0. Global c≤J+floor(r/2). Für jedes zusammenhängende Stück von d Schritten zwischen echten Besuchen ist ferner die Zahl innerer hoher Quellen mindestens

    max(0, ceil((d−2b)/(b+1)))

bei d<k und 2^b≥2N. Bei d=k die globale Fassung von L2 mit k statt k+1 verwenden.

**Weg.** Virtuelle 29er dürfen nicht benachbart sein. Für den zweiten Teil zählen d+1−b mögliche volle Fenster, sofern positiv. Höchstens b+1 davon sind gut. Eine hohe Quelle sperrt höchstens b+1 Fenster. Als **offene Verschärfung** prüfe ceil((d+1)/(b+1))−1. Dafür wäre eine Kontrolle der beiden abgeschnittenen Randstücke nötig. Eine Alternative ist die gemeinsame Zählung über mehrere Lücken einschließlich der grenzüberschreitenden Fenster.

**Risiko und Gewinn.** Beide Enden sind niedrig, ihre inneren Reservierungen disjunkt. Eine automatische zyklische Fortsetzung eines Teilworts wäre zirkulär. Kurze Abschnitte mit maximal vielen guten Fenstern sind die erste Gegenprobe. Die sichere lokale Grenze liefert die Positionen, an denen ein Bedarf verbucht werden darf. Die Summe ist nicht automatisch stärker als L2. Lean-Anschluss an R46.no22, R42.pack und L1. Aufwand mittel. Die offene Verschärfung bei einem Gegenmodell verwerfen.

### L4 · 665er-Zählung nach beiden Seiten, P1

**Aussage.** N≥4000000 und echte Schrittgleichungen genügen für 46k≤665v≤47k. Somit T−floor(47k/665)≤c≤T−ceil(46k/665), selbst wenn r groß ist. Die obere und untere Dichte betreffen die reduzierte Lage.

**Weg.** Exakte Schranken aus Anlage §4, vollständige Restpermutation und gleitende Fenster. Für Lean möglichst mit Potenzvergleichen arbeiten. Ein Kreisbogen, der null enthält, muss als ein zusammenhängender Bogen oder zwei korrekt disjunkte Teile behandelt werden.

**Risiko und Gewinn.** Die Untergrenze auf m zu übertragen wäre ein Fehler. Eine Quelle in der nächsthöheren Stufe kann dieselbe reduzierte Phase belegen. Die neue beidseitige Kontrolle trennt die Größe der zwingenden geometrischen Korrektur von der Ganzzahligkeit. Lean-Anschluss an R46.path und die Zählschritte aus Window42, neue modulare Hilfssätze erforderlich. Aufwand hoch.

### L5 · Quantitativer Hauptsatz und zyklische Brücken, P1 und P2

**Aussage.** Für jedes Cycle am Minimum mit vollständiger Besuchsliste gelten m≤22J≤22E, 4625740E>20863k und E≥35. Nach vollständiger formaler Übernahme der endlichen R41-Prüfung zusätzlich E≥141.

**Weg.** Eine echte zyklische Liste der Treffer konstruieren. Laufgrenze, 665er-Obergrenze und Determinantenrechnung aus Runde 46 verbinden. Die größere absolute Grenze getrennt auf den Aussagen N>206178386 und k>20000 aufbauen. Das Gegenbeispiel zur unbemerkten Annahme einer geschlossenen Liste ist eine offene Strecke, auf der Anfangs- und Endlauf separat gezählt werden müssten.

**Gewinn und Gefahr.** Formale Vertrauenssteigerung. Eine angenommene Untergrenze als Implikation zu beweisen liefert noch keinen unbedingten Satz. Lean-Anschluss an R46.cycleBudget, minBound, no22, R41.cycleFirst und L4. Aufwand für die kombinatorische Brücke mittel, für die beiden absoluten Grenzen hoch bis sehr hoch.

### L6 · Erste Maskenabweichung, P2

**Aussage.** Für ein beliebiges positives Tiefenwort mit D>0, ungeradem n=floor(B/D)>0 und ρ=B−Dn>0 liegt die erste Fehlstufe beim kleinsten j mit sⱼ≥v₂(ρ). Der Nullfall ist gesondert zu behandeln.

**Weg.** Den Teilbarkeitstest aus [Beratung E](FORSCHUNGSBERATUNG_RUNDE_47.md) für jedes Präfix beweisen. Für einen unabhängigen Filter nur solche Startbereiche verwenden, die ohne genaue Endgleichheit folgen. Probe am bekannten Fixpunkt und am rationalen Wort 113 mit Zentrum 19/5.

**Risiko und Gewinn.** Die Voraussetzung ρ>0 enthält den Ausschluss bereits. Wert als Diagnose und zur Verkürzung eines unabhängigen Maskenkonflikts. Lean-Anschluss an Word.G03, Word.defect, Word.residueJump und uniqueStep. Aufwand mittel. Kein universeller Beweisgewinn allein.

### L7 · Test einer universellen Unvereinbarkeit, P1 als offenes Ziel

Fixiere N,k,A und die Zeitpositionen der Besuche als Außenparameter. Lasse die letzte Kante in der ganzzahligen Belegung zunächst offen. Behalte nur notwendige Höhen-, Masken-, Phasen-, Injektivitäts- und Reservoirbedingungen, für die jede echte Periode ein zulässiger Punkt wäre. Die Parameterauswahl muss sämtliche echten Perioden überdecken. Für jedes nichtleere Modell sei L das Infimum von u/4+19r/84. Gesucht wäre für jede noch offene Parameterfamilie

    L ≥ 480k/665−3N(A log 2−k log 3).

**Status.** Offene hinreichende Bedingung. Bei kleiner Potenzlücke kann das Ziel selbst mit allen hohen Positionen zu stark sein. Beispielsweise gilt stets u/4+19r/84≤10k/21. Liegt die rechte Seite darüber, scheitert jeder Beweis dieser Form bei nichtleerer Lockerung. Dann braucht man eine bessere Kehrwertobergrenze oder einen anderen Konflikt.

**Weg.** Betrachte Belegungen von Fenstern und konkreten Werten. Zertifiziere zuerst eine Hall-Verletzung oder eine ganzzahlige Untergrenze mit explizitem Dualpreis für eine unendliche Teilfamilie. Die Gleichung D∣B darf keine Zulassungsbedingung der Lockerung sein. Ein erfüllendes Gegenmodell trennt einen zu schwachen Ansatz von der Zyklusfrage. Lean-Anschluss an die vorhandenen Belegungsargumente aus Flow39, Shell42 und L2. Aufwand sehr hoch. Zuerst die Schärfe mathematisch prüfen.

## Priorisierung der Lean-Arbeit

|Reihenfolge|Umfang|Aufwand und Nutzen|
|---|---|---|
|1|Lückenliste, Naht, no22 auf echte Perioden, J, E und tatsächliche Endtiefe|mittel, schließt die semantische Brücke aus 46|
|2|L1 und L4, zuerst nur die für E≥35 nötige Oberseite|hoch, wiederverwendbar für jede Bandlage|
|3|N≥4000000, Nachbarbrüche, k≥7621 und E≥35|hoch, erster eigenständiger unbedingter Zahlensatz|
|4|L2, Kehrwertgrenze 480/665, quantitativer Rand für injektive endliche Mengen|hoch, größere strukturelle Reichweite|
|5|N>206178386, erster Schnitt über 20000, Längenausschluss bis 31201, E≥141|sehr hoch, stärkeres absolutes Zertifikat|
|6|452 Gitterreste, erste Schnittverbesserung, Endtiefendefizite und konkrete Pfade|mittel, lokale Verstärkung|
|7|F7–F9-Zellkonstanz, Elternmasken und Graphdaten|hoch, gegenüber dem Zyklusziel nachrangig|

Die Million Starts 4i+3 unter vier Millionen sollten durch nachprüfbare Paritätsklassen mit affiner Abstiegsschranke abgedeckt werden. Für 141 ist die historische Gruppenprüfung aus [Runde 41](COLLATZ_RUNDE41_KOEFFIZIENTENSCHNITT.md) die größere Aufgabe. Ihr Umfang verlangt eine Aufteilung in einzeln prüfbare Zertifikate einschließlich Abdeckung aller Reste, Auflösung kleiner Vertreter und exakter Randvergleiche. Prüfe zuvor, ob eine kürzere analytische Herleitung die numerische Abhängigkeit reduziert. Ein Python-Ergebnis oder eine externe Verifikationsgrenze ist kein Lean-Beweis.

Bei späterer Freigabe den Projektstand und die in [Runde 46](COLLATZ_RUNDE46_LEAN_PRUEFUNG.md) dokumentierte Lean-4.36.0-Umgebung festhalten. Frischer Aufbau ohne Projekt-oleans, vollständiges Deklarationsinventar, transitive Axiome und #print axioms aller tragenden öffentlichen und privaten Sätze. Nur propext, Classical.choice und Quot.sound zulassen. Keine nativen Orakelannahmen. Alle neuen Wurzeln inklusive numerischer Zertifikate exportieren, mit Nanoda prüfen und eine Negativkontrolle mit entzogener tatsächlich benötigter Erlaubnis durchführen. Bei Ressourcenproblemen die betroffenen Sätze als ungeprüft ausweisen.

## Fünfzehn Entscheidungen aus eigener Sicht

1. **Ungenutztes Potenzial.** Die 665er-Fenster wirken auf jede Höhenstufe. Ihr Einsatz nur beim Minimum lässt Information über Zwischenwerte liegen.
2. **Erster Ansatz.** L1 beweisen und in einem zweiten Beweis rückwärts prüfen. Erst dann echte und virtuelle Kosten optimieren.
3. **Aussichtsreich.** A, B und G zusammen mit L2. Hier trifft eine erforderliche Anzahl verschiedener Quellen auf eine unabhängige Obergrenze.
4. **Geringer Ertrag.** Weitere Dezimalstellen von 53/84 und erneutes Summieren der positiven Asymmetrie liefern keine neuen Verbote.
5. **Zirkelschlüsse.** Positiver Wortrest, fehlende Rückkehr, bereits ausgeschöpfte Menge und eine vollständig geprüfte Startmaske am rationalen Fixpunkt können die Zielfrage verstecken.
6. **Gegenmodelle.** Rationale Schließung trotz hoher Unterbrechungszahl, Scheinzyklen im L≤2-Graphen, reale offene Maximalanflüge und die wechselnden Starts aus Runde 45 begrenzen verschiedene Verfahren. Die Einmündungssperre betrifft keine vollständigen zyklischen Belegungen.
7. **Untergenutzt.** Erste Rückkehr einer gestörten Kreisrotation, zyklische Intervallüberdeckung und ganzzahlige Optimierung mit nachprüfbaren Schranken. Diese Methoden behandeln Reihenfolge und gleichzeitige Verfügbarkeit.
8. **Übersehene Kombination.** Dieselbe reduzierte Phase erklärt den geometrischen Preis c und erlaubt die Messung der bei realer Höhe verlorenen Kehrwertmasse.
9. **Eigene Größe.** Die exakte Belastung Q=∑N(1/yᵢ−1/xᵢ) ist stärker als ihre lineare Untergrenze u/4+19r/84. Jede Quelle ist nur einmal enthalten.
10. **Nächstes Lemma.** Drei reduzierte Ersttreffertypen und E=c+r. Die Aussage kann auch dann tragen, wenn die Kaskadenhypothese scheitert.
11. **Längenunabhängiger Ansatz.** Suche eine uniforme lokale Belegungsungleichung, die sich über jede Periode summieren lässt. Positive Defekte sind nur bei vollständig bilanzierten Randtermen verwendbar.
12. **Publikationspotenzial.** Eine formal geprüfte Verbindung aus reduzierter Rückkehr, Höhenreservierung und tatsächlicher Banddichte. Zuerst gegen bekannte Phasenmethoden und klassische Rückkehrzeitargumente abgleichen. Keine Prioritätsbehauptung.
13. **Eigenständiger Lösungsversuch.** Erst die stärkste noch erfüllbare rationale Lockerung konstruieren, dann genau die binären Abstands- und Dreierbedingungen hinzufügen, die sie verletzt. Jede Verschärfung an einem gemeinsamen Beispiel messen und schließlich ihr duales Zertifikat auf freie Parameter übertragen.
14. **Widerlegung der Strategie.** Eine Familie zulässiger offener Belegungen mit beliebig vielen Korrekturen und ausreichender Kapazität widerlegt den jeweiligen universellen Preis. Eine unbeschränkte Familie rationaler Kreise widerlegt keine Aussage, die ausdrücklich natürliche Ganzzahligkeit nutzt. Ein echter positiver Zusatzzyklus widerlegte das Gesamtziel.
15. **Verbindlich empfohlen.** Zuerst L1, dann L2 und L4 mit Gegenprüfung. L5 als Absicherung. L7 erst nach dem rechnerisch und mathematisch geprüften Machbarkeitstest. L6 als Hilfsmittel.

## Entwurf für den späteren Forschungsauftrag

> Prüfe und formalisiere die Trennung E=c+r für jede hypothetische primitive Zusatzperiode. Beweise die drei reduzierten Ersttreffertypen und die beidseitige Phasenbelegung. Bestimme, welche ganzzahligen Höhenstufen durch wiederkehrende Wortmasken zwingend besetzt werden müssen. Kopple diese Untergrenze ohne Doppelzählung an die Kehrwertkapazität derselben Bahn. Untersuche den Preis Q und die Reichweite der linearen Untergrenze. Liefere entweder einen strikten zusätzlichen Ausschluss für eine explizite unendliche Familie oder ein überprüfbares Gegenmodell zur vorgeschlagenen Verschärfung. Führe E≥35 und anschließend E≥141 als getrennt auditierbare Lean-Ziele. Dokumentiere für jede Aussage die vollständigen Voraussetzungen, den Vergleich mit früheren Ergebnissen, Gegenproben und die Kernelreichweite. Ein allgemeiner Zyklusausschluss darf nur aus einer geschlossenen Beweiskette folgen.

**Abbruch- und Änderungsregel.** Sobald die Obergrenze ein notwendiges Defizit rechnerisch gar nicht tragen kann oder ein Vergleichsmodell alle verwendeten Bedingungen erfüllt, keine größeren Tabellen desselben Modells erstellen. Entweder eine unabhängige ganzzahlige Bedingung hinzufügen oder die Grenze der Methode als Ergebnis sichern. Keine externe Veröffentlichung ohne gesonderte Entscheidung.
