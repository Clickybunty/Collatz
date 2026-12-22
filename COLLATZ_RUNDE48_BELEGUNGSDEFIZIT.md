# P2 · Exakte Bedeutung von 665r

**Lean und Nanoda für die Schlussregel.** [Occupy48](formal/lean/CollatzFormal/Occupy48.lean) beweist sie für jede Fensterlänge $b\le k$. Verwende die [Definitionen P1](COLLATZ_RUNDE48_GEMEINSAME_BELEGUNG.md). Für Fensterstart s sei $V_s=\{0\le i<b:s+i\in V\}$, wobei die Mitgliedschaft rechts periodisch gelesen wird. Für eine endliche nichtleere Tiefenmenge J und lokal vollständige Niedriglisten setze
$$d_s=\max_{I\subseteq V_s,\ d\in J}\left(|I|-\left|\bigcup_{i\in I}U^d(B_{s+i})\right|\right)_+.$$
Auch jede kleinere zertifizierte nichtnegative Zahl genügt. Die leere Teilmenge liefert null. Bei nicht festgelegten Typen sichere die Zahl für alle Zweige, etwa durch Minimierung.

Die echten Treffer in I bilden sich injektiv in diese Vereinigung ab, da die gemeinsame Verschiebung die Indizes permutiert. Somit $d_s\le\sum_{j=0}^{b-1}1_{V\setminus M}(s+j)$. Summiere über alle k Fenster. Jede erhöhte Position erscheint genau b-mal, auch über die Naht. Folglich
$$br\ge\sum_s d_s.$$
Die Lean-Fassung benutzt einen Zeugen je s statt eines Maximierungsalgorithmus. Das Maximum besitzt einen solchen Zeugen. Sie verlangt keine Annahme eines bereits positiven Defizits. Für b=665 reicht die bereits aus R47 verfügbare Länge über 665. Bei b>k müsste man vor dem Hall-Test doppelte Positionen zusammenfassen. Die Summenidentität mit Vielfachheiten gilt weiterhin.

Ein positives Fenster erzwingt $r\ge1$. Durchgehend $d_s\ge1$ ergäbe $r\ge\lceil k/665\rceil$, bei $k\ge79335$ mindestens 120. Letztere k-Grenze beruht auf der kombinierten Beweiskette. Bei $\sum d_s\ge\eta k-C$ gilt $r\ge(\eta k-C)/665$. Eine allgemeine positive Dichte bleibt **offen**.

## Überlappungen und scharfe Abrechnung

Für beliebige zertifizierte Fenster oder Teilmengen $I_j$ mit Bedarf $D_j$ löse $\min\sum_{i\in V}e_i$ unter $e_i\in\{0,1\}$ und $\sum_{i\in I_j}e_i\ge D_j$. Das ist die exakte Mindestlast der genannten Ungleichungen. Für rationale $w_j\ge0$ mit $\sum_{j:i\in I_j}w_j\le1$ gilt $r\ge\lceil\sum_j w_jD_j\rceil$. Das folgt durch Vertauschen der Summen. Disjunkte Fenster dürfen mit Gewicht eins eingehen. Bei 665 gleich langen Fenstern pro Position genügt 1/665. Bei mehreren Tiefen, Fensterlängen und Varianten nie getrennte Ergebnisse ungeprüft addieren. Die Berücksichtigung der tatsächlichen Teilmenge I statt des Gesamtfensters kann strenger sein.

**Einwand mit Konsequenz.** Für offene Listen mit Boden sind $d\le20$ exakt so stark wie d=0. Bei d=21 kommen nach [P4](COLLATZ_RUNDE48_MEHRSTUFIGE_NACHFOLGER.md) genau drei Präfixpaare für eine Verschmelzung in Betracht. Jedes disjunkte Kollisionspaar von verschiedenen gewählten Starts nimmt einen Pfad mit erhöhtem Treffer bei +17 in Anspruch. Dieser kann außerhalb des Fensters liegen. Sein Preis darf nur bei tatsächlicher Wahl, nicht für verworfene Kandidaten gebucht werden. Im Zweig r=0 ist sogar d=21 redundant. Die [lokale Gegenfamilie](COLLATZ_RUNDE48_LOKALE_GRENZE.md) lässt alle Fenster einer festen Lockerung zugleich defizitfrei. Kein für alle echten Kandidaten defizitäres Fenster wurde gefunden. Der bewiesene absolute Stand bleibt $r\ge0$.
