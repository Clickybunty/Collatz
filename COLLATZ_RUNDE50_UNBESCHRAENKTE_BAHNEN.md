# P9 und L3 · Der kritische Fall bleibt wesentlich

Unbeschränktheit impliziert Injektivität, weil eine Wiederholung eine schließlich periodische Bahn erzeugt. Eine injektive positive Bahn verlässt jede endliche Menge endgültig, also geht sie gegen unendlich. Dies ist von der Existenz zusätzlicher Perioden getrennt. Zwischen ungeraden Schritten werden endlich viele T-Schritte durchlaufen. Eine Flucht kann keinen bereits nachweislich konvergenten Bereich besuchen.

## Unabhängige Prüfung der Zählung W23 bis W25

Setze $\gamma=\log_2 3$, $p=1/\gamma$, $\theta=-p\log_2 p-(1-p)\log_2(1-p)<1$. Für eine vorwärts abgeschlossene positive Menge V mit injektivem T ist
$$V(X)=\#(V\cap[1,X])\ll X^\theta/(1+\ln X)^{3/2}.$$
Wir haben die [R23-Herleitung](COLLATZ_AUSNAHMEMENGE_BESUCHSDICHTE_RUNDE_23.md) auf ihre beiden kritischen Schritte zurückgeführt.

1. Unter Hilfsgewichten unabhängiger Bernoulli-p-Bits sei Z der zentrierte Zählprozess. Für beide Vorzeichen Y von Z und die untere Barriere $-v-d\ln(1+j)$ ist die Überlebenswahrscheinlichkeit bis l höchstens $O_d((1+v)/\sqrt l)$. Beim ersten Austritt ist der Unterschuss höchstens eins. Der bis l gestoppte Erwartungswert null beschränkt den positiven Endteil auf dem Überlebensereignis durch $1+v+d\,E\ln(1+\min(\tau,l))$. Gleichgerichtete Monotonie der beiden Funktionen aller Bits gibt positive Korrelation, auch beim negativen Vorzeichen durch Umkehr der Bitordnung. Der unbedingte positive Endteil hat Erwartung mindestens von Ordnung $\sqrt l$ durch zweites und viertes Moment. Zuerst den Logarithmus durch $\ln(1+l)$ ersetzen. Danach summiert sich die grobe Schranke mit Gewicht $1/(j+1)$ zu $O_d(1+v)$, was den behaupteten scharfen Schritt gibt.
2. Teile b Bits in Drittel. Für festen Endwert z oberhalb −v kostet die vordere und rückwärtige äußere Barriere zusammen $O((1+v+z)/b)$ für festes v. Die Mitte hat eine vorgeschriebene Einsenzahl mit maximaler Masse $O(b^{-1/2})$. Rückgewichtung der Wortmasse gibt den geometrisch summierbaren Faktor $((1-p)/p)^z$ mal $2^{b\theta}$. Also erfüllen nur $O(2^{b\theta}b^{-3/2})$ Wörter alle gekrümmten Barrieren mit Abstand $v+d\ln(1+\min(j,b-j))$.
3. Für $b=\lfloor\log_2 X\rfloor$ entferne Starts mit einem Bild unter oder gleich $Y_j=X/[C(1+\min(j,b-j))^a]$, $a>1/\theta$. Für den Rest ist die Logkorrektur $O(b(1+b)^a/X)$, also schließlich unter eins. Das erzwingt die genannte Barriere. Je Wort gibt es höchstens zwei Starts bis X. Die entfernten Starts zählen höchstens $\sum_jV(Y_j)$ durch Injektivität jedes festen Iterats. Für große X sind alle abgerundeten Grenzen mindestens $\sqrt X$ und kleiner als X. Relativ zur Zielhülle kostet die Rekursion höchstens $2^{5/2}C^{-\theta}\sum_{\ell\ge1}\ell^{-a\theta}<1/2$ bei geeignetem C. Starke Induktion schließt.

Keine Zufallsannahme über Bahnzeiten. Die kritische Potenz der Logkorrektur im Zählergebnis ist summierbar. Der Satz ist ein Papierbeweis. Die formalen Übergänge stehen unter anderem in [VisitCover](formal/lean/CollatzFormal/VisitCover.lean).

## W34 und eine zeitliche Folgerung

Dyadische Summation ergibt $\sum_{z\in V} z^{-\theta}<\infty$ und $\sum_{z\ge X,z\in V}1/z\ll X^{\theta-1}(1+\ln X)^{-3/2}$. Auf einer Fluchtbahn bezeichne $k_m$ die Zahl der ungeraden T-Eingänge bis Zeit m exklusiv und $g_m=\gamma k_m-m$. Wegen $\log_2 T^m n=\log_2 n+g_m+O(1)$ mit gleichmäßig beschränkter Korrektur folgt $g_m\to\infty$ und $\sum_m 2^{-\theta g_m}<\infty$. An $m=S_i$ ist dies W34. Die Richtung der Abschätzung braucht die **obere** Schranke der Korrektur.

**Schärfer als die reine Reihenfolge.** Aus $g_m\le B$ folgt $T^mn\le C_n2^B$. Direkt mit W23 ergibt sich für B ab null
$$\#\{m:g_m\le B\}\ll_n 2^{\theta B}/(1+B)^{3/2}.$$
Unter den ersten L Zeiten haben somit höchstens $O_n(L/(\log L)^\varepsilon)$ einen Gewinn bis $(\log_2 L+(3/2-\varepsilon)\log_2\log_2 L)/\theta$ für jedes feste $\varepsilon>0$. Das ist eine deterministische Zeitaussage für die hypothetische Einzelbahn, keine Schranke an jedem Index.

Es folgt $\liminf k_m/m\ge p$. Bei strikt größerem Limes inferior besteht eine positive untere Exponentialrate. Bei fehlendem Grenzwert sind untere und obere logarithmische Raten $\gamma\liminf k_m/m-1$ und $\gamma\limsup k_m/m-1$. Kritisches Wachstum mit $k_m=\lfloor pm+\sqrt m\rfloor$ ab hinreichend großem m besteht diese Tests im abstrakten Bitmodell. Es lässt sich bei großen m durch zulässige Inkremente 0 oder 1 realisieren. Das beweist keinen natürlichen Start. Die kleinsten Vertreter der verschachtelten Masken müssten irgendwann konstant sein, siehe [stableIff](formal/lean/CollatzFormal/Lifts.lean). Bei schließlich periodischem Expansionswort gelingt der Ausschluss über die [Reserve](COLLATZ_RUNDE50_WIEDERHOLUNGSRESERVE.md), beim allgemeinen nichtperiodischen Wort fehlt er.

**Rückkopplung zu Perioden.** Auch die Vereinigung aller periodischen T-Punkte ist vorwärts abgeschlossen mit injektivem T. Daher ist die Summe der natürlichen Loglücken K über alle primitiven Zyklen mit Minimum mindestens X, jeden nur einmal, höchstens $O(X^{\theta-1}(1+\ln X)^{-3/2})$. Denn $K\le\sum_i1/(3x_i)$ und verschiedene Zyklen sind disjunkt. Somit können nur endlich viele Zyklen eine feste positive Mindestlücke besitzen. Beliebig kleine K sind durch diese Überlegung nicht ausgeschlossen.
