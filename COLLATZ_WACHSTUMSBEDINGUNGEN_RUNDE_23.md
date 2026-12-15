# Runde 23 · Katalog der Wachstumsbedingungen

## Modell und Geltung

$x_i=U^i(n)$ ab positivem ungeradem n, $a_i=v_2(3x_i+1)$, $A_i=\sum_{j<i}a_j$, $\alpha=\log_2 3$, $\beta=\log_2(10/3)$, $g_i=i\alpha-A_i$, $R_i=\sum_{j<i}\log_2(1+1/(3x_j))$. Für offene Wörter verwenden wir $S_i,B_i$ mit $B_0=0$ und $B_{i+1}=3B_i+2^{S_i}$. Bei Realisierung gilt $S_i=A_i$. T führt bei ungeradem Eingang die erste Halbierung sofort aus. $X_L=\max_{i<L}x_i$ und $\theta=H(1/\alpha)/\ln2$ mit binärer Entropie H in natürlichen Einheiten.

$h_r$ zählt in einem Präfix die Exponenten genau r und $H_r$ die Exponenten mindestens r. E fordert für ungerade Starts über 1 die Schranke $A_k\le\beta k$ für alle k. Das Zeichen K in der Bereichsspalte bezieht sich dagegen auf $\alpha$. Für eine Periode heißen die ungeraden Extrema N und M, $D=2^A-3^k$ und $q=D/\gcd(D,B_k)$. In W23 bezeichnet $V(X)$ die Zahl der Punkte bis X.

Der Katalog ordnet die für den Wachstumsversuch benutzten Voraussetzungen und Folgerungen aus dem Projekt. Nicht jede algebraische Umformung erhält eine eigene ID. **F** heißt FORMAL VERIFIZIERT unter den angeführten Voraussetzungen, **M** MATHEMATISCH BEWIESEN außerhalb des vollständigen Lean-Nachweises, **B** BEDINGT BEWIESEN, **O** OFFEN. Eine Angabe F für einen Hilfssatz überträgt sich nicht automatisch auf die ganze Schlusskette. „Quelle und Anschluss“ nennt Eingänge vor dem Pfeil und eine geeignete Weiterverwendung danach. Die letzte Spalte beschreibt jeweils den Ausschlussbereich.

**Bereiche.** A gilt für beliebige positive ungerade Starts oder den ausdrücklich genannten endlichen Abschnitt. W gilt für abstrakte positive Wörter. I bedeutet injektiv, also nicht schließlich periodisch. D bedeutet gegen unendlich gehend. L ist eine strikte lokale Tiefstelle. G bezeichnet eine ungerade Stelle größer 1, die in ihrer Zukunft nie unterschritten wird. S bezeichnet eine strikte Schwanzminimumstelle einer injektiven Bahn. K verlangt $g_j\ge0$ für alle Präfixe ab der betreffenden Stelle. P ist eine zusätzliche primitive positive Periode. V ist eine vorwärts abgeschlossene positive Menge mit injektivem T. Im deterministischen positiven Modell sind I und D äquivalent. Eine Bahn mit Vorlauf zu einer Periode ist kein Fall I, auch wenn sie ab ihrem ursprünglichen Start nicht periodisch ist.

## Grunddaten und Masken

| ID | Bereich und notwendige Aussage | Status | Quelle und Anschluss | Ausgeschlossen |
|---|---|---|---|---|
| W01 | A, $2^{a_i}x_{i+1}=3x_i+1$, ungerader Quotient, $a_i\ge1$ | F | 01, `exactStep` → W02 | freie Tiefenwahl bei festem x |
| W02 | A, $2^{A_k}x_k=3^kn+B_k$ | F | W01 → W03,W09 | falsche Endwerte |
| W03 | W, Realisierung genau bei $3^kn+B_k\equiv2^{S_k}\bmod2^{S_k+1}$ für ungerades n | M | 03, `maskIff` → W04 | bloße Mindestbewertung |
| W04 | W, alle Starts $m_k+2^{S_k+1}t$, $t\ge0$ ganz | F | `patternClass`, `classIff` → W05,W15 | zweite Startklasse |
| W05 | W, $m_{k+1}=m_k+2^{S_k+1}t_k$, $0\le t_k<2^{a_k}$ | F | W04 → W06 | sinkende Vertreter |
| W06 | W, positiver Realisierer genau bei Stabilisierung | F | `stableIff` → W33 | unbeschränkte Vertreter |
| W07 | A, $T^{A_k}n=x_k$, gleiche b Eingangsbits erzwingen Kongruenz modulo $2^b$ | F | `shortClock`, `shortClass` → W23 | beliebige Wiederverwendung kleiner Starts |
| W08 | A bei variierenden Starts, feste Maske mit relativer Dichte $2^{-S_k}$ | F | `patternDensity` → W20 | Gleichsetzung mit Zeitanteilen unzulässig |
| W09 | A, $\log_2(x_k/n)=g_k+R_k$ | F | `logBudget` nach Basiswechsel → W18,W25 | falsches Driftvorzeichen |
| W10 | A, ab Index 1 ungerade und $3\nmid x_i$ | M | W01 → W28 | Nachfolger durch 3 teilbar |
| W11 | A, $x_i+1\le(n+1)(3/2)^i$ | M | W01 → W14 | schnellerer Einzelanstieg |
| W12 | A, l Einsen ab x bis y erzwingen $2^l(y+1)=3^l(x+1)$ und $2^{l+1}\mid x+1$ | F | `longRise`, `riseClass` → W13 | zu lange Anstiegsserie |
| W13 | A, maximale Einsenlänge $v_2(x+1)-1$, dann jede Tiefe ab 2 bei geeigneter Klasse möglich | M | W12 → W14 | stärkere allein durch l erzwungene Folgetiefe |
| W14 | A, $H_2(L)>\log_\alpha(1+(\alpha-1)L/\log_2(n+1))-1$ für Anzahl der Tiefen ab 2 | M | W11–13 → W27 | zu wenige Unterbrechungen |
| W15 | A, gleiche l-Maske ab $x<y$ erzwingt Abstand mindestens $2^{S_l+1}$ am Anfang und $2\cdot3^l$ am Ende | F | `repeatGap` → W16 | enge Wiederholungen |
| W16 | A, gleiche l Vorgänger und Folgemaske mit Summe S erzwingen gemeinsamen Rest modulo $3^l2^{S+1}$ | M | W02–04 → W26 | zu viele gleiche Kontexte in engem Intervall |

## Injektivität, Budget, Höhe

| ID | Bereich und notwendige Aussage | Status | Quelle und Anschluss | Ausgeschlossen |
|---|---|---|---|---|
| W17 | A, I genau bei D, T-Bahn dann ebenfalls injektiv | M | `escape`, `freeShort`, Determinismus → W23 | unbeschränktes Pendeln in eine feste endliche Menge |
| W18 | D, $\limsup A_L/L\le\alpha$ | F | `divergentBudget` → W19 | dauerhaft zu große Tiefenmittel |
| W19 | A, $A_L+h_1=2L+\sum_{r\ge3}(r-2)h_r$ | F | `depthLedger` → W20 | unfinanzierte tiefe Abstiege |
| W20 | D, $H_2/L+H_3/L\le\alpha-1-g_L/L$ | M | W19,W25 → W28 | gemeinsame zeitliche Startanteile $1/2,1/4$ |
| W21 | A, Wiederholung im Abstand d kostet pro Umlauf strikt negativen Zuwachs von g | F | `returnLoss`, `repeatedLoss` → W22 | Wiederholung bei unten beschränktem g |
| W22 | A, unten beschränktes g impliziert I | F | `boundedFree` → W31 | Vorlauf zu beliebiger Periode |
| W23 | V, $V(X)\ll X^\theta/(1+\ln X)^{3/2}$ | M | W07,W17, `visitCover`, R22-Barriere → W24,W26 | Überbelegung gleicher Höhen |
| W24 | V, $\sum_{x\in V}x^{-\theta}\ll1$, daher D mit $R_\infty\le C_0$ | M | W23 → W25,W34 | unbeschränkte Korrektursumme |
| W25 | D, $g_L\to+\infty$ | M | W09,W24, `gainEscape` bei Cap → W31 | beliebig späte Rückkehr an die Hauptschwelle mit beschränktem Abstand |
| W26 | I, Maximum beliebiger L verschiedener Stellen mindestens von Ordnung $L^{1/\theta}(1+\ln L)^{3/(2\theta)}$ | M | W23 → W27 | langsame obere Hüllen |
| W27 | I, $X_L\ll_n(3/2)^L/(1+L)^{\ln2/\ln\alpha}$ | M | W09,W14,W24 → Matrix | dauerhaft maximale Schrittfolge |
| W28 | L über 1 mit Vorgänger, Rest 7 oder 11 modulo 12 je nach Eingangstiefe | M | W01,W10 → W29 | andere lokale Talreste |
| W29 | G, $n^k2^{A_k}\le(3n+1)^k$ und $n\in E$ | F | `groundBudget`, `groundExceptional` → W30 | lokale Budgetüberschreitung |
| W30 | I, ab jedem K strikte Schwanzminima, wachsend an Wert | F | `tailGround` → W31 | endliche Mindeststellenliste |
| W31 | D, beliebig spät K-Stellen, jede K-Stelle erzwingt G und I | M | W25, `tailCritical`, `criticalEscape` → W32,W33 | Flucht ohne kritische Stelle |
| W32 | D, aufeinanderfolgende K-Stellen im Abstand l haben Summe $\lfloor l\alpha\rfloor$ und $\{l\alpha\}\le\alpha-1$ | M | W31 → Matrix | insbesondere Abstand 3 |
| W33 | W kritisch, Stabilisierung würde Flucht erzwingen. Ausschluss aller solchen Stabilisierungen | O | `lightStable`, `growthJumps` bei Cap, W24 → Schlussziel | bei Beweis alle Fluchtbahnen |
| W34 | D, $\sum_i(2^{A_i}/3^i)^\theta<\infty$ | M | W09,W24 → W33 | unsummierbare kritische Wörter |
| W35 | I, mindestens $((\beta-\alpha)L-O_n(1))/(\beta-1)$ verschiedene E-Treffer | M | W25 mit W24 → W26 | zu wenige E-Stellen |
| W36 | D, jede Stelle außerhalb aller Einzugsgebiete positiver Perioden | M | W17 → Rückwärtsprüfung | Rückkehr und jeder Vorfahr |
| W37 | D, logarithmische Phasen, feste Fourierfrequenz mit Mittel $O_m(1/L)$ gleichmäßig ab jedem Index | M | W24 und Kreisrotation → Matrix | persistente feste Phasenabweichung |

## Nur für Perioden oder Vergleichswörter

| ID | Bereich und notwendige Aussage | Status | Quelle und Anschluss | Ausgeschlossen |
|---|---|---|---|---|
| W38 | P, $0<A-k\alpha<k\log_2(1+1/(3N))$ | M | W09, G01 → W39 | periodische K-Wörter |
| W39 | W primitiv, $D=2^A-3^k>0$, $q=1\iff m_{3k}=m_{2k}$ | F | G03, `flatIff` → W40 | Restnenner bei gleicher Klasse |
| W40 | P am Minimum, einziger Treffer $2N$ im ersten Umlauf bei $k+A-1$ | F | `hitUnique` → W41 | falsche Trefferzeit |
| W41 | P, periodische Punkte gemeinsam in V, $\sum_P(A-k\alpha)^\theta<\infty$ bis auf Rotation | M | W23–24,W38 → W42 | unendlich viele Überschüsse über fester positiver Schwelle |
| W42 | P, bis auf endlich viele $A=\lceil k\alpha\rceil$ | M | W41 → Näherungstest | unendlich viele größere Rundungen |
| W43 | P mit $4M<9N+5$, Endlichkeit unter externer Rhin-Abschätzung | B | T01, R06, R20–21 → Zyklustest | unendliche enge Familie unter externer Hypothese |

Die [Widerspruchsmatrix](COLLATZ_WIDERSPRUCHSMATRIX_RUNDE_23.md) ordnet die 156 älteren Einträge nach ihrem tatsächlichen Einsatz. Die exakten formalen Voraussetzungen stehen im [Prüfbericht](COLLATZ_LEAN_PRUEFUNG_RUNDE_23.md).
