# Rückverfolgung vor Runde 10

[d488f72](https://github.com/Clickybunty/Collatz/tree/d488f72) vom 14.12.2026 bezeichnet den Stand von Runde 9. Das Register COLLATZ_EINZELPRUEFUNG_ALLER_BEDINGUNGEN.md ist seit d20e5a9 vom 15.12.2026 belegt. Seine 101 Zeilen sind Sammelaussagen. K01 bis M05 sind mit dem Nachtrag der Runde 9 verknüpft. Eine eindeutige Herkunft aus konkreten Sitzungen 1 bis 8 ergibt sich daraus für die übrigen Zeilen nicht. Eine fehlende Einzelzuordnung bleibt offen.

[frueh.csv](v01b/frueh.csv) enthält für jede Zeile Text, Vorbegründung, Bezugsobjekt, Kategorie und eine eigene mathematische Kontrolle. Ein Eintrag kann mehrere Teilsätze enthalten. Die Kontrollen belegen jeweils den beschriebenen Kern unter der historischen Notation. Eine Prüfung jeder in Folgefragen angedeuteten Erweiterung ist damit nicht erledigt.

## Rekonstruktion des empfindlichen Schritts E08 → J07 → J06

Bei ausgeglichenen Fenstern und g=ggT(A,k)>1 haben die Fenstersummen der Länge k/g ganzzahligen Mittelwert. Zwei aufeinanderfolgende mögliche Ganzzahlwerte können nur dann diesen Mittelwert ergeben, wenn alle gleich sind. Subtraktion zweier benachbarter Fenster erzwingt Wortperiodizität. Bei g=1 wähle tA=mk+1 mit 0<t<k. Unter den k Summen liegt genau eine bei m+1. Rotiere an eine Stelle mit Summe m. Durch Rotation um t ändern sich die Präfixsummen vor k an genau einer Stelle um eins. Die Offsetdifferenz ist also eine einzelne Potenz von zwei mal einer Potenz von drei. Der Zyklusnenner D müsste diese teilen. Wegen A≥4 ist D modulo acht gleich fünf oder sieben und zu sechs teilerfremd. Widerspruch.

Wäre das ungerade Maximum H≤2N, gäbe es nur Tiefen eins und zwei. Ein tieferer Abstiegsstart x als ein Anstiegsstart y ergäbe U(y)/U(x)>2. Auch alle Anstiegsziele liegen wegen (3N+1)/2>(3H+1)/4 höher als alle Abstiegsziele. In jeder Gruppe erhält U die Ordnung. Die Rangpermutation ist deshalb eine Rotation um die Zahl d der Abstiege. Der Exponent ist eins plus Übertrag beim Rangwechsel, was ausgeglichene Fenster erzwingt. Damit H>2N, und H≡1, 2N≡2 modulo vier geben H≥2N+3. Die rationale Schleife mit Zählern 23,37,29 über fünf demonstriert den Ausfall der Teilbarkeit. Dieser Beweis verwendet keine Abstandshypothese von 2025.

## Gegenlesung der Registersprache

G10, Zeile 121, bezeichnet mit voller Zustandsmenge im U-Modell alle **ungeraden** Zustände. Die Umkehr verlangt U(X)=X. Nur U(X)⊆X und eine vorwärts erzeugte Liste genügen nicht. X={3,5,1} wird von 3 erzeugt und bleibt in X, enthält aber zwei präperiodische Stellen. Der Beweistext nennt Surjektivität, weshalb hier eine Klarstellung der Kurzform ausreicht. Bei I05 gehören die zwei verschiedenen Stellen aus V1 zur Aussage. Bei G03 folgt die richtige Minimumslage nach geeigneter Rotation, nicht für jeden vorgegebenen Startindex.
