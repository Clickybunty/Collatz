# L6 · Reduzierte Form

Schreibe D=gq und Bᵢ=gpᵢ. L5 ergibt ggT(pᵢ,q)=1. Die eindeutige rationale Lösung xᵢ=pᵢ/q hat daher denselben positiven Nenner an jeder Position. Die Kanten lauten

    3pᵢ+q=2^aᵢ pᵢ₊₁.

Alle pᵢ sind positiv, ungerade und dreierfrei. Auch q ist teilerfremd zu sechs. Für D>0 gilt q=1 genau bei D∣B. Der kleinste größere mögliche Wert ist fünf, realisiert durch (1,1,3). Wegen der euklidischen Division gilt

    rᵢ=g (pᵢ mod q),     rᵢ/D=(pᵢ mod q)/q.

Bei q>1 ist der normierte Abstand zum nächsten ganzen Punkt mindestens 1/q. Das ist keine von q unabhängige Schranke. Selbst bei fester rationaler Periode kann der unnormierte Rest durch Wiederholung wachsen. Der Nenner bleibt gleich. Umgekehrt bestimmt q weder die Periode noch einen einzelnen Rest. Zum Beispiel ergeben (1,1,3) und (1,2,2) beide q=5 mit verschiedenen p₀.

Das Projekt enthält diese Reduktion in IntegerClosure.lean und ModelCheck.denominator für Word und Loop. Grain.reduced behandelt die normierten Kanten unabhängig von einer vorgegebenen rationalen Schleife.
