# Runde 23 · Gemeinsame Prüfung

Die IDs beziehen sich auf den [Wachstumskatalog](COLLATZ_WACHSTUMSBEDINGUNGEN_RUNDE_23.md). Die Matrix fasst gekoppelte Bedingungen mit gleichem Zeugen zusammen. Ein Ausschluss in einer Zeile betrifft genau die dort bezeichnete Zusatzforderung. Wo ein logischer Schluss derselben Gleichung mehrfach vorkommt, wird er nicht als unabhängige Evidenz gezählt.

## Matrix der Bedingungen

| Eingänge | Gemeinsamer Zeuge und Test | Ergebnis und Grenze |
|---|---|---|
| W01–06 × W33 | Ein unendliches Wort und dieselben kleinsten Vertreter. Alle k statt nur einzelner erfolgreicher Längen. | Nichtstabilisierung schließt positive Realisierung aus. Für alle kritischen Wörter offen. |
| W01–04 × W10,W12–16 | Derselbe Block mit gemeinsamen Enden oder gemeinsamer innerer Stelle. Zweier- und Dreiermodule werden nur bei passendem Kontext multipliziert. | Zu kleine Differenzen sind unmöglich. Größere gemeinsame Klassen bleiben besetzt. |
| W07 × W08,W17,W23 | Dieselbe injektive T-Bahn. Paritätswort belegt bis X höchstens zwei Starts bei $b=\lfloor\log_2 X\rfloor$. | Die Anzahl möglicher Wörter wird unter einem endlichen Hilfsgewicht gezählt. Zeitliche Unabhängigkeit entfällt. |
| W09 × W18,W19,W20 | Dieselben L Schritte. Zähle Tiefenlast und Hauptbilanz. | Ausschluss der geometrischen Zeitverteilung bereits über zwei feste Restklassenhäufigkeiten. Kein Ausschluss jeder kleineren Last. |
| W11–14 × W19,W27 | Abstände der tieferen Schritte auf einer Bahn, Wachstum in Zwischenräumen. | Wenigstens logarithmisch viele Unterbrechungen und verbesserte obere Höhe. Noch exponentiell. |
| W15–16 × W17,W26 | Wiederholte Masken in einem gemeinsamen Höhenfenster, getrennte Anfangs- und Endpunkte. | Zu häufige identische Blöcke und zu frühe Wiederholungen sind ausgeschlossen. Keine zwingende Rückkehr desselben Werts. |
| W17 × W21–22 | Injektivität bzw. behauptete Wiederholung mit festem Abstand d. | Ein wiederholter Abschnitt erzwingt $g\to-\infty$ entlang der Wiederholungen. Beschränktes g von unten schließt das aus. |
| W23 × W24,W25 | Verschiedene Punkte unter allen dyadischen Höhen auf derselben Bahn. | Endliche Korrektur, damit $g_L\to+\infty$. Dies ist stärker als die normierte Limes-superior-Schranke. |
| W23,W26 × W27,W35 | Erste L verschiedene Punkte unter $X_L$, darunter alle E-Besuche. | Potenzuntergrenze mit Logarithmusfaktor gegen exponentielle Obergrenze. Kein erzwungener Schnittfehler. |
| W28 × W29–30 | Lokaler Tiefpunkt, bei Zusatzannahme Zukunftsminimum. | Das Tal allein sichert keine Zukunftsordnung. Für G entfällt 122, die Startklasse 11 bleibt möglich. |
| W29–32 × W25 | Kritische Stellen als Minima von g, keine Gleichsetzung mit allen Minima von x. | Das Budget zwischen aufeinanderfolgenden kritischen Stellen ist exakt. Abstand 3 entfällt. Eine unendliche Folge anderer Abstände ist nicht widerlegt. |
| W31–34 × W05–06 | Dasselbe Wort muss reell summierbare Gewichte und einen positiven 2-adischen Wert tragen. | Schließlich periodische kritische Wörter scheitern. Die allgemeine Unvereinbarkeit bleibt offen. |
| W35–36 × W23 | E-Besuche und Rückwärtsverzweigungen mit demselben Ziel. | Viele Vorgänger kollidieren. Auf ihrer Vereinigung fehlt die Injektivität des Vorwärtsschritts. Die Besuchsschranke ist dort nicht anwendbar. |
| W37 × W08,W20 | Phasen und Tiefen am selben Zeitpunkt. | Der Kreischarakter entfernt die ganzen Tiefen. Gleichverteilung der Phasen ist kein Gegenbeweis zum Tiefendefizit. |
| W38–40 × W21,W33 | Primitive Periode mit globalem Minimum. | Ein kritisches Wort kann keine positive Periode erzeugen. Jede zusätzliche Periode muss die kritische Schwelle verlassen. Das ist mit dem Zyklusbudget vereinbar. |
| W41–43 × W23,W24 | Je periodischer Punkt einmal. Bei W43 zusätzlich eng und externe Linearform. | Summierbare Überschüsse und bis auf endlich viele obere Rundung. W43 ist kein Eingang für den Fluchtbeweis. |

## Anschluss an die Runden 1 bis 22

Der [ursprüngliche Katalog](COLLATZ_BEDINGUNGSKATALOG.md), das [Lean-Einzelregister](COLLATZ_LEAN_STATUS_156.md) und die [Geltungsprüfung bis Runde 22](COLLATZ_SYNERGIEN_RUNDE_22.md) bleiben Referenz für die 156 älteren IDs. Die Gruppierung kennzeichnet den Transfer, keine neue formale Einzelprüfung aller historischen Einträge.

| Bestand | Übernahme in die Wachstumskette | Ausdrückliche Beschränkung |
|---|---|---|
| 00–04, A01–A07, B01–B07 | W01–04, W09–14, W28–30 | Minimums- und Maximumsstellen nur mit der betreffenden Ordnung. Ein globales Maximum existiert bei Flucht nicht. |
| C01–C08, D01–D07, E01–E08, F01–F08 | W10, W12–16, W19 | Fenster und Übergänge auf offenen Abschnitten. Zyklische Summen über die Naht fehlen. |
| G01–G10, H01–H06, I01–I06 | W02,W09,W15,W38–40 | G03 nur bei vollständiger periodischer Schließung. Momente eines Umlaufs sind keine Startmomente. |
| J01–J09, K01–K06, L01–L05 | W26,W28,W37 | Zeitabhängige Höhe und Phase ersetzen die zyklische Rangordnung. J06 braucht einen Zyklus. |
| M01–M05, N01–N10, O01–O04 | W16,W32,W36–37 | Kontextkongruenzen brauchen gleiche Fenster. Vergleichsmodelle bleiben begrenzt. |
| P01–P10, Q01–Q10 | W15–16,W28,W32 | Chronologische Überlappungen sind zulässig. Keine geschlossene Bilanz durch künstliches Aneinanderfügen. |
| R01–R09, S01–S07, T01–T09 | W23,W39–43 | Komposition und Entropie sind übertragbar. T01–T03, Nenner, enge Höhen und Familien behalten ihre Zusatzannahmen. |
| 18–20 | W03,W07,W37–40 | `maskIff`, `timedMask`, `hitUnique`, `Word.localJump`, `Word.maskClearance`. Offene Wege tragen keine vorgeschriebene Nullstelle. |
| 21–22 | W04–09,W17–35 | `universalBalance` und `lowJumps` betreffen beide Ausnahmetypen. `growthJumps` isoliert den Fluchtfall. |

## Werkzeuge und unabhängige Eingänge

1. **Affine Dynamik, modulare Arithmetik und symbolische Kodierung.** Die konkrete Rekursion und die Klassenformel sind äquivalente endliche Beschreibungen. Der [2-adische Shift nach Bernstein und Lagarias](https://doi.org/10.4153/CJM-1996-060-x) motiviert die Komplettierung. In der Beweiskette genügt die direkt geprüfte endliche Kodierung.
2. **Erzeugende Funktionen und Entropie.** $z/(2-z)$ beschreibt das geometrische Startgesetz. Für die Zählung wird stattdessen der Koeffizient von $(1-p+pz)^b$ zur Auswertung der mittleren Blockmasse verwendet. Der exponentielle Faktor folgt aus $H(p)$, die drei Potenzen $b^{-1/2}$ aus Rand-, End- und lokaler Massenbindung. Weder ein stochastisches Invarianzprinzip noch ein Grenzübergang zu Brownscher Bewegung wird gebraucht.
3. **Injektivität und Invarianz.** Diese sind zusätzliche Eigenschaften der betrachteten Menge. Die Klassenformel allein zählt auch viele Starts, die später zusammenfallen. Erst feste injektive Verschiebungen erlauben die Rekursion in X. Diese Unterscheidung ist die wesentliche zusätzliche Struktur dieser Runde.
4. **Kettenbrüche und Linearformen.** Für kritische Stellenabstände l mit $\{l\alpha\}<1/(2l)$ liefert das [Legendre-Kriterium aus Runde 20](COLLATZ_BEKANNTE_THEOREME_RUNDE_20.md) nach Kürzung einen unteren Konvergenten. W32 allein reicht dafür nicht. Matveev kann bei nichtverschwindendem $l\ln3-A\ln2$ die Nähe nach unten begrenzen. W32 verlangt keine derart extreme Nähe. Die bedingte Rhin-Anwendung aus [Runde 21](COLLATZ_RHIN_AUDIT_RUNDE_21.md) betrifft enge Perioden.
5. **Rückwärtsbäume und typische Verteilungen.** Die freie Fortsetzung aus Runde 21 gilt für offene Masken, nicht automatisch für kritische. [Taos Satz über fast alle Bahnen](https://arxiv.org/abs/1909.03562) lässt einzelne Ausnahmen zu. Der Preprint [Nikzad, Frinkle und Bagherzadeh, Version 1](https://hexagonmath.org/2611.00033v1) behandelt ebenfalls Kehrwertsummen auf nicht wiederholenden Abschnitten. Seine konkreten Konstanten werden hier nicht übernommen. Die Zählung und alle verwendeten Summenabschätzungen stehen mit eigener Herleitung im Bericht. Eine historische Priorität wird nicht beansprucht.

Die Klassifikation trennt logisch abgeleitete Aussagen von verschiedenartigen Beweismitteln. Sie beansprucht keine modelltheoretische Unabhängigkeit. Innerhalb des positiven deterministischen Modells sind insbesondere I und D sowie nach W24 auch die Bedingung $g_k\to+\infty$ äquivalent. Die gemeinsame Erfüllbarkeit sämtlicher Bedingungen durch eine positive Fluchtbahn wurde weder belegt noch widerlegt.
