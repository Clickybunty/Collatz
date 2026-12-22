# Elf logisch getrennte Stufen

Schreibe x₀=N, Sⱼ für die Zahl der Halbierungen vor xⱼ, Bⱼ für den Offset wie in V01. Für 1–6 und 9 genügt ein echter positiver ungerader Präfix, bei striktem Verlust jeweils xᵢ>1.

1. **Bewiesen.** 4x−(3x+1)=x−1>0. Das ist eine Differenz vor der Division. Erst Division durch vier gäbe den hypothetischen Viertelschritt.
2. **Bewiesen.** Ergänzung zu 3x ist relativ 1/(3x). Fehlbetrag zu 4x relativ (x−1)/(4x). Anteil am Ergebnis 1/(3x+1). Diese drei Nenner sind verschieden.
3. **Bewiesen.** Bⱼ₊₁=3Bⱼ+2^Sⱼ. Daher 2^Sⱼ xⱼ=3^jN+Bⱼ.
4. **Bewiesen.** Multiplikation der Kanten ergibt ∏(1+1/(3xᵢ))=2^Sⱼ xⱼ/(3^jN)=1+Bⱼ/(3^jN). Identische Korrektur, kein weiteres Budget.
5. **Bewiesen.** Der Verlust 4^jN−2^Sⱼ xⱼ ist die Summe von 4^(j−1−i)2^Sᵢ(xᵢ−1). Das folgt durch Fortschreiben mit vier und Addition des neuen Verlusts.
6. **Bewiesen.** 2^Sⱼ xⱼ/3^j wächst strikt. 2^Sⱼ xⱼ/4^j fällt bei xⱼ>1. **Widerlegt** ist der Schluss auf monoton fallende Rohwerte durch 7→11. Der Normierungsfaktor ist zeitabhängig.
7. **Bedingt bewiesen.** Unter Cycle mit Mittel μ der Kehrwerte und Boden N>1 ergibt cycleSpread die Varianzschranke V≥kμ²(N−1)/(5(7N+1)). Sie folgt aus den Kantenrichtungen und periodischer Reindizierung. Bloße Monotonie der normierten Größen genügt nicht.
8. **Bedingt bewiesen.** Rückkehr verlangt K=A ln2−k ln3=Σln(1+1/(3xᵢ)). Strikte Konkavität bei nichtkonstanten Kehrwerten verschärft die Obergrenze. Die deduzierte Obergrenze muss zusätzlich kleiner als eine unabhängige Untergrenze werden, um eine konkrete Familie zu beseitigen.
9. **Bewiesen.** Δ=Bₖ−(2^A−3^k)N=2^A(xₖ−N). Bei verschiedenen ungeraden Enden ist der Betrag mindestens 2^(A+1). Gleichheit der Enden ist dabei weiterhin möglich.
10. **Bewiesen.** Bei zusammenhängendem Weg ist die signierte Verteilungsdifferenz genau die Masse am Anfang minus die am Ende. Exakte Gleichheit ist Rückkehr. Bei unverbundenen Listen können mehrere Perioden beteiligt sein.
11. **Offen.** Für alle primitiven zulässigen Wörter mit N>1 ist keine allgemeine Nichtkompensation gezeigt. Der Übergang von 5 oder 6 zum Ausschluss von Rückkehr scheitert bereits über rationalen geschlossenen Kanten mit Zählern 19,31,49 und Nenner fünf. Die früheste fehlende globale Pflicht ist ein unabhängiger Grund, weshalb der positive Verlust aus 5 nie genau (4^k−2^A)N betragen kann. 7–10 liefern zusätzliche Größen bzw. äquivalente Tests, keine solche strikte Trennung. N≤1 ist erst der gewünschte Schluss.
