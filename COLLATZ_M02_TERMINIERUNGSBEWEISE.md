# Terminierung · Eine Barriere für mehrdimensionale Ränge

Betrachte den Lauf bis zum ersten Besuch von 1. Jeder von C, T und U (auf ungeraden Starts) kann dafür benutzt werden. Endliche Halbierungsstücke terminieren. Ein strikt fallender Rang in einer Wohlordnung genügt. Die Restlaufzeit liefert umgekehrt unter Annahme der Vermutung bereits einen natürlichen Rang. Mehr Ordinale allein lösen die Konstruktionsaufgabe nicht.

## Satz über feste Restklassen

Fixiere M≥1 und L≥1. Kein auf jeder Klasse modulo M schließlich lexikographisch nichtfallender Rang kann für jeden großen ungeraden Start einen strikten Rückgang innerhalb der nächsten L U-Schritte garantieren. Denn für beliebig große t gilt

    n_i = 3^i 2^(L+1−i) M t − 1,   0≤i≤L.

Bis i<L ist 3n_i+1=2n_{i+1} mit ungeradem n_{i+1}. Alle Werte sind strikt wachsend in derselben Klasse −1. Damit liegt jeder der nächsten L Ränge mindestens beim Ausgangsrang. Für T gilt dasselbe. Für C liegen die geraden Zwischenwerte in einer anderen Klasse. Ein strikter Rang auf jedem C-Schritt würde durch Transitivität dennoch schon zwischen den ungeraden Stellen fallen. Für einen bloßen C-Fensterrang ist ein eigener Test nötig. Man kann ihn auf die ungeraden Stellen übertragen, indem man das Minimum der Ränge von n und 3n+1 nimmt. Vom minimierenden Punkt aus liefert das nächste fallende C-Fenster eine spätere ungerade Zweiergruppe mit kleinerem Minimum, solange das wachsende Stück lang genug gewählt wird. Die beiden Teilfolgen der Minima sind auf ihren festen Restklassen schließlich nichtfallend, ebenso ihr Minimum.

Insbesondere scheitern endliche lexikographische Tupel natürlicher, auf Restklassen schließlich polynomialer Komponenten. Jede solche Komponente ist schließlich konstant oder steigend, da ein negativer führender Koeffizient unzulässig ist. Auch endliche Phasen mit schließlich konstanten Phasenmarken pro Klasse helfen hier nicht. Dagegen fällt v₂(n+1) auf den gezeigten U-Stücken strikt. Das präzisiert die Grenze gegenüber R45, wo sogar festes v₂(n+1) für beschränkte Einmündungsfristen untersucht wird. Beim nächsten Sprung kann der Wert wieder wachsen, etwa von 9 zu 7. Eine globale Abnahme des Tupels ist offen.

## Welche Beweispflicht fehlt?

|Verfahren|Übertragung und erste Lücke|
|---|---|
|Lexikographie und Mehrphasenränge|Spätere Komponenten dürfen wachsen, sobald die erste geänderte sinkt. Ein Reset von v₂(n+1) braucht einen unabhängig fallenden früheren Rang.|
|Size Change (SC)|Jeder unendliche abstrakte Aufrufpfad braucht einen unendlich oft strikt fallenden Größenfaden. Die reine Größenabstraktion erlaubt den unendlichen Einserpfad, obwohl −1 kein positiver Start ist. Verfeinerung um Bewertungen muss alle Resets kontrollieren.|
|Disjunktiv wohlfundierte Übergangsinvarianten (PR)|Endlich viele wohlfundierte Relationen müssen die transitive Hülle auf erreichbaren Zuständen decken. Dann liefert unendliches Ramsey eine monochromatische Teilfolge, unmöglich. Nur Einzelkanten zu färben genügt nicht, wie 2↔3 mit zwei Ein-Kanten-Relationen zeigt.|
|Abstrakte Interpretation, induktive Invarianten|Vorwärts abgeschlossene Überapproximation plus Fortschritt erforderlich. Dreierfreiheit nach U ist induktiv. Ein Bandpreis unter angenommener Periodizität gilt nicht allgemein auf freien Läufen.|
|Constraint Logic Programming und SMT|Ein Block mit gegebenen Tiefen hat lineare ganzzahlige Nebenbedingungen. Endlich viele Blöcke prüfen lokale Fälle. Unbeschränkte Tiefen und vollständige Fallüberdeckung erfordern parametrische Beweise.|
|Polynominterpretation und Termersetzung|YAH kodiert in gemischter Basis und beweist Äquivalenz der Terminierung. Der dortige negative Matrixsatz betrifft eine unäre Darstellung. Die Restklassenbarriere oben betrifft Zahlenränge, keine allgemeinen Wortinterpretationen.|
|Wohlquasiordnung, ordinale Ränge|Eine vergleichbare Teilfolge garantiert keinen strikt kleineren Nachfolger. Beim Einbetten von Wörtern fehlt eine mit U verträgliche Reduktion. Ordinaler Grenzübergang erfordert ebenfalls strikte Fortschritte.|

**Eigener Versuch.** Ordne n einen kleineren z zu, sobald U^i(n)=U^j(z) für geeignete i,j gilt. Dann terminiert n durch starke Induktion über z. Bei Erreichbarkeit von 1 existiert immer der Zeuge z=1. Das Verfahren ist also vollständig, aber die universelle Existenz ist äquivalent. Sinnvoll ist ein eingeschränktes, bewertungsabhängiges Verfahren mit belegter Abdeckung seiner Eingabeklasse. Die Schlüsse auf Perioden und Flucht müssen getrennt bleiben.
