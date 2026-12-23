# Beratung S03 · A, D und F · Was der Transport erhält

Schreibe Xᵣ=B_{iᵣ+t}, Yᵣ=B_{iᵣ+t+1}, L=ΣλᵣXᵣ und L'=ΣλᵣYᵣ. Indizes laufen modulo k. Sei a die kleinste Tiefe im Träger, dᵣ=aᵣ−a, M=Σλᵣ und R=Σλᵣ(2^dᵣ−1)Yᵣ. Die Summe der mit λ gewichteten S01-Kanten ergibt in ℤ exakt

    2^a L' = 3L + DM − 2^a R.

**A1–A5, F1–F3.** Bei gleichen Tiefen ist R=0. Für D≠0 ist M=0 notwendig und hinreichend für die reine lineare Transportgleichung. Die Anzahl, Verschiedenheit und Höhe der Positionen spielen für die Identität keine Rolle. Bei verschiedenen Tiefen genügt für M=0 genau R=0. Als Identität in unabhängigen Y erzwingt das gleiche Tiefen im Träger. Bei speziellen Daten können sich Terme aufheben. Für reine Kerngleichheit reicht jedes Verhältnis der Beträge in der von 2 und 3 erzeugten multiplikativen Gruppe. Eine gemeinsame Tiefe ist dafür nicht notwendig. Bei L=0 bleibt im synchronen Fall null, auch rückwärts. C(0)=0 wird gesondert gesetzt. Die positive Skalierung erhält die Ordnung der beiden Summen und verhindert einen Vorzeichenwechsel im synchronen Abschnitt.

**A6–A9.** C(|L|) bleibt wegen der eindeutigen Primfaktorzerlegung erhalten. Synchrones Verschieben liefert denselben Größenentscheid und dieselbe q-Untergrenze. Es ermöglicht die Zusammenfassung von Zeugen, eine günstigere Stelle für Höhenschranken und die Übertragung von Nullrelationen. In S01 Grain.shift und S02 Diff.strip, L6g, Prefix.four liegen die Bestandteile. S02 behandelt auch gemeinsame Fenster bei Paaren. Der allgemeine Transport beliebiger Nullsummen ist eine direkte affine Folgerung. Das stärkere Verfahren im Synchronisationsbericht lässt zwischen den Endpunkten verschiedene Tiefen zu.

## D · Korrektur des Einzelfalls

Für Vorzeichen ++−− und eine tiefere negative Stelle l gilt **2^a L'=3L+2^a(2^d−1)Yₗ**. Im Einzelvorschlag fehlt 2^a. Schon die Parität widerlegt ihn, denn 3L ist gerade und der unskalierte Zusatz ungerade. Für positive Abweichler ist das Vorzeichen negativ. Mit Tᵣ=(2^dᵣ−1)Yᵣ lautet der Zusatz nach Division durch 2^a wie folgt.

|abweichende Stellen|Zusatz zu 3L/2^a|
|---|---|
|i oder h|−Tᵢ oder +Tₕ|
|i,j|−Tᵢ−Tⱼ|
|h,l|+Tₕ+Tₗ|
|i,h|Tₕ−Tᵢ|
|beliebig, auch vier verschiedene Tiefen|Tₕ+Tₗ−Tᵢ−Tⱼ mit T=0 an Minimalstellen|

**D1–D5.** Für M=0 gilt 2^a|L. Setze Z=3L/2^a. Für jede Primzahl ist v(L') das Minimum von v(Z),v(R) bei verschiedenen Bewertungen. Bei gleichem endlichem Wert e kommt v(Z/p^e−R/p^e) hinzu, sofern die Differenz nicht null ist. Nullterme direkt aus der Gleichung streichen. Ein einzelner T ist ungerade, v₃(T)=v₃(2^d−1), da Y dreierfrei ist. Bei einer oder drei tieferen Stellen ist R ungerade. Weil L' gerade ist, folgt zwingend v₂(L)=a. Bei zwei tieferen Stellen ist R gerade, also 2^(a+1)|L. Falls 3∤R, ist 3∤L'. Sonst ist 3|L'. Ein einzelnes ungerades d löscht also jede vorhandene positive Dreierbewertung im Ziel. Mehrere Terme gleichen Vorzeichens können als ganze Zahlen nicht verschwinden. Gegenläufige Terme mit verschiedenen Dreierbewertungen können nicht gleich sein.

**D6–D8.** Bei gleichem d>0 erzwingt Gleichheit zweier T gleiche Y und dadurch gleiche Zukunft. Denn die ungerade Zielgröße bestimmt die exakte Zweierbewertung der nächsten Kante. In einem primitiven Wort ist das bei verschiedenen Stellen unmöglich. Bei verschiedenem d erzwingt Gleichheit nur das entsprechende rationale Verhältnis und gleiche Dreierbewertungen der Faktoren. Ein allgemeines Periodizitätsargument fehlt. Ist R≠0, gilt |2^a L'−3L|≥2^a g, bei geradem R sogar ≥2^(a+1)g. Im Einzelfall kennt man exakt 2^a(2^d−1)Y. Der gemeinsame Orbit der vier Indizes ist periodisch. Jede ausschließlich aus seiner Phase berechnete Größe kehrt nach k Schritten zurück. Strikte einseitige Drift bei allen Abweichungen ist daher auf dem rationalen Raum unmöglich. Das 306er-Beispiel zeigt Verlust und Wiedergewinn sogar innerhalb weniger Schritte.

## F4–F9 · Variable Gewichte

Für bekannte Startgewichte λ setze λᵣ(t)=2^Sᵣ(t)λᵣ, wobei Sᵣ(t) die lokale Tiefensumme ist. Dann gilt L(t+1)=3L(t)+DΣλᵣ(t) für L(t)=Σλᵣ(t)B_{iᵣ+t}. Ein Zusatzkoeffizient c(t+1)=3c(t)−Σλᵣ(t) bei c(0)=0 macht L(t)+c(t)D exakt dreifach. Das ist immer möglich, führt aber nur den Anfangstest fort. Die unabhängige Schranke ist |λᵣ(t)|≤M·2^H bei einem vorab festgelegten Tiefenbudget H und |λᵣ|≤M. Bei H abhängig von B wäre die Unabhängigkeit zu begründen. Kleine Koeffizienten allein garantieren keinen Gewinn. Tragfähig sind vorab festgelegte Muster mit unabhängig bewiesener Existenz und Größe.

Der allgemeine Satz g|ΣλᵣBᵣ, bei Nichtnull auch g|C(|ΣλᵣBᵣ|), enthält Paar, Dreier, Vierer und Pascal-Differenzen. Nullsumme ist für diese Teilbarkeit entbehrlich. Sie beseitigt den affinen Term. Eine universelle minimale Trägergröße ist ungeklärt. Das Scheitern bestimmter Vorzeichenmuster entscheidet nicht alle Koeffizienten mit derselben Trägergröße.
