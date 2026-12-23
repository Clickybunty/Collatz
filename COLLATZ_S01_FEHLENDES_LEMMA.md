# Von festen Blöcken zu freien Wörtern

## Erweiterung auf ungleich lange Blöcke

Zerlege eine primitive positive rationale Periode in mindestens zwei Blöcke Wⱼ mit sⱼ=2^Aⱼ>rⱼ=3^lⱼ. Schreibe ihren eigenen affinen Fixpunkt als fⱼ=cⱼ/bⱼ in kleinsten positiven ganzen Zahlen und R=max fⱼ−min fⱼ. An jeder Blockgrenze ist der nächste Zustand eine echte konvexe Kombination von aktuellem Zustand und fⱼ mit Gewichten rⱼ/sⱼ und 1−rⱼ/sⱼ. Minimum und Maximum unter den Grenzwerten liegen deshalb im Intervall der fⱼ.

Sei p/q der tatsächliche Zustand unmittelbar vor Wⱼ, p′/q derjenige danach. Dann

    sⱼ (bⱼp′−qcⱼ) = rⱼ (bⱼp−qcⱼ).

Beide Klammern sind gerade. Die zweite ist ungleich null, denn andernfalls läge eine kürzere Rückkehr an derselben Stelle vor. Damit 2sⱼ∣bⱼp−qcⱼ. Bei h gleichen Blöcken hintereinander sogar 2sⱼ^h. Es folgt

    q bⱼ R ≥ 2sⱼ^h.

Die lokale Kongruenz im ganzzahligen Fall entspricht dem Argument in [Lemma 7.2](https://rstation.ai/problems/collatz/papers/259/v1). Hier wird der freie gemeinsame Nenner beibehalten. Die Hülle gilt für beliebig viele kontrahierende Stücke. Bei gleicher Blockgröße ist bⱼ≤s−r und R=(H−L)/(s−r). Damit ergibt sich S01-B nochmals unabhängig. Die Erweiterung erfasst auch X^mY mit X=(1,1,3), Y=(2). Dann R=14/5, b_X=5, q≥32^m/7. Die einzige Zwei macht das Wort primitiv, ggT(3m+1,5m+2)=1 wegen 3(5m+2)−5(3m+1)=1. Dies ist ein Beispiel außerhalb der Gleichzerlegung.

## Wo das Verfahren endet

Bei A=⌈k log₂3⌉ ist kein Schnitt in mindestens zwei kontrahierende Stücke möglich, wenn alle kürzeren Überschüsse die Gesamtdifferenz A−k log₂3 übersteigen. Das gilt insbesondere an strikten Rekordtiefen der positiven oberen Approximationsfehler. Bereits (1,1,3) hat keine derartige Zerlegung. Ein allgemeines Überdeckungslemma nur mit solchen Schnitten wäre falsch.

Ein für dieses Verfahren hinreichendes, noch unbewiesenes Ziel ist folgende Disjunktion für jedes primitive positive Wort der Länge >1 mit sämtlichen Bᵢ>D. Entweder gibt es eine kontrahierende Zerlegung mit 2sⱼ^h>bⱼR, oder es gibt einen echten Schnitt X,Y, für den der von Zweien und Dreien befreite Betrag von D(X)B(Y)−D(Y)B(X) kleiner als D ist. Bei einem primitiven Wort verschwindet die Determinante nicht. Der zweite Zweig folgt **nicht** aus dem Fehlen des ersten. Diese Disjunktion wird als hinreichender Versuch, nicht als notwendige Bedingung behauptet.

Exakt notwendig und hinreichend bleibt, dass mindestens eine Primzahlpotenz von D in B fehlt. Das ist die offene T3-Pflicht in lokaler Schreibweise. Für die gesamte Vermutung müsste zusätzlich jede positive Bahn beschränkt sein. Eine beschränkte deterministische Bahn trifft einen Wert zweimal und wird periodisch.
