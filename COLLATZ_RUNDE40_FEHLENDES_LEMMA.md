# Das fehlende Lemma · Ein Bild ohne gemeinsamen Restvertreter

**E.** Betrachte alle $k\ge131$, alle positiven primitiven Tiefenwörter der Länge k, alle ungeraden dreierfreien $N\ge7000$ mit $10\,\mathrm{bitlength}(N)<k$ sowie die [Produktklammer und exakten V2-Anker](COLLATZ_RUNDE38_STRATEGIEVORSCHLAG.md). Für jede injektive Wahl $x_i\in X_i$ auf $0\le i<k$ mit $x_0=N$ setze $b=\lceil7k/10\rceil$, $M=bk$. Zu zeigen bleibt

$$\exists i<k\ \exists p\le M\text{ ungerade prim}\quad
\forall j<k:\quad U(x_i)\not\equiv x_j\pmod{p^{\lfloor\log_p M\rfloor}}.$$

Die Stelle und die Primzahl dürfen von der **ganzen** Wahl abhängen. Die bisherige Rechnung beweist, dass eine solche Primzahl existiert, sobald ein Bild außerhalb der Menge liegt. Sie beweist nicht, dass es immer ein solches Bild gibt.

**B/G · Reichweite.** Fehlt der Zeuge, ergibt [supportCycle mit der Höhenrechnung](COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md) mindestens einen zusätzlichen positiven Zyklus. Ein wirklicher Zusatzzyklus liefert umgekehrt eine Gegenwahl in seiner Minimumsrotation, da jeder Bildwert vorkommt. Damit ist das Lemma genau äquivalent zum Ausschluss. Weder additive Bilanz noch H2-Preise oder die vermutete Aufenthaltszeit werden benötigt. Kein Anspruch auf syntaktische Minimalität.

**Alternative G.** Für jedes primitive positive Wort der Länge k>1 mit $D=2^{A_k}-3^k>0$ muss $D\nmid B_k$ gelten, wobei $B_0=0$ und $B_{i+1}=3B_i+2^{A_i}$. Über [wordRealization](formal/lean/CollatzFormal/ModelCheck.lean) und [target](formal/lean/CollatzFormal/Bridge39.lean) entspricht dies ClassicalGoal. Die scheinbar schwächere Forderung $|B_k-DN|>0$ auf allen exakten Rückkehrversuchen enthält schon die offene Nichtnullheit.

## Runde 41

Nutze zuerst die [gekürzten Multimengen](COLLATZ_RUNDE40_EIGENE_ANSATZE.md). Lösche sämtliche durch die Anker oder durch eindeutige Folgebilder erzwungenen Paare. Für die verbleibenden r Plätze führe eine gemeinsame injektive Zuordnung und die Defizite pro Restklasse. Untersuche als konkretes Zwischenziel, wann jede bis auf zwei Kanten geschlossene Wahl durch die zulässigen Tiefen eindeutig geordnet wird. Bei zwei offenen Kanten lässt die Multimengengleichheit höchstens Identität oder Vertauschung der Ziele zu. Die Vertauschung schneidet die Kreisordnung in zwei geschlossene Teilbahnen. Damit lässt sie sich bei minimaler hypothetischer Periodenlänge ausschließen. Der offene Schritt ist eine von k unabhängige Reduktion der Zahl unbestimmter Kanten oder eine wirksame Schranke für die Zahl möglicher Umordnungen. Eine korrekte Ordnung allein wäre weiterhin kein Widerspruch.
