# Vom Zeitwort zur räumlichen Belegung

## Verschobene Version von V4

Auf jeder Folge von 2^ℓ aufeinanderfolgenden positiven Zahlen kommen sämtliche Paritätswörter genau einmal vor. Für festes j≥1 liegt der additive Teil der affinen Endformel unter 3^(j−1), da jeder Summand erst nach einer ungeraden Operation entsteht und maximal j−1 weitere ungerade Schritte sieht. Der lineare Teil überspannt weniger als 3^j. Das Bild liegt daher in einem Intervall der Länge <4·3^(j−1), enthält also höchstens 4·3^(j−1) ganze Zahlen. Für j=0 gibt es nur ein Wort. Damit gilt A_ℓ aus V4 auch verschoben. Für j≤⌊3ℓ/5⌋=m zusammen gibt es höchstens 1+Σ_{j=1}^m 4·3^(j−1)=2·3^m−1 Werte. Die obere Wortgruppe bleibt unverändert. V4 gilt damit auf **jedem** Intervall mit X ganzen Zahlen. Der Beweis entspricht dem Prinzip der Intervallabschätzung von Garcia und Tal (GT). Die Folgerung für Kehrwerte und die additive Abweichung wurde auch öffentlich diskutiert (MO, NF). Keine Prioritätsbehauptung.

## Lokale Kosten ohne angenommene Länge

Sei S die Menge aller positiven T-periodischen Punkte, r und a wie in V4. Für H≥2 ganz und s>a folgt durch Zerlegung in [2^j H,2^(j+1)H)

    Σ_{x∈S, x≥H} x^(−s) ≤ 3r H^(a−s)/(1−2^(a−s)).

Dasselbe gilt für eine injektive Fluchtbahn. Auf einem primitiven ungeraden Zyklus mit Minimum N≥2 ist also K=Σ log(1+1/(3x)) kleiner als r N^(a−1)/(1−2^(a−1)), unabhängig von k. Der endliche Preis für ein Niedrigband mit w Stellen ist sogar min_j über alle Überdeckungen mit Blöcken der Länge 2^j von ⌈w/2^j⌉ A_j. Diese Aussage gibt für jede vollständige Niedrigliste eine zusätzliche Kapazität. Sie kann schwächer als einfache Dreierfreiheit sein. Die 16er-Tabelle allein rechtfertigt keinen Vorteil.

## Strenger Vergleich zum einfachen Gitter

Für ℓ=500 und X=2^ℓ gilt 2·3^300+(5/2)^500/(3/2)^300 < X/3−2 (ganzzahlige Kontrolle im Skript). Damit passen weniger periodische Punkte hinein als ungerade dreierfreie Plätze. Dasselbe gilt für ℓ≥500 durch Division durch 2^ℓ und Monotonie beider Exponentialterme. Ein fiktiver Bedarf von ⌊X/3⌋ verschiedenen periodischen Niedrigwerten in diesem Band ist allein über die Gittergröße in geeigneter Lage möglich, mit der Bildschranke unmöglich. Die Realisierung eines solchen Bedarfs aus echten Phasen bleibt offen. Gegenprobe zur Übertragung auf Gebiete liefern bereits die vielen nichtperiodischen Vorgänger von 1.

## Übersicht

```mermaid
flowchart TD
 A[MM und endliche Restklassen] --> B[Transfer mit konstantem Verlust]
 M[MZ externe Dichteprämisse] --> C[Positive Anteile in jeder Progression]
 B --> C
 D[Paritätswort und affine Höhe] --> E[Kapazität je Intervall]
 E --> F[Summierbare Kehrwerte]
 E --> G[Bedarf gegen freie Plätze]
 H[Zeitversetzte Kollisionen R51] --> G
 I[Inverse Zweige] --> J[Schranken für M]
 J --> G
 G -. universeller Mehrbedarf offen .-> Z[Zyklusausschluss]
 C -. Dichte eins fehlt .-> T[Terminierung]
 F -. Wachstumswiderspruch fehlt .-> U[Fluchtausschluss]
```
