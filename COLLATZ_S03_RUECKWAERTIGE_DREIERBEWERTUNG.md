# S03 · Rückwärtige Reste

Es gilt L₀=Σⱼ<k 3^(k−1−j)Λⱼ. Für p<k abschließend verschwindende Spalten bleibt nach Herausziehen von 3^p modulo drei genau Λₖ₋₁₋ₚ. Ist dieser Rest ungleich null, folgt v₃=p. Bei weiterem Verschwinden muss man alle höher liegenden Beiträge einschließlich Überträgen gemeinsam auswerten.

Schreibe Tᵣ(u) für die Summe der u vorherigen Tiefen. Für n≤k genügen modulo 3^n die Terme Σ_{u=1}^n 3^(u−1)Σᵣλᵣ2^(A−Tᵣ(u)). Der gemeinsame Faktor 2^A ist eine Einheit. Die erste nichtverschwindende Rückwärtsrechnung bei n gibt v₃=n−1. Bei n=k und Rest null liegt nur eine Untergrenze vor. Lean backwardResidue realisiert dies als Teilbarkeit der Differenz vom letzten Teilwort. exactThree wertet die beiden Divisibilitätstests am Rest aus.

Zusammen mit der Vorwärtsinformation folgt 2^e3^p|L₀ durch Teilerfremdheit, auch wenn Fenster überlappen. Ihre Eintrittswahrscheinlichkeiten dürfen nicht multipliziert werden. Bei exakten Bewertungen und Nichtnullheit lässt sich jedes Intervall l<|L₀|<u durch Skalierung mit 2^e3^p gegen die Multiplikatorgrenzen testen. Bei bloßen Untergrenzen reicht die obere Schranke für H<D. Für H>D ist dagegen eine obere Kontrolle der entfernten Faktoren nötig. Eine übersehene zusätzliche Dreierpotenz könnte den Quotienten gerade auf D reduzieren.
