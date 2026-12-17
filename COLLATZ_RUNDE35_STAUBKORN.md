# Die positive Abweichung und das Rückkehrziel

Für x positiv gilt $D_1=x-1,\ D_2=(1-1/x)/4,\ D_3=(1-1/x)/3=4D_2/3$. Der dritte Ausdruck ist genau $1/3-1/(3x)$. Alle verschwinden bei 1. Für x größer eins sind alle strikt positiv und streng wachsend als Funktionen von x. Entlang der Bahn wechseln die Beträge mit Anstieg und Abstieg. Bei $11,17,13$ sind die absoluten Werte 10,16,12. Beim Start 7 flankieren die Rohwerte 22 und 34 das feste Ziel 28, obwohl beide lokalen Verluste positiv sind.

## Exakte Summe

Setze $z_i=2^{S_i}x_i/4^i$. Dann
$$z_i-z_{i+1}=2^{S_i}(x_i-1)/4^{i+1},\qquad
N-z_k=\sum_{i<k}2^{S_i}(x_i-1)/4^{i+1}.$$
In ganzen Zahlen folgt
$$4^kN=2^A x_k+\sum_{i<k}4^{k-1-i}2^{S_i}(x_i-1).$$
Die [Lean-Beweise](formal/lean/CollatzFormal/Capacity.lean) dust und dustSum leiten das aus Cycle.step und Cycle.large her. Alle nichtnegativen Gewichte mit mindestens einem positiven Faktor erhalten die strikte Positivität bei $x_i>1$. Die gezeigten Gewichte bewahren Präfixbudgets. Eine zyklische Summe ohne Positionsgewichte verliert die Reihenfolge. Die exakten Formeln in [Runde 26](COLLATZ_PLUS_EINS_AKKUMULATION_RUNDE_26.md) enthalten bereits diese Skalierung.

Bei Rückkehr wäre die Summe $(4^k-2^A)N$. Dies verlangt $A<2k$, verträglich mit $k\log_2 3<A$ und $2k-A=n_1-\sum_{a\ge3}(a-2)n_a$. Der unskalierte Fehler ist
$$2^A(x_k-N)=(4^k-2^A)N-\sum_{i<k}4^{k-1-i}2^{S_i}(x_i-1).$$
Zwei positive Größen können gleich sein. Einsetzen aller exakten Zustände entspricht der vollständigen affinen Rückkehrgleichung. Im Fehlermodell steht im gewichteten Verlust $x_i-1-e_i$. Seine Positivität folgt dort nicht aus $e_i\ge0$. Die Dreifachnormierung wächst mit $1+e_i$, die Vierfachnormierung fällt exakt bei $e_i<x_i-1$.

## Wiederkehrende Potentiale

Ein Potential nur des Zustands oder eines zyklisch mitgeführten endlichen Kontexts nimmt bei Rückkehr denselben Wert an. Strikter Abfall auf jeder Kante oder schwacher Abfall mit einer strikten Kante wäre ein Ausschluss. Für endlich viele erlaubte Kontextübergänge gibt es genau bei Zyklenfreiheit des gerichteten Graphen ein überall strikt fallendes ganzzahliges Potential. Hinrichtung durch Summieren, Rückrichtung durch die maximale verbleibende Weglänge. Ein Zyklus im groben Graphen kann aus unvereinbaren Einzelzeugen bestehen. Vor Verfeinerung ist er kein echter Gegenzyklus. Dasselbe Kriterium gilt für Blockkanten, wenn die Blockgrenzen einen geschlossenen Rundgang liefern. Ein Potential $b_i x_i$ mit periodischen positiven Gewichten und gefordertem striktem Fallen müsste $\prod b_i/b_{i+1}=1>\prod x_{i+1}/x_i$ erfüllen. Das setzt den entscheidenden Produktvergleich voraus.

Der bekannte Zyklus bei 1 hat $A=2k$ und Nullverlust. Die rationale Schleife $19/5,31/5,49/5$ hat $A=5,k=3$ und positive Summe $N/2$ in der z-Normierung bei exakter Rückkehr. Sie widerlegt den rein vorzeichenbasierten Schluss. Die ganzzahlige Version mit c=5 liefert das analoge Beispiel. Eine allgemeine Unvereinbarkeit der erforderlichen Normierungsänderung mit allen ganzzahligen Nebenbedingungen ist nicht bewiesen.
