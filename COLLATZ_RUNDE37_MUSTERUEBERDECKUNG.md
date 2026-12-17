# Rekursive Überdeckung und eine Grenze endlicher Automaten

Jeder Knoten bezeichnet ein T-Präfix, eine zulässige Ankerklasse und gegebenenfalls Zielbudgets. Die beiden nächsten Hebungen zerlegen die Klasse disjunkt. Ein verworfener Knoten braucht einen Beleg, der für alle seine bezeichneten Fortsetzungen gilt.

|Klasse|Dauerhafte Regel|Bedingter Schnitt|
|---|---|---|
|A Minimum|Alle Vertreter unterschreiten an einer festen Stelle ihr Minimum|Gleichstand nur bei vorgeschriebener späterer erster Rückkehr|
|B Rest|Leerer gemeinsamer CRT-Schnitt mit notwendigen Phasen|Endphase eines bestimmten Ziels|
|C Logarithmus|Alle zulässigen restlichen Tiefensummen verfehlen die Bilanz|Momentane Wachstumsseite allein genügt nicht|
|D Addition|Keine gemeinsame Parameterwahl für Masse, Kapazität und Randwerte|Eine einzelne angenommene Fortsetzung|
|E Produkt|Alle möglichen Restintervalle verfehlen das Ziel|Festes A bei variablem Horizont|
|F Fenster|Leere Verkettung auf einer Obermenge sämtlicher möglichen Belegungen|Veränderliche hintere Verankerung|
|G Rest|In beide Hebungen verzweigen|Überleben ist kein Zyklus|

M4 liefert ganze Teilbäume der Klassen A und B, M3 lokale Gründe F, M2 Gründe E. M1 gibt eine Grenze für die Zusammenfassung bereits bewerteter Enden. Bei fester Ziellänge sinkt die Restlänge. Eine Quotientenbildung mit Erhaltung aller exakten Fortsetzungen verlangt identische verbleibende Sprachen. Eine bloße Oberapproximation darf mehr Fortsetzungen enthalten und braucht dann einen Ausschluss auch dieser zusätzlichen Wege.

## Satz · Bereits der reine Minimumstest hat unendlich viele Fortsetzungsklassen

Sei L die Sprache endlicher T-Paritätswörter, die irgendein ungerades natürliches N>1 realisiert, wobei alle Folgezustände bis einschließlich Wortende mindestens N betragen. Dann ist L nicht regulär.

Betrachte Präfixe aus r Einsen. Nach s anschließenden Nullen ist das Endverhältnis
$$\frac{3^r(N+1)-2^r}{2^{r+s}N}.$$
Während des Anstiegs wachsen die Werte, danach fallen sie. Für jedes feste r ist bei $2^{r+s}>2\cdot3^r$ das Verhältnis kleiner eins für alle N. Andererseits ist bei $2^{r+s}\le3^r$ das Verhältnis mindestens eins, und die Klasse dieses endlichen Musters enthält beliebig große ungerade Vertreter. Die größte zulässige Nullenzahl ist daher für jedes r endlich und über r unbeschränkt. Wähle eine Teilfolge mit strikt wachsenden Maxima. Der Nullensuffix zum jeweils größeren Maximum unterscheidet zwei Präfixe. Ein endlicher deterministischer Automat müsste zwei davon in denselben Zustand bringen, Widerspruch.

Dies widerlegt eine verlustfreie endliche Restklassifikation **dieser Sprache**. Für eine strengere Zyklussprache folgt daraus keine Nichtregularität. Zähler, affine Parameter und konservative Abstraktionen bleiben möglich. In einem endlichen Simulationsgraphen müsste jeder echte Umlauf in einer stark zusammenhängenden Komponente liegen. Ein überall schwach fallender Rang mit mindestens einer strikten Kante auf jedem möglichen Kreis würde dort genügen. Für unendliche nichtperiodische Zweige ist zusätzlich unendlicher Fortschritt in einer wohlfundierten Ordnung oder ein zweigweises [Sprungzertifikat](COLLATZ_RUNDE37_M5_SPRUNGZERTIFIKAT.md) nötig. Beides ist für G offen.
