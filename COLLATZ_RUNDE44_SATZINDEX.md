# Runde 44 · Aussagen und Fundstellen

Stand Ende Runde 43. E12 wurde [in Runde 44 zusätzlich formalisiert](audit_44/Escape44.lean). Die Rollen necessary und sufficient beziehen sich auf das jeweilige Teilziel. F01–08 schließen einen Start als kleinstes Gegenbeispiel aus.

Bei Widerlegungen nennt die Tabelle die widerlegte Behauptung. Bei Äquivalenzen steht das zugehörige offene Ziel in der Quellenspalte. Für Voraussetzungen und Quantoren gilt der verlinkte Lean-Satz.

| ID | Rolle | Aussage | Grundlage | Quelle |
|---|---|---|---|---|
| T01 | identity | 2^a U(x)=3x+1 mit exakter Tiefe bei ungeradem x | Lean | [exactStep](formal/lean/CollatzFormal/Definitions.lean#L16), [oddU](formal/lean/CollatzFormal/Definitions.lean#L19), [uniqueStep](formal/lean/CollatzFormal/Definitions.lean#L36) |
| T02 | identity | Affine Wortgleichung mit rekursivem Offset | Lean | [openPath](formal/lean/CollatzFormal/Words.lean#L22) |
| T03 | criterion | Exakte Wortmaske bedeutet dasselbe wie ungerades Endbild mit Wortgleichung | Lean | [maskIff](formal/lean/CollatzFormal/Mask.lean#L7) |
| T04 | identity | 4x−(3x+1)=x−1, Gleichheit zur Vervierfachung nur bei 1 | paper | [R42 Asymmetrie](COLLATZ_RUNDE42_ASYMMETRIE.md) |
| T05 | identity | Relative Ergänzung zu 3x ist 1/(3x), fehlender Anteil (1−1/x)/3 | paper | [R41 Staubkorn](COLLATZ_RUNDE41_STAUBKORN.md) |
| T06 | identity | Gewichtete Fehlerbilanz liefert 2^A(x_j−N)=B−DN | paper | [R42 Asymmetrie](COLLATZ_RUNDE42_ASYMMETRIE.md) |
| T07 | identity | Logarithmische Korrektur ist der Logarithmus des positiven Faktorprodukts | paper | [R41 Kompensation](COLLATZ_RUNDE42_KOMPENSATION.md) |
| T08 | criterion | Positive rationale Schließung bei D>0 hat genau den Start B/D | paper | [R03](PRUEFBERICHT_PLUS_EINS.md) |
| T09 | criterion | Unter positiver Wortschließung ist Ganzzahligkeit äquivalent zu D teilt B | paper | [R03](PRUEFBERICHT_PLUS_EINS.md) |
| T10 | necessary | Zusatzzyklus mit k ungeraden Quellen erfordert 3^k<2^A<4^k | paper | [R03](PRUEFBERICHT_PLUS_EINS.md) |
| T11 | necessary | Jedes positive Zyklusglied ist dreierfrei | Lean | [R43.cycleFree](formal/lean/CollatzFormal/Elimination43.lean#L102) |
| T12 | necessary | Das ungerade Zusatzzyklusminimum liegt bei 3 modulo 4 | paper | [R41](COLLATZ_RUNDE41_FEHLENDES_LEMMA.md) |
| T13 | necessary | Im klassischen Umlauf vor dem ungeraden Minimum N>1 steht 2N | paper | [R18](formal/lean/CollatzFormal/FourMark.lean) |
| T14 | necessary | Im selben Umlauf wird 4N vor 2N erreicht, da der ungerade Vorgänger größer als N ist | paper | [R26](formal/lean/CollatzFormal/FourMark.lean) |
| T15 | necessary | Für jede Primzahl ist die Bewertungsbilanz der wahren Schrittprodukte exakt | paper | [R39](COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md) |
| T16 | necessary | Rangprodukt mit Exponent 1/9 für verschiedene dreierfreie ungerade Quellen ab N>3 | paper | [R41](COLLATZ_RUNDE41_KOMPENSATION.md) |
| T17 | necessary | Faserauswahl mit injektivem U verbessert den asymptotischen Logkoeffizienten auf 3/32 | paper | [R42](COLLATZ_RUNDE42_KOMPENSATION.md) |
| T18 | necessary | Schalenmajorante H für Mengen mit injektiven Kurzschrittbildern | Lean | [R42.lengthFree](formal/lean/CollatzFormal/Shell42.lean#L214) |
| T19 | necessary | Endlicher injektiver U-Abschnitt kostet höchstens H+E | Lean | [R42.finitePath](formal/lean/CollatzFormal/Shell42.lean#L394) |
| T20 | necessary | Bei Masse höchstens 2 ist am positiven nicht abgestiegenen Schnitt nur der nächste Exponent möglich | Lean | [R42.uniquePower](formal/lean/CollatzFormal/Synthesis42.lean#L148) |
| T21 | necessary | Die ungerade Periode k übertrifft zehn Bitlängen des Minimums | Lean | [R39.logBarrier](formal/lean/CollatzFormal/Length39.lean#L54) |
| T22 | necessary | Erster positiver Schnitt mit Rest ≥0 über n≥7000 übertrifft zehn Bitlängen | Lean | [R41.firstLength](formal/lean/CollatzFormal/Cut41.lean#L383) |
| T23 | necessary | Innerer Schnitt am Minimum hat mindestens zwei Einheiten Endabstand | Lean | [R41.dichotomy](formal/lean/CollatzFormal/Cut41.lean#L91) |
| T24 | necessary | Fenstergrenze bei injektiven Quellen unter gemeinsamer Maximalstellenhöhe | Lean | [R42.windows](formal/lean/CollatzFormal/Window42.lean#L114) |
| T25 | separation | Zwei diskrete Fehlervektoren fehlen gemeinsam im positiven Orthanten trotz konvexer Verträglichkeit | Lean | [R34.projectB](formal/lean/CollatzFormal/Signs.lean#L346), [R34.witnessesB](formal/lean/CollatzFormal/Signs.lean#L333), [R34.twoBranches](formal/lean/CollatzFormal/Signs.lean#L202), [R34.noWeightB](formal/lean/CollatzFormal/Signs.lean#L147) |
| T26 | separation | Drei projizierte Wörter passieren L4 und scheitern am Teilmoment | finite | [R35 V5](COLLATZ_RUNDE35_V5_TEILBILANZEN.md) |
| T27 | separation | Gemeinsame Fixierung in der konkreten 46er Liste erzwingt Produktüberschuss | Lean | [R38.lower](formal/lean/CollatzFormal/Pair38.lean#L63) |
| T28 | separation | Die 17 Prüfwörter verlangen in den ursprünglichen Listen je zwei bis vier Primtests | finite | [R38 lokal / R39](research/round39/local38.txt) |
| T29 | separation | H ist bis k=60 im geprüften Modell abgedeckt | finite | [R39](COLLATZ_RUNDE39_NUMERISCHE_PRUEFUNG.md) |
| T30 | sufficient | Universelles JointCover schließt alle Cycle-Zeugen aus | Lean | [R38.jointExcludes](formal/lean/CollatzFormal/Reserve38.lean#L47) |
| T31 | sufficient | Flucht der Kandidaten über jede feste Schranke impliziert volle Rückkehr | Lean | [R43.escape](formal/lean/CollatzFormal/Elimination43.lean#L137) |
| T32 | sufficient | Kleinere Einmündung zusammen mit P(n−1) beweist Rückkehr des ungeraden n | Lean | [R43.fromJoin](formal/lean/CollatzFormal/Elimination43.lean#L16) |
| T33 | criterion | Inverse Stufe j bedeutet Erreichen von 1 binnen j klassischen Schritten | Lean | [R42.level](formal/lean/CollatzFormal/Inverse42.lean#L18) |
| T34 | necessary | Klassischer Rest 2 modulo 3 erzwingt Rest 1 | Lean | [R43.classC](formal/lean/CollatzFormal/Elimination43.lean#L88) |
| T35 | necessary | Freie ungerade Bahn besitzt beschränkte Korrektur | Lean | [R42.freeCap](formal/lean/CollatzFormal/Shell42.lean#L351) |
| T36 | limit | Feste i- und b−i-Grenzen versagen | Lean | [R42.unbounded](formal/lean/CollatzFormal/Barrier42.lean#L117) |
| T37 | limit | Fenster aus u und r versagen selbst bei u=2 und r=0 | paper | [R43](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md) |
| T38 | limit | Keine eventual monotone Restklassenfunktion bei striktem Fallen auf allen hohen U-Kanten | Lean | [R41.noMono](formal/lean/CollatzFormal/Potential41.lean#L80) |
| T39 | limit | Keine feste interne Einmündungszeit in einer ungeraden Progression | paper | [R42 Einmündungslemma](COLLATZ_RUNDE42_EINMUENDUNGSLEMMA.md) |
| T40 | separation | 52884 zusätzliche offene Hebungen aus dem Sechserfenster besitzen Siebenerzeugnisse | finite | [R43](COLLATZ_RUNDE43_RESTKLASSEN.md) |
| T41 | necessary | Gemeinsame Schalenrechnung ergibt W<2 für einen Zyklusumlauf mit Minimum ≥2^62 | finite | [R42](COLLATZ_RUNDE42_KOMPENSATION.md) |
| T42 | separation | Die fünf Grundfilter lassen 15 von 144 Resten übrig | Lean | [R43.countClasses](formal/lean/CollatzFormal/Elimination43.lean#L58) |
| F01 | family | 2k für k≥1 durch Halbieren | Lean | [R43.ruleA](formal/lean/CollatzFormal/Elimination43.lean#L22) |
| F02 | family | 4k+1 für k≥1 durch drei klassische Schritte | Lean | [R43.ruleB](formal/lean/CollatzFormal/Elimination43.lean#L26) |
| F03 | family | Ungerade 2 modulo 3 durch kleineren Vorgänger | Lean | [R42.smaller1](formal/lean/CollatzFormal/Inverse42.lean#L122) |
| F04 | family | Ungerade 4 modulo 9 durch zwei Rückkanten | Lean | [R42.smaller2](formal/lean/CollatzFormal/Inverse42.lean#L127) |
| F05 | family | 16k+3 durch sechs klassische Schritte | Lean | [R43.ruleE](formal/lean/CollatzFormal/Elimination43.lean#L35) |
| F06 | family | 79 modulo 128 durch Einmündung (4,1) | paper | [R42](COLLATZ_RUNDE42_BIDIREKTIONAL.md) |
| F07 | family | 1731 modulo 2916 durch Einmündung (1,7) | paper | [R43](COLLATZ_RUNDE43_EINMUENDUNG.md) |
| F08 | family | 7 modulo 4096 durch gleichsteile Einmündung z=n−4 | paper | [R42](COLLATZ_RUNDE42_BIDIREKTIONAL.md) |
| X01 | refuted | Absolute positive Untergrenze der relativen Wiederannäherung | paper | [Prüfbericht Plus eins](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) |
| X02 | refuted | Strikter Verlust gegen 4x schließt schon rationale Rückkehr aus | paper | [R40](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) |
| X03 | refuted | Das Summenbudget beschränkt alle Einzelexponenten absolut | paper | [R12 O01](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) |
| X04 | refuted | Beschränkte Einzeltiefen begrenzen M/N bei rationalen Schleifen | paper | [R12 O02](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) |
| X05 | refuted | Ein einziges nichtnegatives Gewicht erkennt jede diskrete Unverträglichkeit | Lean | [R34.noWeightB](formal/lean/CollatzFormal/Signs.lean#L147), [R34.witnessesB](formal/lean/CollatzFormal/Signs.lean#L333), [R34.twoBranches](formal/lean/CollatzFormal/Signs.lean#L202) |
| X06 | refuted | Produktintervallhülle trennt alle geprüften Geschichten gemeinsam | finite | [R37 k=29](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) |
| X07 | refuted | Schon die wortweise Produktintervallprüfung trennt stets | finite | [R37 k=46](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) |
| X08 | refuted | Die beiden Minimumsränder müssen stets verschiedene Kandidaten liefern | finite | [R39 k=306](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) |
| X09 | refuted | Erster Abstieg binnen 10 Bitlängen plus eins | Lean | [R40.record](formal/lean/CollatzFormal/Drop40.lean#L590) |
| X10 | refuted | Absolute Konstante C genügt in i≤u+C und b≤i+r+C | paper | [R43](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) |
| X11 | refuted | Gleiche Kinderzahlen und verschwindende Dichte erzwingen leeren natürlichen Schnitt | paper | [R43](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) |
| X12 | refuted | Ein universelles festes Einmündungsfenster reicht | Lean | [R42.unbounded](formal/lean/CollatzFormal/Barrier42.lean#L117) |
| O01 | open | Volle positive Rückkehr | goal | [global](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) |
| O02 | open | Kein positiver Zusatzzyklus | goal | [global](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) |
| O03 | open | Keine unbeschränkte Bahn | goal | [global](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) |
| O04 | open | Universelle Überdeckung H im angegebenen Relaxationsmodell | goal | [R36](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) |
| O05 | open | Weites L1 unter den angegebenen Nebenbedingungen | goal | [R41](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) |
| O06 | open | Enges L1 mit Ergänzbarkeit | goal | [R41](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) |
| O07 | open | Existenz einer Familie echter Zusatzperioden mit unbeschränktem Extremverhältnis | goal | [R12 O04](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) |
| O08 | open | Universelle gemeinsame Überdeckung nach dem Reservierungstest H2 | goal | [R38](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) |
| E01 | equiv | Alle positiven Zahlen in der inversen Vereinigung | Lean | O01 · [R42.cover](formal/lean/CollatzFormal/Inverse42.lean#L55) |
| E02 | equiv | Jedes ungerade n>1 hat einen kleineren Einmündungszeugen | Lean | O01 · [R42.joinIff](formal/lean/CollatzFormal/Inverse42.lean#L94) |
| E03 | equiv | Leerer Schnitt der Fensterkandidaten | Lean | O01 · [R43.intersection](formal/lean/CollatzFormal/Elimination43.lean#L123) |
| E04 | equiv | Wortziel und universelle Light-Hebung zusammen | Lean | O01 · [R42.inverseSplit](formal/lean/CollatzFormal/Synthesis42.lean#L110), [R42.cover](formal/lean/CollatzFormal/Inverse42.lean#L55) |
| E05 | equiv | Kein ungerader periodischer Punkt über eins | Lean | O02 · [R39.classicalIff](formal/lean/CollatzFormal/Bridge39.lean#L51) |
| E06 | equiv | Kein primitiver Cycle-Zeuge | Lean | O02 · [R39.target](formal/lean/CollatzFormal/Bridge39.lean#L92) |
| E07 | equiv | Keine nichtleere endliche vorwärts abgeschlossene ungerade Menge über eins | Lean | O02 · [R41.targets](formal/lean/CollatzFormal/Cut41.lean#L75) |
| E08 | equiv | Keine solche Menge mit Bildgleichheit | Lean | O02 · [R41.targets](formal/lean/CollatzFormal/Cut41.lean#L75) |
| E09 | equiv | Ausschluss gemeinsamer modularer Bildträger mit Höhenbedingungen | Lean | O02 · [R41.supportTarget](formal/lean/CollatzFormal/Support41.lean#L106) |
| E10 | equiv | Jedes Light-Wort hat beliebig späte strikte Hebungen | Lean | O03 · [R42.jumps](formal/lean/CollatzFormal/Shell42.lean#L382) |
| E11 | equiv | Universeller H3-Ausschluss | paper | [O02 R40 Primfaktorphasen](COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md) |
| E12 | equiv | Unbeschränkt wachsende Stufenminima | paper | [O01 R43 Kandidatenmengen](COLLATZ_RUNDE43_KANDIDATENMENGEN.md) |
