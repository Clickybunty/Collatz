# Hypothetischer positiver Collatz-Zyklus – These und Antithese

14. Dezember 2026 · [Konstruktionen und Prüfcode](KONSTRUKTIONSVERSUCHE_COLLATZ.md) · [Übergabe](UEBERGABE_AN_CHATGPT_ZYKLUSFORSCHUNG.md)

## Runde 1 – Kann man die gesamte Periode direkt konstruieren?

**Behauptung.** Die Suche nach einem weiteren positiven Zyklus lässt sich für jede Länge ohne Startwertgrenze entscheiden.

**These und Konstruktion.** Für ein nichtleeres Wort $w=(a_0,\ldots,a_{k-1})$ positiver Exponenten setze $S_j=\sum_{i<j}a_i$, $A=S_k$, $D=2^A-3^k$ und $B_0=0$, $B_{j+1}=3B_j+2^{S_j}$. Aus $2^{S_{j+1}}x_{j+1}=3(2^{S_j}x_j)+2^{S_j}$ folgen

$$
B=B_k=\sum_{j<k}3^{k-1-j}2^{S_j},\qquad 2^Ax_k=3^kx_0+B.
$$

Der einzige formale Fixpunkt ist $B/D$, positiv genau für $D>0$. Für ein neues Minimum $N>1$ muss $a_0=1$ gelten, denn $(3N+1)/4<N$. Also $N\equiv3\bmod4$, und kein ungerader Nachfolger ist durch 3 teilbar. Damit $N\equiv7,11\bmod12$. Der letzte Exponent ist mindestens 2, da eine einzige Halbierung das ungerade Glied vergrößert. Die letzte gewöhnliche Operation ist $2N\to N$.

**Antithese und Beweis.** Bei Schluss gilt $2^A=\prod_i(3+1/x_i)$ und somit $3^k<2^A<4^k$. Das lässt je $k$ endlich viele Wörter. Ist $B^{(i)}$ der volle Zähler der bei $i$ beginnenden Rotation, so ergibt das Verschieben der Summe

$$
3B^{(i)}+D=2^{a_i}B^{(i+1)}.
$$

Da $D$ teilerfremd zu 6 ist, bleibt $g=\gcd(D,B^{(i)})$ konstant. Alle Zähler sind ungerade. Auf der rationalen Schleife haben daher alle Zustände denselben gekürzten Nenner $q=D/g$ und die Zweierbewertungen sind exakt. Entweder sind alle ungeraden Zustände ganzzahlig oder keiner. Selbst die geraden Zwischenwerte behalten den ungeraden Nenner. Bei einem primitiven Wort sind alle Rotationswerte verschieden, denn ein gleicher Wert legt über die Bewertung dieselbe Fortsetzung fest. Rotation zum kleinsten Zähler garantiert das strikte Minimum. Somit prüft $q=1$ zusammen mit $k>1$, Primitivität und $D>0$ alle Anforderungen. Die Eins könnte in einem solchen Wort nicht vorkommen, da sie sofort wieder 1 ergibt.

**Gegenprobe.** Der einzige Einzelfixpunkt folgt aus $(2^a-3)N=1$. Potenzen eines kürzeren Wortes liefern keinen neuen Fixpunkt, weil strenge Monotonie eine erste Verschiebung bei Wiederholung in derselben Richtung fortsetzt. Die vollständige Tabelle in der Konstruktionsdatei liefert keinen neuen Treffer für $2\le k\le10$.

**Status – BEWIESEN** für jede vorgegebene endliche Länge als Entscheidungsverfahren und für den geprüften Bereich als Ausschluss. **OFFEN** bleibt die unbeschränkte Länge.

**Austausch und nächster Schritt.** Die Konstruktion erreicht starke Kürzung bei $13/11$ und ein höheres Minimum bei $319/13$. Der Ausschluss verlangt nun eine gemeinsame Grenze für Nähe zur Ganzzahligkeit, Höhe und Wiederholungen im Wort.
