# S03 · Was die Grenze 5D leistet

Sei L=ΣλᵢBᵢ mit ganzzahligen λ, ohne Bedingung an ihre Summe. Für L≠0 sei H=C(|L|), wobei C alle Faktoren 2 und 3 entfernt. Für L=0 setzen wir C(0)=0, ohne v₂(0) oder v₃(0) auszuwerten.

Gilt D|B, so gilt D|Bᵢ für alle i, daher D|L und D|H. Da H positiv und teilerfremd zu sechs ist, ist H=mD mit einem positiven ganzzahligen m, das selbst teilerfremd zu sechs ist. Das kleinste solche m nach eins ist fünf. Somit

    0<H<5D und H≠D   ⇒   D∤B   ⇒   B mod D ≥1.

Dies beweist A1 und durch Einschränkung A2. Die nächsten Multiplikatoren sind sieben und elf, also gelten auch A3 und A4. In Lean beweisen inheritD, inheritCore, multiplier, gaps und five diese Kette. finish liefert Rest, q≥5 und Unbewohntheit von Cycle für k>1.

Das Kriterium ist als Größenfilter echt umfassender als H<D. Bei (17,27) entscheidet es 428 weitere Klassen mit Paaren. Es ist kein stärkerer Test als die direkte Nichtteilbarkeit. Die Ungleichung H≠D benötigt eine Begründung, etwa ein strikt oberhalb D gelegenes Intervall. Bei bloßer Obergrenze H<5D bleibt die Gleichheitsmöglichkeit.
