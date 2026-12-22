# P4 · Welche Daten bestimmt eine einzige Summe?

Für positive ganze n setze α_n=n^(−1/n), D(n)=1−α_n. Bei rationalem α_n/α_m liefert Potenzieren mit dem kgV der Indizes für jede Primzahl p

    v_p(m)/m − v_p(n)/n ∈ ℤ.

Weil 2^v≤n für v=v_p(n), liegen beide Brüche in [0,1). Also sind sie gleich und α_n=α_m durch eindeutige Faktorisierung. Die Ableitung von α ist α(t)(ln t−1)/t², somit ist α streng steigend ab drei. α₁=1 tritt sonst nie auf. α₂=α₄ und α₃<α₂ wegen 9>8. Es gibt keine weitere Kollision. Nach Zusammenlegen von 2 und 4 sind die reellen Zahlen paarweise linear unabhängig über ℚ, denn bei zwei von null verschiedenen Zahlen wäre eine Relation ein rationaler Quotient. Jede hat eine positive ganzzahlige Potenz in ℚ. Genau diese Voraussetzungen fordert Carr und O’Sullivan, Satz 1.1, mit K=ℚ und L=ℝ. Der Satz gilt für die gesamte endliche Auswahl einschließlich der Eins.

Schreibe c_n für die Differenz der Anzahlen nach Zusammenlegung. Der signierte Fehler ist Σ_{n>1} c_n − Σ_{n>1} c_n α_n. Die Unabhängigkeit einschließlich α₁ zeigt, dass er genau dann verschwindet, wenn alle c_n für n>1 verschwinden. Ohne Massengleichheit bleiben beliebig viele Einsen unsichtbar. Gleiche Masse bestimmt deren Anzahl. Für ungerade Zustände ist der Test dann vollständig. Das ist lineare Unabhängigkeit. Algebraische Unabhängigkeit wäre schon durch nα_n^n=1 widerlegt.

## Obere und untere Grenzen

Für gleiche Masse k gilt E≤kD(3). Auf [a,H] mit a≥3 liefert die Ableitung E≤(ln H−1)W/a² durch Paarung, mit unnormiertem sortiertem W. Auf [1,H] genügt (1+ln H)W. Auf [a,H] ist jede Einzelwertlücke mindestens α₃(ln a−1)|x−y|/H². Für durchgehend gleich gerichtete sortierte Paare gilt dies auch mit W. Wechselnde Richtungen erfordern einen anderen Beweis, siehe ALGEBRAISCHE_UNABHAENGIGKEIT.

Für festes k genügen zwei benachbarte ungerade Einzelwerte gegen unendlich und k−1 gemeinsame Werte, um jede positive k-Schranke zu widerlegen. Auch H allein genügt bei unbeschränkten Vielfachheiten für H≥5 nicht. D(3)/D(5) ist irrational nach dem Satz. Unter Q+1 gebrochenen Anteilen seiner Vielfachen liegen zwei in derselben von Q Zellen. Subtraktion gibt positive ganzzahlige Vielfache mit Differenz <D(5)/Q, für große Q mit beiden Koeffizienten positiv. Mit Einsen auf gleiche Masse auffüllen. Selbst ohne Eins geht das mit den Differenzen D(3)−D(7), D(5)−D(7) und Auffüllen mit Siebenen.

D(n)∼ln(n)/n durch (1−exp(−t))/t→1. Der Vergleich zu log(1+1/(3n)) hat Faktor asymptotisch 3 ln n. Daher ist das Logbudget kein einheitlicher Ersatz. Die Kanten 7→11 und 13→5 liefern beide Vorzeichen. Eine Periode löscht jede Differenzsumme durch Umordnung.
