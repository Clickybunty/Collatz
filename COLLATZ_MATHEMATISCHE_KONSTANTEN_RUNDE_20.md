# Runde 20 · Konstanten, periodische Wörter und Frequenzen

A bezeichnet eine numerische Ähnlichkeit, B eine gemeinsame mathematische Struktur und C eine beweisbare Abhängigkeit. Der Prüfstatus wird zusätzlich angegeben. Es wird keine historische Priorität beansprucht.

| Gegenstand | Einordnung | Ergebnis und Grenze |
|---|---|---|
| $\pi$ und 3145517 | A · NUMERISCHE ÄHNLICHKEIT | [Strukturprüfung](COLLATZ_PI_STRUKTURPRUEFUNG_RUNDE_20.md). Die behauptete Minimalität im Gesamtsystem ist widerlegt. |
| $\pi$ im Kreischarakter | B und C · NEUE MATHEMATISCHE FOLGERUNG | Radiant ist eine Konvention. Die Phasenabschätzung unten beschränkt die Verteilung einzelner Zustände. |
| $\mathrm e$ | C · ANWENDBARES THEOREM | In Matveev entsteht $(2\mathrm e k)^{-\kappa}$ durch Exponentiation von $-\kappa(1+\ln(2k))$. Im endlichen Längentest werden Logarithmusgrenzen zurückübersetzt. |
| Euler–Mascheroni-Konstante $\gamma$ | B · STRUKTURELLE ÄHNLICHKEIT | Robin benötigt $e^\gamma$ für die Teilersumme. Eine entsprechende asymptotische Teilersummenformel für die Collatz-Zähler wird hier nicht benutzt. |
| Primzahlkonstanten, $\zeta(s)$ | B · STRUKTURELLE ÄHNLICHKEIT | Primzahlbewertungen entscheiden q exakt. Keine Annahme statistischer Unabhängigkeit von B und D ist gerechtfertigt. Insbesondere wäre $1/\zeta(2)$ als Wahrscheinlichkeit ihrer Teilerfremdheit kein Satz über diese Wörter. |
| $\ln2,\ln3,\alpha=\log_2 3$ | C · ANWENDBARES THEOREM | Exakte Wachstumsbilanz, Kreisrotation, Kettenbrüche und Rhins spezielle Linearform. [Anwendungen](COLLATZ_BEKANNTE_THEOREME_RUNDE_20.md). |
| Fibonacci, Lucas, goldener Schnitt $\varphi$ | C für die Wortzählung, B für das Ausschlussziel | Die gewöhnlichen Masken ohne OO haben diese Zählstruktur. Sie sagt nichts über die Ganzzahligkeit des periodischen Starts. |
| Entropie, geometrische Gewichte | C · ANWENDBARES THEOREM | R06 benutzt $\rho\ln\rho-(\rho-1)\ln(\rho-1)$ als mittlere Codelänge in natürlichen Einheiten bei Mittelwert $\rho=A/k$. T01 zählt tatsächlich belegte Gruppen. |
| 2-adische und 3-adische Dynamik | C · ANWENDBARES THEOREM | Vorwärts- und Rückwärtsklassen, p-adische Summe für periodische Wörter, Primteiler des Restnenners außerhalb von 2 und 3. |
| Ergodentheorie | B für typische Starts, C für die eigene Phasenrechnung | Die Verteilung eines zufälligen Starts entscheidet keine Ausnahmeperiode. Die folgende Rechnung mittelt auf genau einer Periode. |

## Wortzählung und Rekursion

Ohne festgelegten Start hat jede endliche gewöhnliche Maske ohne OO eine nichtleere Klasse. Die Anzahl $a_t$ erfüllt $a_0=1$, $a_1=2$ und $a_t=a_{t-1}+a_{t-2}$ durch die Anfänge H oder OH. Daher $a_t=F_{t+2}$. Bei zyklisch markierten Positionen ist die Anzahl $\operatorname{tr}(Q^t)=L_t$ für $Q=\left(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\right)$ mit Symbolen H,O. Das folgt durch Schließen eines Kantenwegs und $Q^2=Q+I$. Die Eigenwerte sind $\varphi$ und $-1/\varphi$. Gezählt werden markierte Masken, keine Quotienten nach Rotation. Bei k O und A H mit festem erstem O ist die genauere Zahl $\binom{A-1}{k-1}$, da die k positiven Lücken A ergeben. Mit Möbius-Inversion verbleiben
$$
\sum_{d\mid\gcd(k,A)}\mu(d)\binom{A/d-1}{k/d-1}
$$
primitive Exponentenwörter. Jedes nichtprimitive Wort ist eine Wiederholung seines eindeutigen primitiven Grundworts. Das erklärt den Teilerindex d. Die Identität $\sum_{d\ge1}\mu(d)d^{-s}=1/\zeta(s)$ für reelles $s>1$ folgt aus dem absolut konvergenten Eulerprodukt und ist hier nur ein struktureller Bezug. Die endliche Inversion benötigt keinen Zetawert.

Die affinen Blockmatrizen $\left(\begin{smallmatrix}3&1\\0&2^a\end{smallmatrix}\right)$ haben im Produkt in Zeitreihenfolge mit spätester Matrix links die Einträge $3^k,B,0,2^A$. Die Differenz der Diagonaleinträge ist D. Bei r Wiederholungen wird B mit $\sum_{j=0}^{r-1}3^{k(r-1-j)}2^{Aj}$ multipliziert, ebenso D. Die Folge der Faktoren erfüllt die lineare Rekursion mit charakteristischem Polynom $(X-3^k)(X-2^A)$. Dies ist eine verallgemeinerte Lucas-Folge. Der gekürzte Nenner bleibt gleich. Diese zweite Rekursion hat andere Wurzeln als die Maskenzählung.

## Kreis, Fourier und tatsächliche Abstände

**NEUE MATHEMATISCHE FOLGERUNG, nicht formalisiert.** Setze $u_i=\log_2(x_i/N)$, $e_i=\log_2(1+1/(3x_i))$ und $E=\sum_i e_i$. Dann $u_{i+1}=u_i+\alpha-a_i+e_i$. Für ganze $m\ne0$ sei $\chi_m(u)=\exp(2\pi\mathrm i m u)$ und $Z_m=k^{-1}\sum_i\chi_m(u_i)$. Weil die Zeitverschiebung die Summe erhält, folgt
$$
(1-\chi_m(\alpha))Z_m=\frac{\chi_m(\alpha)}k\sum_i\chi_m(u_i)(\chi_m(e_i)-1).
$$
Mit $|\exp(\mathrm i t)-1|\le |t|$ und $E<k/(3N\ln2)$ folgt
$$
|Z_m|\le\frac{\pi |m| E}{k|\sin(\pi m\alpha)|}
<\frac{\pi |m|}{3N\ln2\,|\sin(\pi m\alpha)|}=:b_m.
$$
Der Nenner ist positiv, weil $2^p=3^q$ für positive ganze p und q unmöglich ist. Große Frequenzen mit kleinem Sinus müssen gesondert behandelt werden. Für jede feste Frequenz verschwinden die Mittel in Familien mit $N\to\infty$. Durch Approximation stetiger Kreisfunktionen mit trigonometrischen Polynomen, anschließend der Intervallindikatoren von oben und unten, folgt Gleichverteilung der empirischen Phasenmaße. Dies ist die Maßversion des Weyl-Kriteriums. Eine einzelne endliche Periode wird nicht als gleichverteilt ausgegeben.

Für die zeitliche Autokorrelation gilt ferner bei $h\ge1$
$$
\left|\frac1k\sum_i\chi_m(u_{i+h})\overline{\chi_m(u_i)}-\chi_m(h\alpha)\right|
\le2\pi |m|h E/k.
$$
Denn über die k Fenster der Länge h wird jedes $e_i$ genau h-mal summiert. Setzt man $h=k$, ist die Korrelation exakt eins. Die Abschätzung ist dann mit $k\alpha=A-E$ verträglich. Sie erzwingt keinen positiven Abschlussfehler.

**Endlicher Rangtest.** Für eine Kreismitte v, Radius $0<w<1/2$ und ganzes $L\ge2$ sei p der Anteil der Phasen im offenen Bogen. Der Fejér-Kern
$$
K_L(s)=L^{-1}\left|\sum_{j=0}^{L-1}\chi_j(s)\right|^2
=1+2\Re\sum_{j=1}^{L-1}(1-j/L)\chi_j(s)
$$
liegt überall unter oder bei L und außerhalb des Bogens nach Verschiebung unter oder bei $1/(L\sin^2(\pi w))$. Die Fourierabschätzung liefert deshalb
$$
p\ge\frac{1-2\sum_{j=1}^{L-1}(1-j/L)\min(1,b_j)-1/(L\sin^2(\pi w))}{L}.
$$
Nur positive rechte Seiten schränken ein. Wählt man $v=1-w$ und $M/N<2^{2-2w}$, gibt es im Bogen $(1-2w,1)$ keine zweite logarithmische Lage. Daher liegen mindestens kp Zustände in $2^{1-2w}N<x_i<2N$ für p als tatsächlichen Bogenanteil. Ihre gewöhnlichen Abstände sind strikt negativ und größer als $-(2-2^{1-2w})N$. Bei hohen Perioden können dagegen mehrere Zweierpotenzschichten denselben Winkel haben. Alle geraden Zustände $2^sN$ haben dieselbe Phase wie N. Die Nullstelle lässt sich durch den Winkel allein nicht identifizieren.

Für eine Familie mit $M/N\le R<2^{2-2w}$ und $N\to\infty$ tendiert der Anteil in diesem offenen Intervall gegen $2w$. Das betrifft ungerade Zeitstellen. In der gewöhnlichen Folge hat die Phase von $x_i$ das Gewicht $1+a_{i-1}$, da auch der vorangehende gerade Block diese Phase trägt. Die ungewichtete Rechnung darf nicht stillschweigend übertragen werden.
