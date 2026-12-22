# Was der Kernel abdeckt

Lean 4.36.0, Basis 613fab393daeb9c8a4b428e9acc2e6af138e068f. Der isolierte Neuaufbau erzeugte die 103 früheren eigenen Module, die drei neuen Module und die Projektwurzel frisch. Externe Paketstände wurden gegen das Manifest geprüft und deren Buildprodukte wiederverwendet. [Build](research/round50/build.json) · [Inventar](research/round50/inventory.tsv) · [Deklarationen](research/round50/declarations.json) · [Axiome](research/round50/axioms.txt).

Die transitive Axiomkontrolle umfasst 966 öffentliche und 20 private Sätze. Erlaubt sind nur propext, Classical.choice und Quot.sound. Die genaue Verwendung ist je Deklaration protokolliert. Der [Nanoda-Export](research/round50/kernel.json) umfasst alle 29 neuen Wurzeln und deren Abhängigkeiten. Positivlauf erfolgreich, Negativkontrolle ohne propext zurückgewiesen. Das ist keine zweite Kernelprüfung jedes unbenutzten Altmoduls.

|Modul in Collatz.R50|Wurzeln und Bedeutung|
|---|---|
|[Dust50](formal/lean/CollatzFormal/Dust50.lean)|deviation und budgetStep für ganzzahlige Abweichung und Rekursion. joint, nested, mesh, bracket, thin, cycleBracket und translated für Restklassen, Einschluss und Verschiebung. strip, oddOffset, oddGap, hole, gapSlope für die Unmöglichkeit des Zwischenwerts und die lineare Differenz.|
|[Gate50](formal/lean/CollatzFormal/Gate50.lean)|expanding, rising, jump, seed, many, obstruction und switchLaw für Wachstum, echten T-Erstbesuch, Erzeugung, Folgen, bedingte Ranggrenze und Determinante.|
|[Energy50](formal/lean/CollatzFormal/Energy50.lean)|energyStep, balance, moreLoss, symmetry in natürlichen Logarithmen. exponential für U, attrition für die tiefe Kante, halvingChains für Eindeutigkeit, sufficient für die Implikation vom universellen Abstieg zur Eins auf ungeraden Starts.|

cycleBracket verlangt explizit, dass die Liste den tatsächlichen Offset enthält. obstruction setzt Monotonie auf der gewählten Kongruenzklasse voraus. sufficient beweist seine Abstiegsvoraussetzung nicht. Die Wahl der Polynome und Primpräzision, die universelle Endpunktkonstruktion, die Bewertungsfolgen aus der Determinante, die Zählargumente und die Kostenoptimierung sind Papierbeweise. Die endlichen Daten sind Python-Zertifikate. Keines dieser Ergebnisse wird als geschlossener formaler Collatz-Beweis geführt.

**Historische Grenze.** Der [Verifikationsplan](COLLATZ_RUNDE48_VERIFIKATIONSPLAN.md) bleibt nötig. Unbedingter Projektstand N≥4000000, k≥7621, E≥35 für Zusatzzyklen. E≥141 verwendet die zusätzliche Höhe 206178386 und k>20000. Bei N≥1008755705 verbleibt in der betreffenden Intervallrechnung nach E≥214 die Alternative (47468,75235) oder k≥79335 und E≥358. Das Entladen von Höhenannahme und Sonderfall für die gewünschte allgemeine Aussage ist keine Folge von Dust50. Es wurde kein weiterer historischer unbedingter Satz daraus abgeleitet.

Vorläufe mit fehlendem neuen Modul, falscher Taktiknotation und Index- beziehungsweise Binderfehlern wurden korrigiert und durch vollständige erfolgreiche Läufe ersetzt. Reproduktion über [Arbeitsanleitung](tools50/REPRODUKTION.md).
