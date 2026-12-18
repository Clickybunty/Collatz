# P3.1 · Welche Störung wird weitergetragen?

**A.** Vergleiche bei denselben Tiefen mit dem Idealpfad $y_j=4^jN/2^{A_j}$. Er braucht keine natürliche Collatz-Bahn zu sein. Für $L_j=2^{A_j}(y_j-x_j)$ gilt
$$L_0=0,\quad L_{j+1}=4L_j+2^{A_j}(x_j-1),\qquad
L_j=\sum_{i<j}4^{j-1-i}2^{A_i}(x_i-1).$$
Einsetzen von $2^{a_j}x_{j+1}=4x_j-(x_j-1)$ beweist die Rekursion. [propagated](formal/lean/CollatzFormal/Phase40.lean) beweist die geschlossene Summe in natürlichen Zahlen für jedes positive N und jedes endliche j. Der Anteil in Zustandsgrößen ist $4^{j-1-i}2^{A_i-A_j}(x_i-1)$. Jede Halbierung teilt ihn durch zwei. Das Vorzeichen bleibt erhalten.

**B.** Das Gewicht vier stammt vom Vergleichssystem. Wird ein einzelner Eingriff anschließend mit der tatsächlichen affinen Abbildung weitergeführt, so skaliert dessen Differenz dagegen mit drei pro weiterem Rohschritt. Die zweite Zerlegung
$$L_j=\sum_{i<j}3^{j-1-i}2^{A_i}(y_i-1)$$
folgt aus $4y_i-3x_i-1=3(y_i-x_i)+(y_i-1)$. Beide Beschreibungen sind exakt. Gewichte drei mit Quellen $x_i-1$ zu kombinieren würde den Einfluss des Zustands auf die Quelle unterschlagen. Bei veränderter Parität darf man die Tiefen nicht als tatsächlich unverändert behaupten.

**G.** $L_j/(4^jN)=1-Q_j$. Die verbleibende gerichtete Rückkehrdifferenz ist
$$2^{A_j}(x_j-N)=(4^j-2^{A_j})N-L_j=B_j-(2^{A_j}-3^j)N.$$
Der erste Term rechts vor Abzug von L verändert sich mit der Tiefe. Schon bei 3 → 5 → 1 wächst L von 2 auf 16, der unskalierte Idealabstand sinkt von 1 auf 1/2. Positivität relativ zum Ideal und Rückkehr zur festen Marke sind verschiedene Fragen.
