# Beratung S03 · Sechs Sätze für die spätere Freigabe

Keine neuen Lean-Dateien in dieser Beratung. Alle Aussagen beziehen sich auf Grain.Tape, sofern nicht ausdrücklich als endliche Kombinatorik formuliert. Indizes als natürliche periodische Verschiebungen, Differenzen und Gewichte in ℤ. Bewertungen nur nach Nichtnullbeweis.

|Nr. und Arbeitsname|Aussage und Voraussetzungen|Anschluss und neue Definitionen|Aufwand und Risiko|
|---|---|---|---|
|1 weightedStep|2^a L'=3L+DM−2^aR bei a≤allen Tiefen im Träger|Grain.shift, Finset.sum, neue L, M, R|klein, Exponentensubtraktion in ℕ nur unter Schranke|
|2 columnTransfer|Λⱼ=0 vor m und gemeinsame Endsumme s implizieren 2^s Lₘ=3^m L₀, Kerngleichheit|Grain.cat, Diff.strip, More.coreMul, neue Sᵣ, F, Λ|mittel, periodische Indizes und Übergang natAbs|
|3 oddBoundary|bei derselben Spaltenbedingung vor m und ungerader Gewichtssumme an den Minimalstellen ist L₀≠0 und v₂=e|Grain.odd, 2, Minimum auf nichtleerem Träger|mittel, zuerst 2^e teilt und 2^(e+1) teilt nicht beweisen|
|4 backwardResidue|für m≤k gilt die Restformel der eigenen Ideen, erster Nichtnullrest bestimmt v₃|Collatz.weighted, Grain.rotateS, neue rückwärtige Fenster|mittel bis hoch, endliche Umkehr der Indizes, m=k|
|5 sumCapacity|bei D>0, U glatt, N verschiedenen Summen einer Restklasse in Breite W und D-Teilbarkeit gilt (N−1)UD≤W|Prefix.four, Diff.pair, neue Finset.image und sortierte Ränge|mittel, Wertgleichheit von Indexgleichheit trennen, N=0 separat|
|6 edgeDeficit|bei M ausgewählten Kanten, höchstens K aktiven und Maximalgrad Δ gilt M≤K+Δr lokal, anschließend br≥Σδₛ|R48 Occupy48.deficit als Vorlage, neue Inzidenz und Niedrigprädikate|hoch, Fensterüberlappung und Typquantoren|

## Prioritätenmatrix

Alle sechs Implikationen sind als Papierargument begründet. Die letzte Spalte bewertet die technische Zugänglichkeit und die erste die Forschungspriorität. Keine Erfolgswahrscheinlichkeiten.

|Nr.|Priorität|Zusatznutzen und Potenzial|Generalisierung|Zirkelschlussgefahr|Redundanz|Lean|
|---|---|---|---|---|---|---|
|1|Basis|Fehlerkontrolle, gering allein|beliebige λ|gering|hoch, direkte Kantenfolge|leicht|
|2|hoch|asynchrone Rückkehr desselben Kerns|beliebige λ|gering bei festen λ|mittel|gut|
|3|höchste|Nichtnullheit und exakte Zweierhöhe aus Tiefen|ungerader Rand|gering|gering gegenüber reinem Gleichlauf|gut|
|4|hoch|lokales Dreierbudget|alle λ|mittel bei voller Länge|mittel, gewichtete Summe|gut mit Indexarbeit|
|5|hoch|Übergang von Paaren zu Kapazität|beliebige Summenmengen|hoch bei angenommener Injektivität|hoch ohne Randtest|gut|
|6|höchste|verbindet Summen mit Kosten der Stellen|alle b≤k|hoch bei ungesicherten Niedriglisten|mittel, Summation bekannt|aufwendig|

**Audit je Satz.** Eigenes Modul nach Freigabe mit Imports der bestehenden Definitionen. Für jeden Satz #print axioms, transitiven Export und Nanoda mit propext, Classical.choice, Quot.sound als allein zulässiger Liste. Negativlauf mit tatsächlich benutztem entferntem Axiom, alternativ gezielt fehlender Abhängigkeit bei axiomfreiem Export. Sauberer Projektaufbau, keine native Entscheidung als Ersatz für den Kernel. Semantiktests mit Null, Naht, gleichen Stellen, einseitiger Abweichung und dem 306er-Wechsel.

## Abgegrenzte Verifikationsrunde

Die vollständige S01-Hülle und der Transfer ungleich langer kontrahierender Blöcke sollten als eigener zuerst priorisierter Beweisstrang folgen. More.block und blockBound setzen Nichtnullheit und Hülle voraus. Nur bei unmittelbarer Verwendung in Satz 6 in S03 einbeziehen. Die Herleitung des mechanischen Wortes bis Prefix.singleG, allgemeine Tauschformel und Zweipräfixkombinatorik gehören zusammen in eine zweite Gruppe. Der Einzeltest More.swap klammert lediglich aus.

Die Erschöpfung von 312455 Klassen und die Bijektion zu den 428 Einzelzeugnissen sind eine eigene technische Aufgabe. Zuerst Rang und Unrang positiver Kompositionen, dann Normalisierung durch eindeutige Rotation, dann bewiesene Partition per Paarfilter und schließlich Verknüpfung der Restmenge mit Batch.check17. Zertifikatsprüfung in Teilbäumen mit gemeinsamem Korrektheitssatz vor Einzelreduktionen priorisieren. Ohne diese Brücken bleibt die S02-Stufe D offen. Keine dieser Formalisierungen wird benötigt, um die Fünferwiderlegung mathematisch zu prüfen.
