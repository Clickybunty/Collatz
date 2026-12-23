# S02 · Genau ein Summand ändert sich

Ersetze (a,b) durch (b,a) an i,i+1 mit 0≤i≤k−2. Nur Sᵢ₊₁ wechselt von Sᵢ+a nach Sᵢ+b. Neu minus alt ist 3^(k−2−i)2^Sᵢ(2^b−2^a). Bei b>a ist es positiv. Bei a=b liefert null keine Schranke. Über der Naht müssen beide Wörter zuerst gleich ummarkiert werden. Der Zahlenwert der Differenz hängt von dieser Wahl ab.

Bei rotationsgleichen Wörtern teilt g beide Summen, also auch C(2^|a−b|−1). Allgemeiner genügt ein gemeinsamer Divisor beider Zähler, der zu sechs teilerfremd ist. Bei Abstand eins oder zwei bleibt eins. Größere ungerade Abstände liefern eine Zahl >1 ohne Dreierfaktor. Bei geradem Abstand 2t sind 2^t−1 und 2^t+1 teilerfremd, für t>1 können nicht beide Dreierpotenzen sein. Damit sind die beiden kleinen Abstände genau die mit universell leerem Restfaktor. Auch ggT(D,C(...))<D genügt.

D=1 würde für A≥3 modulo acht 3^k≡7 erfordern. Möglich sind nur 1,3. Für A≤2 bleibt (k,A)=(1,2). Folglich gilt im echten Tauschfall mit D>0 stets D>1 und bei g=1 auch q=D. More.swap prüft die algebraische Ausklammerung.
