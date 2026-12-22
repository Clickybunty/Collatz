# V01-04 · Primärquelle und tatsächliche Abhängigkeit

Khayyam Wakil, [Basic.lean am Commit 2ef8e6d](https://github.com/iamkhayyam/the-collatz-conjecture/blob/2ef8e6d495043274e052cb05bb2608dc5d5ef003/LeanProofs/Basic.lean#L207). Die lesende Abfrage des aktuellen Standardzweigs lieferte denselben Commit vom 03.04.2026 und identische Dateibytes. SHA-256 und Fundstellen in remote.json. Das erlaubt keine Aussage über andere Branches oder spätere unveröffentlichte Arbeiten.

Die Definition in Zeilen 207–208 ist eine Funktion ℕ→ℕ. Sie halbiert bei geradem Argument und verwendet sonst 3n+1 ohne vorgezogene Halbierung. Der Typ von no_nontrivial_cycles in Zeilen 255–256 lautet in mathematischer Notation vollständig

    ∀ n : ℕ, n>2 → ∀ K : ℕ, K>0 → collatz^[K] n ≠ n.

Weder Ungeradheit noch Minimalität noch Ausschluss der 4 werden verlangt. Für n=4, K=3 gelten beide Ungleichungen und die drei Auswertungen ergeben 2,1,4. Damit ist der Typ falsch. Das Einfügen einer Ausnahme für die bekannte volle Periode ergäbe ein offenes Ausschlussziel. Der vorhandene Code ist eine Theoremdeklaration mit explizitem Platzhalter in Zeile 257. Er ist keine als eigenes Axiom geschriebene Annahme. Der R32-Nachlauf research/round32/external-audit.txt:1–6 protokolliert für diesen Namen allein sorryAx. Revision.knownFour in V01 nutzt keine Axiome. Ein erneuter Import fremder Beweislücken erfolgte nicht.

**Folgen.** Die weiteren Vorkommen in Zeilen 275 und 279 stehen im Kommentar zur Konvergenz. Dort wird eine geplante Argumentation über Beschränktheit und den kleinen Zyklus erläutert. Die im Kommentar genannte Menge {1,2} gehört zur verkürzten Abbildung. Für die definierte volle Regel gehört 4 hinzu. Der Konvergenzsatz selbst hat einen eigenen Platzhalter und laut R32 ebenfalls nur sorryAx. Die drei offenen Deklarationen sind daher nicht als formal geschlossene Abhängigkeitskette zu behandeln. Die beiden früher erfolgreich geprüften Hilfssätze E_empty und three_pow_ne_two_pow werden durch das Gegenbeispiel nicht widerlegt. Die Kritik betrifft exakt diesen Geltungsbereich. Kein Versagen des Lean-Kernels und keine allgemeine Bewertung des Autors.
