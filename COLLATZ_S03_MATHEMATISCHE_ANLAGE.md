# Beratung S03 · E · Mersenne-Faktoren und logische Reichweite

Für d>0 sei M_d=2^d−1. Für d=1,…,10 ergeben sich 1,3,7,15,31,63,127,255,511,1023. Die Identität M_d=∏_{e|d}Φ_e(2) folgt aus der Faktorisierung von X^d−1. Division mit Rest in den Exponenten liefert ggT(M_d,M_f)=M_ggT(d,f). Für eine ungerade Primzahl p mit r=ordₚ(2) ist vₚ(M_d)=0 außer bei r|d. Dann gilt vₚ(M_d)=vₚ(M_r)+vₚ(d/r). Denn für y≡1 mod p erhält die geometrische Summe beim Potenzieren mit p-fremdem Exponenten die Bewertung von y−1, und die Binomialentwicklung von y^p−1 erhöht sie für ungerades p um eins.

**E1–E3.** Modulo drei ist r=2. Für gerades d wird somit 3^(1+v₃(d/2)) entfernt, für ungerades d nichts. Nur bei d=1,2 bleibt Kern eins. Für d=2t>2 sind 2^t−1 und 2^t+1 teilerfremd und beide größer als eins. Sie können nicht beide Dreierpotenzen sein. Bei d>1 gibt es außer d=6 nach Zsigmondy einen primitiven Primteiler von M_d. Bei d=6 ist 63=3²·7. Ein neuer Primteiler ist kein Zwangsteiler von D.

**E4–E6.** Für jede Rotation ist ggT(Bᵣ/g,q)=1. Daher exakt

    ggT(D,M_d Bᵣ)=g ggT(q,M_d),     D|M_d Bᵣ  ⇔  q|M_d.

Mehrere einzeln durch D teilbare Korrekturen erzwingen q|M_ggT(d₁,…,dₙ). Bei ggT eins oder zwei ergibt dies q=1, also gerade die zu widerlegende Alternative. Für Summen von Korrekturen darf die Teilbarkeit der einzelnen Glieder nicht unterstellt werden. Bei q=1 sind von vornherein alle Korrekturen teilbar. Dieser Ansatz allein schließt keine Tiefenkombination eines hypothetischen Zyklus aus. Ein möglicher Zusatzgewinn entsteht durch unabhängige Nichtnullheit, eine kleine Schranke oder eine Inkompatibilität von Resten außerhalb dieser automatischen Teilbarkeit.

Für p|D und p|M_d gilt zudem 3^(kd)≡1 mod p durch Potenzieren von 3^k≡2^A. Die beiden Ordnungsbedingungen lassen sich vor der Auswertung eines Wortes prüfen. Sie filtern mögliche gemeinsame Faktoren, keine Zyklen. R32 untersuchte bereits Mindestlücken und Wiedergewinn. Die lokale Unvereinbarkeit ggT(x,3x+1)=1 und das dauerhafte Fehlen der Drei liefern kein generelles Verbot anderer wiederkehrender Teiler.
