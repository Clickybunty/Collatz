# Optimale Schranken für freie Fenster

**A.** Für $i+1<\ell$ ist $r_{i+1}/r_i=2^{a_i}/3$. Bei Tiefe eins beträgt die Summe höchstens 5/3. Bei Tiefe mindestens zwei folgt $r_i\le3/4$ und die Summe ist höchstens 7/4. Disjunkte Paare ergeben $c\le7\ell/24$ bei gerader Länge, sonst $c\le7(\ell-1)/24+1/3$. Der einzelne Rest deckt ℓ=1 ab. Das letzte Verhältnis zum Schnitt selbst ist ausgeschlossen.

## Beliebige Länge

Für ganzzahliges t, auch negatives, sei $E_t=2^{\lfloor t\alpha\rfloor}/3^t$. Wähle eine Maximalstelle p eines Fensters mit m Beiträgen ab s, $s+m\le\ell$. Weil $r_{s+j}/r_{s+p}\le1$, ist die Exponentendifferenz höchstens $\lfloor(j-p)\alpha\rfloor$. Daher

$$\sum_{j<m} r_{s+j}\le r_{s+p}\sum_{j<m}E_{j-p}\le H_m=\max_{0\le p<m}\sum_{j<m}E_{j-p}.$$

[peakBound, peakSum und localBlock](formal/lean/CollatzFormal/Cut41.lean) prüfen die obere Richtung mit rationalen Potenzen und natürlichem Logarithmus zur Basis 2 im Sinn von Nat.log. Für m=0 ist die leere Summe null.

|m|beste Lage p ab null|Hₘ|Hₘ/(3m)|
|---|---|---|---|
|2|1|7/4|7/24|
|3|0|23/9|23/81|
|4|1|119/36|119/432|
|5|0|319/81|319/1215|

**B · Schärfe als Supremum.** Wähle das globale obere Wort und s mit $\{(s+p)\alpha\}$ beliebig nahe rechts von null. Gleichverteilung sichert solche s. Für endlich viele Differenzen j−p bleiben sämtliche relevanten Abrundungen dann konstant, das Verhältnis ist jeweils exakt $E_{j-p}$. Die Spitze strebt gegen eins. Tatsächliche Gleichheit verlangt $s+p=0$, weil $2^a=3^i$ nur am Ursprung gilt. Somit sind Dreiermaxima am Anfang erreichbar, die Paar- und Vierermaxima nur Grenzwerte. Jede Folge endlicher Wörter kann separat realisiert werden.

## Gemeinsame Maximierung

Disjunkte m-Fenster und ein Rest liefern $3c\le\lfloor\ell/m\rfloor H_m+H_{\ell\bmod m}$ mit $H_0=0$. Überlappungen sind zulässig mit nichtnegativen Gewichten und Gesamtdeckung mindestens eins je Index, durch Vertauschen der Summen. Bei festen Positionen ist die punktweise globale Hülle stärker oder gleich, da ein einziges Wort sämtliche e gleichzeitig realisiert. Erneutes Addieren lokaler Verluste zu dieser Hülle würde doppelt zählen. Auch $H_m/(3m)$ hat denselben Grenzwert, denn der Gitterfehler gilt unabhängig von der Anfangsphase. Für fixierte Tiefen oder fehlende Exponenten werden stattdessen die tatsächlich erreichbaren Präfixsummen benötigt.
