# P4 · Welche Mindestannahme ist zulässig?

**A.** In [Inverse42](formal/lean/CollatzFormal/Inverse42.lean) ist $F(x)\iff0<x\land x\notin R$. Der Satz excluded gibt $F(x)\iff F(Tx)$ auch für die Randwerte 0 und 1. Er benutzt, dass 1 nach drei klassischen Schritten wieder 1 ist. Entlang ungerader Abschnitte gilt oddAlong für die äquivalente Erreichbarkeit. Die Relation zweier sich schneidender Vorwärtsbahnen ist transitiv, denn zwei Treffpunkte auf der mittleren Bahn sind zeitlich vergleichbar. Die Klassen dieser Relation sind genau die schwachen Zusammenhangskomponenten. F ist die Vereinigung aller Komponenten außer jener der Eins.

**B.** Falls F nicht leer ist, wähle $N=\min F$. Jede kleinere positive Zahl ist in R. Es gilt $N>1$, N ist ungerade und $N\equiv3\bmod4$, da sonst Halbierung oder die erste U-Kante unter N führt. Sämtliche Vorgänger jedes Bahnpunktes sind mindestens N. [minimum](formal/lean/CollatzFormal/Inverse42.lean) schließt jedes kleinere Einmündungszeugnis aus. Daher entfallen $N\equiv2\bmod3$ und $N\equiv4\bmod9$. Nach dem [Sechsschritttest](COLLATZ_RUNDE42_BIDIREKTIONAL.md) bleiben für $N\ge7000$ nur die angegebenen 20094 ungeraden Klassen. Für kleinere Starts liefert R39.descent7000 den direkten endlichen Abstieg in der relevanten Klasse. Der Start durch drei teilbar ist weiterhin zulässig. Eine solche Zahl hat keinen U-Vorgänger und erreicht im ersten Schritt einen dreierfreien Wert.

|Minimum|Zulässige Folgerung|
|---|---|
|Globales F-Minimum|Alle kleineren positiven Werte führen zur Eins.|
|Minimum einer fremden Komponente|Kein kleinerer Punkt kann in diese Komponente einmünden. Andere Komponenten bleiben möglich.|
|Minimum eines Zyklus|Jeder Umlaufpunkt ist dreierfrei. Seitliche Vorgänger dürfen unter das Zyklusminimum fallen.|
|Kleinster Wert eines unbeschränkten Vorwärtswegs|Kein späterer Wert ist kleiner. Seitenäste sind dadurch nicht beschränkt.|
|Vorläufer|Wiederholung erzwingt eine spätere Periode. Der Start selbst muss nicht periodisch sein.|

**Ausbreitung.** Die Verdopplungen von N liefern einen Punkt in jedem $[X,2X)$ für $X\ge N$. Ab einem dreierfreien ungeraden y der Komponente liefern die ersten drei erlaubten Tiefen ab zwei jeweils zwei dreierfreie größere Vorgänger unter $128y/3$. Nach b Ebenen gibt es mindestens $2^b$ verschiedene Punkte bis $(128/3)^b y$. Gleiche Endpunkte würden bei gleicher Rückweglänge identische Vorwärtswege bedeuten. Nach [Krasikov und Lagarias](https://arxiv.org/abs/math/0205002) gilt für ein festes positives dreierfreies y sogar die untere Zählschranke $X^{0.84}$ bei hinreichend großem X. Die Abhängigkeit der Schwelle von y ist zu beachten.

Diese Breite betrifft den ganzen Vorfahrenbaum. Die [Schalenobergrenze](COLLATZ_RUNDE42_SCHALENABSCHAETZUNG.md) betrifft verschiedene Bilder einer einzigen Bahn oder einer Menge periodischer Punkte. Sie darf nicht gegen den Baum als Ganzes gerechnet werden. Es ergab sich kein Dichtewiderspruch.
