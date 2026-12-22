# Quantitative Trennung durch den tatsächlichen Radikalgrad

Papierbeweis unter dem reellen Wurzelsatz CO. Nach der Kürzung aus EULER_FUNKTION sei S der nichtleere Träger oberhalb eins, c₀=Σ c_n, F=c₀−Σc_n α_n und E=|F|. Betrachte die endliche Gruppe A der von den Vektoren (−v_p(n)/n)_p erzeugten Klassen in (ℚ/ℤ)^P, P die beteiligten Primzahlen. Setze d=|A| und R=∏_{p∈P} p.

**Grad.** Wähle je Klasse ein positives Monom in den α, für null die Eins. Gleiche Klassen unterscheiden sich um rationale Faktoren, verschiedene haben irrationalen Quotienten. Die Vertreter sind nach CO unabhängig. Ihr ℚ-Spann ist unter Multiplikation abgeschlossen und enthält alle Erzeuger. Multiplikation mit einem Nichtnullelement ist injektiv und im endlichen Raum surjektiv. Somit ist dies der Körper und sein Grad genau d. Mit e_n=n/ggT(n,(v_p(n))_p) gilt d≤∏e_n, auch d≤kgV(e_n)^|P|. Berechenbar durch sukzessives Hinzufügen der Vielfachen jedes Vektors modulo eins. Das ersetzt die pauschale Potenz aus R51.

**Norm mit quadratischem Mittel.** Rα_n ist ganzalgebraisch wegen (Rα_n)^n=R^n/n∈ℤ. Der Betrag jeder Konjugierten von α_n ist α_n. Also ist die absolute logarithmische Höhe von α_n gleich ln(n)/n (für den Kehrwert als ganzalgebraische Zahl sind alle konjugierten Beträge n^(1/n), Höhe invariant unter Inversion). Multiplikation mit einem Monom nichttrivialer Klasse permutiert die Basisrichtungen ohne Fixpunkt, bis auf rationale Faktoren. Ihre Spur ist null. Insbesondere hat α_n/α_m für verschiedene verbliebene Indizes Spur null, ebenso α_n und sein Inverses. Wegen der konstanten Beträge gilt für Einbettungen σ

    Σ_σ |σ(F)|² = d(c₀² + Σ c_n² α_n²) ≤ d Q,    Q=c₀²+Σ c_n².

Denn im Kreuzterm ist das konjugiert komplexe σ(α_m) gleich α_m²/σ(α_m), und die Summe der Bilder eines Quotienten ist seine Spur. Die Norm von RF ist ganz und ungleich null. Arithmetisch-geometrisches Mittel auf den übrigen d−1 Quadraten liefert daher

    E² ≥ R^(−2d) ((d−1)/(d Q))^(d−1).

Für d≥2 immer anwendbar, auch bei verschiedenen Massen. Vergleiche unabhängig die gröbere Dreiecksgrenze E≥R^(−d)(|c₀|+Σ|c_n|)^(1−d). Für gleiche Masse k und maximale Höhe H≥2 folgen R≤H!, d≤H!, |c₀|+Σ|c_n|≤2k, also E≥(H!)^(−H!)(2k)^(1−H!). Bei einem offenen Weg ist der direkte Endpunktabstand meist wesentlich besser.

**Beispiel.** Für 3 und 9 erzeugt −2/9 schon −1/3 modulo eins. Grad 9 statt 27 aus dem Produkt der Einzelgrade und 81 aus R51. Für X={3},Y={9} gilt Q=2, R=3. Die Prüfroutine vergleicht den rationalen unteren Wert mit einem durch Potenzen eingeschlossenen Intervall. Das Verfahren ist auf endliche reelle positive rationale Potenzprodukte übertragbar. Für große Stützen explodiert d. Ein symbolischer Nulltest benötigt ausschließlich die gekürzten Koeffizienten. Eine unabhängige Garantie für S≠∅ auf allen offenen Kandidaten fehlt.
