# Runde 31 · Ein gemeinsamer Rückkehrwert

**MATHEMATISCH BEWIESEN.** Am globalen Minimum $N=x_0>1$ setze $\eta=1/N$, $r_i=x_i/N$, $\delta_i^s=d_i^s/N$. Dann
$$r_0=r_k=1,\quad r_i\ge1,\quad 2^{a_i}r_{i+1}=3r_i+\eta,\quad
2^{S_i}r_i=3^i+\eta B_i^{\rm prä}.$$
Die letzte Formel folgt durch Induktion mit $B_0^{\rm prä}=0$, $B_{i+1}^{\rm prä}=3B_i^{\rm prä}+2^{S_i}$. Derselbe Zusatzterm an jeder Stelle ist wesentlich. Variable Beiträge würden gewichtete Summen unterschiedlicher Größen erzeugen. Bei Rückkehr gilt $G=\eta B_k^{\rm prä}$. Für positive rationale Schließung ist η eindeutig. Ganzzahliges N ist genau G03. Denn aus $G\mid B_0$ für den Vollrotationszähler folgt wegen ungeradem G die Teilbarkeit aller Rotationen, deren Quotienten ungerade sind. Bei primitiver Rotation und Minimum über 1 erhält man den Zusatzzyklus. Die Minimumslage ist bei einem beliebigen vorgegebenen Schnitt zusätzlich zu prüfen.

## Gitter und Intervalle

$z_i=N(r_i-1)$ und $N\delta_i^s=z_{i+s}-z_i$ identifizieren sämtliche Dreiecke aus P1. Bei ungeradem N sind $Nr_i$ genau dann sämtlich ungerade ganze Zahlen, wenn die ersten $N\delta_i^1$ gerade ganz sind. Das folgt durch Teleskopieren ab 0. Die übrigen geraden Sehnen sind dann redundant. Bei der vollständigen Rekursion liefert ungerader Nachfolger automatisch die exakte Bewertung. Ohne Rekursion bleiben Bewertung, Dreierklassen und Lauftransport echte Zusatztests. Die gemeinsame normierte Maschenweite ist $2/N$, kein frei wählbarer Nenner pro Position.

Aus P2 gilt $L_i\le r_i\le U_i$ sowie $L_j-U_i\le\delta_i^s\le U_j-L_i$ für $j=i+s\bmod k$. Bei bekannter Orientierung gilt außerdem $|\delta_i^s|\ge C_i^s/H$ und für beliebige verschiedene Positionen mindestens $2/H$. Der Zustand mit Rang j ab null liegt wenigstens bei $1+2j/H$. Stärker verlangt ein gemeinsamer Rangkontext M02 geteilt durch H. Die Breite ist $W/N$. Alle Gittertests mit vorgegebenem N sind durch Multiplikation exakt die alten Tests. Mit bloßem H bleiben notwendige Relaxationen, da die verschiedenen Grenzen nicht unbedingt beim selben N erreichbar sind.

**Mindestabweichung.** Für $0<i<k$ ist $r_i-1\ge2/N$. Für $N\ge13$ sogar $4/N$. Denn bei $x_i\ge(4N-1)/3$ ist die Differenz mindestens $(N-1)/3\ge4$. Darunter muss die Tiefe 1 sein, sonst folgt ein Wert unter N. Also gilt wie am Minimum $x_i\equiv3\bmod4$. Gleiche Parität der Eingangstiefen erhöht in diesem unteren Bereich den Abstand auf wenigstens 12 durch die gemeinsame Dreierklasse. [min900](formal/lean/CollatzFormal/Three.lean) deckt die Voraussetzung. Das beweist eine notwendige Trennung ohne Zyklusausschluss. Eine von N unabhängige positive Lücke für **alle** inneren Positionen folgt daraus nicht.

## Letzter Vorgänger

Für $3y+1=2^aN$, $y>N$ ist $a\ge2$. Genau die geraden a ab 2 kommen arithmetisch für $N\equiv1\bmod3$ in Betracht, die ungeraden ab 3 für $N\equiv2\bmod3$. Bei $3\mid N$ gibt es keinen. Jede solche Lösung ist ungerade und hat exakte Tiefe a. Für einen Zyklus muss zusätzlich $2^aN\not\equiv1\bmod9$ gelten, sonst ist y durch 3 teilbar. Beim Schritt $a\mapsto a+2$ wächst y zu $4y+1$, also entfällt jede dritte Möglichkeit. Die Höhe begrenzt $2^a\le(3M+1)/N$. Das sind lokale Bedingungen, keine Existenzgarantie.

$$r_{k-1}-1=(2^a-3-\eta)/3\ge(1-\eta)/3.$$
Für ungerades a ist die Untergrenze $(5-\eta)/3$. Jeder Rückweg über $2^aN$ passiert im klassischen Modell 4N und 2N. Die direkte Erzeugung von 4N durch Verdreifachung ist genau der Fall a=2. Siehe [Runde 21](COLLATZ_RUECKKEHRSTRUKTUR_RUNDE_21.md) und [Runde 22](COLLATZ_RUECKWAERTSSTRUKTUR_RUNDE_22.md).

**REDUNDANT als Vollkriterium.** Beim Kontrollfall lautet das Profil $(1,31/19,49/19)$ mit $\eta=5/19$. Wahl von N=19 gäbe zwar ungerade Gitterpunkte, aber den falschen Zusatzterm $1/19$. Exakte Rückkehr allein erzwingt N=19/5. Periodische Dezimalstellen haben keine Bedeutung. Der Nutzen der Normierung liegt in vergleichbaren relativen Schranken und im Sichtbarmachen des gemeinsamen Maßstabs. Eine weitere unabhängige Schließungsbedingung ergibt sich daraus nicht.
