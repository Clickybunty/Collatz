# Wissenschaftliche Beratung zur Runde 47

**Projektleitung Stevan Menicanin · Beratungsstand nach d0dfa6e · keine Durchführung der Runde 47**

## Empfehlung

Die Unterbrechungen sollten im Mittelpunkt bleiben. Die wichtigste Frage ist, **welcher Anteil der Unterbrechungen überhaupt eine zusätzliche arithmetische Belastung erzeugt**. Die bloße Anzahl kann trügen. Eine Periode kann im rationalen Vergleichsmodell mit 227 Unterbrechungen vollständig schließen, einschließlich aller additiven Einsen. Das schränkt die Aussagekraft einer rein geometrischen Kettenreaktion erheblich ein.

Ich empfehle, zuerst die beiden Ursachen des Überschusses auseinanderzuhalten und danach eine unabhängige ganzzahlige Belegungsgrenze mit einer Kompensationsobergrenze zu vergleichen. Die [mathematische Anlage](COLLATZ_RUNDE47_MATHEMATISCHE_ANLAGE.md) enthält Beweiswege, Gegenmodelle und kurze Prüfrechnungen. Der [Strategievorschlag](COLLATZ_RUNDE47_STRATEGIEVORSCHLAG.md) enthält Lemmaplan, Prioritäten und einen Entwurf für den späteren Auftrag.

## A und B · Art und Kosten der Unterbrechungen

**Bereits bewiesen.** Die Herleitung J≥ceil(m/22), E≥J ist richtig und steht in Runde 46 mit dem Buchstaben h. Sie gilt bei einer einzigen Besuchsstelle, bei direkt aufeinanderfolgenden Unterbrechungen und über das Periodenende. Die 21er-Grenze bezieht sich auf elementare Abstände. Ein Lauf mit 21 Abständen hat 22 Endpunkte einschließlich seines Anfangs.

**Mathematisch hergeleitet, noch zu prüfen.** Schreibe jeden ungeraden Zustand als x=2^h y mit N≤y<2N. Zähle zusätzlich alle Zeiten, an denen y im Niedrigband liegt. Nach dieser Reduktion liegen zwischen zwei solchen Treffern immer 12, 17 oder 29 ungerade Schritte. Bezeichne mit c die Zahl der reduzierten 29er-Abstände und mit r die Zahl der Treffer, die wegen h>0 oberhalb des echten Bandes liegen. Dann gilt

    E = c+r,    46k ≤ 665(m+r) ≤ 47k.

Für die erste Aussage reicht N≥20000, für die zweite verwendet die Anlage N≥4000000. Beide Mindesthöhen sind für hypothetische Zusatzzyklen auf unterschiedlichem Prüfstand abgesichert. Die Größen c und r sind aus derselben Bahn berechnet. Der erste Anteil allein trägt bereits die bisherige relative Untergrenze für E. Ein unbedingter Preis r>0 folgt daraus bisher nicht.

1. **Klassifikation.** Die Paare (L,q) und alle positiven Kompositionen ihrer Summen geben eine vollständige Parametrisierung. Hinzu kommt die Zerlegung in drei reduzierte Abstandstypen mit markierten ausgelassenen Treffern. Die exakten ganzzahligen Realisierungen aller L bleiben offen.
2. **Anschluss.** Ein echter 24er kann im Zweiblocktest sowohl an 12 als auch an 17 anschließen. Ein 29er darf an 12 anschließen, an 17 scheitert er. Die vollständige kleine Matrix steht in Anlage §2.
3. **Gegenseitiger Ausschluss.** Auch 24 neben 24 und 29 neben 29 scheitern, jeweils an entgegengesetzten Bandrändern. Eine allgemeine Mindestdistanz zwischen Unterbrechungen ist durch diese Tests nicht begründet. 24 neben 29 besteht den Summenvergleich.
4. **Kompensation.** Ein 29er senkt die Höhe. Selbst mit maximaler Korrektur bei N≥20000 überwiegt seine Schrumpfung den Anstieg eines 53/84-Abschnitts. Das garantiert noch keine gemeinsame Realisierung.
5. **Mehrbedarf.** Ein 24er und jedes Segment mit L=4 steigen. Auch die elementaren 17er schrumpfen. Die Unterscheidung elementar oder nicht elementar entscheidet somit keine Vorzeichenfrage.
6. **Mindestpreis.** L−1≥1 je Unterbrechung, genauer cⱼ+rⱼ. Ein einheitlich zusätzlicher positiver Höhenverlust oder ein weiterer erzwungener Besuch ist offen.
7. **Kaskade.** Für eine Kaskade muss ein erzwungener Folgeort neu oder nur beschränkt nutzbar sein. Zwischen virtuellen 29ern liegt mindestens ein weiterer virtueller Abstand. Daraus folgt c≤J+floor(r/2). Die Mindestdistanz allein liefert noch keinen Widerspruch.
8. **Endlichkeit.** Im rationalen Modell ist die Kette schließbar. Bei natürlichen Zuständen fehlt eine Untersuchung, die die gemeinsame Wiederverwendung von Höhen und binären Masken ausschließt.

Am aussichtsreichsten sind 1, 6 und 7 zusammen. Die neue Variable r trennt die Zahl echter ausgelassener Gelegenheiten vom bereits durch die Potenzverhältnisse erzwungenen Anteil.

### Welche obere Grenze braucht der Widerspruch?

Für feste k,A sind J≤min(m,E) und E≤8k−5A−1 automatisch. Ebenso ist E=8k−5A−m bei vorgegebenem m schon fest. Ein Erfolg verlangt etwa eine unabhängig bewiesene Mindestzahl echter Besuche, eine Höchstzahl r oder eine Mindestzahl hoher Quellen, die mit dem verfügbaren Produktbudget kollidiert. Das bloße Einsetzen der Definitionen auf beiden Seiten liefert keine neue Kapazität.

Für u hohe Quellen x≥2N und K=A log 2−k log 3 ergibt die Anlage den Test

    u/4 + 19r/84 < 480k/665 − 3NK.

Links wird jede hohe Quelle genau einmal bepreist. Die höhere Belastung trifft nur die ausgelassenen Treffer. Für 2^b≥2N liefert die Ganzzahligkeit u≥ceil(k/(b+1))−1. Im Bereich kleiner K kann die rechte Seite groß bleiben. Die erste Aufgabe wäre deshalb ein exakter Vergleich gegen die bisherigen Ausschlüsse bei denselben Parametern. Kein positiver Zusatzgewinn gegenüber dem gesamten historischen System wird vorweggenommen.

Ein konkreter Test dieses unabhängigen Gewinns ist das zweite rationale Modell in Anlage §6. Es besitzt genau eine Quelle ab 2N. Die ganzzahlige Fenstergrenze verlangt bei k=47468 und 2N≤2^31 mindestens 1483 solche Quellen. Diese Trennung trifft die konkrete Belegung und lässt die Möglichkeit anderer Belegungen offen.

## C und F · Bilanz und Asymmetrie

Mit natürlichen Logarithmen ist Hⱼ=log(x_Ende/x_Start) exakt. Für alle Segmente gilt |Hⱼ|≤log λ. Beim Schrumpfen ist −Hⱼ kleiner als −Gⱼ, weil jede Korrektur positiv ist. Bei bekanntem globalen Maximum M ist die Verbesserung mindestens dⱼ log(1+1/(3M)). Ohne obere Höhe ist die Größe der einzelnen Korrekturen nicht gleichmäßig positiv.

Zerlege die elementaren Läufe der Längen ℓⱼ in disjunkte Vierergruppen und je einen möglichen Restblock. Für F=∑floor(ℓⱼ/4), f gleich der Zahl nichtleerer Reste und g=log(3^53/2^84)>0 ist die elementare Gesamtbilanz mindestens Fg−f log λ. Ein Restblock besitzt selbst zwei Bandenden. Negative Unterbrechungsbeiträge sind im Betrag zusammen höchstens J log λ. Somit ist Fg≤(f+J)log λ notwendig. Das ist meist schwach. Exakte Gleichzeitigkeit aller maximalen Schrumpfungen würde jeweils den Übergang von λN nach N verlangen. Bei einer primitiven Periode kann N nur einmal Ziel sein. Schon λN ist für ungerades N nicht ganzzahlig.

Eine schärfere unabhängige Schranke für s negative Unterbrechungen erhält man aus den s kleinsten und s größten zulässigen Bandwerten. Ordne die Gitterwerte aus Z der Runde 46 im Band als w₁<…<wₙ. Für s≤n gilt

    ∑_{negativ} (−Hⱼ) ≤ ∑_{i=1}^s log(wₙ₊₁₋ᵢ/wᵢ).

Denn Startwerte sind untereinander verschieden und Zielwerte ebenso. Die Schranke lockert die interne Kopplung. Bei aufeinanderfolgenden negativen Kanten teleskopiert der ganze Lauf zu einem einzigen Höhenverlust. Bei überlappenden Gruppen dürfen die Randpunkte nicht mehrfach berechnet werden. Eine strikte Trennung wäre nur mit gemeinsamen reservierten Werten aussagekräftig.

**Verbindung zur ursprünglichen Idee.** Definiere W=∑log(4xᵢ/(3xᵢ+1)) über die k Quellen. Jeder Summand ist positiv. Für einen ab N realisierten Weg mit Endwert xₖ und Δ=2^A(N−xₖ) gilt exakt

    W=(2k−A)log 2−log(1−Δ/(2^A N)).

Wenn die Abschnitte den ganzen Weg überdecken und E=8k−5A−m gesetzt ist, folgt

    5W=(2k+m+E)log 2−5log(1−Δ/(2^A N)).

Bei Schließung verschwindet der letzte Term. Das ist die logarithmische Form von zₖ/z₀=2^(A−2k)xₖ/N. Sie verbindet lineare Asymmetrie, Produkt und E, zählt aber dieselbe Abweichung. J tritt nur über zusätzliche Belegungsbedingungen ein. Ebenso wiederholt ∑Hⱼ=0 die bekannte Produktgleichung. Unabhängig verwertbar sind externe Schranken für die Summe über verschiedene Quellen. Die Rationalmodelle schließen einen universellen Widerspruch aus diesen Identitäten allein aus.

## D · Historische Bedeutung der 53

Der [Prüfbericht zum Plus-eins-Operator, §§5–6](PRUEFBERICHT_PLUS_EINS.md#L159-L234) trennt die absolute klassische Distanz d(n)=min_{t≥0}|C^t(n)−2n|, die Rate d(n)/n und die Normierung auf 2n. Die [historische Dokumentation](COLLATZ_HISTORISCHE_BEWEISANSAETZE.md#L400-L424) hält die Rücknahme der früheren Untergrenze fest. Laut archivierter Nachrechnung hatten 29788 von 29806 gespeicherten Starts beim nächsten Wert zum Doppelten 53 ungerade Operationen und 83 Halbierungen. Dies ist ein ausgewählter Datensatz, keine Häufigkeitsaussage über alle Starts.

    y/n−2 = (3^53/2^83−2) + B′/(2^83 n),
    3^53/2^83−2 = 2(3^53/2^84−1).

Der lineare Abstand beträgt ungefähr 0,00418062808217 relativ zum Start oder 0,00209031404109 relativ zum Ziel. Die 0,2090314 Prozent sind korrekt gerundet. Bei geradem y liefert eine weitere Halbierung tatsächlich den Vergleich mit n. Bei ungeradem y gilt nur die algebraische Normierungsbeziehung. Im Datensatz unterschritten sieben Starts die alte vermutete Mindestzahl, darunter n=4617 mit 9232 statt 9234.

Für die Paare (d,S) in dieser Reihenfolge gilt

    (53,84)=3(12,19)+(17,27),
    (306,485)=5(53,84)+(41,65),
    (665,1054)=2(306,485)+(53,84)=12(53,84)+(29,46).

Die Verhältnisse S/d nähern log₂3 von verschiedenen Seiten an. Insbesondere 53·485−306·84=1. Bei N≥4000000 erzwingt 306/485 Schrumpfung, 53/84 und 665/1054 erzwingen Anstieg. Bei N≥20000 allein liefert die grobe Hülle für 306/485 keine sichere Schrumpfung. Ein Fenster mit erzwungenem Paar entsteht erst, wenn alle anderen zulässigen q durch den Bandtest entfallen. Beispiel L=8 erlaubt 106/168 und 111/176 mit gegensätzlicher Richtung. Zweimal vier Uhreinheiten dürfen ohne mittleren Treffer nicht als zwei erzwungene Vierergruppen gezählt werden.

Die Wiederkehr der Zahl 53 allein besitzt geringen Neuheitswert. Interessant ist die Verbindung eines erzwungenen kleinen Paars mit dem vollständigen Phasengitter und der echten Reihenfolge der Besuche. Eine allgemeine relative Mindestabweichung folgt daraus nicht.

## E · Wo eine Wortabweichung tatsächlich nachweisbar wäre

Für positive Tiefen, D=2^A−3^k>0, B wie in Runde 46, n=floor(B/D) positiv ungerade, ρ=B−Dn gilt 0≤ρ<D. Sei sⱼ die Summe der ersten j Tiefen. Das rationale Zentrum B/D realisiert die Wortgleichungen als rationale Zahl mit ungeradem Nenner. Auch alle rotierten Zähler sind ungerade, da ihr erster Summand 1 und die übrigen gerade sind. Nach j Schritten unterscheiden sich die beiden affinen Fortsetzungen um 3^jρ/(D2^sⱼ).

Daher stimmt das Präfix der Länge j exakt dann, wenn 2^(sⱼ+1)∣ρ. Denn die Differenz zum rationalen ungeraden Zentrum muss eine gerade Zahl mit ungeradem Nenner sein. Umgekehrt gilt diese Teilbarkeit dann auch für jedes kürzere Präfix. Die ganzzahlig gestartete affine Fortsetzung hat nur Zweiernenner, also sind alle ihre entsprechenden Werte ganze ungerade Zahlen. Bei ρ>0 ist die erste Abweichung genau das kleinste j mit sⱼ≥v₂(ρ). Der volle Treffer erzwingt ρ=0 schon wegen ρ<2^A. Bei ρ=0 existiert kein Abweichungsindex.

Das lokalisiert einen Fehler, sobald die Nichtteilbarkeit bekannt ist. Es beweist sie nicht. Bereits [Word.defect und Word.residueJump](formal/lean/CollatzFormal/Deviation.lean) charakterisieren Rundungsfehler über alle Rotationen. Da 2^aᵢ Bᵢ₊₁=3Bᵢ+D für Rotationszähler gilt, sind ihre gemeinsamen Teiler mit D identisch. Minima und Maxima sind nützliche Höhenanker, aber keine unabhängigen Teilbarkeitsproben. Bei einem allgemeinen Satz muss man den bekannten Fixpunkt und seine Wiederholungen ausschließen. Bei D=1 ist der Rest automatisch null.

Aussichtsreich wäre ein Konflikt mit einer **vor** der vollständigen Maske feststehenden kleinen Menge zulässiger hoher Quellen. Die kurze Wortmaske darf dann gegen deren tatsächliche Höhengrenzen getestet werden. Jede Voraussetzung, die schon den positiven Rest oder die Nichtrückkehr enthält, wäre zirkulär.

## G · Kettenreaktion und Grenzen

Am größten Bandwert funktioniert das Extremalprinzip von Runde 46. Für längere Lücken fehlt eine strikte Ordnung, die nach einem Umlauf wieder am selben Zustand gemessen wird. Das Paar aus Höhe und Restbudget taugt dazu nur, wenn beide Komponenten periodisch definiert sind. Eine ablaufende Uhr erzeugt künstlichen Abstieg.

Ich würde zunächst eine ganzzahlige Belegung mit Variablen für Position, Stufe, Wortmaske und gemeinsame Randwerte aufbauen. Eine Hall-Verletzung erfordert mehr verschiedene Quellen als verfügbare Plätze. Ein Flussschnitt benötigt erzwungenen positiven Durchsatz ohne ausreichenden Rückweg. Ein positiver Dualpreis ist nur belastbar, wenn jede reale Periode die Modellbedingungen erfüllt. Eine geschlossene rationale Lösung widerlegt jeden Preis, der ausschließlich die auch dort erfüllten Bedingungen benutzt. Symbolische Dynamik liefert Kandidatenwörter, die Approximation liefert Phasen. Der größte zusätzliche Gewinn ist von der Kopplung beider mit ganzzahlig getrennten Werten zu erwarten.

## H · Formalisierung

Die detaillierte Reihenfolge steht im Strategievorschlag. Die höchste Priorität hat das wiederverwendbare Phasenlemma mit exakten Potenzvergleichen. Erst danach sollten die historischen Abstiegszertifikate für 141 in einen unabhängigen Kernelbeweis übersetzt werden. Während dieser Beratung wurden weder Lean-Dateien verändert noch neue Kernelprüfungen als durchgeführt ausgewiesen.
