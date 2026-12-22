# Flipper-Hypothese · Was ein Gefälle beweisen müsste

**Beratung vor Runde 50.** Die physikalische Intuition der Projektleitung ist als Frage nach der Dauer der Energiezufuhr tragfähig. Die Bahn bestimmt die Abfolge ihrer Anstiege und Verluste selbst. Eine schiefe Ebene mit dauerndem Antrieb begründet kein Vorzeichen der Gesamtarbeit. Für die Mathematik ist die Länge des betrachteten Abschnitts entscheidend.

Im Folgenden bezeichnet T den Kurzschritt mit sofortiger erster Halbierung, U den ungeraden Schritt. Der klassische Dreierumlauf wird bei T zu 1,2 und bei U zum Fixpunkt 1. Alle Eingaben sind positive ganze Zahlen, sofern nicht ausdrücklich anders angegeben.

## Vom Mittelwert zur Einzelbahn

**Formal vorhandene Bausteine und Herleitung.** Für feste positive Tiefen $a_0,\ldots,a_{k-1}$ mit Summe A gibt es genau eine ungerade Klasse modulo $2^{A+1}$. Unter ungeraden Starts hat das Wort Dichte $2^{-A}$. Das ergibt für eine Tiefe $P(a=j)=2^{-j}$ und Modellmittel zwei. Auch der empirische Mittelwert über ungerade Starts bis X konvergiert dazu. Für die Schwanzsumme zählt $a\ge j$ eine Klasse modulo $2^j$, der Fehler pro j ist höchstens ein Start und bei $j>\log_2(3X+1)$ ist die Anzahl null. So verschwindet der gesamte normierte Rundungsfehler. Siehe [R23, W01–W14](COLLATZ_WACHSTUMSBEDINGUNGEN_RUNDE_23.md).

Das multiplikative logarithmische Mittel pro U-Schritt ist $\log_2 3-2$. Pro Kurzschritt beim Modell fairer Eingangsparitäten ist es $(\log_2 3)/2-1$. Keines der beiden Mittel ist ein Satz über Zeitmittel jeder Bahn. In jedem beliebig weit oben liegenden hinreichend langen vollständigen Resteblock gelten dieselben Klassenanteile. Eine wachsende Zweierbewertung allein aufgrund der Größe ist als universelle Regel widerlegt, etwa durch $n=4b+3$ mit $v_2(3n+1)=1$.

## Was eine Flucht leisten müsste

**Herleitung.** Eine unbeschränkte Bahn kann keinen Wert wiederholen, denn dann wäre sie schließlich periodisch. Jede endliche Menge wird daher nur endlich oft besucht. Das beweist Divergenz gegen unendlich und umgekehrt impliziert diese Injektivität. Rein monotoner Anstieg für immer scheitert an der endlichen Bewertung $v_2(n+1)$. Unbeschränkte Bahnen müssten Zweierpotenzen, Einzugsgebiete aller Perioden und jeden schon nachweislich konvergenten Bereich meiden. Sie dürfen durchaus mehrfach unter einen früheren Wert fallen.

Seien $k_m$ die Zahl ungerader Eingänge unter den ersten m Kurzschritten, $p_m=k_m/m$, $\gamma=\log_2 3$. Mit der [Bilanz](COLLATZ_RUNDE50_ENERGIEBILANZ.md) erhält man auf einer Fluchtbahn
$$\frac{V(T^m n)-V(n)}m=\gamma p_m-1+o(1).$$
Die Zusatzterme, an ungeraden Stellen als null gesetzt, gehen gegen null. Cesàro genügt, Summierbarkeit wird hier nicht gebraucht. Damit $\liminf p_m\ge1/\gamma=0{,}63092975357\ldots$. Das ist die kritische notwendige Schwelle, keine nachgewiesen erreichbare Minimalfrequenz.

|Verhalten|Folgerung|
|---|---|
|Grenzwert $p>1/\gamma$|positive exponentielle Rate $\gamma p-1$ in Basis zwei|
|$\liminf p_m>1/\gamma$|gleichmäßig positive untere Exponentialrate|
|$p_m\to1/\gamma$|logarithmische Höhe $o(m)$, Divergenz bleibt denkbar|
|kein Frequenzgrenzwert|untere und obere Rate getrennt durch dieselbe affine Formel, bei kritischem Limes inferior sind exponentielle Spitzen möglich|

**Stärkerer projektinterner Papierweg.** R23 W23–W25 benutzt eine Besuchsschranke für injektive vorwärts abgeschlossene Mengen. Daraus folgt Summierbarkeit der Kehrwerte und damit der Korrekturen. Für die Kurzbahn kann man auch jede zusätzliche Halbierungskette einem ungeraden Ziel z zuweisen, ihre Kehrwertsumme ist kleiner als $1/z$. Ein anfänglicher gerader Abschnitt ist endlich. Also gilt auf einer Fluchtbahn sogar
$$\gamma k_m-m\longrightarrow+\infty.$$
Dies folgt ebenfalls aus W25 an den U-Zeitpunkten und der Tatsache, dass innerhalb eines U-Schrittes der lineare Gewinn erst steigt und dann fällt. Bei kritischer Frequenz muss der Überschuss unbeschränkt und schließlich über jeder festen Schranke liegen. Ein positives lineares Gefälle ist hierfür nicht nötig.

Mit $\theta=H_{\rm bin}(1/\gamma)<1$ (binäre Entropie in Bits) ergibt W24 zusätzlich $\sum_m 2^{-\theta(\gamma k_m-m)}<\infty$ über die Kurzzeit, indem die geometrischen Halbkettensummen mit Exponent $\theta$ verwendet werden. Daher kann $\gamma k_m-m\le(\log_2 m)/\theta+C$ nicht für alle großen m gelten. Aus dieser Reihe folgt keine punktweise logarithmische Untergrenze für alle m. Die hypothetische Paritätsfolge $k_m=\lfloor m/\gamma+\sqrt m\rfloor$ ab hinreichend großem m hat zulässige Inkremente, kritische Frequenz und konvergente Reihe. Sie lässt sich durch einen endlichen Anfang ergänzen. Ein natürlicher Realisierer ist damit nicht gefunden. Das trennt die summarischen Tests von der arithmetischen Kernfrage.

R23 W26–W37 ergänzt Mindesthöhen, kritische Schwanzstellen, Phasenverteilung und das offene Stabilisieren der kleinsten Maskenvertreter. Für jede feste Fourierfrequenz folgt die kleine mittlere Abweichung aus der beschränkten Gesamtkorrektur und geometrischer Summation. Die Verschiebung des Logarithmus ändert dies nur um eine summierbare Folge. Die [Lean-Bausteine](formal/lean/CollatzFormal/OrbitDrift.lean) decken escape, logBudget, meanCorrection, divergentBudget ab. [GrowthMasks](formal/lean/CollatzFormal/GrowthMasks.lean) benutzt bei criticalTails die ausdrückliche Voraussetzung Cap. Die vollständige Besuchsabschätzung wird hier als R23-Papierargument benutzt.

## Welches Potential wäre hinreichend?

**Äquivalenz.** Ist W streng steigend, dann ist irgendwann kleineres W genau irgendwann kleineres n. Starke Induktion beendet den Beweis, falls dieser Schritt für alle $n>1$ gezeigt wird. Allgemeiner genügt eine wohlfundierte Ordnung mit streng kleinerem Rang nach jeweils endlich vielen Schritten außerhalb des Zielbereichs. Eine reelle Funktion mit bloßer unterer Schranke genügt nicht, da unendliche strikte Abstiegsketten existieren. Endliche Unterniveaumengen genügen. Unter vorausgesetzter Konvergenz wäre die erste Treffzeit der Eins selbst ein ganzzahliger Rang. Dessen Existenz ist deshalb als Beweisgrund zirkulär, sofern die Endlichkeit nicht unabhängig bewiesen ist.

**Methodengrenzen.** [R41 noMono](COLLATZ_RUNDE41_POTENTIALE.md) betrifft strikten Abstieg auf jeder hinreichend großen U-Kante und Monotonie auf einer festen Klasse $-1\bmod m$. [R45](COLLATZ_RUNDE45_HAUPTTHEOREM.md) sperrt beschränkte Einmündungszeugen sogar bei festem Bewertungspaar $(2,0)$. Diese Aussagen lassen adaptive Prüfungen offen. Ein ausschließlich monotoner Größenrang mit festem Zeithorizont scheitert bereits an beliebig langen ungeraden Anfangsläufen. Endliches Gedächtnis, lexikographische Zusätze und Stückelung helfen nur, wenn sie die konkret bewiesenen Hindernisse vermeiden. Eine neue Grenze für Besuche einer gemeinsamen Restklasse steht in der [Anlage](COLLATZ_RUNDE50_MATHEMATISCHE_ANLAGE.md).

**Empfehlung.** Beide Ausnahmetypen gemeinsam über Wiederbesuche untersuchen. Für Zyklen bleibt ein gesonderter exakter Endwerttest verfügbar. Auf einer Fluchtbahn fehlt dieser Endwert, weshalb das zyklische Korrekturbudget dort nicht vorausgesetzt werden darf.
