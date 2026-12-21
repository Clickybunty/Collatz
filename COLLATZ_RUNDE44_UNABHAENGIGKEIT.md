# Beweisabhängigkeiten und tatsächliche Zusatzwirkung

Der [vollständige Projektgraph](audit_44/data/graph.json) gibt für jede der 3 144 lokalen Lean-Deklarationen die Konstanten aus Typ und Beweisterm bzw. Definitionskörper an. Die Schnittstelle externalBoundary endet beim ersten externen Namen. Module führen die direkten Importe. theoremClosure beschränkt die Erreichbarkeit auf die 784 benannten Sätze. reduction entfernt genau die durch längere Wege ersetzbaren Kanten. Die Richtung lautet „verwendet“. Die [Prüfung](audit_44/audit44.py) rekonstruiert aus 829 Kanten 4 409 geordnete Paare, ohne Zyklen auf Satzebene und ohne Differenz zum extrahierten Graphen aus Runde 43. Von 341 Sätzen ohne frühere Projekt-Satzvoraussetzung und 341 ohne spätere Verwendung gehören 169 zu beiden Mengen. Die 341 Wurzeln sind die kleinste Startmenge, wenn nur genau die aufgezeichneten Beweisregeln freigeschaltet werden dürfen. Jeder Wurzelbeweis braucht weiter seine Definitionen und Bibliotheksfakten. Andere Beweise könnten die Startmenge ändern.

Das folgende Bild zeigt mathematische Implikationen. Die Richtung ist hier vom Input zur Folgerung. Informelle Beziehungen stehen im Feld relations des [Gesamtkatalogs](audit_44/data/gesamt.json). Ein vollständiger logischer Abschluss beliebiger Prosaaussagen wurde nicht ermittelt.

~~~mermaid
flowchart TD
  S[Exakter ungerader Schritt] --> W[Wortgleichung und Maske]
  S --> P[Produkt und logarithmische Summe]
  W --> D[Teilbarkeit und Endabstand]
  W --> I[Inverse Wörter]
  I -. offene Existenz .-> J[Kleinere Einmündung für jeden Start]
  J <--> F[Volle Rückkehr]
  F <--> B[Zyklusausschluss UND Ausschluss freier Bahnen]
  P --> H[Notwendiger Korrekturpreis]
  A[Injektive Kurzschrittbilder] --> M[Schalen und Kehrwertmasse]
  M --> U[Obere Preisschranke]
  H --> Q[Vergleich am selben Schnitt]
  U --> Q
  D --> Q
  Q --> X[Ausschluss falls untere Grenze größer]
~~~

Die Kante von inversen Wörtern zum universellen Einmündungsziel benennt eine **offene Existenzaufgabe**. Korrekt ist nur die Äquivalenz zwischen einem gültigen Zeugen und seinen Wortbedingungen für denselben Start.

## Kleine Grundlagen und Abhängigkeit

1. Die Rekursion des exakten Schrittes mit Ungeradheit erzeugt die Tiefen, die affine Gleichung, das Produkt und die logarithmische Bilanz. Normierung auf 3x oder 4x verändert die Information nicht. Auch das Verschwinden aller Primexponenten des vollständigen rationalen Quotienten ist aufgrund eindeutiger Faktorisierung exakt dessen Gleichheit mit eins.
2. Ein positiver ganzzahliger Wortfixpunkt mit exakten Kanten und erster Periode liefert Injektivität, Dreierfreiheit, Minimalrotation und die Rückkehr über 2N. Der letzte ungerade Vorgänger y>N erfüllt 3y+1>3N. Damit ist der Exponent mindestens zwei, also folgt auch 4N. Die beiden Marken sind verschachtelt.
3. Die abstrakte Dynamik einer Funktion auf positiven ganzen Zahlen liefert den Bahnschnitt als Äquivalenzrelation, das kleinste Element einer Komponente, starke Induktion und die Dichotomie Wiederholung oder Flucht. Die projektbezogene Arbeit liegt im Übersetzen auf U und die exakten Wortprädikate.
4. Über diese elementaren Pakete hinaus benötigt die quantitative Bitgrenze explizite Logarithmenschranken und endliche Vergleiche. Die Zahl der transitiv verwendeten Projektsätze beträgt 18 bei cycleFirst, 22 bei finiteComp und 93 bei inverseSplit. Das misst Wiederverwendung und keine mathematische Tiefe.

## Welche Kombinationen gewinnen wirklich?

Die [31 Teilmengen](audit_44/data/checks.json) der Regeln A–E belegen die Unverzichtbarkeit jeder Regel **für genau deren Vereinigung modulo 144**. Ohne A, B, C, D oder E bleiben jeweils 57, 109, 120, 126 oder 124 erfasste Reste statt 129. Die exklusiven Gewinne betragen also 72, 20, 9, 3 und 5. Bereits 79 modulo 128 kombiniert eine ansteigende Vorderbahn mit einem kleineren Seitenstart. Die neue Siebenerstufe gewinnt 52 884 Hebungen nach Berücksichtigung aller Überlappungen.

Im Gitter B liegen die einzigen projizierten Fehlerpaare bei (−12,72) und (48,−72). Kein Paar ist komponentenweise nichtnegativ. Ihr Mittel (18,0) ist es. Jede lineare nichtnegative Gewichtung, die beide strikt ausschlösse, würde auch ihr Mittel ausschließen. Genau dies ist unmöglich. Die diskrete Prüfung ist hier echt stärker. Fundstellen sind projectB, witnessesB, twoBranches und noWeightB in [Signs](formal/lean/CollatzFormal/Signs.lean).

Bei der konkreten 46er-Liste erlauben die beiden Einzelreservierungen Zeugen. Gemeinsames Festhalten der Werte 1607 und 2411 erzwingt bereits am unteren Produkt die in [lower](formal/lean/CollatzFormal/Pair38.lean) kodierte Überschreitung. Die [universelle Überdeckung](formal/lean/CollatzFormal/Reserve38.lean) bleibt eine Voraussetzung. Ein gemeinsam gewählter Start in jeder unabhängigen Kopie genügt nicht, wenn sich die Kopien an derselben Stelle widersprechen.

Für echte Zyklen müssen bei jedem ersten Schnitt die exakte Zweierpotenz, das Offset, der Endabstand, die verfügbaren Restwerte und sämtliche oberen Preise am **gleichen** Wort gelten. Das Minimum kompatibler Obergrenzen ist zulässig. Die Multiplikation von Ausschlussquoten setzt unbelegte Unabhängigkeit voraus. Nimmt man alle exakten Kanten und die ganzzahlige Schließung gemeinsam wieder auf, ist die verbleibende Existenzfrage bereits das Zyklusproblem. Für den Schnitt aller notwendigen Bedingungen ist kein allgemeiner Widerspruch bewiesen.
