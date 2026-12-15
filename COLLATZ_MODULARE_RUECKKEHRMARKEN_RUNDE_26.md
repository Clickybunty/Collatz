# Welche Marken kann ein ungerader Vorgänger erzeugen?

## Lokaler und vollständiger Test [A,B,C für den Bahntreffer]

Für $T=2^aN$, $a\ge2$, ist $M=(T-1)/3$ genau dann ein positiver ungerader Vorgänger, wenn $(-1)^aN\equiv1\bmod3$. Vielfache von 3 scheiden aus, Rest 1 verlangt gerades a, Rest 2 ungerades a. Dann gilt exakt $v_2(3M+1)=a$. Für $N>1$ ist $M>N$. Das zeigt lokale Zulässigkeit.

Auf der festen Bahn gilt dagegen
$$
D_{k,a}=0\iff x_k=M\iff (a_k=a\ \land\ x_{k+1}=N).
$$
Die erste Äquivalenz verwendet M als rationale Zahl. Mit dem tatsächlichen Präfix ist dies äquivalent zu $(2^{A_k+a}-3^{k+1})N=3B_k+2^{A_k}$. Für ein vorgeschlagenes Wort muss der Nenner positiv sein und den Offset teilen. Dann ist der Quotient ungerade (Offset und Nenner ungerade). Die [Präfixprüfung](COLLATZ_VORHERSAGEFORMEL_RUNDE_26.md) folgt aus der Gleichung. Für ein Minimum müssen alle Zwischenwerte mindestens N sein, für die kleinste Periode bis zur Rückkehr paarweise verschieden. Ein Rückkehrzeitpunkt kann ein Vielfaches der Periode sein.

## Gitter des Fehlers [B]

Verschiedene ungerade Zustände haben Abstand mindestens 2. Die Rohwerte liegen in $4+6\mathbb Z$, mithin $D_{k,a}\equiv T-4\bmod6$. Bei erlaubter Marke hat ein Fehlschlag Betrag mindestens 6, sonst mindestens 2. Ab $k=1$ ist $3\nmid x_k$, weil $2^{a_{k-1}}x_k\equiv1\bmod3$. Deshalb $Y_k\equiv4,16\bmod18$ und ein Treffer braucht $T\equiv4,16\bmod18$. Für $4N$ bleiben nur $N\equiv1,4\bmod9$. Auch bei $N\equiv1\bmod3$ kann damit ein direkter Treffer ausgeschlossen sein, etwa für 7.

| Tiefe b des aktuellen x | x modulo $2^{b+1}$ | Y modulo $2^{b+1}$ |
|---|---|---|
| 1 | 3 mod 4 | 2 mod 4 |
| 2 | 1 mod 8 | 4 mod 8 |
| 3 | 13 mod 16 | 8 mod 16 |
| 4 | 5 mod 32 | 16 mod 32 |

Allgemein $x\equiv(2^b-1)3^{-1}\bmod 2^{b+1}$. Bei $b\ne a$ gilt $v_2(|D|)=\min(a,b)$ durch Ausklammern. Bei $b=a$ ist $D=2^a(N-x_{k+1})$, bei Verfehlung also $|D|\ge2^{a+1}$ und zugleich $6\mid D$ falls T lokal erlaubt ist. Zusammen folgt dann $|D|\ge3\cdot2^{a+1}$. Nach weiteren j Halbierungen gilt dieselbe Rechnung mit $b-j$ für die Zweierbewertung.

## Ganze Masken [B]

Bei bekannter Vorgeschichte der Länge r, Summe S und Offset B, gilt $x_k\equiv2^{-S}B\bmod3^r$. Dies bestimmt Y modulo $3^{r+1}$. Ein Zukunftswort der Summe F fixiert x modulo $2^{F+1}$. Die beiden Filter sind teilerfremd. Zwei verschiedene Treffer in demselben Fenster von Vor- und Nachgeschichte liegen deshalb in Y mindestens $3^{r+1}2^{F+1}$ auseinander. In einem Band $|D|\le h$ gibt es höchstens $1+\lfloor2h/(3^{r+1}2^{F+1})\rfloor$ solche verschiedenen Zustände. Für einen Sonderfall erzwingen die Höhen selbst die benötigten Wörter, siehe [Zyklusfilter](COLLATZ_ZYKLENFILTER_RUNDE_26.md).
