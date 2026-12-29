# Zusammenfassung – abc-Vermutung und Collatz

Geprüfter Forschungsstand bis einschließlich S03, Git-Stand `6a8fa62`.

## 1. Zentrales Ergebnis

**Die abc-Qualität $q>1{,}0001$ ist für hypothetische nichttriviale positive Collatz-Zyklen offen.** Selbst mit dieser Schranke würde die klassische abc-Aussage zunächst nur die Endlichkeit der möglichen Zusatzzyklen liefern.

In [Runde 47](COLLATZ_RUNDE47_PHASEN665.md) begrenzt $w=1{,}0001$ den multiplikativen Phasenfehler in 665er-Fenstern. Für $N\geq4\,000\,000$ gilt

$$
2^{1054}<3^{665}<\left(3+\frac1{4\,000\,000}\right)^{665}
<w\,2^{1054}.
$$

Eine Übertragung dieses Faktors auf die abc-Qualität ist bisher nicht bewiesen.

## 2. Zyklusgleichung und primitives abc-Tripel

Für einen primitiven Zyklus mit $k$ ungeraden Werten, $x_0=x_k=N=\min_i x_i>1$, sei

$$
2^{a_i}x_{i+1}=3x_i+1,\qquad
a_i=v_2(3x_i+1),\qquad S_i=\sum_{j<i}a_j,\qquad s=S_k.
$$

Durch Iteration folgt

$$
2^sN=3^kN+C,\qquad
C=\sum_{i=0}^{k-1}3^{k-1-i}2^{S_i},\qquad D=2^s-3^k.
$$

Nach [S01](COLLATZ_S01_ABSCHLUSS.md) sind $D>0$, $D\mid C$ und $C>D$ für ein nichtleeres Wort positiver Tiefen zusammen das entscheidende Existenzkriterium. Der dort verwendete gekürzte Nenner $D/\gcd(C,D)$ ist von der abc-Qualität zu unterscheiden.

Wegen $C=DN$ kürzt sich der gemeinsame Faktor $N$ vollständig heraus. Es bleibt das primitive Tripel

$$
3^k+D=2^s.
$$

Mit $\operatorname{rad}(n)=\prod_{p\mid n,\ p\text{ prim}}p$ und $\gcd(D,6)=1$ folgt

$$
\boxed{q=\frac{\ln c}{\ln\operatorname{rad}(abc)}
=\frac{s\ln2}{\ln(6\operatorname{rad}(D))}}.
$$

Alle Wörter mit denselben Exponenten $k,s$ haben dieselbe Qualität. Die Reihenfolge der Tiefen und die Teilbarkeit $D\mid C$ sind im gekürzten Tripel nicht mehr erkennbar.

## 3. Exakte Bedingung für die Qualitätsgrenze

Durch Umstellen und Exponentiation erhält man

$$
q>\frac{10001}{10000}
\iff 2^{10000s}>(6\operatorname{rad}(D))^{10001}
\iff
\boxed{\frac{D}{\operatorname{rad}(D)}>
6\left(1-\frac{3^k}{2^s}\right)2^{s/10001}}.
$$

Links steht das Produkt der wiederholten Primfaktoren $\prod_{p^e\parallel D}p^{e-1}$. Rechts geht die relative Differenz der Potenzen ein.

Aus der multiplikativen Rückkehrbilanz folgt

$$
K=s\ln2-k\ln3=\sum_i\ln\left(1+\frac1{3x_i}\right),
\qquad 0<\frac D{2^s}=1-e^{-K}<K<\frac{k}{3N}.
$$

Da $D/\operatorname{rad}(D)\geq1$, genügt bereits $N>2k\,2^{s/10001}$. Mit der [Kapazitätsschranke aus Runde 49](COLLATZ_RUNDE49_ZENTRALE_AUSSCHLUSSFORMEL.md) $3NK+L<kD_0$ genügt unter deren Voraussetzungen sogar

$$
N>2(kD_0-L)\,2^{s/10001}.
$$

Dabei ist $D_0\approx0{,}72179555$ die mittlere Rangschranke und $L$ eine gemeinsam gültige Untergrenze der Höhenkosten. Die universelle Erfüllung dieser hinreichenden Bedingungen bleibt offen.

## 4. Numerische Ergebnisse

Die Tabelle zeigt gerundete Werte der Untergrenze $s\ln2/\ln(6D)$ aus $\operatorname{rad}(D)\leq D$.

| $k$ | $s$ | Untergrenze, gerundet | Folgerung für $q>1{,}0001$ |
|---:|---:|---:|---|
| 17 | 27 | 1,0860529 | Gesichert |
| 306 | 485 | 1,0153875 | Gesichert |
| 47468 | 75235 | 1,0001847 | Gesichert |
| 94936 | 150470 | 1,0000857 | Aus der Untergrenze unentschieden |
| 190537 | 301994 | 1,0000705 | Aus der Untergrenze unentschieden |

Die Exponentenpaare belegen keine Zyklen. Beim [306er-Wort aus S03](s03/candidate.json) wurde trotz hoher Qualität $\gcd(C,D)=1$ mit $D>1$ nachgerechnet. Die Ganzzahligkeit scheitert.

## 5. Blöcke und Gegenbeispiele

Für $1+3^mA=2^jB$ mit positiven ganzzahligen Parametern gilt

$$
q_{\mathrm{Block}}=\frac{\ln(2^jB)}{\ln\operatorname{rad}(6AB)}.
$$

Die Zielgrenze verlangt $\operatorname{rad}(6AB)<(2^jB)^{10000/10001}$. Ein allgemeiner Block aus $m$ ungeraden Schritten hat einen gewichteten additiven Term $C_m$. Die Plusform mit Konstante eins braucht daher eine gesonderte Herleitung.

| Gleichung | abc-Qualität, gerundet |
|---|---:|
| $1+3\cdot7=22$ | 0,503791 |
| $1+3\cdot5=16$ | 0,815180 |
| $1+3^2\cdot23=208$ | 0,712412 |
| $1+3\cdot3125=9376$ | 1,007107 |

Das dritte Beispiel stammt aus dem Abschnitt $91\to137\to103$. Allgemeiner gilt für $t\geq0$ ganzzahlig

$$
384t+91\to576t+137\to432t+103,\qquad
1+9(96t+23)=16(54t+13).
$$

Für unendlich viele $t$ sind beide linearen Faktoren $A=96t+23$ und $B=54t+13$ quadratfrei. Sie sind teilerfremd zu sechs und zueinander. Für jede Primzahl $p\geq5$ schließen $p^2\mid A$ oder $p^2\mid B$ höchstens zwei Restklassen aus. Bis $X$ entfallen höchstens $2X\sum_{p\geq5}p^{-2}+O(\sqrt X)$ Werte, wobei $2\sum_{n\geq5}n^{-2}<1$. Entlang der verbleibenden Teilfolge gilt $q=\ln(16B)/\ln(6AB)\to1/2$.

**Damit ist die allgemeine Blockschranke widerlegt.** Die Beispiele sind offene Bahnabschnitte. Sie entscheiden die Frage für vollständige ganzzahlige Zusatzzyklen nicht.

## 6. Was unter abc folgt

Die klassische abc-Aussage lässt für jedes feste $\varepsilon>0$ nur endlich viele primitive positive Tripel mit $q>1+\varepsilon$ zu. Zu jedem Exponentenpaar gehören nur endlich viele Tiefenwörter. Eine universelle Qualitätslücke würde daher höchstens endlich viele primitive Zusatzzyklen zulassen.

Für jede hypothetische unendliche Folge paarweise verschiedener primitiver Zusatzzyklen folgt unter abc sogar

$$
\boxed{q_{\mathrm{Zyklus}}\longrightarrow1}.
$$

Denn $q>s\ln2/(s\ln2+\ln6)$ liefert die untere Grenzwertaussage. Für jede feste Überschreitung von eins liefert abc die obere. Einzelne Ausnahmen bleiben zulässig.

## 7. Forschungsstatus und fehlende Lemmas

| Aussage | Status |
|---|---|
| Zyklusgleichung, Kürzung und Qualitätsformel | Bewiesen |
| 665er-Phasenschranke | Bewiesen |
| Kapazitätswerte aus Runde 49 und Streuungskoeffizient aus Runde 51 | Unabhängig nachgerechnet |
| Allgemeine Qualitätsgrenze für offene Blöcke | Widerlegt |
| Universelle Qualitätsgrenze für ganzzahlige Zusatzzyklen | Offen |
| Vollständiger Zyklusausschluss durch die untersuchten abc-Tripel | Offen |

Für den vorgeschlagenen Beweisweg fehlen folgende Schritte.

1. **Radikalschranke.** Die Teilbarkeit $D\mid C$ und die Präfixstruktur müssten die Ungleichung aus Abschnitt 3 für alle verbleibenden Wörter erzwingen.
2. **Alternativer Blockweg.** Jeder Zusatzzyklus müsste einen dynamisch begründeten Block mit fester Qualitätslücke enthalten. Zusätzlich müsste jedes Ausnahmetripel nur endlich viele mögliche Zyklen zulassen.
3. **Vollständige Abdeckung.** Auch Wörter außerhalb der [S03-Blockklassifikation](COLLATZ_S03_BLOCKKLASSIFIKATION.md) müssen erfasst werden.
4. **Ausnahmensausschluss.** Die verbleibenden abc-Ausnahmen müssen effektiv begrenzt und geprüft oder durch einen weiteren allgemeinen Satz ausgeschlossen werden.

Die nächste Forschungsfrage ist, ob die Kongruenzen $C\equiv0\pmod{p^e}$ für $p^e\parallel D$ zusammen mit der Reihenfolge der Präfixsummen und den Phasenbedingungen ausreichend viele wiederholte Primfaktoren in $D$ erzwingen.

Für die ursprüngliche abc-Prüfung wurden Lean-Quellen und vorhandene Protokolle ausgewertet. Der [spätere Nachtrag](research/ausschluss/TEILER_A.md) enthält einen Neuaufbau und eine unabhängige Kernelprüfung des Teilertests. Beim Wort (1,1,1,4) gilt 65 mod 47 = 18. Das rationale Beispiel entscheidet keine Implikation mit vorausgesetzter Ganzzahligkeit. Die universelle Qualitätsschranke und unbeschränkte nichtperiodische Bahnen bleiben offen.
