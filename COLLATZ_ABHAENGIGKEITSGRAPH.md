# Welche Zyklusbedingungen voneinander abhängen

[Zum Katalog](COLLATZ_BEDINGUNGSKATALOG.md) · [Zu den Beweisen V1–V8](COLLATZ_NEUE_HYPOTHETISCHE_BEDINGUNGEN.md)

## Hauptwege

Ein Pfeil bezeichnet die Verwendung in einer Herleitung unter den Modellannahmen des Zielknotens. Mehrere Eingänge sind gemeinsam zu lesen. Die direkten Voraussetzungen einzelner Aussagen stehen bei ihrer ID im Katalog. Der Graph fasst die Hauptwege zusammen.

```mermaid
flowchart TD
  B["01 Block und 04 primitive Bahn"] --> L["A01–A07, B01–B05 Extremstellen"]
  B --> C["C01–C07 Restklassen und Ordnung"]
  B --> P["D01–D05 Phasen"]
  B --> X["02 affine Präfixe"]
  X --> Q["G02 und G03 Schluss und Rotation"]
  X --> F["F03–F05 relative Beiträge"]
  B --> R["C08 und G01 Produkt"]
  R --> H["G09 und H01–H06 Größenordnungen"]
  C --> H
  P --> T["D06 und V7 Phasenzahl und Höhe"]
  L --> T
  C --> J["J01–J02 Rangschnitte"]
  J --> K["J03–J04 eingehende Exponenten"]
  R --> K
  Q --> E["E03, E04, V6 unausgeglichene Fenster"]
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
