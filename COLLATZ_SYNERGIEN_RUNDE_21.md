# Runde 21 · Gemeinsame Erfüllbarkeit und Grenze der Verteilungsmethode

## Ein quantitatives Hindernis für beide Typen

Setze $\alpha=\log_2 3$, $\beta=\log_2(10/3)<2$ und definiere die Menge
$$
E=\{n>1\text{ ungerade}:\ \forall k\ge1,\ A_k(n)\le\beta k\}.
$$
**ÄQUIVALENZ** nach [`universalBalance`](formal/lean/CollatzFormal/OrbitDrift.lean). Alle positiven Starts erreichen 1 genau dann, wenn E leer ist. Jeder Start in E vermeidet 1, weil er sonst schließlich nur Tiefe 2 besäße. Die Umkehrung für jeden einzelnen Start wird nicht benötigt. Unter einer Ausnahmebahn wähle ihr kleinstes jemals auftretendes ungerades Glied n. Es kann kein Vorwärtsglied kleiner sein, und 1 wird nie erreicht. Ab dort gilt für jedes k die stärkere Bedingung
$$
A_k(n)\le k\log_2(3+1/n).
$$
Die Wahl ist bei beiden Typen möglich. Bei Flucht gibt es sogar unendlich viele solche Stellen, indem man jeweils das Minimum des verbleibenden Schwanzes ab der nächsten Stelle wählt. Die zugehörigen Werte wachsen streng. Bei einer Periode ist das zyklische Minimum ausreichend.

**MATHEMATISCH BEWIESEN.** E besitzt natürliche Dichte null und logarithmische Dichte null. Genauer gilt mit der [Rate I](COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md) und $X\ge2$ für die ersten X ungeraden Starts
$$
\#\{0\le j<X:2j+1\in E\}\ \le\ 2e^{I(\beta)} X^{1-I(\beta)/(\beta\ln2)}.
$$
Wähle $k=\lfloor\log_2 X/\beta\rfloor$ und $b=\lfloor\beta k\rfloor$. Das Ereignis $A_k\le b$ hängt nur von den nächsten b T-Bits ab. Es ist periodisch in j mit Periode $2^b\le X$, und in einem vollen Block ist der Anteil höchstens $e^{-kI(\beta)}$. Aufrunden auf volle Blöcke liefert höchstens $(X+2^b)e^{-kI(\beta)}$ Treffer, auch bei $k=0$ mit dem leeren Wort. Einsetzen ergibt die Behauptung. Der Exponent liegt strikt unter 1. Partielle Summation zeigt sogar $\sum_{n\in E}1/n<\infty$. Die variable Länge wurde hier über vollständige Perioden kontrolliert, ohne Austausch zweier Grenzwerte.

**Weitere notwendige Bedingung für Typ B.** Für die streng wachsenden Schwanzminima $m_j$ einer Fluchtbahn folgt daher $\sum_j1/m_j<\infty$ und $m_j\gg j^{1/(1-I(\beta)/(\beta\ln2))}$ durch Umkehrung der Zählgrenze. Sogar jede feste Schwelle $\alpha<s<\beta$ darf in dieser Potenz anstelle von $\beta$ verwendet werden, weil ab hinreichend großen Minima $\log_2(3+1/m_j)<s$ gilt. Die Zählung mit s ist identisch. Dies ist eine Aussage über die Nummer der Minima, keine Wachstumsschranke für jeden gewöhnlichen Zeitpunkt.

**Warum die Lücke bestehen bleibt.** Für jede endliche Länge L erzwingt die Klasse $n\equiv-1\bmod2^{L+1}$ während L Schritten $A_i=i$, also durchgängiges Unterschreiten der Schwelle. Diese offenen Präfixe können nachweislich zur 1 fortgesetzt werden. Der Schnitt dieser speziellen Klassen enthält nur den 2-adischen Wert $-1$. Für die Vereinigung aller erlaubten Präfixe jeder Länge fehlt ein Beweis, dass ihr Schnitt keinen positiven ganzzahligen Start enthält. Dichte null und sogar summierbare Kehrwerte sind mit einer nichtleeren Menge vereinbar.

## Dieselben Daten, verschiedene Quantoren

| Eigenschaft | Zusätzliche primitive Periode | Nicht schließlich periodische Bahn |
|---|---|---|
| Mindeststelle | Zyklisches Minimum | Unendlich viele steigende Schwanzminima |
| Grenzbilanz | $\alpha<A/k<\beta$ | $\limsup A_k/k\le\alpha$ |
| Korrektur | Positive periodische Mittelung | Summe höchstens logarithmisch |
| Rückkehr | $2N$ zur Zeit $k+A-1$, dann N | Kein $2x_i$ nach dem Besuch von $x_i$ |
| Ganze Schließung | $D>0$, $q=1$, primitive Maske | Kein geschlossener Abschnitt |
| Gemeinsame Beschränkung | Jede Mindeststelle liegt in E | Jede Schwanzmindeststelle liegt in E |

Die einzelnen Masken beider Typen müssen die formalen Restklassen erfüllen. Das Startgesetz ordnet jeder endlichen Maske positive Masse zu und entscheidet keine unendliche Realisierung. Die [Rückwärtskonstruktion](COLLATZ_RUECKKEHRSTRUKTUR_RUNDE_21.md) verdeutlicht, warum E mit dem gesamten Komplement von $\mathcal R$ nicht gleichgesetzt werden darf. Falls dieses Komplement nichtleer ist, trifft es jede feste Maske, auch eine mit sofortiger Überschreitung von $\beta$. E vermeidet solche Masken. Die Zählgrenze für E beweist somit keine Dichte-eins-Aussage für $\mathcal R$.

## Anschluss an den Forschungsbestand

Der [Katalog](COLLATZ_BEDINGUNGSKATALOG.md), das [Register aller 156 Einträge](COLLATZ_LEAN_STATUS_156.md) und die [Geltungsbereiche bis Runde 20](COLLATZ_SYNERGIEN_RUNDE_20.md) bilden die Grundlage. Diese Zuordnung ist keine erneute Einzelverifikation aller Einträge.

- 00–04, A–F betreffen Schritte, Extremstellen, Übergänge, Fenster und Wörter. Die affine Präfixgleichung gilt auch vor jeder Wiederholung. Globale zyklische Maxima und Rückwärtsstellen dürfen bei einer Fluchtbahn nicht eingeführt werden.
- G–I liefern Produkt, Schließung, Momente und Packung. G03 bleibt dem vollen Wort vorbehalten. Die Startmomente beschreiben eine andere Grundmenge als die zyklischen Momente.
- J–O betreffen Höhenverhältnisse, Ränge, Phasen, Kontexte, Bewertungen und Gegenmodelle. J06 und `firstReturnStrongerGap` filtern bereits geschlossene Zeugnisse. Im Fluchtfall ersetzt die [uniforme Phasenabschätzung](COLLATZ_UNENDLICHES_WACHSTUM_RUNDE_21.md) die periodische Randbedingung durch einen beschränkten Randfehler.
- P–S betreffen Überlappungen, Differenzen, Nenner, Entropie und Gruppen. R06 und die Rate I enthalten denselben Kompositionsterm. Nur im Startgesetz wird mit $2^{-A}$ gewichtet. Auf der Periode wird mit tatsächlichen Rotationshäufigkeiten gezählt.
- T01–T03 und die weiteren T-Bedingungen behalten ihre Größen-, Familien- und Kontextvoraussetzungen. T01 liefert die Längentests aus Runde 20. T02 und T03 beschränken relative Extremhöhen. [Der Rhin-Schluss](COLLATZ_RHIN_AUDIT_RUNDE_21.md) bleibt vom externen Eingang abhängig.
- Runden 18–20 liefern `offsetStep`, `clockNext`, `hitUnique`, `maskIff`, `timedMask`, die bedingten Gitter, `Word.maskClearance` sowie `Word.residueJump` und `Word.localJump`. Die [Zyklusprüfung](COLLATZ_ZYKLEN_UND_DRIFT_RUNDE_21.md) trennt offene Endmasken von $DN=B$. Die Zweierklasse kann ohne Kenntnis der Primteiler von D bestimmt werden. Ein fehlender Primfaktor ab 5 ist damit nicht erzwungen.

**OFFEN.** Für Typ A fehlt ein Ausschluss von $q=1$ bei jedem primitiven Wort der Länge größer eins mit $D>0$. Für Typ B fehlt der Ausschluss einer positiven ganzzahligen Realisierung mit dauerhaft geringem Halbierungsbudget. Eine gemeinsame hinreichende und notwendige Aussage ist die Leerheit von E. Die Wippe hat die Frage damit auf das Überschreiten einer festen Schwelle an mindestens einer endlichen Stelle pro Start reduziert. Ein Beweis dieser Überschreitung für jeden Start liegt nicht vor.
