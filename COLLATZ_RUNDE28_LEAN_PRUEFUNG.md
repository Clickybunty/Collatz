# Runde 28 · Lean 4.36.0 und Mathlib

[Modul OffsetMass](formal/lean/CollatzFormal/OffsetMass.lean) · [Audit28](formal/lean/Audit28.lean) · [Vollständige Signaturen und Axiome](formal/lean/AXIOMS28.txt)

**LEAN-VERIFIZIERT.** Im Verzeichnis formal/lean liefen `lake build` mit 8165 Jobs und `lake env lean Audit28.lean` mit Status 0. Das neue Modul importiert PairBound und ist im Sammelmodul eingebunden. Für alle 30 unten aufgeführten Theoreme im Namensraum Collatz.R28 gilt der gleiche Prüfstatus. Die Axiomlisten sind Teilmengen von propext, Classical.choice und Quot.sound. Keine Platzhalter, eigenen Axiome oder externen Rechenorakel. Die bisherigen Auditdateien wurden nicht einzeln wiederholt. Warnungen im Gesamtbuild betreffen ältere Module oder Abhängigkeiten.

Die Typen im verlinkten Protokoll sind maßgeblich. Die Tabelle nennt die Interpretation und wesentliche Beweiseingänge.

| Theoreme | Voraussetzungen, Aussage und Abhängigkeiten |
|---|---|
| memW, recMass | Umgekehrt gespeicherte Listen positiver Tiefen, Länge l+1 und Summe h+1. Äquivalenz der Mitgliedschaft sowie Offset- und Anzahlrekursion durch disjunkte Bilder von inc und cons. |
| tailDiff, reserve, lemmaA | Alle natürlichen l,h, Indexverschiebung wie oben. Differenz der Hilfsgrößen, Massenschranke mit Faktor 3/4 und strikte A-Grenze durch Induktion über h mit recMass. |
| countW | Kardinalität gleich choose h l mittels recMass und Pascal. |
| readSpec, blockPath | Für jede Tiefenfunktion und Länge stimmen Länge, Summe und b der rückwärts gelesenen Liste mit dem Modell überein. Bei Schrittgleichungen mit konstantem Zusatz q gilt die affine Gleichung mit q-fachem b. |
| packing | Endlicher Weg ab kleinster Grenze, positive Skalierung, Abstand bei gleichem Etikett und Kostenobergrenze einschließlich Grundreserve unter dem skalierten Abstand. Injektivität der Etiketten durch starke Induktion und Summen über Bildmengen. |
| separation | Zwei gleiche affine Gleichungen mit verschiedenen Starts, ungeraden Zielen und zur doppelten Skala teilerfremdem Faktor. Abstand mindestens doppelte Skala durch Subtraktion. |
| lemmaC | Verschiedene ungerade Starts, auch letztes Ziel ungerade, positiver kleinster Anfang, gemeinsame Skala, kontrahierende Gleichungen mit positiven Kosten, Wortmenge D und Wiederholung. Strikte kreuzmultiplizierte Nennergrenze aus packing und separation. q ist hier der Parameter der Gleichungen. Die Identifikation mit dem gekürzten Nenner nutzt separat Word.normalized und den rationalen Rotationsbeweis. |
| bSmall, shortCap | Positive Listenelemente geben $2b<3^l2^H$. Bei $3Q\le P$, $2B<QP$ und Randgleichung wird das Vierfache der skalierten Endhöhe durch die größere der beiden Grenzen kontrolliert. |
| lemmaB, cycleBlocks | Beliebig viele Längen unter gemeinsamer kontrahierender Obergrenze, gleiche positive Summe. lemmaB liefert Injektivität bei kleinster erster Grenze, ungeraden Werten, verschiedenen Starts und Randgleichungen mittels packing, reserve und shortCap. cycleBlocks leitet dies direkt für Cycle mit verschiedenen Positionen innerhalb der Periode, kleinster erster Randhöhe und passenden Anschlüssen her. Keine Behauptung über die Existenz der Schnitte. |
| prefixRatio, tailMass, suffixCap | Lokaler Vergleich bei frühem Vorsprung höchstens 1 und Sprung ab 3, Restsumme ab dem Minimum und obere Grenze eines gewichteten Maximumsterms. Eingänge sind Präfixgleichungen, Extremgrenzen und die in den Typen ausgewiesenen Schritte. |
| noSingle, oneLead | Arithmetischer Widerspruch bei $N\ge7$, $\delta\ge3$, Restsumme und Obergrenze für einen einzigen Beitrag. oneLead liefert den gewichteten Vergleich für einen möglichen Index und Multiplikator 1 oder 2 mittels weighted. |
| twoLeads, cycleTwo | Zwei synchronisierte geschlossene Rechnungen mit gemeinsamen Offsets im Sinne $B_i=Gx_i$, den Extrem- und Längenschranken liefern zwei verschiedene Vorsprungslängen. cycleTwo gewinnt sämtliche Eingänge aus Cycle und zwei Extremstellen, insbesondere über J06, beyondFour, minimum, pred, openPath und rotS. |
| betaMass | Nichtleere Länge, ganzzahlige obere Vorsprungsgrenze r ab 2. Kreuzprodukt der Beta-Abschätzung mit Nullindex und Summe über J, direkt durch weighted. Division durch $2^r$ ergibt den Faktor $1-2^{1-r}$. |
| segmentDiv | Gleiche Blockgleichungen, geordnete Starts, ungerade Ziele und Verbindungsabschnitt mit invertierbaren Faktoren modulo F wie in P3. Teilbarkeit des Abstands durch $2PF$. |
| gridPerm, gridHeight | Positives q, für die Permutation zu q teilerfremdes ganzes p. Injektivität und volle Bildmenge der Restklassen. Bei nichtnegativen logarithmischen Höhen und beschränkten Differenzen Konstruktion des verschobenen Gitters mittels Maximum und Abrundung. |
| corrAnti, window | Fallende Korrektur auf positiven reellen Werten. Vollständiger Fenstersatz bei $N>1$, positiver Länge, teilerfremden Parametern, unteren Höhengrenzen und allen inneren Schrittgleichungen mittels gridHeight und gridPerm. |
| lowClass, lowRank | Niedriger Zustand mit positivem Tiefenexponenten, ungeradem Ziel mindestens N und Einheit modulo 3 erzwingt Tiefe 1 und Rest 7 oder 11 modulo 12. Streng geordnete Werte dieser Klassen liefern die Ranguntergrenze durch Induktion in Zweierschritten. |

## Grenzen der Formalisierung

**MATHEMATISCH BEWIESEN** bleiben unter anderem die zweite Herleitung und asymptotische Schärfe von A, die vollständige E08-Produktabschätzung nach dem gewichteten Vergleich, die Kombination der Abstände mit der Überschreitung in P3 sowie die feinere Fehlerschranke und die Zusammenführung der Ränge in P4. Die jeweilige Anwendungsbedingung in den Fachberichten bleibt bestehen. Für die Zyklen gibt es direkte Lean-Korollare zu B und den zwei E08-Längen. Für C ist die formale Schnittstelle die Liste der Randgleichungen.

Bei den ersten Prüfläufen scheiterten einzelne Umformungen der verschobenen Indizes, die Behandlung der Logarithmen beim Nennerbeseitigen und die Normalisierung von Listenlängen. Explizite Rekursionsgleichungen, ein benannter Logarithmusterm und gleichgeschriebene Indizes lösten diese Fehler. Der abschließende Build und das Audit betreffen die korrigierten Quellen einschließlich cycleBlocks und betaMass.
