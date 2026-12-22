# L5 · Gemeinsamer Inhalt und Differenzen

Für jeden Teiler h von D ist die Aussage h∣Bᵢ invariant, weil in L2 beide Faktoren zu h teilerfremd sind. Die Mengen gemeinsamer Teiler stimmen also exakt überein. Das beweist ggT(Bᵢ,D)=g. Umgekehrt teilt jeder gemeinsame Teiler sämtlicher Bᵢ nach L2 auch D. Daher gilt sogar g=ggTᵢ Bᵢ. Das ist eine weitere Berechnungsmöglichkeit ohne vorherige Bildung von D.

## Rekonstruktion aus Differenzen

Sei das Wort nicht konstant, a=min aᵢ und t=ggTᵢ |aᵢ−a₀|>0. Setze M=ggTᵢ |pᵢ−p₀|. Die pᵢ können nicht alle gleich sein, da die Kanten dann dieselbe Tiefe hätten. Ferner ist ggTᵢ pᵢ=1. Daher ist jeder pᵢ teilerfremd zu M. Alle pᵢ sind modulo M gleich. Subtraktion zweier normierter Kanten ergibt M∣2^aᵢ−2^aⱼ für jedes Paar. Der ggT dieser Differenzen ist 2^a(2^t−1), wie der euklidische Algorithmus auf den Exponenten nach Vergleich mit einer Minimalstelle zeigt.

Zugleich gilt 3pᵢ≡−q modulo 2^a. Also 2^a∣M. Damit

    ggTᵢ |Bᵢ−B₀| = g · 2^a · h,     h ∣ 2^t−1.

Bei t=1 bestimmt die Differenzenliste g bis auf den bekannten Zweierfaktor exakt. Die Formel wurde an allen nichtkonstanten positiven primitiven Vertretern der Suche geprüft. Sie erzwingt allein keine echte Teilerschaft von g in D.
