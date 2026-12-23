# Beratung S03 · B · Von gleicher Tiefe zu wechselnder Paarung

**B1–B4.** Bei m gemeinsamen Schritten gilt durch Iteration 2^S Lₜ₊ₘ=3^m Lₜ. Für Lₜ≠0 sinkt v₂ um S und steigt v₃ um m. Alle Bᵢ/g sind ungerade, ihre Nullsummenkombination ist gerade. Das Ziel ist deshalb durch 2g teilbar. Bei p gemeinsamen vergangenen und einer zukünftigen Summe S gilt somit

    2^(S+1) 3^p g | Lₜ.

Hier werden Teilerfremdheit von g zu sechs und die Rückwärtsgleichung 2^T Lₜ=3^p Lₜ₋ₚ verwendet. Bei null gilt die Teilbarkeit ohne jede Bewertung.

**B5–B8.** Liegen alle vier B in einem Intervall der Länge W, so ist |L|≤2W. Bei W<2^S 3^p D folgt L=0 oder ein positiver kleiner Kern. Für ungleiche Intervalle [lᵣ,hᵣ] erhält man die untere Grenze lᵢ+lⱼ−hₕ−hₗ und die obere durch Vertauschen von l und h. Ausschluss von null muss extra nachgewiesen werden. Paarabstände aus früheren Höhenargumenten übertragen sich auf verschiedene Summenwerte, nicht auf verschiedene Indexpaare. Eine Synchronisation über k Schritte bei verschiedenen Indizes widerspricht Primitivität. Häufigkeit eines langen gemeinsamen Fensters folgt daraus nicht. Bei (1,1,1,1,4) gibt es sogar vier gleiche Tiefen, aber keinen Viererzeugen.

## Stärkere hinreichende Bedingung

Seien Sᵣ(j)=Σ₀≤u<j a_{iᵣ+u}, Λⱼ=Σλᵣ2^Sᵣ(j). Setze Fⱼ=Σλᵣ2^Sᵣ(j)B_{iᵣ+j}. Dann

    F₀=L₀,   Fⱼ₊₁=3Fⱼ+DΛⱼ.

Wenn Λⱼ=0 für 0≤j<m und sämtliche Sᵣ(m)=s, folgt **2^s Lₘ=3^m L₀**, selbst bei asynchronen Zwischenzeiten. Für ++−− bedeutet Λⱼ=0 exakt Gleichheit der beiden ungeordneten Paare der Präfixsummen. Bei ungleichen Exponenten hat die Binärsumme zwei gesetzte Bits, bei gleichen eines. Die Paarung darf von Spalte zu Spalte wechseln. Eine Gleichheit bloß der Endtiefensummen genügt nicht, da dann der gewichtete Offset DΣⱼ<m 3^(m−1−j)Λⱼ übrig bleibt. Für gleiche Endsumme ist das Verschwinden dieser gesamten Summe notwendig und hinreichend.

**Bewertung an der ersten Abweichung.** Wenn bis unmittelbar vor m alle Λ verschwinden, dann Fₘ=3^m L₀. Sei e=min Sᵣ(m). Folglich 2^e|L₀. Ist die Summe der λ an den Minimalstellen ungerade, so ist v₂(L₀)=e exakt, da alle Zielzähler ungerade sind. Das sichert auch L₀≠0. Bei gerader Summe gewinnt man mindestens ein weiteres Bit. Das Kriterium benötigt nur Tiefen und Parität, keinen bereits berechneten ggT. Eine Ausnahme bilden identisch verschwindende Kombinationen, die den ungeraden Rand nie erreichen.

**Rückwärts ohne gleichen Endpunkt.** In der S01-Summe L₀=Σⱼ<k 3^(k−1−j)Λⱼ erzwingen p abschließend verschwindende Λ einen Faktor 3^p. Ist Λₖ₋₁₋ₚ keine Null modulo drei, ist die Bewertung exakt p. Die letzten Spalten lassen sich durch Sᵣ(k−u)=A−Σ₁≤v≤u a_{iᵣ−v} aus Vergangenheiten bestimmen. Bei positivem e-Rand und p Schlussnullen genügt bereits |L₀|<2^e3^pD zum Ausschluss. Der Zusatzfaktor zwei aus der gewöhnlichen Synchronisation darf hier nicht pauschal ergänzt werden. Beim besten 306er-Zeugen ist e=28 exakt.

Diese Aussagen begründen ein messbares Ziel für S03. Gesucht werden passende Anfangs- und Endspalten mit einer unabhängigen Höhenhülle. Die Existenz solcher Spalten für alle Wörter ist nicht bewiesen.
