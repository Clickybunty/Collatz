# Runde 28 · P3 · Welcher Teil des Nenners bleibt sichtbar?

## Kürzung und Bewertungen · MATHEMATISCH BEWIESEN

Es gelten die [P1-Konventionen](COLLATZ_RUNDE28_P1_BLOCKMUSTER.md). Abspalten der ersten Tiefe liefert für die Rotationszähler $2^{a_i}B_{i+1}^\circ=3B_i^\circ+G$. Der erste Summand in B ist ungerade, der letzte eine Einheit modulo 3. Auch G ist teilerfremd zu 6. Für jede Primzahlpotenz $p^e\Vert G$ gilt
$$
B_{i+1}^\circ\equiv3\cdot2^{-a_i}B_i^\circ\pmod{p^e}.
$$
Somit ist $s_p=\min(e,v_p(B_i^\circ))$ konstant, $g=\prod_{p\mid G}p^{s_p}$ und $q=\prod_{p\mid G}p^{e-s_p}$. Nur die abgeschnittenen Bewertungen sind hier festgelegt. Ist $s_p<e$, hat jeder gekürzte Zähler Bewertung null bei p. Ist $s_p=e$, verschwindet p aus dem Nenner, zusätzliche Zählerfaktoren bleiben möglich. Die ganzzahlige Schließung verlangt $s_p=e$ für alle p. Das ist der bekannte [G03-Test](formal/lean/CollatzFormal/IntegerClosure.lean).

Bei 113 sind $A=5,G=5$ und die Rotationszähler $19,31,49=7^2$. Modulo 5 wandert der Rest $4,1,4,4$ über die drei Schritte. Der gemeinsame Nenner 5 bleibt erhalten. Die exakten Tiefen und der positive Verlust trennen diesen Fall nicht vom ganzzahligen Modell. Die diskrete Einheit für Abstände ungerader Zähler ist 2, für die Werte hier zunächst $2/5$.

## P3 → P1 · Abstand gleicher Blöcke

**LEAN-VERIFIZIERT** ist der Teilbarkeitsschritt segmentDiv in [OffsetMass](formal/lean/CollatzFormal/OffsetMass.lean). Zwei verschiedene Zähler $X<Y$ starten denselben Block mit Summe H. Gehe zyklisch von X bis Y in s ungeraden Schritten mit Summe L. Setze $P=2^H$, $R=2^L$, $S=3^s$ und
$$
F_{XY}=\gcd(q,|R-S|).
$$
Der Verbindungsabschnitt hat $RY=SX+qB_{\rm seg}$. Modulo F sind R und S gleich und invertierbar. Also $F\mid Y-X$. Aus dem gemeinsamen Block folgt $2P\mid Y-X$, wobei F ungerade ist. Daher
$$
2P F_{XY}\mid Y-X.
$$
Die Modulusrechnung ist mit [R02 im Katalog](COLLATZ_BEDINGUNGSKATALOG.md) verwandt. Dort bestimmt sie den Nenner einer Differenz. Hier wird sie in die Überschreitungsgrenze eingesetzt.

**BEDINGT BEWIESEN.** Bei mindestens einer Wiederholung sei $F_*$ der kleinste Zahlenwert aller $F_{XY}$ für gleiche Blöcke. Der erste Durchgang von der kleinsten Grenze bis zur Höhe $L_{\min}+2PF_*$ hat wieder nur verschiedene Blockstarts im Sinne der Worttypen vor dem Durchgang. Für gemeinsame Summe und ausschließlich kontrahierende Blöcke ergibt [C](COLLATZ_RUNDE28_P1_BLOCKMUSTER.md) jetzt
$$
\max_{X,Y}\frac q{F_{XY}}=\frac q{F_*}>\frac{2P^2}{\sum_{w\in\mathcal D} B(w)}.
$$
Die Wahl des Minimums ist wesentlich. Ein einziger großer Faktor eines Paares gilt nicht notwendig für die übrigen. Unabhängig von der Anzahl der Längen gilt sogar $q/F_*>2$. Denn für kürzere Blöcke gilt $X_{i+1}<X_i/3+qP/6\le\max(X_i,qP/4)$, für längste kostet jeder Anstieg höchstens $q b_i/P$ und die Gesamtmasse ist höchstens $3P^2/4$. Das gibt beim ersten Durchgang höchstens $qP$ Zuwachs, also zunächst $q/F_*\ge2$. Da der Quotient ein ungerader Teiler von q und teilerfremd zu 3 ist, ist er mindestens 5.

**Arithmetische Folge.** Bei gleicher Länge l seien $Q=3^l$, m die Blockzahl und t ein gemeinsamer positiver Teiler von m und aller zyklischen Blockabstände gleicher Typen. Dann ist $D_t=P^t-Q^t$ ein Teiler von G und aller betreffenden $|R-S|$ durch Faktorisierung der Potenzdifferenz. Daher
$$
\frac{q}{\gcd(q,D_t)}\ge5.
$$
Für mindestens eine Primzahl gilt $v_p(G)-s_p>v_p(D_t)$. Der fehlende Anteil sitzt also außerhalb der in $D_t$ verfügbaren Vielfachheiten. Es muss keine neue Primzahl sein. Anders als bei G03 lässt sich diese Bedingung allein aus der Wiederholungsstruktur erzwingen. In der Rückrichtung verbietet bereits $q\mid D_t$ solche Wiederholungen, auch für manche nichtganzzahligen Nenner.

**NUMERISCH GEPRÜFT.** Für das primitive Wort 113·122·113·131 aus P1 sind $G=517135=5\cdot59\cdot1753$, $B=2451641$, $g=1$. Hier $P=32,Q=27,t=2,D_t=295$ und $q/F_*=1753$. Die drei Blockoffsets sind 19,23,31. Die rechte Seite der verschärften C-Grenze ist $2048/73$. Die kürzere Rechnung mit nur G und den Blockabständen verlangt bereits einen fehlenden Anteil außerhalb von 295. Sie bestimmt nicht den ganzen Nenner.

## Rückwirkung auf P2 und Grenze

**BEDINGT BEWIESEN.** Für beliebige Zustandsabstände gilt dieselbe Modulusrechnung ohne den gemeinsamen Block mit $2F_{XY}$ als Teiler der Zählerdifferenz. Falls bei einer ausgewählten Gruppe von h Zuständen jeder solche F mindestens d ist, liegen ihre rationalen Werte sortiert mindestens bei $N+2sd/q$. Damit gilt die E08-Produktabschätzung mit diesen Werten, sofern im rationalen Modell $M>2N$ bezeugt ist. J06 wird dort nicht vorausgesetzt. Für $q=1$ ist stets $d=1$ als bestmöglicher solcher gemeinsamer Faktor, sodass diese Rückkehr keinen zusätzlichen ganzzahligen Abstand liefert. Die Blockverschärfung in P1 verwendet dagegen den weiteren Faktor P.

**OFFEN.** Eine Primzahl mit Fehlbewertung für jedes primitive Wort ohne wiederholte kontrahierende Blöcke ist damit nicht gefunden. Ein einziger ganzzahliger Randwert würde wegen des gemeinsamen gekürzten Nenners bereits alle Werte ganzzahlig machen.
