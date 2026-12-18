# Offene Beweisziele nach Runde 42

**E.** Kein allgemeiner Ausschluss von Zusatzzyklen oder injektiven Bahnen. Die präziseste im Projekt formal angeschlossene Zerlegung ist [inverseSplit](formal/lean/CollatzFormal/Synthesis42.lean). Beide folgenden Lücken müssen für diesen Weg geschlossen werden.

1. **Unendliche Wege.** Für jedes unendliche positive Tiefenwort mit $2^{A_j}\le3^j$ für alle j muss der kleinste positive ungerade binäre Vertreter seiner Präfixklasse beliebig spät nochmals strikt ansteigen. Ein schließlich stabiler Vertreter realisiert ein echtes kritisches Wort. Der frühere Zwischenschritt Cap für injektive Bahnen ist erledigt. Ein universeller Hebungssatz bleibt offen.
2. **Endliche Wörter.** Schließe eine tatsächliche primitive Minimumsrotation aus. Bei $N\ge2^{62}$ muss für jedes positive $D_j$ bis zum Periodenende $A_j=\lfloor\log_2(3^j)\rfloor+1$ gelten. Für das volle Wort bleibt $B_k=(2^{A_k}-3^k)N$ mit positiven exakten Tiefen und verschiedenen ungeraden Zuständen über eins auszuschließen. Bei kleineren Höhen genügt die externe Konvergenzverifikation oder ein eigener formaler Ausschluss, falls man eine rein formale Gesamtbeweiskette verlangt.

## Direkter gemeinsamer Angriff

Für jedes ungerade n über eins ohne bisherigen Abstieg suche einen Index i und ein **variabel langes** Wort w mit
$$0<2^{S(w)}U^i(n)-B_w<3^{|w|}n,\qquad
3^{|w|}\mid 2^{S(w)}U^i(n)-B_w.$$
[certificate](formal/lean/CollatzFormal/Synthesis42.lean) zusammen mit joinIff macht diese Form zum genauen gemeinsamen Ziel, falls der direkte Abstieg über das leere Wort zugelassen ist. Das ist keine unabhängige Hilfsannahme.

**Präziser nächster Versuch.** Setze $u=v_2(n+1)-1$, $r=v_3(n)$. Auf den ersten u Schritten sind nur Einmündungen mit $b>i+r$ möglich. Prüfe deshalb zuerst die erste Stelle **nach** dem maximalen Einserlauf sowie die erste nicht durch r gesperrte Umweglänge. Für einen festen Endwert fasse inverse Wörter nach verbleibender Dreierteilbarkeit und Höhe zusammen. Liefere für einen Treffer immer den tatsächlichen kleineren Start. Eine strikte Verkleinerung außerhalb einer gewählten Progression hilft nur mit globaler Induktion. Miss den Gewinn getrennt an Starts mit r=0, mit großem r und mit gleichzeitig großem u.

Eine sauber widerlegbare Zwischenfrage ist, ob eine absolute Konstante C genügt, damit jedes ungerade n über eins einen Zeugen mit $i\le u+C$ und $b\le i+r+C$ besitzt. Das ist eine offene, stärkere Hypothese. Die bewiesene Sperre zeigt, warum konstante Fenster ohne die Parameter scheitern. Sie liefert keine Evidenz für diese konkrete obere Grenze. Zuerst nach Gegenfamilien mit mehreren aufeinanderfolgenden langen Einserläufen suchen. Unabhängig davon sollte die gemeinsame Schalenbelegung formalisiert und mit dem verbleibenden Wortnenner gekoppelt werden.
