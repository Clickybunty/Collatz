# Verschachtelung und natürliche Vertreter

Für j≥1 sei Fⱼ die Menge aller ungeraden n>1 ohne kleinere ungerade Einmündung mit 0≤i,b≤j. Lean verwendet K j n auch für j=0. Das sind Kandidaten für A oder B, keine Obermengen der gesamten Ausnahmemenge F. Es gilt Fⱼ₊₁⊆Fⱼ. Schon F₂ erfüllt die fünf Grundfilter, denn bei E reicht der zweite ungerade Folgewert. Runde 42 garantiert für jedes j nichtleere, sogar unbeschränkte Fⱼ.

**Schnitt.** Ein ungerades n>1 überlebt genau dann alle Stufen, wenn es das Minimum seiner schwachen Komponente ist. Denn ein kleinerer gerader Start kann bis zum ungeraden Kern halbiert werden. Ein klassischer Bahnschnitt setzt sich zum ungeraden Schnitt fort. Die Umkehrung ist unmittelbar. Damit enthält der Schnitt genau ein Minimum je Komponente außerhalb der Einskomponente. [intersection](formal/lean/CollatzFormal/Elimination43.lean) beweist die Äquivalenz der Leerheit mit voller Rückkehr.

**Minimum.** mⱼ=min Fⱼ fällt nie. Ist der Schnitt leer, wird jede Zahl ≤L in einer endlichen Stufe entfernt. Das Maximum dieser endlich vielen Indizes genügt gemeinsam. Umgekehrt beseitigt mⱼ>L sämtliche Zahlen ≤L. Somit ist mⱼ→∞ logisch gleich stark wie volle Rückkehr. Striktes Wachstum in jedem Schritt ist dafür nicht nötig. Ein unabhängiger lokaler Beweis von unendlich vielen Sprüngen wäre bereits ein vollständiger Beweis.

## Endliche Zerlegung jeder Stufe

Für festes j wähle H so groß, dass für jedes h=1…j beide Schranken der [Fensterrechnung](COLLATZ_RUNDE43_RESTKLASSEN.md) unter der nächsten Zweierpotenz liegen. Dies gelingt wegen 3^h≠2^a. Danach gibt es endlich viele Wortpaare. Erhöhe H über deren endliche affine Schwellen. Oberhalb H ist Fⱼ periodisch mit einem möglichen Modul Mⱼ=2^(1+⌊j log₂3⌋)3^j. Darunter entscheidet die direkte endliche Suche. Dieser Vorbehalt ist wichtig, weil die Schwelle mit j wachsen kann.

Ein Rest a zerfällt in a+tMⱼ mit 0≤t<Mⱼ₊₁/Mⱼ. Ein Kind bleibt nur bei konsistenten binären und ternären Bedingungen und bestandenem Größenvergleich. Für kanonische positive Vertreter in [1,Mⱼ] ist die Hebungsziffer nichtnegativ. Ein unendlicher Pfad hat genau dann einen festen positiven Vertreter, wenn nur endlich viele Ziffern ungleich null sind. Bei schließlich konstanten Ziffern null müssen trotzdem die wirklichen endlichen Tests am Vertreter gelten. Eine Tabellenfortsetzung oberhalb H allein genügt nicht.

## Warum örtliche Verzweigung nicht genügt

Die Klassen n≡−1 modulo 2^(j+1), n≡0 modulo 3^j aus Runde 42 bilden einen kompatiblen Pfad ohne natürlichen Punkt. Die [neue Sperre](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md) liefert dies sogar innerhalb u=2,r=0 mit ternärem Grenzwert 1. Dagegen hat n≡7 modulo Mⱼ stets den positiven Punkt 7. Sogar mit zwei Kindern je Knoten lassen sich ab 7 die Ziffern {0,1} oder {1,2} erlauben. Die Bäume haben gleiche Anzahlen und verschwindenden Dichteanteil. Nur der erste besitzt einen natürlichen Pfad. Das sind Gegenmodelle zur bloßen Zählung, keine behaupteten Collatz-Bäume.

Eine wohlfundierte Rangfunktion auf allen überlebenden **festen** Starts und Stufen mit striktem Rangabfall bei jedem weiteren Überleben würde genügen. Ein Rang auf sämtlichen Restpfaden mit dieser Forderung scheitert bereits an der CRT-Familie. Ein für feste Starts wie lange auch immer konstanter Anfangsparameter (u,r) liefert nach Runde 43 keine uniforme endliche Uhr. Die alternative binäre Aufgabe aus [inverseSplit](COLLATZ_RUNDE42_INVERSE_UEBERDECKUNG.md) betrifft speziell Light-Wörter und benötigt zusätzlich den Zyklusausschluss.
