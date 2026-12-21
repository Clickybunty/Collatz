# Gutachterurteil zu den vierzehn Leitfragen

**Empfehlung: Überarbeitung vor einer Einreichung.** Das Projekt hat überprüfbare Resultate hervorgebracht. Sein bisher am besten belegter Wert liegt in der Verbindung exakter negativer Resultate mit einem umfangreichen Lean-Bestand. Ein international erstmaliger Satz ist durch dieses Audit nicht nachgewiesen.

### 1. Was ist bewiesen?

Die [Hauptsätze](COLLATZ_RUNDE44_HAUPTSAETZE.md) verbinden volle Rückkehr mit kleineren Bahnschnittpartnern und zwei getrennten dynamischen Zielen. Sie liefern quantitative Bedingungen am ersten Schnitt, eine uniform endliche Korrektur, konkrete unendliche Familien sowie Grenzen für Suchfenster und monotone Potentiale. Die analytische adaptive Sperre hat einen Papierbeweis. Die endlichen Überdeckungen besitzen eigene Rechenprotokolle.

### 2. Was ist bekannt?

Affine Bahnformeln, Produktbeziehungen, rationale Periodenkandidaten, die grundlegende inverse Sicht und die Zerlegung in periodisches und unbeschränktes Verhalten sind klassisch oder elementar. Qualitative Summierbarkeit folgt aus [Garcia und Tal (6)](https://matwbn.icm.edu.pl/ksiazki/aa/aa90/aa9033.pdf#page=5). Bei echten paradoxen Abschnitten übertrifft der bekannte Rechenbereich von [Rozier und Terracol](https://arxiv.org/pdf/2502.00948#page=4) den Projektausschnitt.

### 3. Was könnte neu sein?

Die konkrete Sperre mit vorgegebenem v₂(n+1)=u und v₃(n)=0, beliebigen fremden Tiefen und beschränktem Zeitüberschuss ist der stärkste Kandidat. Dazu kommen die exakte endliche Randbehandlung in Lean und der spezielle Potentialausschluss. Diese Einstufung beruht auf einer Abgrenzung der Voraussetzungen, nicht allein auf fehlenden Suchtreffern.

### 4. Wo gibt es eine nachweisbare Verbesserung?

Intern sinkt der logarithmische Rangkoeffizient bei zusätzlicher U-Injektivität von 1/9 auf 3/32. Die gemeinsame Kapazitätsrechnung verbessert getrennte Schalen. Das Siebenerfenster entfernt 52 884 zuvor offene Hebungen. Die neue geometrische Variante verbessert H bei J=50 auf weniger als 1,661 und asymptotisch die größte Basis. Ein internationaler Bestwert folgt aus keinem dieser Vergleiche.

### 5. Welche Formalisierungen verdienen Aufmerksamkeit?

Am überzeugendsten sind firstLength mit seinem abstrakten Anwendungsbereich, finitePath und finiteComp mit dem Randterm, die Verbindung von ClassicalGoal, WordGoal und Light-Hebungen sowie unbounded und noMono. Die Möglichkeit einer unabhängigen Nutzung dieser Module ist wichtiger als die Anzahl der Deklarationen.

### 6. Was ist widerlegt?

Der [Fehlerbericht](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) führt zwölf Fehlannahmen auf. Besonders wichtig sind die einheitliche relative Abstandslücke, die Produkttrennung allein durch lokale Vorzeichen, die Intervallhüllen, die erzwungene Randtrennung, die kurze Abstiegszeit und feste oder durch zwei Bewertungen adaptierte Fenster. Bei den rationalen Gegenmodellen bleibt die Einschränkung auf deren Modell wesentlich.

### 7. Welche Richtung war am produktivsten?

Die stärksten überprüfbaren Resultate entstanden beim Übergang von einzelnen Ungleichungen zu gemeinsamen Zuständen. Dazu zählen die Injektivität späterer Bilder, das Reservieren derselben Werte und die Suche nach kleineren Schnittpartnern. Diese Ansätze legen jeweils offen, welche Information bei einer Projektion verloren geht.

### 8. Welche Ideen der Projektleitung trugen?

Die Einzigartigkeit der Eins als lokaler Gleichheitsfall, der relative Vergleich des Zusatzterms und die systematische Untersuchung von Operationsmustern lieferten präzise Fragestellungen. Die Forderung nach gemeinsamer Erfüllung führte zur Unterscheidung einzelner und gekoppelter Tests. Die [Quellen zur Entstehung](COLLATZ_RUNDE44_AUTORENBEITRAEGE.md) belegen unterschiedliche Rollen bei Idee und Ausarbeitung.

### 9. Was sollte keinesfalls als bewiesen gelten?

Volle Konvergenz, Ausschluss aller Zusatzzyklen, Unmöglichkeit divergenter Bahnen, allgemeine H- oder H2-Überdeckung, internationale Erstentdeckung oder eine „fast vollständige Lösung“ aufgrund von Restklassenprozenten. Ebenso unbelegt wäre die Behauptung, alle 784 Sätze seien mathematisch unabhängig oder alle Manuskripte vollständig formalisiert.

### 10. Was würde ein Gutachter zur Veröffentlichung empfehlen?

Einen kurzen, klar begrenzten Text über kleinere Einmündungszeugen mit präziser Trennung von Monks’ Hinlänglichkeitssätzen. Er sollte die drei expliziten Familien, den festen Ausschluss und die adaptive Variante enthalten. Rang- und Schalenfragen gehören in einen eigenen Fachtext, falls deren zusätzlicher Nutzen den Vergleich mit fremden Schranken übersteht.

### 11. Wo liegt die konkrete Beweislücke?

Es fehlt für jeden festen ungeraden Start über eins die Existenz eines kleineren Schnittpartners. Im Zykluszweig fehlt die Trennung von erforderlicher und möglicher Kompensation einschließlich exakter Gleichheit. Im Fluchtzweig fehlt ein allgemeiner Ausschluss stabiler kritischer Hebungen.

### 12. Was sollte als Nächstes untersucht werden?

Die Rückübertragung der adaptiven Sperre vollständig formalisieren und auf das erste Muster mit zwei höheren Tiefen testen. Parallel im mathematischen Sinn bleibt die Frage, ob gemeinsame Bildkapazitäten eine von der bloßen Schließung unabhängige arithmetische Bedingung für den Gleichheitsfall liefern.

### 13. Ist eine eigenständige Fachpublikation gerechtfertigt?

**Die Ausarbeitung eines eng begrenzten Artikels ist gerechtfertigt.** Für eine unmittelbare Einreichung fehlen eine unabhängige Prüfung der adaptiven Argumentation, ein abschließender spezialisierter Literaturabgleich und ein von Menschen verfasstes, verantwortetes Manuskript. Der heutige Gesamtbericht dokumentiert einen Forschungsstand.

### 14. Wie groß ist der internationale Beitrag?

Die Arbeit ist als nachvollziehbare Sammlung formaler Beweise, präziser methodischer Gegenbeispiele und reproduzierbarer Modellrechnungen wertvoll. Ihr möglicher originärer Beitrag konzentriert sich auf wenige klar benennbare Aussagen. Für eine wesentliche internationale Verschiebung der bekannten globalen Collatz-Schranken oder eine Lösung eines der zwei Hauptprobleme fehlt der Nachweis.
