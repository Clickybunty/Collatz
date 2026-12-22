# T1 · Beide Richtungen

**Aus einer zusätzlichen C-Periode.** Es gibt einen ungeraden Punkt, denn reines Halbieren sinkt strikt. Jeder ungerade Punkt liegt über eins, da der Eintritt in die Eins die gesamte Periode auf 1,4,2 festlegt. Die vollen Halbierungsketten ergeben positive Tiefen. L1 liefert D x₀=B>0. Also D>0, D∣B und B>D.

**Aus einem Wort.** L3 konstruiert eine echte positive U-Rückkehr mit x₀=B/D>1. Keine Zwischenstelle kann eins sein, weil U(1)=1 und die Bahn wieder x₀ erreicht. Jede Kante wird zu einem ungeraden C-Schritt und genau aᵢ Halbierungen expandiert. Damit ist die C-Periode zusätzlich. Das betrifft auch ein mögliches Erreichen von eins in einer Halbierungskette, denn dann wäre deren ungerades Ende eins.

Wähle die kleinste positive Rückkehrzeit j. Eine Wiederholung an Indizes i<i′<j würde nach weiteren j−i′ Schritten eine kürzere positive Rückkehr ergeben. Die ersten j Werte sind also verschieden. Division von k durch j mit Rest zeigt j∣k. Auch die Tiefen wiederholen sich, weil sie eindeutig von den Zuständen abhängen. Ein U-Fixpunkt >1 ist durch (2^a−3)x=1 unmöglich. Somit j≥2. Rotation an den kleinsten ungeraden Wert erhält alle Bedingungen. Ein gerader Wert kann wegen seines kleineren Nachfolgers kein Minimum sein.

Im Projekt verlangt Word bereits k>1. Grain.Tape enthält auch Länge eins. Jedes endliche Wort hat durch periodisches Lesen eine solche Darstellung. Grain.T1 gibt eine Existenzäquivalenz mit einem primitiven Word und Nonempty (Cycle w). Die Hinrichtung verwendet R39.wordIff und die kleinste Rückkehr. Die umgekehrte Richtung benutzt Cycle.loop, canonical und closure. R39.target und Grain.T2 schließen die Brücke zu C. Das formale T1 behauptet keine Injektivität einer wiederholten Eingabeliste.
