# A6–A12 · Unabhängige Kosten vor der Schließung

## Ein schärferer dualer Test bei Produktgleichheit

**Satz M1, Papierbeweis mit formalem algebraischem Schritt.** Nach Kürzen gemeinsamer Massen liege der Träger in $[a,b]$ mit $0<a<b$. Bei gleichen Produkten gilt
$$W\ge\frac{b+a}{b-a}|p_1|.$$
Setze $P=\int D_+$ und $Q=\int D_-$. Wegen der logarithmischen Gleichheit $\int D/t=0$ gelten $aP\le bQ$ und $aQ\le bP$. Somit $(a+b)|P-Q|\le(b-a)(P+Q)$ durch Fallunterscheidung, in MethodM.signedBound für rationale P,Q geprüft. Gleichzeitig ist $P-Q=-p_1$. Beim 17er folgt mit 73,1265 wegen Geradheit W≥732 statt 652. Ist $p_1=0$, verschwindet dieser Test.

**Satz M2.** Gilt auch $p_1=0$, dann
$$|p_2|\le(\sqrt b-\sqrt a)^2 W.$$
Denn $\int 2tD=-p_2$. Innerhalb des Integrals kann man $2ab/t-(a+b+2\sqrt{ab})$ zum Faktor 2t addieren. Dessen neuer Betrag ist höchstens $a+b-2\sqrt{ab}$, da $2\sqrt{ab}\le t+ab/t\le a+b$. Für die 10er-Stützen 17 und 713 sind $ab=12121$ und $a+b=730$. Aus $11009^2<12121\cdot10000$ folgt der Faktor kleiner als 509,82. Also $296\cdot509{,}82<150912$ und W≥298 bei ungeraden Stützen. Die exakte Zahl ist 420. Ohne Produktinformation liefert Zentrieren von 2t lediglich $|p_2|\le(b-a)W$. Die neue Schranke trennt bereits durch das zweite Moment unterscheidbare Mengen quantitativ stärker. Eine logische Verstärkung gegenüber der Prüfung $p_2\ne0$ gibt es nicht.

**Allgemeines Prinzip.** Haben Tests $g_j$ gleiche Summen, so darf man für einen neuen Test h jede Linearkombination $\sum c_jg_j$ abziehen. Minimiere die Lipschitz-Konstante der Differenz, bei endlichen Stützen durch Ungleichungen für benachbarte Punkte. Das ist Approximation modulo bereits bekannter Erhaltungsgleichungen. Für intervalldefinierte Kandidaten müssen die Testkoeffizienten gleichzeitig für den ganzen Zweig gültig sein. Ein nachträglich aus dem unbekannten D berechneter Optimierer ist kein universeller Zeuge.

## Vorgeschriebene Kanten und freie Paarung

Für die tatsächlichen Kanten ist $\sum|U(x)-x|=W+2\int\min(A(t),B(t))dt$. Die Mehrkosten messen gegenläufige Kreuzungen. Der Transporttest ist frei in der Zuordnung, während der tatsächliche Kantentransport selbst bei Geschlossenheit teuer sein könnte. Die Schranken für beide Probleme dürfen nicht verwechselt werden.

Sind die Profile modulo m verschieden, definiere $d_m$ als halbe Summe der absoluten Klassenunterschiede. Es gilt $W\ge2d_m$ bei ungeraden Werten, auch ohne Kenntnis der genauen Stützen. Schärfer ist Min-Cost-Flow zwischen Klassen mit Kosten gleich der kleinsten möglichen Distanz kompatibler Vertreter in den Höhenintervallen. Jeder konkrete Plan projiziert in diesen Plan. Reine Modulkosten auf dem Kreis verwenden den kürzesten Abstand der Reste. Für sich überlappende Wortgruppen muss dieselbe Einheitsmasse global nur einmal vergeben werden. Pro Position können gemeinsame Vergangenheit p und Zukunft mit Halbierungssumme S das Gitter $2^{S+1}3^p$ vorgeben. Die Gitterweite ist nur innerhalb derselben Klasse ein Mindestabstand.

## Hall und robuste Zeugen

Baue je Endpaar einen bipartiten Graphen von Quell- und Bildpositionen. Eine Nullkostenkante ist nur bei möglicher Wertgleichheit erlaubt. Für jede Teilmenge I mit weniger Nachbarn als Positionen gilt $W\ge2(|I|-|\Gamma(I)|)$ auf ungeraden Listen. Eine Maximierung über I ist sicher, Addition nur mit kontrollierter Überdeckung. Gibt es eine vollständige Nullpaarung in dieser Lockerung, kann die wirkliche Pfadfolge dennoch fehlen. Für Kosten $c_{ij}$ genügen duale Preise $u_i+v_j\le c_{ij}$ mit positiver Preissumme. Summation über eine beliebige perfekte Paarung beweist die Sperre. Das verknüpft Occupy48 mit dem R51-Endpaartest.

Für jede feste endliche Menge von Höhenschwellen oder modularen Tests überleben Einzelquellen weit oben mit $x=1+4m,\ U(x)=1+3m$ bei geradem m als gemeinsamem Vielfachen der Moduli. Beide Werte liegen über allen Schwellen. Das widerlegt keine adaptiven Verfahren. Eine einzige 1-Lipschitz-Funktion mit gleichen strikten Vorzeichen für **jede** Einzelkante oberhalb eins wäre bereits eine globale Rangforderung. Die Existenz eines bloß nichtverschwindenden Summenwerts mit variablem Vorzeichen für alle endlichen Mengen ist dagegen durch injektive Kodierung der Multimenge bei angenommenem Zyklusausschluss erreichbar und nicht als Beweis geeignet.
