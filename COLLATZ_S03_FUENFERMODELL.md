# S03 · Alle disjunkten Vergleiche bei fünf Stellen

Das Wort 11114 hat A=8 und D=256−243=13. Die Rekursion aus B₀=81+54+36+24+16=211 ergibt 323,491,743,1121 und wieder 211. Für jede vierstellige Auswahl in lexikographischer Reihenfolge paare den kleinsten Index mit dem zweiten, dritten bzw. vierten. Die Kerne lauten

    0123    175   91   35
    0124    539  371  259
    0134    665  245  133
    0234    581  329   49
    1234    175   91   35

Bei 0123 ist 211+743−323−491=140=4·35. Damit 13<35<65. Die kumulierten Anzahlen unter 1,5,7,11 mal D unter Auslassung zulässiger Vielfacher sind 0,3,3,4. Insbesondere zählt 91=7D nie. Siehe tiny.json für Einzelmasken, Cases.lean für die wortbasierte Kontrolle. Das Beispiel widerlegt allein die ursprüngliche Viererüberdeckung.
