# S03 · Gewichteter Transport

Für beliebige endliche Listen von Gewichten λᵣ∈ℤ und Rotationspositionen iᵣ setze Sᵣ(j)=Σ_{u<j} a_{iᵣ+u}, Λⱼ=Σλᵣ2^Sᵣ(j), Lⱼ=ΣλᵣB_{iᵣ+j} und Fⱼ=Σλᵣ2^Sᵣ(j)B_{iᵣ+j}. Periodische Fortsetzung erlaubt auch j≥k. Aus der Rotationskante folgt ohne Vorzeichenbedingung an D

    Fⱼ₊₁=3Fⱼ+DΛⱼ,
    Fₘ=3^m L₀+D Σ_{j<m}3^(m−1−j)Λⱼ.

Bei übereinstimmenden Sᵣ(m)=s ist damit für D≠0 das Verschwinden der gewichteten Gesamtkorrektur notwendig und hinreichend für 2^s Lₘ=3^m L₀. Spaltenweises Verschwinden ist hinreichend. Ohne gemeinsamen Endpunkt ist Fₘ im Allgemeinen keine skalierte Kopie von Lₘ. Bei reinem Transport bleibt null null. Sonst bleiben Vorzeichen und Kern erhalten, v₂ sinkt um s und v₃ steigt um m. Eine ganze Periode mit spaltenweiser Balance erzwingt D L₀=0. Bei L₀≠0 liegt die erste Abweichung daher vor k.

Bei ++−− ist Spaltengleichheit äquivalent zur Gleichheit der ungeordneten Exponentenpaare. Eine Summe gleicher Zweierpotenzen hat eine Eins, bei verschiedenen Exponenten zwei Einsen im Binärbild. Ab drei Summanden je Seite genügen schon 1+1+4=2+2+2 als Gegenbeispiel zur eindeutigen Multimenge. Sämtliche Exponenten können um dieselbe positive Zahl erhöht werden. Hinzufügen identischer Terme liefert die analoge Grenze für acht und mehr Positionen. Das ist eine Aussage über einzelne Spalten, keine Behauptung einer ganzen realisierbaren Bahn.

Lean weightedStep, multi, balanced und columnTransfer behandeln die Listen, stable die Erhaltung des Kerns. Die binäre Charakterisierung ist Papierbeweis.
