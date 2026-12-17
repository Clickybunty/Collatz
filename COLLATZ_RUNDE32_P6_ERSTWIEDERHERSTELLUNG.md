# Runde 32 · Das erste Vielfache und die letzte Halbierungskette

Sei $N>1$ ungerade. Für $t>0$ bezeichnen $\tau,\sigma,\theta$ die ersten Zeiten von $X_t<N$, $N\mid X_t$ und $X_t=2^aN$ mit $a\ge2$. Zusätzlich sei T die erste positive Rückkehr zu N. Leere Treffermengen haben Infimum unendlich. Klassische Schritte werden einzeln gezählt.

## Erster Treffer

**MATHEMATISCH BEWIESEN.** Eine Halbierung kann keine neue N-Teilbarkeit erzeugen. Also entsteht der erste positive Treffer durch $3y+1$ an einem ungeraden y, da der Start selbst ungerade ist. Schreibe $X_\sigma=2^a mN$ mit $a\ge1$ und m ungerade. Dann $3\nmid mN$, $y=(2^amN-1)/3$, und nach genau a Halbierungen erreicht man den ungeraden Kern mN. Die Zeit der i-ten Rohoperation ist $i+S_{i-1}$ bei Zählung ab i=1. Daher
$$\sigma=\min_{i\ge1,\ N\mid P_i}(i+S_{i-1}).$$
Kein innerer Offset vor diesem i ist null modulo N. Am Treffervorgänger gilt $\gcd(y,N)=1$ und $y\equiv-1/3\bmod N$. Jeder spätere Halbierungstreffer hat diese Vorgängerinformation im Allgemeinen verloren. Der erste Treffer ist nie N oder ein ungerades Vielfaches. Ist $m>1$, so $m\ge5$ und $X_\sigma\ge10N$. Bei $m=1,a=1$ läge $y<N$. Dieses Ereignis kann einer ersten Unterschreitung nicht vorausgehen.

**Zusätzliche Präfixschranke.** Setze $t_i=3^i/2^{S_i}$. Solange alle ungeraden Eingänge mindestens N sind, gilt bei einem ersten Treffer
$$t_i<m\le t_i(1+1/(3N))^i.$$
Am inneren Treffer eines Zyklus gilt sogar $m<\rho t_i$ wegen mindestens einer ausstehenden positiven Korrektur. Ein Intervall ohne zulässigen dreierfreien ungeraden Quotienten schließt die ganze Trefferlage aus. Enthält es nur 1, muss der Treffer eine exakte Rückkehr sein. Enthält es nur Werte ab 5, ist eine unmittelbare Rückkehr unmöglich. Die Schranke prüft ein Intervall ohne den vollständigen Offset zu berechnen. An jeder Zwischenstelle mit vorgegebenem m muss zusätzlich $N\mid P_i$ gelten und für den Komplementärweg ebenfalls. Diese Bedingungen sind schwächer als der vollständige Affintest.

## Reihenfolgen

* Bei endlichem θ gilt $\sigma\le\theta<T<\infty$ mit $T=\theta+a$ für $X_\theta=2^aN$. Eine frühere Rückkehr wäre periodisch und enthielte bereits einen früheren solchen Treffer, andernfalls gäbe es nie einen. Tritt vorher ein anderes Vielfaches ein, ist dessen ungerader Kern mindestens 5N. Ein früheres 2N würde bereits eine Rückkehr erzwingen.
* Ist T endlich und $\tau=\infty$, muss θ endlich sein. Dann ist N das Minimum der Periode. Entweder $\sigma=\theta$ oder $\sigma<\theta$ mit einem inneren Vielfachen. Der letzte klassische Abschnitt passiert genau $4N,2N,N$ nacheinander.
* Ist T endlich und τ endlich, so $\tau<T$. Bei endlichem θ folgt $\tau<\theta$, da die abschließende Halbierungskette nie unter N fällt. Eine Rückkehr allein über die erste Marke 2N ist nur nach Unterschreitung möglich. Wenn der Eintritt tatsächlich bei 2N beginnt, ist θ unendlich, weil der erste Umlauf sich wiederholt.
* Bei fehlendem T fehlt θ. Ein endliches σ darf vor τ liegen (31, 671) oder danach (83, 293, 347, 19151). Endliche positive σ und τ können nicht gleich sein. Bei $N=3$ ist σ unendlich und τ endlich. Ob ein Zusatzminimum mit unendlichem τ existiert, bleibt offen. Ein unendliches τ ohne Rückkehr würde allein noch keine Divergenz beweisen, da auch ein anderer Zyklus denkbar wäre.
* Sonderfall 1 mit $1,4,2,1$ hat $\sigma=\theta=1$, $T=3$, $\tau=\infty$.

## Alle Endtiefen

Für den letzten ungeraden Vorgänger eines Zusatzminimums gilt $y>N$, also $a\ge2$. Für $N\equiv1\bmod3$ kommen genau gerade a lokal in Betracht, für Rest 2 genau ungerade a, für Rest 0 keine. Die ungerade Lösung ist automatisch exakt bewertet. Als Zykluszustand muss $3\nmid y$ gelten, also $2^aN\not\equiv1\bmod9$. Jede dritte Möglichkeit der Paritätsklasse entfällt, denn $y(a+2)=4y(a)+1$. Bei gegebener vorletzter Tiefe b kommt
$$2^{a+b}N\equiv2^b+3\pmod9$$
hinzu. Für die Dreierfreiheit des vorvorletzten Zustands ist Gleichheit modulo 27 auszuschließen. Allgemein setzt ein Endstück v der Länge l mit Summe H den Vorgänger $(2^HN-P(v))/3^l$ voraus. Es verlangt Teilbarkeit modulo $3^l$ und für Dreierfreiheit Scheitern modulo $3^{l+1}$. Das gibt 27,81 und beliebige weitere Stufen. Die Zwischenintegralität folgt rückwärts durch Reduktion der längeren Kongruenz auf die kürzere (2 ist eine Einheit). Die früheren Zustände müssen jeweils über N liegen und vor Periodenschluss verschieden sein.

Bei genau r anfänglichen Einsen ist $N\equiv2^{r+1}-1\bmod 2^{r+2}$. Zusammen mit den Endklassen entsteht eine explizite CRT-Liste, beschränkt durch $N\le H_{HH}$, $2^aN\le3M+1$ und $x_r+1=(3/2)^r(N+1)$. Jede Folge von b abschließenden Zweien erzwingt $3^b\mid N-1$. Direkte Erzeugung von 4N ist nur a=2. Die letzte Strecke hat mindestens die relative vorgelagerte Höhe $(2^a-1/N)/3$. Die Rückkehr über einen ungeraden Vorgänger mit Tiefe a=1 scheitert an der Minimalität, nicht am bloßen Modulo-3-Test.

**Ausschlussgewinn.** Die Nichtnullbedingungen und die untere Schwelle 5N filtern die Lage eines ersten inneren Treffers. Ein Zyklus ohne solchen Treffer bleibt möglich. Alle Endbedingungen zusammen mit dem vollständigen Anfangsweg bis zum selben Vorgänger wären wieder G02/G03.
