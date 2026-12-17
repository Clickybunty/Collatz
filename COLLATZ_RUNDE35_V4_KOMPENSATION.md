# V4 · Was die Kompensationskapazität entscheidet

Für eine zyklische Zuordnung gilt $C=\sum_j(4-2^{a_{j-1}})x_j,\ F=\sum_j(x_j-1)$. Setze $D=C-F=k+\sum_j(3-2^{a_{j-1}})x_j$. Der Buchstabe D ohne Index bezeichnet hier die Differenz, $D_i$ weiterhin die Zweierpotenz. Für einen wirklichen Zyklus muss $D=0$ sein. [cycleMass](formal/lean/CollatzFormal/Capacity.lean) beweist dies aus Cycle. Die Umkehrung ist falsch. Der Test ist eine Projektion von G04, keine neue Rekursion.

## Exakte Extremwerte mit gemeinsam belegten Plätzen

Für endliche Mengen $X_j$ und Kosten $w_js$ auf $s\in X_j$ ist eine injektive Wahl f erforderlich. Ein Zertifikat besteht aus einer zulässigen Wahl, rationalen Zeilenwerten $u_j$ und nichtnegativen Wertpreisen $v_s$. Aus
$$u_j+v_s\ge w_js\quad(s\in X_j)$$
folgt $\sum_jw_j f(j)\le\sum_j u_j+\sum_s v_s$. Jede Position wird einmal verwendet und jeder Preis höchstens einmal. Erreicht f die rechte Seite, ist sie optimal. Für Minima Kosten negieren. Für −F, C, D und −D werden die jeweiligen Konstanten erst nach der Optimierung ergänzt. Der [Lean-Satz assignmentDual](formal/lean/CollatzFormal/Capacity.lean) prüft den Beweisschritt für beliebige endliche Index- und Wertmengen. Der Python-Prüfer überprüft zusätzlich jede Kantengruppe, Injektivität und Gleichheit der Werte.

[Implementierung](zuordnung_runde35.py). Das Verfahren vergrößert eine Zuordnung entlang alternierender Wege mit verschwindendem Preisabstand. Bei k Zeilen reichen je Zeile die k besten verschiedenen Werte. Für eine weiter hinten belegte Stelle ist mindestens einer der ersten k Werte frei. Iteriertes Ersetzen verschlechtert den Wert nicht. Bei den arithmetischen Progressionen prüft der unabhängige Zertifikatsteil alle bepreisten Werte und jeweils die beste unbezahlte Kante. Monotonie der linearen Kosten deckt den Rest ab. Die ausgegebenen ganzzahligen Preise sind insbesondere rationale Zertifikate.

## Kontrolle mit wirksamer Injektivität

Für das eingeschränkte Listenmodell $a=(1,1,1,4)$ und
$$X_0=\{79\},\ X_1=\{119,323\},\ X_2=\{179,323\},\ X_3=\{293,389\}$$
gelten ungerade dreierfreie Werte, passende lokale Eingangs- und Ausgangsklassen sowie ein nichtnegativer Weg (79,119,179,293). Ohne Injektivität liefert die doppelte 323 den maximalen Wert $D=12$. Bei Injektivität gilt $u=(-1027,119,179,389)$, $v_{323}=204$, alle übrigen Preise null. Damit
$$D\le4-1027+119+179+389+204=-132.$$
Die Wahl (79,323,179,389) erreicht diese Schranke. Zugleich $F_{\min}=666\le834=C_{\max}$. Die reine getrennte Intervallprüfung und ein nichtnegativer Pfad genügen also nicht. Ohne Injektivität ist auch hier keine Gleichheit durch das positive Maximum allein belegt. [dual79](formal/lean/CollatzFormal/Capacity.lean) prüft die Schranke. Die Listen sind vorgegebene Modellannahmen und folgen nicht allein aus N und dem Wort.

Weitere [Kontrollen](research/round35/models.json) mit N=47, Wort 113 und fester erster Stelle:

| zweite Liste | dritte Liste | erreichbares D |
|---|---|---|
|71,83|125|−36,−24|
|71,83,95|125|−36,−24,−12|
|71,83|125,173|−36,−24,12,24|
|107|173|48|

In den ersten drei Zeilen besteht ein vollständig nichtnegativer Weg. In der ersten gilt $F_{\min}=240>228=C_{\max}$. In der letzten ist D positiv, damit kann kein nichtnegativer globaler Fehlerweg vorliegen. Diese Kontrollen testen Logik und Vorzeichen, keine 306er-Filter.

## Vollständige 306er-Wörter

Die folgenden Zahlen sind exakte Optima **über alle injektiven V2-Einzellisten samt festen Endblöcken**, ohne zusätzliche Bindung der inneren Übergänge. In jeder Zeile wurden vier Zuordnungen und vier duale Zertifikate gerechnet. Sämtliche Wertpreise sind hier null, da die gewählten Extremwerte schon kollisionsfrei belegbar sind.

| Wort | minimales F | maximales C | kleinstes D | größtes D |
|---|---:|---:|---:|---:|
|14Achain|262924391787151506|262969068804325206|−26955675075984|20715658888032|
|14Bplus|2540695489651976|2540929238580176|−145954938012|101882640648|
|20Aplus|69574878703973556|69580715196708336|−3479764128264|2466700474428|
|20Bplus|33815548935741463970|33833349374044721366|−9569694718169916|8230743588163296|
|cost_plain|2493448997952636|2496133362560436|−1351612177476|1334612395992|
|cost_strictlink|2646024705253930762|2646561857002336894|−287810529197208|250662232156092|
|cost_gaplink|40663894182865905420|40678557552421628628|−7635850529072940|7027964523631104|

Die Dateien dual_*.json im [Datenordner](research/round35) liefern die Belegungen. **Kein globaler Extremwerttest trennt diese sieben Fälle.** Bei den letzten drei gelingt sogar D=0 auf den Listen mit beibehaltenem positiv gekoppeltem Fenster. Im Feld linked steht die vollständige positive Kette. Das Feld adjustment enthält den Fehlbetrag und zwei Index-Wert-Paare. Ersetze allein diese beiden Werte. Der [Prüfer](pruefe_runde35.py) bestätigt Listen, Injektivität und globale Gleichheit, nicht mehr alle äußeren Vorzeichen. Beispielsweise werden bei cost_gaplink 607439220064896 Einheiten ausgeglichen. Damit überlebt sogar die diskrete globale Summenprüfung ohne globale Vorzeichen. Für die ersten vier folgt aus den Intervallen allein keine Nullbelegung.

**Entscheidende Rückkopplung.** Dieselben drei vollständigen Wörter scheitern an einer [lokalen Teilbilanz mit gemeinsamer Belegung](COLLATZ_RUNDE35_V5_TEILBILANZEN.md). Dort werden beide Bindungen und alle fünf Zustände erhalten. Eine Wahl der besten Einzelwerte pro Block würde die Information über gemeinsame Stellen verlieren. Fügt man stattdessen alle globalen Vorzeichen und die exakte globale Bilanz gleichzeitig ein, erzwingt man die ganze Rekursion und erhält keinen unabhängigen Gewinn.
