# S03 · Der Zeuge aus 306 Tiefen

Für L=B₁₆+B₁₉−B₂−B₄ beginnt jede der vier Rotationen mit Tiefe eins. Spalte zwei lautet (3,2,3,2), Spalte 13 (14,15,15,14). Der Wechsel der Zuordnung ist zulässig. Die ungeordneten Paare stimmen für j=0,…,25 überein. In Spalte 26 stehen (29,28,29,29). Der einzige kleinste Exponent hat Gewicht +1. Deshalb ist 3²⁶L/2²⁸ ungerade. Kein vollständiger Zähler wird für diesen Beweis benötigt.

Unmittelbar vorher stehen die Tiefen (1,1,1,2). Modulo drei bleibt Λ₃₀₅=2^484−2^483=2^483 übrig. Damit ist v₃=0. Es folgt H=|L|/2²⁸. Direkte Ganzzahlkontrolle ergibt 1985D<10⁶H<1986D. Die Zahlen in s03/combined306Hits.json verwenden die Orientierung größere minus kleinere Paarsumme.

Cases.big liest jede Tiefe vermindert um eins aus einem Hexadezimalwort, niedrigste Stelle zuerst. columns ist ein geprüfter endlicher Satz, bit28 verwendet oddBoundary, noThree verwendet exactThree. rebound bestätigt den Transport trotz zwischenzeitlicher Verluste bis m=14,s=16. Die vollständige Zählerreduktion bigData betrifft den anderen, dreistelligen Zeugen (4,5,6). Diese beiden Nachweise sind logisch getrennt.
