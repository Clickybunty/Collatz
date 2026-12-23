# Formale Reichweite

Der Neuaufbau in build.json verwendet die 108 versionierten Projektmodule der Basis 2b73e23 und Lean 4.36.0, Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Die externen Pakete wurden auf ihre Manifestrevisionen geprüft und ihre vorhandenen Bibliotheken benutzt. Kein lokales Projekt-Olean und keine unversionierte Escape44-Datei wurde übernommen. Die zusätzliche Datei Grain.lean importiert Bridge39. Ihr Importzweig war beim Prüflauf bereits neu gebaut. Der Gesamtaufbau wurde erfolgreich beendet.

|Ziel|Nachweis und Grenzen|
|---|---|
|L1|Collatz.weighted, openPath, closure aus Words.lean werden wiederverwendet. closure hat ganzzahliges D.|
|L2|cat, rotateS, shift für ganzzahliges D, step nach Positivitätsprüfung.|
|L3|odd, periodic, realize liefern positive ungerade Quotienten, echte v und Iteration von U. Keine Primitivitätsannahme.|
|L4–L5|units, gcdAll und residue. Das Paar der beiden Teilerfremdheiten reicht für sechs.|
|L6|reduced, one, minimumQ und minimumResidue mit natürlichen gekürzten Faktoren. Die zusätzliche rationale Schreibweise folgt durch Division. Für bestehende Loop gilt bereits denominator.|
|L7|twos unter d>0. Die neue Aussage targetOne ist eine Äquivalenz.|
|L8|grow, repeatData, repeatScale mit dem echten Präfix der periodisch fortgesetzten Eingabe. Positives m für Quotient und Rest.|
|T1|Existenz über Tape genau bei einem primitiven Projekt-Word mit bewohntem Cycle.|
|T2|ClassicalGoal genau bei der universellen Restbedingung. denominatorTest für die Schranke fünf.|
|Zusätze|determinant und certificate unter der expliziten Faktorgleichung und Teilerfremdheit. pairGap liefert s²≤(H−L)q für zwei gleiche affine Kanten und angegebene Hülle.|
|Offen|T3. Die stärkere Paritätsschranke, die gesamte Blockübertragung und die Differenzenformel sind Papierbeweise.|

Tape ist die periodische Darstellung eines endlichen Wortes mit k>0. Die Definition d verwendet natürliche Subtraktion. Die Tests 0<d und 0<D sind äquivalent, da beide 3^k<2^A verlangen. castD überträgt den Wert unter der ersten Bedingung. Für negative D wird ausschließlich shift bzw. repeatData mit dem ganzzahligen D beansprucht. Das ursprüngliche Word verlangt mehr als einen Buchstaben, weshalb die zusätzliche Domäne notwendig ist. Die formalen Aussagen liefern Existenz und tatsächliche Rückkehr. Die Minimumsrotation wird im Papierbeweis ausgeführt.
