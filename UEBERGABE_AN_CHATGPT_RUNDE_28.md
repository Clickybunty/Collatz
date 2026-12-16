# Übergabe an ChatGPT · Forschungsrunde 28

**Entscheidung.** A, B und C sind unter den genannten Voraussetzungen gesichert. Für B entfällt die Grenze von zwei Blocklängen. E08 verlangt mindestens zwei Längen. Die universelle Rückkehrsperre ist offen.

[Abschluss und Git-Nachweis](COLLATZ_RUNDE28_ABSCHLUSS.md) · [Prüfbericht](COLLATZ_RUNDE28_LEAN_PRUEFUNG.md) · [Rückkopplungen](COLLATZ_RUNDE28_RUECKKOPPLUNGEN.md)

## Stärkster Ausschluss mit Beweis

Sei eine hypothetische zusätzliche primitive Periode in Blöcke gleicher positiver Tiefensumme H zerlegt, alle mit $3^l<P=2^H$. Dann kann **kein einziges Blockwort zweimal vorkommen**.

Für Länge l und Summe H bezeichne T die Gesamtsumme der Offsets, V die Zahl aller Kompositionen von H mit mindestens l Teilen. Für $R=T+2^H V$ gilt $R_{l+1,H+1}=R_{l+1,H}+3R_{l,H}$. Denn die letzte Tiefe lässt sich erhöhen, ohne den Offset zu ändern, oder eine 1 wird angehängt mit neuem Offset $3B+2^H$. Der Zusatz aus den Wörtern der Länge l ist $2^H(V_{l,H}-V_{l+1,H})$. Mit $R_{1,H}=1+2^{2H-1}$ und den leeren Klassen bei $l>H$ folgt $T\le3P^2/4$.

Schreibe $PX'=QX+B$ für die Randwerte mit $Q=3^l$. Verschiedene Starts desselben Blocks unterscheiden sich um mindestens $2P$, da die ungeraden Ziele gerade Differenz haben und Q ungerade ist. Beginne beim kleinsten Randwert L. Vor dem ersten Erreichen von $L+2P$ dürfen sich die zuvor gestarteten Wörter also nicht wiederholen. Durch Anhängen jeder Tiefe erhält sich $2B<PQ$, denn $2B'=6B+2P<3PQ+2P\le6PQ\le P'Q'$. Für kürzere als die längsten Blöcke gilt $3Q<P$, somit $X'<X/3+P/6\le\max(X,P/4)$. Alle längsten Blöcke zusammen tragen vor dem ersten Erreichen einschließlich des dorthin führenden Schritts höchstens $T/P\le3P/4$ an positiven Änderungen bei. Die erreichte Höhe ist höchstens $L+P/4+3P/4=L+P$. Widerspruch. [P1 einschließlich der unendlichen gemischten Familie](COLLATZ_RUNDE28_P1_BLOCKMUSTER.md)

## Was unabhängig von der Blockzerlegung bleibt

[cycleTwo und der E08-Beweis](COLLATZ_RUNDE28_P2_E08.md) schließen den einzigen positiven Beitrag zum gewichteten Extremvergleich aus. Bei Vorsprung 2 ist sein Gewicht höchstens die Hälfte. Ab Vorsprung 3 erzwingt der erste Treffer $M^2\ge8N^2$, was der unteren Restsumme widerspricht. [P3](COLLATZ_RUNDE28_P3_TEILBARKEIT.md) kontrolliert den nach einer Abstandskürzung verbleibenden Nenner. [P4](COLLATZ_RUNDE28_P4_HOEHENVERTEILUNG.md) kombiniert die logarithmischen Höhen mit den Klassen 7 und 11 modulo 12 unterhalb $(4N-1)/3$.

## Nächste überprüfbare Frage

Für Wörter ohne erzwungene Wiederholung ist der Fall $|J|=2$ der nächste präzise Angriffspunkt. Behalte in der exakten Differenzsumme alle Verluste an den Indizes mit $d_j\le0$. Prüfe zunächst die Teilklasse mit beiden Vorsprüngen genau 2. Dann steht rechts nur die halbe Summe zweier Maximumsterme. Die beiden zugehörigen Zustände sind verschieden. Ihre Untergrenzen aus P4 und die Lage des ersten Treffers können gemeinsam eingesetzt werden. Ein Widerspruch für diese Klasse ist **nicht** bewiesen. Das rationale Modell 113 warnt vor einem Schluss ohne ganzzahlige Extremvoraussetzungen.

Der Blockbeweis alleine deckt weder alle teilerfremden Längen und Summen noch alle zerlegbaren Wörter ab. Es wäre zirkulär, das Vorhandensein einer günstigen Wiederholung aus dem gewünschten Ausschluss abzuleiten.
