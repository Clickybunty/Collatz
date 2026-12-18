# P7 · Was trotz der Schalenrechnung offen bleibt

Sei $N=x_0$ das Minimum eines primitiven Zusatzzyklus, $D=2^{A_\ell}-3^\ell>0$ beim ersten Schnitt und $d=D/3^\ell$. Dann gilt $x_\ell=(N+c)/(1+d)$ mit $c=B_\ell/3^\ell$.

* **Innen, ℓ<k.** Verschiedene ungerade Enden erzwingen $x_\ell\ge N+2$, also $c\ge dN+2(1+d)$. Jede obere Kehrwertgrenze W verlangt $(1+d)(1+2/N)\le\exp(W/3)$.
* **Am Ende, ℓ=k.** Es gilt $x_k=N$ und $c=dN$. Eine obere Grenze unter dem Preis eines positiven Überschusses genügt hier nicht. Notwendig ist $1+d\le\exp(W/3)$.

## A bedingt auf die Masse, B/D für die konkrete Schwelle

[uniquePower](formal/lean/CollatzFormal/Synthesis42.lean) beweist für jeden nicht fallenden Abschnitt ab n mit positivem Koeffizientenschnitt und $\sum_{i<j}1/x_i\le2$
$$\boxed{A_j=\lfloor\log_2(3^j)\rfloor+1}.$$
Denn $0<A_j\ln2-j\ln3\le\sum\ln(1+1/(3x_i))\le2/3<\ln2$. Positive ganzzahlige Exponenten liefern genau einen Kandidaten. Der Satz benötigt keine obere Längengrenze und setzt keine Primitivität voraus.

Die [gemeinsame Schalenrechnung](COLLATZ_RUNDE42_KOMPENSATION.md) liefert für einen hypothetischen Umlauf mit Minimum ab $2^{62}$ eine rationale Schranke $1987688174/10^9<2$. Für jedes Präfix vom Minimum bis einschließlich der ersten Periode gilt daher $A_j\le h_j+1$, und im positiven Fall steht das Gleichheitszeichen. Das umfasst sämtliche ersten inneren Schnitte und das Periodenende. Für den expliziten Höhenbereich ist diese Anwendung unabhängig von externen Verifikationsgrenzen. Die Übertragung auf alle Zusatzzyklen kann zusätzlich die [veröffentlichte Konvergenzprüfung](https://pcbarina.fit.vutbr.cz/) unterhalb $2^{71}$ verwenden. Diese Eingabe ist kein Projekttheorem.

**B · Gemeinsame Konsequenz.** Das Zählargument gilt auch für eine endliche Vereinigung verschiedener hoher Umläufe. Auf der Vereinigung ist U bijektiv, also addieren sich die positiven Logarithmusdifferenzen zu weniger als $\ln2$. Für jede nichtleere Teilfamilie stehen Gesamttiefe und Gesamtlänge daher ebenfalls in derselben eindeutigen Beziehung. Wiederholungen eines einzigen Umlaufs sind ausgeschlossen. Dies gibt keinen Widerspruch für eine einzelne Periode.

## Rückwärtige Mindestanforderungen C

Sei w ein festes Schlussstück des untersuchten Präfixes mit Länge b und Summe S. Bei Eintritt $x_{\ell-b}\ge L$ ist $y=x_\ell\ge(3^bL+B_w)/2^S$. Runde auf den kleinsten zulässigen Wert Y in der gemeinsamen Klasse auf, einschließlich ungerader Parität. Dann $c\ge(1+d)Y-N$. Im inneren Fall verlangt der Nutzen $Y>N+2$, im Endfall genügt $Y>N$. Erreicht der von N aus rückwärts berechnete Rest die Stelle ℓ, muss sein ganzzahliger Wert ebenfalls y sein. Bei ℓ<k endet das Präfix nicht am Ausgangspunkt.

Für eine Familie erzwungener verschiedener Quellen mit oberen Höhen $H_i$ verlangt die Kompensation zusätzlich $1+c/N\ge\prod_i(1+1/(3H_i))$. Diese Preise dürfen nur bereits gesicherte Umlaufstellen erfassen. Dieselbe Rückwärtsrechnung mit schon vollständigen Pfaddaten ist reine Umformung. Die positive Differenz $h_j+1-j\log_2 3$ kann bei freien Längen beliebig klein werden. Eindeutigkeit von A erzwingt weder die Teilbarkeit $D\mid B$ noch deren Scheitern. Ein universeller Konflikt der beiden voneinander unabhängig ermittelten Grenzen wurde nicht gefunden.
