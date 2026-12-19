# Zusammenführung mit dem bisherigen Forschungsstand

Die logische Basis bilden der [Bedingungskatalog](COLLATZ_BEDINGUNGSKATALOG.md), seine historischen Gruppen und die im [Graphen](COLLATZ_RUNDE43_ABHAENGIGKEITSGRAPH.md) verfolgbaren Lean-Abhängigkeiten. Die folgenden Verknüpfungen verwenden jeweils dieselben Quellen und dasselbe Wort.

## Komponentenminimum und erster Schnitt

Setze xᵢ=U^i(N), rᵢ=2^Aᵢ/3^i, cᵢ=Bᵢ/3^i. Dann rᵢxᵢ=N+cᵢ und cᵢ=Σⱼ₍ⱼ<ᵢ₎ rⱼ/3. Die positiven Summanden erklären, warum rᵢ>1 allein nicht genügt. Die [Höhenbedingungen](COLLATZ_RUNDE43_DREIERFREIHEIT.md) geben an einem Komponentenminimum zusätzlich

|Rest des Bildes|notwendige Untergrenze für cᵢ|
|---|---|
|2 modulo 3|rᵢ(3N+1)/2−N|
|4 modulo 9|rᵢ(9N+5)/8−N|
|sonst|(rᵢ−1)N|

Bei Wᵢ=Σⱼ<ᵢ 1/xⱼ gilt 1+cᵢ/N=∏ⱼ<ᵢ(1+1/(3xⱼ))≤exp(Wᵢ/3). Daher ist bei rᵢ≥1 und Wᵢ≤3 log(9/8) nur Rest 1 oder 7 modulo 9 möglich (i>0). Schon Wᵢ≤3 log(3/2) verbietet Rest 2 modulo 3 und erzwingt gerade letzte Tiefe. Die strikten Randgewinne folgen aus den positiven Konstanten 5 und 1. Dies koppelt Kompensation an echte Vorgänger. Bei bloßer Zyklusminimalität fehlt die Voraussetzung. Die frühere Schranke W≤2 reicht für diese beiden stärkeren Tests allein nicht aus.

## Zwei globale Fälle

* **Injektive Bahn.** [Schalen](COLLATZ_RUNDE42_SCHALENABSCHAETZUNG.md) und freeCap liefern längenunabhängige Kontrolle. [Exponentendefekte](COLLATZ_RUNDE42_EXPONENTENDEFEKTE.md) tᵢ=⌊i log₂3⌋−Aᵢ gehen gegen unendlich. Ein hinreichend später Schwanz besitzt nur Präfixe mit 2^A≤3^i. Die stabilen binären Repräsentanten dieses Schwanzes wären das Hindernis. Ein Schwanzminimum muss kein Komponentenminimum sein. Man darf die neuen Höhenbedingungen dort nur mit dem ursprünglichen N einsetzen.
* **Wiederholung.** Für eine primitive Minimumsrotation eines Zyklus mit Minimum M und k ungeraden Schritten gilt Bₖ=(2^Aₖ−3^k)M. Für jede Primzahlpotenz im positiven Nenner ist dieselbe Teilbarkeit des Offsets notwendig. Der Nenner ist teilerfremd zu 6. Einzelne verträgliche Restträger für verschiedene Primzahlen ergeben nur dann eine Lösung, wenn Wort, Rotation und M übereinstimmen. [Runde 41](COLLATZ_RUNDE41_ABSCHLUSS.md) verlangt am ersten Schnitt ℓ mehr als zehn Bitlängen von M. Für verschiedene ungerade Quellen gilt außerdem 2^Aₖ/3^k=∏(1+1/(3xᵢ))≤∏_{j=0}^{k−1}(1+1/(3(M+2j))) durch Sortierung. Dreierfreiheit lässt die Rangfolge weiter ausdünnen. Dies sind notwendige Längen- und Produktbedingungen ohne obere Grenze für k.

Bei der [gemeinsamen Bildbelegung](COLLATZ_RUNDE42_KOMPENSATION.md) für einen Umlauf ab M≥2^62 liegt W unter 2 (rationale Rechnung außerhalb Lean). [uniquePower](COLLATZ_RUNDE42_GLEICHHEITSFALL.md) erzwingt dann an jedem positiven Schnitt genau den ersten Exponenten oberhalb 3^i. Vor dem ersten Schnitt zählen Z Defekte und [die Fenstergrenze](COLLATZ_RUNDE42_FENSTERZAEHLUNG.md) verlangt ℓ≤2b+1+(b+1)Z mit b=Bitlänge(M)+2. Das ergibt eine Untergrenze für Z, keinen Ausschluss der Schlussgleichheit. Die neuen Seitenwege entfernen nachweislich Komponentenminima im [Siebenerfenster](COLLATZ_RUNDE43_RESTKLASSEN.md). Ein zusätzlicher Ausschluss ganzer Zykluslängen ist daraus nicht belegt.

## Literaturvergleich

[Monks](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf) beweist die Hinlänglichkeit arithmetischer Progressionen über Bahnschnitt. [Monks et al.](https://arxiv.org/abs/1204.3904) untersuchen stärkere Suffizienzbegriffe im Kurzschrittgraphen. Hier wird zusätzlich ein **kleinerer** Start bei gleichzeitig begrenzten U-Zeiten verlangt. Die Sperre widerlegt diese stärkere Zeitforderung für die gewählten Parameter. [Tao](https://arxiv.org/abs/1909.03562) kontrolliert Bahnminima in logarithmischer Dichte bei wachsender Vergleichsfunktion. Diese Quantoren entscheiden keinen einzelnen unendlichen Überlebenspfad. Weitere Quellen und Schrittdefinitionen stehen im [Literaturvergleich aus Runde 42](COLLATZ_RUNDE42_LITERATURVERGLEICH.md). Keine Prioritätsbehauptung.
