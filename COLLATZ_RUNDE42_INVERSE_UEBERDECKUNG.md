# P0 · Inverse Erzeugung und vollständige Vermutung

**A · [Inverse42](formal/lean/CollatzFormal/Inverse42.lean).** T ist die klassische Abbildung (im Code C), S der Kurzschritt mit $(3x+1)/2$ auf ungeraden Quellen und U die vollständige ungerade Beschleunigung. Die Buchstaben S a j im Lean-Bestand bedeuten eine Tiefensumme. Der Kurzschritt heißt dort short. Eine U-Kante mit Tiefe a dauert $a+1$ T- oder a S-Schritte.

Die rekursive Aussage stage j x definiert genau die Mitgliedschaft in
$$R_0=\{1\},\quad R_{j+1}=R_j\cup\{2y:y\in R_j\}\cup\{(y-1)/3:y\in R_j,\ y\equiv4\pmod6\}.$$
Die beiden Vorgängertypen sind vollständig. Ein ungerades x liefert $3x+1\equiv4\bmod6$, die Umkehrung ergibt einen positiven ungeraden Quotienten. Auf geraden x ist die Umkehrung Verdopplung.

**level** beweist durch Induktion $x\in R_j\iff\exists i\le j:T^i(x)=1$. Die Vereinigung R ist daher durch reach gleich reachesOne. **cover** zeigt $(\forall x,\ R(x)\leftrightarrow x>0)\leftrightarrow\mathrm{full}$. Auch 0 ist behandelt, weil seine Bahn 0 bleibt. Jede Stufe ist endlich, alle ihre Werte liegen höchstens bei $2^j$ und $2^j$ wird erreicht. Der geforderte Quantor lautet für jedes positive x ein endliches j. Eine gemeinsame endliche Schranke ist ausgeschlossen.

## Was zur vollständigen Lösung fehlt

[Synthesis42](formal/lean/CollatzFormal/Synthesis42.lean) beweist inverseSplit ohne Zusatzannahme zur Korrektursumme

$$R=\mathbb N_{>0}\iff
\mathrm{R39.WordGoal}\ \land\
(\forall s:\mathrm{Schedule},\ s.\mathrm{Light}\Rightarrow s.\mathrm{Jumps}).$$

Die erste Bedingung verbietet primitive positive Zusatzzyklen. Light bedeutet $2^{A_j}\le3^j$ für jedes Präfix eines unendlichen positiven Tiefenworts. Jumps verlangt beliebig späte strikte Erhöhungen der kanonischen Vertreter aus [Lifts](formal/lean/CollatzFormal/Lifts.lean). Gäbe es eine injektive U-Bahn, so hätte sie dank der bewiesenen Korrekturgrenze einen Anfang eines Schwanzes mit Light und stabiler Realisierung. Umgekehrt erzeugt ein stabiles Light-Wort eine injektive Bahn. Dies schließt die formale Voraussetzung aus [Runde 23](COLLATZ_ZWEIADISCHE_REALISIERBARKEIT_RUNDE_23.md).

Für den Übergang von den beiden Ausschlüssen zur Überdeckung gilt für jedes ungerade n entweder Injektivität oder eine Wiederholung. Im zweiten Fall ist das wiederholte Glied wegen R39.OddGoal gleich eins. Gerade Starts folgen durch Halbieren. Die umgekehrte Richtung benutzt, dass 1 unter U fix ist. Diese logische Zerlegung entscheidet keinen der beiden offenen Konjunkte. Eine zweite, äquivalente Zielform steht im [Einmündungsbericht](COLLATZ_RUNDE42_EINMUENDUNGSLEMMA.md).
