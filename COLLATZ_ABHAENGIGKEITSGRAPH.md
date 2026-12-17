# Welche Zyklusbedingungen voneinander abhängen

## Runde 37 · Erhaltene und verlorene Information

~~~mermaid
flowchart TD
  C[Cycle in Minimumsrotation] --> V[V2 und exakte Enden]
  C --> T[T-U-Uhr und Produktgrenzen]
  T --> D[Direkte Tabelle 29]
  V --> P[Wortintervalle und Restprodukte M2]
  P --> F[Einzelpreise K6]
  V --> Z[Gemeinsame Schnitte M3]
  F --> J[Preis für 1055 und Zweierkonflikt]
  Z --> J
  P --> A[H-Prüfung bis 50]
  Z --> A
  J --> A
  V --> W[Naht 25727 über widePhase und wideGap]
  B[Binäre Klasse] --> L[Gemeinsame Hebung M4]
  B --> S[Sprungzertifikat M5]
~~~

[M1](COLLATZ_RUNDE37_M1_GEDAECHTNIS.md) bewertet den Informationsverlust der Endhülle. Die beiden Widerlegungen von M sind keine Prämissen der H-Prüfung. Der direkte Cycle-Beweis bei 29 ist von der H-Tabellenrechnung unabhängig. Die [Nichtregularität](COLLATZ_RUNDE37_MUSTERUEBERDECKUNG.md) begrenzt nur verlustfreie endliche Automaten für den reinen Minimumstest.

## Runde 36 · Gemeinsame Randwerte und Produktbudget

```mermaid
flowchart TD
  C[Cycle in Minimumsrotation] --> X[V2 und gerichtete Klassen]
  C --> M[Masse und Produkt]
  X --> G[Gebundene Gitterzeilen]
  G --> P[K1 und K2 Phasen]
  X --> T[K3 CRT und Kollisionen]
  P --> Z[K4 Randprojektionen]
  T --> Z
  Z --> R[K5 Relationen mit Gedächtnis]
  X --> Y[K6 injektive Preisprüfung]
  M --> Y
  R --> D[Einzelkantengraph mit Produktgrenzen]
  Y --> D
  D --> F[Endliche Prüfung bis 41]
  Z --> S[K7 verschobene Vergleichsfamilien]
  S --> A[Zusätzlicher Produktausschluss]
  Y --> A
  H[Hypothese H offen] --> U[Abstrakte Deckung Cover]
  U --> E[Bedingter Zyklusausschluss]
```

Der endliche Pfad führt nicht zur allgemeinen Deckung. Die tatsächliche Belegung erfüllt laut cycleBudget die von Cover geschützten Bedingungen. Die Übertragung der konkreten Preisregel auf diese Abstraktion ist mathematisch beschrieben. [Direkte Referenzen](formal/lean/GRAPH36.tsv) und [transitive Abhängigkeiten](research/round36/dependencies.json) ergänzen den sachlichen Graphen. [Lean-Prüfung](COLLATZ_RUNDE36_LEAN_PRUEFUNG.md).

## Runde 35 · Sachliche Abhängigkeiten

```mermaid
flowchart TD
  C[Primitiver Cycle mit Minimum] --> H[Exakte Endstücke und Höhen V2]
  C --> R[Injektivität und Rang V3]
  C --> F[Bilanz V4 und Teilbilanzen V5]
  C --> P[Normierter Abfall]
  H --> X[Gemeinsame Listen]
  R --> X
  X --> Z[Zuordnung mit Preisen]
  F --> Z
  X --> L[Transport und L4]
  X --> D[Diskrete gemeinsame Teilbilder]
  F --> D
  B[Alte B-Hülle und Mindestlage] --> V[Späte Nullwege V1]
  L --> T[Lokale Ausschlusszertifikate]
  D --> T
  Z --> T
```

Die unteren Pfeile bezeichnen Eingaben eines Tests. Kein Pfeil setzt voraus, dass der Test jedes Wort trennt. [Direkte Lean-Referenzen](formal/lean/GRAPH35.tsv) und [transitive Theoremabhängigkeiten](research/round35/dependencies.json) sind vom sachlichen Graphen getrennt. [Audit](COLLATZ_RUNDE35_AUDIT.md).

[Zum Katalog](COLLATZ_BEDINGUNGSKATALOG.md) · [Zu den Beweisen V1–V8](COLLATZ_NEUE_HYPOTHETISCHE_BEDINGUNGEN.md)

## Hauptwege

Ein Pfeil bezeichnet die Verwendung in einer Herleitung unter den Modellannahmen des Zielknotens. Mehrere Eingänge sind gemeinsam zu lesen. Die direkten Voraussetzungen einzelner Aussagen stehen bei ihrer ID im Katalog. Der Graph fasst die Hauptwege zusammen.

```mermaid
flowchart TD
  B["01 Block und 04 primitive Bahn"] --> L["A01–A07, B01–B05 Extremstellen"]
  B --> C["C01–C07 Restklassen und Ordnung"]
  B --> P["D01–D05 Phasen"]
  B --> X["02 affine Präfixe"]
  X --> Q["G02 und G03 Schluss und Rotation mit V1 und primitivem Wort"]
  X --> F["F03–F05 relative Beiträge"]
  B --> R["C08 und G01 Produkt"]
  R --> H["G09 und H01–H06 Größenordnungen"]
  C --> H
  P --> T["D06 und V7 Phasenzahl und Höhe"]
  L --> T
  C --> J["J01–J02 Rangschnitte"]
  J --> K["J03–J04 eingehende Exponenten"]
  R --> K
  B --> W0["E03 Primitivität durch eindeutigen affinen Fixpunkt mit 02"]
  W0 --> E["E08 unausgeglichene Fenster mit E04 und V6"]
  Q --> E
  E --> U["J07 Verbot beider Rangtrennungen"]
  C --> U
  U --> M["J06 Maximum mindestens 2N+3"]
  L --> M
  X --> D["E07 gemeinsame Fenster"]
  D --> V["I01, I05 und J08 Abstandstests"]
  C --> V
  B --> Y["G04–G07 Summen und Momente"]
  Y --> Z["J05 quadratische Änderungen"]
```

## Was als eine einzige Bedingung zählt

**BEWIESEN.** Auf einer echten Strecke mit festem Anfang $N$ sind folgende Tests für den Schluss gleichwertig.

$$
x_k=N\iff DN=B\iff \widehat f_0^{(k)}=f_0
\iff \prod_{i<k}(3+1/x_i)=2^A.
$$

Dies folgt aus 02, F05 und C08. G01 verwendet zusätzlich die Extremwerte, um aus der Produktgleichung schwächere, separat prüfbare Grenzen zu gewinnen. Auf einem Wort mit freiem Anfang ist $D\mid B$ erst zusammen mit $D>0$ und Primitivität bei $k>1$ das Kriterium G03 für einen zusätzlichen primitiven Zyklus dieses Wortes. Ein vorgegebener Start muss dabei der passende Rotationswert sein.

**BEWIESEN.** G04 bündelt die Potenzsummen. G05 zählt auch gerade Werte und hat einen anderen Bezugsraum. J05 entsteht durch Gewichtung der lokalen Gleichung, seine strikte Abschätzung benutzt G06. F04 beschreibt den anwachsenden additiven Anteil. Dass dieser wächst, liefert kein Vorzeichen für F05. I02 ist ein hinreichender Konflikt an einem Schnitt. Sein Ausbleiben bestätigt keine Rückkehr.

## Getrennte Voraussetzungen und Gegenproben

| Geprüfter Schluss | Gegenprüfung | Status und Reichweite |
|---|---|---|
| Offene Realisierbarkeit erzwingt positive Schließung | 03 erlaubt jedes positive Wort. Schon ein reines Einserwort hat $D<0$. | **WIDERLEGT** für offene Strecken |
| Positiver Nenner und Primitivität liefern Ganzzahligkeit | V5 mit Nenner 5 | **WIDERLEGT** im Wortmodell |
| Ganzzahliger Schluss erzwingt Wortprimitivität | Jede mehrfache Wiederholung von $(2)$ schließt bei 1. | **WIDERLEGT** ohne Erstwiederkehr |
| Gleiche Häufigkeiten bestimmen den Zähler | Die Wörter $(1,2)$ und $(2,1)$ haben Zähler 5 und 7 durch 00. Sie sind Rotationen, daher bleibt der gekürzte Nenner gleich. | **WIDERLEGT** für den Zähler |
| Eine begrenzte Höhe folgt bereits aus einem begrenzten Exponentenmaximum | V8 trennt beide Größen bei rationaler Schließung. | **WIDERLEGT** für R, **OFFEN** für echte Familien |
| Rangmittel erzwingen paarweise Monotonie | V4 trennt die beiden Forderungen für abstrakte Listen. | **WIDERLEGT** auf Listen |
| Die Teilmengenabschätzung schließt jede primitive Periode aus | Es fehlt eine zwingende lokale obere Spannweite unterhalb der geforderten Packung. | **OFFEN** |

Diese Trennungen belegen nur die jeweils angegebene fehlende Implikation. Beispielsweise lassen sich bei festem $D>0$ Primitivität und Ganzzahligkeit im Wortmodell durch die beiden gegenläufigen Beispiele getrennt variieren. Innerhalb von Z gilt jede bewiesene notwendige Aussage bereits unter den vollen Annahmen. Falls Z leer ist, wären selbst beliebige Implikationen dort trivial wahr. Für einen sinnvollen Unabhängigkeitstest muss man daher die abgeschwächte Vergleichsklasse benennen.

## Zusammenwirken nach der Einzelerfassung

1. **Langer Anstieg.** D03 bindet die Zweierklasse des Starts und die Dreierklasse des Gipfels. D06 erzwingt Höhe. Bei vielen gleichen Anfängen schränkt I01 die Spannweite zusätzlich ein. Die stärkste Einzelgrenze wird genommen, überlappende Mindestspannen dürfen nicht einfach addiert werden.
2. **Große Zusatzexponenten.** E01 begrenzt ihre Zahl, B03 erzwingt Höhe und G08 verkleinert die obere Produktgrenze. Bei begrenzter Höhe relativ zum Minimum verlangt D07 viele Abstiege. V7 verlangt darüber hinaus viele Phasen.
3. **Enge Rangintervalle.** C03 begrenzt die Dichte, E07 und V2 die Packung. J02 zählt die Eintritte in untere Ränge. Mit $c_0=c_k=0$ gilt zusätzlich $|c_{h+1}-c_h|\le1$, da ein neu einbezogener Rang höchstens einen Eintritt entfernt und einen hinzufügt. Die Summe aller $c_h$ ist die Summe der positiven Ranggewinne, da jede aufsteigende Kante jede dazwischenliegende Grenze einmal schneidet. **BEWIESEN**, Ergänzung zu J02.
4. **Schmale Gesamtspanne.** B03 und C06 erzwingen bei $M\le2N$ eine Rangrotation. Deren Fenster kollidieren über V6 mit G03. J06 schließt genau diese Annahme aus. Das Argument entscheidet größere Verhältnisse nicht.
5. **Große Minima.** H01 bestimmt die Grenzrate von $A/k$, D02 diejenige von $(r-E)/k$. Erst H04 erzwingt unter seiner Zusatzannahme auch eine verschwindende absolute Abweichung. Das relative Ergebnis alleine reicht dafür nicht.

## Abdeckungsgrad

| Bereich | Gesichert | Offene Grenze |
|---|---|---|
| A Minimum | Exakte Präfixprüfung bei festem Wort, erste und letzte Kanten | Gleichzeitige Vereinbarkeit aller Präfixe bei freier Länge |
| B Maximum | Lokale Klassen, Exponentengrenze, J06 und B07 | Beste universelle untere und mögliche obere Verhältnisgrenze |
| C Werte | Interne Kanten und Ordnung bei voller Menge exakt prüfbar | Realisierbarkeit partieller Rangdaten |
| D Phasen | Vorzeichen, Längen, Zahl und Höhen gekoppelt | Stärkere Mindestzahl lokaler Extrema |
| E Wort | Budget, Wiederholung, Unwucht, Rotation | Zahl und Lage der unausgeglichenen Fenster |
| F Einheit | Exakter Transport und Bruchtest | Welche Schnittkonflikte müssen auftreten? |
| G Gesamt | Entscheidung für jedes feste Wort, alle Potenzmomente als Schema | Existenz über alle Längen |
| H Asymptotik | Bedingte Grenzraten und Extremfälle | Gemeinsame Erreichbarkeit der Grenzlagen |
| I Kopplungen | Lokale und modulare Kriterien | Überdeckung aller Wörter durch echte Konflikte |
| J Weitere | Austausch an jedem Rang, Teilmengenprodukt, Rangtrennungen | Gemeinsame Realisierung von Rängen, Abständen und Bewertungen |

**OFFEN** bleibt eine vollständige Basis voneinander unabhängiger Gesetze. Ein endliches Kriterium wie G03 entscheidet einen gegebenen Datensatz. Es liefert weder eine Liste aller interessanten Konsequenzen noch eine Schranke für die zu betrachtenden Wortlängen.

## Runde 9 – Mehrstufige Verbindungen

[Katalog K01–M05](COLLATZ_BEDINGUNGSKATALOG.md) · [Synergieketten](COLLATZ_SYNERGIEN_RUNDE_9.md) · [Beweise](COLLATZ_NEUE_VORAUSSETZUNGEN_RUNDE_9.md)

Ein Knoten mit Pluszeichen bündelt gemeinsam verwendete Voraussetzungen. Treffen mehrere durchgezogene Pfeile an einem Knoten ein, werden ihre Quellen **gemeinsam** benutzt. Die Pfeile bezeichnen Beweisbeiträge unter Z, keine eigenständige Hinreichendheit jedes Eingangs. Für die Familienfolgen gelten zusätzlich H01 und H02 sowie die jeweils angegebenen Grenzannahmen. Gestrichelte Verbindungen markieren offene Forschungsfragen.

```mermaid
flowchart TD
  A["01 + A01 + A04 + A05 + C01"] --> K1["K01 Anfang und letzter Eingang"]
  K1 --> K2["K02 δ mindestens 15"]
  B["J06 + A02 + B01 + B03 + C01"] --> K2
  R["01 + D01 bis D03 + B03"] --> K3["K03 Hin- und Rückzeiten"]
  T["A02 + B02 + D03 bis D05"] --> K4["K04 Gipfel und Täler"]
  K4 --> K5["K05 gepackte Produkte"]
  K5 --> K6["K06 Höhe und Phasenzahl"]
  D["D02 + V7"] --> K6
  K5 --> M3["M03 zusätzlicher Verlust"]
  E["D04 + F07"] --> M3
  H["J02 + J09 + D01 + D05"] --> L1["L01 Verlauf der Schwellen"]
  L1 --> L2["L02 Eingangsbilanz"]
  J["V4 + G01"] --> L2
  K4 --> L3["L03 gewichtete Abstände"]
  W["V2 + G06 + J02"] --> L3
  L2 --> L4["L04 gemeinsame Momentengrenze"]
  L3 --> L4
  I["J04 + J05"] --> L4
  L1 --> L5["L05 Extremzonen"]
  K4 --> L5
  Y["01 + D01"] --> L5
  X["02 + 03 + C01 + F03"] --> M1["M01 Rückwärts- und Vorwärtsklassen"]
  M1 --> M2["M02 Dichte der Kontexte"]
  Z["01 + J06 + B03 + A04 + B01 + C01"] --> M4["M04 Rückwärtstiefe und Dreierbewertung"]
  L5 --> M4
  K2 --> F["Kombinierte additive Untergrenze"]
  M4 --> F
  K4 --> M5["M05 schmale Perioden"]
  S["D02 + D03 + B03 + C01 + enge Höhe"] --> M5
  M4 -.-> O["Offen – feste relative Lücke"]
  M5 -.-> O
  M2 -.-> P["Offen – gemeinsame lokale Packung"]
  L4 -.-> P
```

### Lesebeispiele und Reichweite

- **K04 → K05 → K06 und M03.** Die Verluste durch verschiedene Gipfel und durch die Lage der Zusatzhalbierungen wirken im selben Produkt. Der Zusatzterm M03 verschärft die linke Seite der K06-Bilanz. Mit K03 lassen sich außerdem die Zeitbudgets beider Wege getrennt prüfen.
- **L01 → L02 → L04.** Die Zählgleichung in L01 ist eine Identität. Erst die untere Austauschschranke aus V4 macht daraus mit den Lücken eine quantitative Forderung. V2 und K04 liefern über L03 die zweite Seite dieser Kombination.
- **M01 ↔ offene Abschnittsrealisierung.** Die Äquivalenz gilt nur einschließlich aller Intervallbedingungen, eines Zentrums im Intervall und des dreierfreien ältesten Starts. M02 folgt als notwendige Bedingung für mehrere Treffer. G03 bleibt die globale Wortäquivalenz.
- **K02 und M04.** Beide verwenden J06. Die wachsende Grenze aus M04 verwendet den festen Zuschlag 15 erst beim Bilden des Maximums beider Schranken. Keine der beiden Grenzen wird zur Herleitung der anderen vorausgesetzt.

Die neuen Zweige erweitern die Abdeckung von A–J um Extremwege und Phasenprodukte (K), Rangprofile und lokale Abstände (L) sowie beidseitige Kontexte und Grenzlagen (M). Offen bleiben eine vollständige Klassifikation realisierbarer Profile und eine unabhängige Basis.

## Runde 10 – Gegebenheiten und Rückrichtungen

[Einzelregister](COLLATZ_EINZELPRUEFUNG_ALLER_BEDINGUNGEN.md) · [Gegebenheiten](COLLATZ_GEGEBENHEITEN_REGISTER.md) · [Herleitungen](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_10.md)

Die Pfeile zeigen Verwendungen in Beweisen unter den jeweiligen Modellannahmen. Ein Pluszeichen bündelt gemeinsam benötigte Daten. Mehrere Eingänge sind gemeinsam zu lesen. Für N03 sind die Anwendungen auf die Extremdifferenz und auf die Periodenlänge getrennt eingezeichnet. Nur diese beiden Knoten verwenden Matveev.

```mermaid
flowchart TD
  Z["A01 + B01 + B03 + J06 + V2 + enge Höhe"] --> A["N01 Vorwärtsbudget"]
  A --> B["N02 gekoppelte Bewertungen"]
  C["02 + C08 + L05 + M04"] --> B
  B --> D["N04 Phasen auf beiden Wegen"]
  E["M05 + zweite Höhenannahme"] --> D
  F["M04 + Matveev"] --> G["N03 additive Lücke"]
  H["G01 + G09 + Matveev"] --> I["N03 Längenbindung"]
  J["J02 + L01 + V4"] --> K["N05 Schwellenmatrix"]
  K --> L["N06 Teilmengen und Momente"]
  M["J05 + L03 + G10"] --> L
  N["K03 bis K06 + M03"] --> O["N07 Phasenkapazitäten"]
  P["01 + B06 + G05 + J02"] --> Q["N08 gewöhnliche Schichten"]
  Q --> R["N10 geordnetes Produkt"]
  S["F08 + G08 + C03"] --> R
  T["G01 + G09 + beschränkte Höhe"] --> U["N10 bedingte Umkehr H04"]
  V["M01 + M02 + C03 + C06 + E07"] --> W["N09 gemeinsame Bildintervalle"]
  W --> X["Gemeinsam überquerte Ränge in N06"]
  L --> X
  D -.-> Y["Offen – feste relative Lücke"]
  G -.-> Y
  O -.-> AA["Offen – gemeinsame Realisierung"]
  X -.-> AA
```

### Rückrichtungen mit präziser Zusatzannahme

| Ausgang | Rückschluss | Erforderliche Information |
|---|---|---|
| J03 → J04 | J04 → J03 bei teilerfremden $A,k$ | Sonst können einzelne Präfixüberschüsse null sein. Siehe Einzelregister. |
| M04 und N01 | Aus Tiefe bzw. gemeinsamer Summe folgt die Bewertung und umgekehrt | Binäre Exponenten, erster unterschiedlicher Eingang bzw. bekanntes gemeinsames Ausgangspräfix |
| Rangpermutation → N05 | Gemischte Differenzen rekonstruieren die Permutation | Ganze Matrix, die Diagonale genügt nicht |
| G10 → N06 | Durch jeden echten Teilmengenschnitt führt eine Kante genau bei Transitivität | Vorher muss eine Permutation der Menge feststehen. Nur Rangintervalle genügen nicht. |
| Phasendaten → N07 | Die abstrakte Verteilung existiert bei ausreichender Gesamtkapazität | Keine Aussage über die Lage der Zusatzhalbierungen auf einem echten Weg |
| N08 | Schichtzahlen und Exponentenhäufigkeiten bestimmen sich gegenseitig | Für die Rangzuordnung braucht man zusätzlich die Kerne. |
| H04 → Grenzwert von $R$ | N10 gewinnt $k/N\to0$ zurück | Beschränktes $M/N$ genügt. Die Notwendigkeit dieser Zusatzannahme ist offen. |

### Abdeckung der Ausgangsbereiche

A und B liefern die Extremnachbarn für N01. C und D bestimmen Lage und Richtung der in N05–N09 gezählten Kanten. E und I liefern Wort- und Abstandstests, insbesondere E07 und I01 für N09. F und G tragen die verschobenen Produkte und die Momentengleichungen. H trennt Einzelgrenzen von Familienfolgen in N03, N04 und N10. J und L gehen in die mehrdimensionale Schwellenrechnung ein. K und M beschränken die möglichen Phasen und beide Zeitrichtungen. Der Beweisplan verknüpft damit alle Bereiche. Eine erschöpfende Aufzählung aller denkbaren Kombinationen oder eine unabhängige Basis folgt daraus nicht.

## Runde 11 – Gemeinsamer Zeuge und bedingte Konflikte

[Gesamtsystem](COLLATZ_GESAMTSYSTEM_RUNDE_11.md) · [Erfüllbarkeit T1–T3](COLLATZ_GEMEINSAME_ERFUELLBARKEIT_RUNDE_11.md) · [Beweise P01–P10](COLLATZ_SYNERGIEN_GESAMTSYSTEM_RUNDE_11.md)

Jeder Knoten bündelt die genannten Voraussetzungen unter dem Modell der Zielaussage. Zusammenlaufende Pfeile bezeichnen gemeinsame Verwendung. T1–T3 sind Teilmodelle. Die gestrichelten Pfeile markieren offene Fragen und keine bewiesenen Implikationen.

```mermaid
flowchart TD
  K["01 + 04 + Schluss und Minimum"] --> Z["Gemeinsamer Zeuge Z"]
  G["G03 primitives Wort mit D positiv und D teilt B"] --> Z
  Z --> E["J06 + B03"]
  Eng["Zusatzannahme δ kleiner N/2"] --> A
  E --> A["M04 + N01 ergeben P01"]
  A --> B["P02 mit den Extremalgrenzen aus N02 und M04"]
  A --> C["P03 Überlappung und gleiche Wege"]
  Grenze["Zusatzgrenzen der Größe aus P05"] --> D
  B --> D["P05 eindeutige Innenwörter unter Zusatzgrenzen"]
  C --> D
  A --> H["P04 Rangabstiege mit J07"]
  H --> F["F – schließlich höchstens ein überlappender Weg"]
  M["Matveev + G01 + G09 über N03 oder eigene Wachstumsannahme"] --> F
  I["04 + N05 + N06"] --> J["P06 überlappende Teilmengen"]
  I --> U["P07 globale Verschiebungsbilanz mit G07"]
  A --> V["P07 Beitrag des Extremversatzes"]
  U --> V
  P["K04 + M03 + N07 + D02"] --> Q["P08 Gipfel und Folgetäler"]
  R["F08 + G01 + A01 + C03 + D02"] --> S["P09 erzwungener Sortierverlust"]
  T["00 + V1 + V2"] --> W["P10 normierter Differenzenteiler"]
  D -.-> O["Offen – gemeinsame Hebung zum echten Zyklus"]
  J -.-> O
  Q -.-> O
  S -.-> O
```

**Äquivalenz und Richtung.** Die beiden ersten Eingänge zu Z sind ausnahmsweise alternative äquivalente Darstellungen, wie im Gesamtsystem bewiesen. Gleiches gilt im binären Wortmodell für P10 mit der Bedingung, dass der ggT der Rotationsdifferenzen genau $2D$ ist. F05, G02 und G01 zählen denselben Schluss auf einer echten Strecke. P07 und P09 enthalten je eine Identität und daraus abgeleitete Ungleichungen. Die Identität alleine liefert keinen zweiten Schlussbeweis.

**Grenze der Projektionen.** T3 erfüllt die dort benannten Teile von P01–P03 auf dem Rang- und Summenniveau. Die zusätzliche Kante zum Maximum widerspricht 02. Diese gerichtete Trennung begründet, weshalb eine lokale Passung keine genügende Bedingung für Z ist.

## Runde 13 · Aktivierung im selben Zeugen

[Einzelkanten und offene Rückrichtungen](COLLATZ_REANALYSE_121_BEDINGUNGEN_RUNDE_13.md) · [Aktivierung aller 26 B-Einträge](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_13.md)

```mermaid
flowchart TD
  A["00 + A02 + G01 + E04 + G02/G03"] --> B["Q01 Paarwiederholung"]
  B --> C["Q02 drei Spannen mit 02 + C01 + C06 + E07"]
  C --> D["I01 + M02 + N09 am selben Paar"]
  D -.-> I["I05 obere Grenze nur mit Resonanz"]
  B --> E["Q04 mit D02 + D03 + D05"]
  E --> F["P10 ergibt T gleich 2 bei kleiner Höhe"]
  H["8M kleiner 27N+19"] --> F
  B --> T["Q09 mit P10 + D02 + D03 + D05"]
  B --> J["Q08 beide Abstiegsphasentypen"]
  K["4M kleiner 9N+5 plus K02 + B03 + D03 + D04"] --> J
  J --> L["N04 mit M04 und N01 sowie P01 im engen Bereich"]
  J --> U["J07 im binären Fall"]
  R["J02 + D01 + D04 + F08 + L01"] --> S["Q05 gemeinsame Schwelle"]
  V["A01 + B01 + C01 + D01 + G06 + J02 + K04 + L03"] --> W["Q03 Packung und Variation"]
  W --> X["Q10 Ranglage mit C03 und J02"]
  S --> X
  S --> Y["L04 und P07 mit maximaler Belegung"]
  Z["G01 + D01 + D04 + D05"] --> AA["Q06 Talmasse"]
  AA --> AB["Mit G05 und N08 gewöhnliche Kehrwertsumme"]
  B --> AC["Q07 Häufigkeit komplementärer Schnitte"]
  AD["00 + 04 + F03 + G02 + D02 + A01"] --> AC
```

**Prüfung der vier älteren Diagramme.** Im Hauptgraphen sind E03 und E04 Eingänge für den Fensterbeweis. G03 fordert als Wortkriterium Primitivität bereits im Definitionsbereich. Der getrennte Weg zu E03 verhindert einen Zirkelschluss. Für Runde 9 bleiben die Eingänge zu M05 bedingt. Für Runde 10 ist der zweite Höhenvergleich vor N04 über Q08 ableitbar. N03 bleibt ein externer Beweiszweig außerhalb der Q-Beweise. Im Diagramm der Runde 11 waren die enge Höhe und die Größenprüfung P05 im Zieltext zusammengefasst. Sie sind jetzt eigene Eingänge. Keine der beiden folgt durch den eingezeichneten Pfeil aus der Zyklusannahme allein. Bei P10 entfällt die vermeintliche Umkehrung aus dem Audit. Der Sonderfall mit beiden Exponenten bleibt gültig.

Die durchgezogenen Eingänge des neuen Diagramms werden gemeinsam gelesen. Die gestrichelte Kante nennt einen fehlenden Auslöser. Die transitiven Wege sind Beweiswege, keine zusätzlichen unabhängigen Bedingungen. Für die vollständigen lokalen Voraussetzungen und die Abgrenzung von Identitäten gelten die einzelnen Registerzeilen.

## Runde 14 · Übergang zur ganzzahligen Schließung

[Schließungstests](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md) · [Spannweiten und Phasen](COLLATZ_SYNERGIEN_RUNDE_14.md)

```mermaid
flowchart TD
  A["02 + G03 und rationale Rotation"] --> B["R01 mit 03 und festem Start"]
  A --> C["R02 Nenner jeder Differenz"]
  C --> D["R03 mit D01 + G01 und Minimum ab sieben"]
  C --> E["R04 mit binärem primitivem Wort und k über vier"]
  D --> F["R05 mit J02 + Phasenzählung"]
  F --> G["Test am maximalen Schnitt"]
  H["Enge Höhe"] --> G
  A --> I["R06 mit E04 + E05 + I01"]
  I --> J["R07 mit H01 + H02 und wachsender Länge in Z"]
  J --> K["H04 und Q06"]
  L["Beschränktes Höhenverhältnis"] --> K
  H --> Tal["R08 gemeinsame Talstruktur"]
  N["Z + C01 + Q08 + 02"] --> Tal
  Tal --> M["R08 Einzelgitter und Intervalle"]
  Tal --> O["R09 präfixfreie Talvergangenheiten"]
  G -.-> P["Offen für beliebige Höhe"]
```

Mehrere Eingänge sind gemeinsam zu lesen. R01 unterscheidet die Quantoren über Start und Wiederholungszahl. R02–R05 messen die Teilbarkeit aus G03 an jeweils belegten Stellen. Die Rangverknüpfung von Q01, Q02, Q05 und Q10 wird in R05 unter einer Zusatzgrenze durch direkte Wahl der beiden Starts erreicht. Q01 allein legt deren Ort nicht fest. R06 begrenzt die normierte Breite unabhängig von der engen Höhenannahme. R07 braucht keine externen Potenzabstände. Die stärkere Aussage R09 darf ausschließlich im engen ganzzahligen Zweig benutzt werden.

## Runde 15 · Revidierte Beweiswege

[Prüfbericht](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md) · [S01–S04](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_15.md) · [S05–S07](COLLATZ_SYNERGIEN_RUNDE_15.md)

Im Diagramm der Runde 14 wurde R08 aufgeteilt. Die beiden Einzelgitter sind kein Eingang von R09. Der neue Beweis der gemeinsamen Talstruktur benötigt weder J06 noch K02. Er ist eine Alternative zum früheren Weg über Q08. R06 und R07 bleiben unverändert.

```mermaid
flowchart TD
  A["02 + G03 + R02"] --> B["S01 Zeit- und Budgetminoren"]
  A --> C["S02 mit D01 und gemeinsamem Zentrum"]
  C --> D["S03 Testpfade und gemeinsame Querungen"]
  E["B01 + R03 + J02"] --> D
  A --> F["S04 mit gleichen Paarstarts und Laufgrenzen"]
  G["R06 + P10 + E04"] --> H["S05 globale Breite"]
  H --> I["S06 lokale Fenster"]
  I --> J["Gleichzeitige Packung am Schnitt"]
  K["J02 + Q03 + Q05 + Q10 in Z"] --> J
  L["Z eng + 01 + 02 + C01 + G01"] --> M["Talstruktur R08"]
  M --> N["S07 endliche Phasengrenze"]
  O["R06 eindeutige Fenster"] --> N
  N --> P["S07 strikter Exponentenvergleich"]
  Q["R07 in wachsender Familie + Exponent aus R09"] --> P
  D -.-> U["Offen – gemeinsame Extremstelle"]
  J -.-> U
```

Durchgezogene Eingänge gelten gemeinsam. S01 und S04 können den vollständigen Nenner sichtbar machen. Der Nachweis eines Nenners größer als eins bleibt eine eigene Frage.

## Runde 16 · Feste relative Lücke und Nennertests

[Höhenbeweise](COLLATZ_SYNERGIEN_RUNDE_16.md) · [Teilbarkeit](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_16.md) · [Fehlende Aussagen](COLLATZ_FEHLENDER_BAUSTEIN_RUNDE_16.md)

```mermaid
flowchart TD
  A["02 + E04 + G01 + R06"] --> B["T01 Phasen und Fenster unter Breitenannahme"]
  B --> C["T02 Limes inferior"]
  D["J06 + R07 + Wachstum + Matveev wie N03"] --> C
  B --> E["T03 feste relative Lücke für jeden Z"]
  F["J06 + R06 + G01 + Matveev wie N03"] --> E
  C --> G["M/N gegen 2 in Z ausgeschlossen"]
  B --> J["T09 erforderliche Nennergröße bei k größer J"]
  M["01 + C08 + E04 + G01"] --> N["T04 lokale Mittel"]
  N --> O["T05 gemeinsame Paargruppe und lokale Spanne"]
  P["B03 + Q01 + Q02 + Q05 + Q10 + S06"] --> O
  R["N05 + N06 + R02 + S01 + J02"] --> S["T06 jede Anstiegskante"]
  U["02 + G03 + R02"] --> V["T07 Extrempaar"]
  W["R02 + R04 + S04 + G01"] --> Y["T08 bedingte Dichte höherer Exponenten"]
  S -.-> Z["Offen – strikter Teilerverlust"]
  V -.-> Z
  O -.-> Z
```

Mehrere Eingänge sind gemeinsam zu verwenden. T02 und T03 sind zwei getrennte Anwendungen von T01. Die endliche Konstante wird eigens bewiesen. T09 ist eine Umstellung von T01. T06 und T07 messen dieselbe Ganzzahligkeit wie G03 an verschiedenen Stellen. T08 prüft, wann Paarstarts den Nenner sehen. Die gestrichelten Kanten sind offene Verbindungen. Die Grenzfolgen M05, N02 und N04 unter der Annahme eines gegen zwei gehenden Höhenverhältnisses haben nach T02 keine Anwendung auf eine solche Familie von Z.
