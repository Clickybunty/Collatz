# Runde 22 · Gemeinsame Konsequenzen für beide Gegenbeispieltypen

## Dünne Startmenge, häufige Besuche

Die [Wortzählung](COLLATZ_AUSNAHMEMENGE_RUNDE_22.md) und die [Besuchszählung](COLLATZ_RUECKWAERTSSTRUKTUR_RUNDE_22.md) benutzen verschiedene Grundmengen. Erst die Injektivität der Stellen auf dem betrachteten Abschnitt verknüpft sie. Es folgt eine stärkere Höhenanforderung, wenn man die Schwelle mit der Länge variiert.

**MATHEMATISCH BEWIESEN.** Setze $\theta=\theta_\alpha=H(1/\alpha)/\ln2$ mit $\alpha=\log_2 3$. Dann gilt

- für eine hypothetische injektive U-Bahn ab festem n und $X_L=\max_{i<L}x_i$ bei hinreichend großem L
  $$
  X_L\gg L^{1/\theta}(\ln L)^{1/(2\theta)},
  $$
- für jede zusätzliche primitive Periode hinreichend großer Länge k mit ungeradem Maximum M
  $$
  M\gg k^{1/\theta}(\ln k)^{1/(2\theta)}.
  $$

Der Beginn der ersten Abschätzung darf vom festen Start abhängen. Die zweite ist eine uniforme Aussage für hypothetische Familien. Keine der beiden setzt eine Existenz voraus.

### Beweis

Für große L setze $s=\alpha+1/\ln L$. Damit liegt s im festen kompakten Intervall $[\alpha,\beta]$ innerhalb von $(1,2)$. Die obere Schranke für $E_s$ gilt gleichmäßig dort. Im Hilfsbeweis sind die Varianzen nach unten positiv beschränkt, die Binomialschranke ist gleichmäßig durch Stirling und der Faktor $(1-p)/p$ bleibt echt unter 1. Ferner $\theta_s=\theta+O(1/\ln L)$ durch den Mittelwertsatz.

Bei einer injektiven Bahn gilt für alle j
$$
F_j^{(s)}=sj-A_j
=(s-\alpha)j-R_j+\log_2(x_j/n)
\ge j/\ln L-C\ln(j+1)-\log_2 n-C
$$
mit absolutem C durch Sortierung der verschiedenen ungeraden Werte. Für $j\ge L$ ist die rechte Seite schließlich wachsend. Daher ist das Minimum über alle $j\ge L$ mindestens $L/(2\ln L)$ für hinreichend großes L. Das Anfangsminimum ist höchstens null. Wie in der Besuchszählung kann jeder Anstieg des laufenden Schwanzminimums höchstens $s-1$ betragen und verlangt eine Stelle in $E_s$. Bei rationalem s mögliche Gleichstände stören diese Richtung nicht. Es gibt also $\gg L/\ln L$ verschiedene Starts in $E_s$ bis $X_L$.

Für die erste Periode setze $L=k$. Die [Sortierschranke](COLLATZ_PRAEFIXSCHWELLEN_RUNDE_22.md) gibt $A-k\alpha=O(\ln(k+1))$ unabhängig von N. Damit ist $sk-A\ge k/(2\ln k)$ für hinreichend großes k. Die Defizitsumme wächst bei jeder Wiederholung um genau diesen Betrag. Das Minimum über den verbleibenden Schwanz steigt über einen Umlauf um denselben Betrag. Die k Stellen sind verschieden, also erhält man dieselbe Untergrenze für die Anzahl in $E_s$ bis M.

Schreibe X für das jeweilige Maximum. Bei $X\ge L^2$ gilt die Behauptung unmittelbar, denn $\theta>1/2$ (beispielsweise $1/2<1/\alpha<2/3$ und $H(2/3)>(\ln2)/2$). Andernfalls $L\le X<L^2$ und $X^{\theta_s}=O(X^\theta)$. Die obere Zählgrenze liefert
$$
L/\ln L\ll X^\theta/(\ln L)^{3/2}.
$$
Umstellen beweist beide Behauptungen. Der Logarithmusgewinn beruht auf der gemeinsamen Verwendung aller Präfixbarrieren und der variierenden Besuchsschwelle.

## Was gemeinsam geprüft werden darf

Der [Bedingungskatalog](COLLATZ_BEDINGUNGSKATALOG.md), das [Einzelregister](COLLATZ_LEAN_STATUS_156.md) und die [Zuordnung der Runden 18 bis 21](COLLATZ_SYNERGIEN_RUNDE_21.md) behalten ihre Voraussetzungen. Die folgenden Verknüpfungen sind eine gezielte Auswahl der relevanten Aussagen. Die historischen Bedingungen wurden nicht als 156 unabhängige Axiome eingesetzt.

| Bestand | Rolle für dieselbe Bahn | Grenze |
|---|---|---|
| 00–04, A–F, `maskIff`, `patternClass` | Präfixe, exakte Zweierbewertungen, affine Zähler, Vorwärts- und Rückwärtsklassen liefern $m_j$ und die Hebungsziffer. | Die Belegung einer endlichen Klasse gibt keine gemeinsame positive unendliche Realisierung. |
| G–I, G03, `Word.maskClearance` | Produkt, primitive Schließung, Fensterabstände und Nenner ergeben die Äquivalenz $m_{3k}=m_{2k}\iff q=1$ bei $D>0$ und Primitivität. | Die Äquivalenz beweist kein allgemeines Vorzeichen der Differenz. |
| J–O, `firstReturnStrongerGap` | Rang, Extrema und Mindesthöhe grenzen zusätzliche Perioden ein. Wiederholte Präfixe einer Fluchtbahn brauchen den abgeleiteten Abstand zur Mindeststelle. | Ein globales Maximum wird bei Flucht nur für einen endlichen Abschnitt benutzt. |
| P–S, R06, `Word.residueJump`, `Word.localJump` | Fenster, Paarungen und Nenner. Der Kompositionsterm von R06 erscheint in der Wachstumsexponente $sH(1/s)$. Lokale Reste können eine Hebung im periodischen Fall bezeugen. | Die Restordnung am Beginn des Tests darf nicht durch Minimalität des Zustands ersetzt werden. |
| T01–T03, übrige T-Filter, Runde 20 | Längentests, bedingte Gitter und Phasenbedingungen ergänzen die neue untere Höhenschranke. | Der [Rhin-Schluss](COLLATZ_RHIN_AUDIT_RUNDE_21.md) bleibt bedingt und wird für keinen Beweis dieser Runde benötigt. |
| `hitUnique`, `timedMask`, `offsetStep`, `clockNext` | Konstante Vertreter über eine Periode erzwingen den Treffer bei $k+A-1$ im Fall des periodischen Tests. | Eindeutigkeit im ersten Umlauf braucht die erste Periode. |
| `universalBalance`, `reachTest`, `divergentBudget` | Verknüpfung von E und G mit individuellen Bahnen. Die formalen Sätze `lowJumps` und `localBalance` liefern zwei weitere universelle Äquivalenzen. | Keine davon beweist die behauptete universelle Überschreitung. |

## Gemeinsame Erfüllbarkeit

Bei Flucht ist $X_L+1\le(3/2)^{L-1}(n+1)$ eine allgemeine obere Schranke. Sie liegt asymptotisch weit über der polynomialen Untergrenze. Bei Zyklen geben die relativen Höhenbedingungen keine widersprechende allgemeine absolute Obergrenze für M in k. Auch die neuen Untergrenzen und die offene Nichtteilbarkeit sind daher nicht unvereinbar gemacht worden.

Die Diagnose ist nun zweigeteilt. Für periodische Wörter genügt ein einziger erzwungener Sprung im Intervall $[2k,3k)$ bei jeder primitiven periodischen Fortsetzung mit $D>0$. Für injektive Wörter müsste die dauerhafte Stabilisierung eines Vertreters unter den niedrigen Budgets ausgeschlossen werden. Das gemeinsame Ziel bleibt die unbeschränkte Zunahme des kleinsten Vertreters über alle niedrigen Wörter einer gegebenen Tiefe.
