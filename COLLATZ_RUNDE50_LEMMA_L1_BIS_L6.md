# Befunde zu den sechs Beratungsfragen

|Kandidat|Resultat|Prüfebene|
|---|---|---|
|L1|Gemeinsame Extrema dominieren getrennte. Strikte Trennung bei 1213 und systematische Innenlücken.|Lean für Schlussregeln und Lückenkern, Python und Papier für Konstruktionen|
|L2|Jede endliche Primliste und feste Polynomfamilie erlaubt beliebig lange wachsende Wiederbesuche in derselben Merkmalsklasse.|Lean für vorgegebenes m und Rangannahme, Auswahl von m auf Papier|
|L3|Summierbarkeit am Entropieexponenten und quantitative zeitliche Zählgrenze.|Papier aus W23, W24, W25, W34|
|L4|Exakte Wiederholungsreserve und simultane Bewertung bei Typwechsel.|Lean für Block und Determinante, Bewertungen auf Papier|
|L5|Disjunkte Ketten sind bei verschiedenen Zielen automatisch gegeben. Geordnete Kosten liefern eine obere Hülle.|Lean Eindeutigkeit, Papier für Kosten|
|L6|Randterm verschwindet beim Schluss, rationaler Korridor liefert Nenneruntergrenzen.|Papier und exakte Ganzzahlzertifikate|

## L6 im Detail

Für Start n und Ende m ist die Differenz der Änderungen von $\log_2(x+1)$ und $\log_2 x$ der [Randterm](COLLATZ_RUNDE50_ERHALTUNGSSATZ.md). Jede gerade Quelle einer Zusatzperiode ist mindestens 2N. Also
$$\alpha<h/k\le U=\alpha/\log_2((2N+1)/(N+1)),\quad h=A-k.$$
Die Breite ist $\alpha(1-L(2N))/L(2N)$. Bei mindestens zwei verschiedenen geraden Quellen ist die rechte Gleichheit unmöglich. Die Nennerprüfung erlaubt sie vorsichtshalber. Der äquivalente offene Untertest lautet $2^{h+k}>3^k$. Die obere Bedingung ist $(2N+1)^h2^k\le(N+1)^h3^k$.

|N mindestens|p/q unter α|a/b über U an der Schwelle|Mediant h/k|
|---:|---:|---:|---:|
|7|1/2|2/3|3/5|
|4000000|389/665|4069/6956|4458/7621|
|549755813888|65049/111202|46408/79335|111457/190537|

[check.py](tools50/check.py) prüft $aq-bp=1$, die beiden Außengrenzen und die Zulässigkeit des Medianten am angegebenen N. Zwischen den Nachbarn hat jeder Bruch mit positivem Nenner die Form $(ip+ja)/(iq+jb)$ mit positiven ganzen Koeffizienten durch Inversion der unimodularen Matrix. Somit ist der Mindestnenner mindestens q+b. Für größere N sinkt U und der Mediant kann entfallen. Kein Zeuge für einen Zyklus. Die strengere Kettenabschätzung steht in [Kompensation](COLLATZ_RUNDE50_KOMPENSATION.md).

**Nachprüfung L5.** Für N=47+2916j und x=791+49152j trifft der Bedarf 299 das alte Intervall. Durch die feste Zuweisung der einzigen mittleren Halbierung steigt die untere Grenze von 227 auf mindestens 731 oder die Liste wird leer. [Beweis und Reichweite](COLLATZ_RUNDE50_KOMPENSATION.md).
