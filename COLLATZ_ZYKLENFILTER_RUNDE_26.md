# Ein asymmetrisches Ausschlussintervall für enge Zyklen

## Voraussetzungen

Betrachtet wird eine hypothetische zusätzliche positive Bahn in kleinster ungerader Periode, mit Minimum $N>1$ und Maximum M der ungeraden Zustände. Am Minimum muss die Bahn wachsen, also $N\equiv3\bmod4$. Ein Vorgänger schließt $3\mid N$ aus. Sein letzter Schritt hat Tiefe mindestens 2. Die [modularen Filter](COLLATZ_MODULARE_RUECKKEHRMARKEN_RUNDE_26.md) gelten für die entsprechende Marke. Jede zyklische Rotation muss dieselbe affine Schließung mit ihrem eigenen Offset erfüllen.

## Satz [A,B,C]

Unter der **zusätzlichen Höhenannahme** $4M<9N+5$ gilt für jeden ungeraden Zustand x des Zyklus
$$
\boxed{Y=3x+1\le4N-810\quad\text{oder}\quad Y=4N\quad\text{oder}\quad Y\ge4N+4374.}
$$
Damit ist ein Rohwert im offenen Intervall $(4N-810,4N+4374)$ eindeutig der Rückkehr zur Minimalstelle zugeordnet. In einer primitiven Periode kommt er genau einmal vor. Denn [Runde 18](formal/lean/CollatzFormal/Return.lean) erzwingt unter dieser Höhenannahme am letzten Schritt Tiefe 2 (`terminalClass`), und die ungeraden Zustände sind innerhalb der Periode paarweise verschieden. Der neue Teil ist die beidseitige Lücke an **allen** Positionen.

### Rückwärts

Aus `lowOfTight`, `binaryOfLow`, `narrowMinimumClass` und `lowerSource` folgen Tiefen in $\{1,2\}$, $N\ge19963$, $N\equiv1819\bmod2592$ und $128N=81t+119$ für ein ganzes t. Setze $D=4N-Y$ und nehme $-4374<D<810$ an. Für die Vorgänger $r\to q\to p\to x$ muss gelten
$$
4x=3p+1,\qquad 2p=3q+1,\qquad 4q=3r+1.
$$
Die jeweils andere Wahl ergäbe der Reihe nach $p<N$, $q>M$, $r<N$. Konkret wäre $9p=2Y-5$, dann bei korrektem p und falschem q wäre $27q=16Y-37$, schließlich bei korrektem p und q und falschem r wäre $81r=16Y-73$. Die Intervallgrenzen und $4M<9N+5$ schließen dies durch Einsetzen aus.

Also $32x=27r+29$, daher $32D=128N-119-81r=81(t-r)$. Wegen Teilerfremdheit ist $D=81h$ mit ganzem h.

### Vorwärts

Schreibe $x\to z\to v\to s$ und verwende $N\equiv11\bmod16$.

* Bei $Y=2z$ würde Tiefe 1 ab z bereits $v>M$ liefern. Somit $4v=3z+1$ und wegen ungeradem v gilt $z\equiv1\bmod8$. Das gibt $D\equiv10\bmod16$. Falls $D\le0$, ist $z\ge2N$ und ein Wachstum ab v ergäbe $s>M$ (z ist ungerade). Es gilt dann auch $4s=3v+1$, also $16s=9z+7$, $z\equiv1\bmod32$ und $D\equiv42\bmod64$.
* Bei $Y=4z$ gilt $D\le0$ und $N\le z<N+1094$. Ein Abstieg ab z ergäbe $v<N$. Zweimaliges Wachstum würde $4s=9z+5>4M$ ergeben. Daher $8s=9z+5$, also $z\equiv11\bmod16$ und $D\equiv0\bmod64$.

### Zusammenführung

Für positives D ist $h\equiv10\bmod16$, also $D\ge810$. Für negatives D gilt $h\equiv10$ oder $0\bmod64$, denn $81^{-1}\equiv49\bmod64$. Somit $h\le-54$, also $D\le-4374$. Im offenen Intervall bleibt nur null. [Lean-Beweis](formal/lean/CollatzFormal/FourMark.lean) mit `nearBack`, `nearFront`, `nearCRT` und `Cycle.tightGap`.

**Reichweite.** Für halbierte Zwischenwerte, größere Höhenspannen oder beliebige Startzahlen ist diese Lücke hiermit nicht gezeigt. Die Randwerte sind notwendige Schranken, ihre Erreichbarkeit ist offen. Der Satz ist mit der zwingenden Rückkehr vereinbar und schließt die Zyklusklasse nicht aus.
