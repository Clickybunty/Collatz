# Forschungsstatus · Collatz

[Runde 49](COLLATZ_RUNDE49_ABSCHLUSS.md) · [Graph](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_49.md) · [Prüfung](COLLATZ_RUNDE49_LEAN_PRUEFUNG.md)  
Acht neue Lean-Sätze geprüft. Kostenvergleich verbessert, keine allgemeine Lösung. Die formale quantitative Verifikationsrunde bleibt offen.

## Runde 48 · Gemeinsame Listen und Phasenkosten

[Abschluss](COLLATZ_RUNDE48_ABSCHLUSS.md) · [Graphnachtrag](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_48.md) · [Offenes Lemma](COLLATZ_RUNDE48_FEHLENDES_LEMMA.md)

Die allgemeine Defizitregel, zwei Hochlaufgrenzen und die Schranke von 33 günstigen Phasenplätzen sind formal geprüft. Unter Mindesthöhe ist die erste offene Zusammenführung bei 21 Schritten möglich, gestützt auf zwei endliche Rechnungen. Die absolute Untergrenze bleibt r≥0. Der neue Phasenpreis senkt die analytische Vergleichsschwelle, die vollständige formale Verkettung der absoluten R47-Grenzen bleibt separat.

## Runde 47 · Höhenkosten und Wortgitter

[Entscheidungsmatrix](COLLATZ_RUNDE47_ABSCHLUSS.md). E=c+r und E≥35 sind in Lean bewiesen. Die kombinierte Rechnung liefert E≥358 unter Einbezug eines separaten endlichen Nachweises und der analytischen Kapazitätsgrenze. Die unbedingte Formalisierung von E≥141 bleibt offen. [Graphnachtrag](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_47.md)

## Runde 46 · Strikte Besuchsgrenze

Für primitive Zusatzzyklen gilt 5A+m<8k im Band [N,21N/20]. Der Hauptsatz und der Ausschluss von 22 elementaren Abständen unter den Segmentbedingungen sind in Lean geprüft. E≥141 verwendet zusätzlich die endliche Prüfung der Runde 41 und die Papierabschätzungen aus [NIEDRIGBAND](COLLATZ_RUNDE46_NIEDRIGBAND.md). Der [allgemeine Übergang](COLLATZ_RUNDE46_FEHLENDES_LEMMA.md) bleibt offen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_46.md).

## Runde 44 · Gesamtprüfung vom 21. Dezember 2026

Der geprüfte Referenzstand enthält 764 öffentliche und 20 private Sätze. Der Neuaufbau aller 79 eigenen Bibliotheksmodule und der Axiomabgleich sind abgeschlossen. Zwei ergänzende Sätze zu den Kandidatenstufen wurden separat geprüft. Weder der Ausschluss zusätzlicher positiver Zyklen noch der Ausschluss unbeschränkter Bahnen ist bewiesen. Die adaptive Einmündungssperre liegt als Papierbeweis vor.

[Gutachten](COLLATZ_RUNDE44_GESAMTAUDIT.md) · [Widerlegungen](COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md) · [Offene Schritte](COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_44.md)

## Runde 43 · 784 benannte Lean-Sätze in 79 Modulen

Der [Abschluss](COLLATZ_RUNDE43_ABSCHLUSS.md) trennt den analytischen Gegenbeweis zur adaptiven Längenhypothese von 18 neuen Lean-Sätzen und der endlichen Fensterprüfung. Für ungerade n≥7000 bleiben 188 244 von 4 478 976 Klassen im Fenster i,b≤7 offen. Offen bleiben auch der Ausschluss zusätzlicher Zyklen und injektiver Bahnen. [Nächstes Lemma](COLLATZ_RUNDE43_FEHLENDES_LEMMA.md).

## Runde 42 · 766 eigene Lean-Sätze in 78 Modulen

Die inverse Überdeckung und das allgemeine Einmündungslemma sind formal äquivalent zur klassischen Vermutung. Feste Suchfenster scheitern an einer unendlichen Gegenfamilie. Die längenunabhängige Schalenabschätzung erledigt die Cap-Voraussetzung für injektive Wege. Offen bleiben die unendliche Hebung und der Ausschluss zusätzlicher Zykluswörter. Die optimierte gemeinsame Bildbelegung ab Minimum 2^62 ist außerhalb von Lean nachgerechnet.

[Abschluss](COLLATZ_RUNDE42_ABSCHLUSS.md) · [Graph](COLLATZ_RUNDE42_ABHAENGIGKEITSGRAPH.md) · [Beweislücken](COLLATZ_RUNDE42_FEHLENDES_LEMMA.md)

## Runde 41 · 18. Dezember 2026

[Erster Schnitt](COLLATZ_RUNDE41_KOEFFIZIENTENSCHNITT.md) länger als zehn Bitlängen bei Nichtabstieg ab 7000. Die getrennte exakte Suche schließt unter den Startfiltern Schnittlängen bis 20000 aus. [Restträger](COLLATZ_RUNDE41_BILDPAARE.md) und Mengenform sind formal mit dem klassischen Ziel verbunden. Die allgemeine Trennung für innere Schnitte und exakte Rückkehr bleibt [offen](COLLATZ_RUNDE41_FEHLENDES_LEMMA.md). 712 eigene Lean-Sätze, 356 Katalogeinträge. [Abschluss](COLLATZ_RUNDE41_ABSCHLUSS.md) · [Graph](COLLATZ_RUNDE41_ABHAENGIGKEITSGRAPH.md).

## Runde 40

**Offen bleibt die universelle Nichtnullheit des Rückkehrrests.** [Positive Einzelverluste](COLLATZ_RUNDE40_FEHLERFORTPFLANZUNG.md) und eine [beliebig genaue Annäherung](COLLATZ_RUNDE40_WINKELABSTAND.md) über verschiedene Starts sind vereinbar. [H3](COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md) ist als universelle Aussage äquivalent zum Zyklusausschluss. Die [Aufenthaltszeitschranke](COLLATZ_RUNDE40_AUFENTHALTSDAUER.md) ist widerlegt. 673 benannte eigene Lean-Sätze, 332 Datensätze. [Fehlendes Lemma](COLLATZ_RUNDE40_FEHLENDES_LEMMA.md) · [Graph](COLLATZ_RUNDE40_ABHAENGIGKEITSGRAPH.md) · [Abschluss](COLLATZ_RUNDE40_ABSCHLUSS.md).

## Runde 39

**Der allgemeine Zyklusausschluss bleibt offen.** [Formale Äquivalenz](COLLATZ_RUNDE39_LEAN_PRUEFUNG.md), $k>10(\lfloor\log_2N\rfloor+1)$ und $30r<k$ bei r führenden Tiefenpaaren 12 ab dem Minimum sind bewiesen. [Alle 87 offenen Eingaben](COLLATZ_RUNDE39_NUMERISCHE_PRUEFUNG.md) sind erledigt. Ein gemeinsames ganzzahliges Potential modulo 81 verwirft 33 Kontrollwörter. [Ein explizites Gegenmodell](COLLATZ_RUNDE39_GEGENMODELLE.md) widerlegt die allgemeine Trennung allein durch die Randreste. [Offenes Lemma](COLLATZ_RUNDE39_FEHLENDES_LEMMA.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_39.md).

**[Runde 37 · Produktintervalle und gemeinsame Schnittwerte](COLLATZ_RUNDE37_ABSCHLUSS.md)** · Beide Fassungen von M widerlegt, [H bis k=50 endlich geprüft](COLLATZ_RUNDE37_HYPOTHESE_H.md). Eine Preisgrenze für einen einzelnen Wert erzeugt einen lokalen Zweierwiderspruch. 568 benannte Lean-Theoreme und 290 Katalogeinträge. Der allgemeine Zyklusausschluss bleibt offen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_37.md).

**[Runde 36 · Diskrete Phasen und verkettete Fenster](COLLATZ_RUNDE36_ABSCHLUSS.md)** · Zwei starke Randkonflikte mit überlappenden exakten Hüllen, Lean-Beweis für das Wort mit Minimum 66943 und [endliche Prüfung der Überdeckungshypothese H](COLLATZ_RUNDE36_HYPOTHESE_H.md) bis k=41. 535 benannte Lean-Theoreme, 266 Katalogeinträge. Der allgemeine Zyklusausschluss bleibt offen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_36.md).

**[Runde 35 · Kompensation und diskrete Lücken](COLLATZ_RUNDE35_ABSCHLUSS.md)** · Beide L4-Typen bei h=14 und 20, drei zusätzliche Teilbilanzkonflikte und [wachsende exakte Endstücke](COLLATZ_RUNDE35_STREIFENTRANSFER.md). 517 benannte Lean-Theoreme, 242 Katalogeinträge. Der allgemeine Zyklusausschluss bleibt offen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_35.md).

**[Runde 34 · Gemeinsame Positivität](COLLATZ_RUNDE34_ABSCHLUSS.md)** · Zwei gemischte Fenster trennen nach zwölf korrekten Startschritten. [Gewichtete und diskrete Zertifikate](COLLATZ_RUNDE34_L4_VORZEICHENTRENNUNG.md), [unendliche Vergleichsfamilien](COLLATZ_RUNDE34_L5_TRANSFER.md) und [26 neue Lean-Theoreme](COLLATZ_RUNDE34_LEAN_PRUEFUNG.md). Längere Präfixtests verwerfen beide Beispiele. Kein allgemeiner Zyklusausschluss. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_34.md).

**[Runde 33 · Gemeinsame innere Zustände](COLLATZ_RUNDE33_ABSCHLUSS.md)** · Die [positive relative Zunahme](COLLATZ_RUNDE33_PLUS_EINS_GITTER.md) schließt am Schnitt 77 beide verbleibenden Fehler aus. [Unendliche Testfamilien](COLLATZ_RUNDE33_UEBERDECKUNG.md) und [30 neue Lean-Theoreme](COLLATZ_RUNDE33_LEAN_PRUEFUNG.md). Kein zusätzlicher Gesamtausschluss gegenüber den Altverfahren nachgewiesen. [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_33.md).

**[Runde 32 · 17. Dezember 2026](COLLATZ_RUNDE32_ABSCHLUSS.md)** · 31 und 671 erreichen Vielfache des Starts vor der ersten Unterschreitung. [Zwei Primfaktoren](COLLATZ_RUNDE32_P8_MATRIXVERKETTUNG.md) schließen zusammen eine lokal zulässige Belegung aus. [38 neue Lean-Sätze](COLLATZ_RUNDE32_LEAN_PRUEFUNG.md) und [Gesamtaudit](COLLATZ_RUNDE32_P11_GESAMTAUDIT.md). Der allgemeine Zyklusausschluss bleibt offen.

**[Runde 31 · 17. Dezember 2026](COLLATZ_RUNDE31_ABSCHLUSS.md)** · Die gemeinsame Prüfung zweier Verschiebungen trennt eine [unendliche Familie](COLLATZ_RUNDE31_P5_FAMILIEN.md) von den getrennten Abstandstests. Ältere Verbote greifen ebenfalls. [20 neue Lean-Sätze](COLLATZ_RUNDE31_LEAN_PRUEFUNG.md) sind geprüft. Der allgemeine Zyklusausschluss bleibt offen.

**Runde 30 · 16. Dezember 2026** · [Abschlussbericht](COLLATZ_RUNDE30_ABSCHLUSS.md). [cycleThree](COLLATZ_RUNDE30_P3_LEAN_ABSCHLUSS.md) sichert den Zweitrefferausschluss vollständig in Lean ab. [Gekoppelte Bahnabstände](COLLATZ_RUNDE30_P1_VERSCHIEBUNGSBAHNEN.md) liefern eine strengere Prüfung als einzeln lösbare Zeilen. Der universelle Ausschluss bleibt offen.

**Runde 29 · 16. Dezember 2026** · [Ergebnisse](COLLATZ_RUNDE29_ABSCHLUSS.md). Jede primitive ganzzahlige Zusatzperiode benötigt mindestens drei Extremfenster mit Vorsprung ab zwei. Die Herleitung verbindet [Lean-Teilsätze](COLLATZ_RUNDE29_LEAN_PRUEFUNG.md) und eine exakte endliche Rechnung. Der allgemeine Zyklusausschluss bleibt offen.

**Runde 28 · 16. Dezember 2026** · [Ergebnisse](COLLATZ_RUNDE28_ABSCHLUSS.md). Bei gleicher Halbierungssumme und lokaler Kontraktion aller Blöcke müssen die Blockwörter verschieden sein. E08 verlangt mindestens zwei Längen mit Vorsprung von zwei oder mehr. Eine allgemeine Rückkehrsperre bleibt offen.

**Nachtrag vom 16. Dezember 2026** · [Runde 27](COLLATZ_ABSCHLUSS_RUNDE_27.md) verschärft die Produktgrenze über benachbarte Zustände und längere Fenster. [E08](COLLATZ_TEILBARKEIT_RUNDE_27.md) erhält eine quantitative notwendige Bedingung. Die universelle Rückkehrsperre bleibt offen. Der frühere Stand folgt unverändert.

**13. Dezember 2026 · Stevan Menicanin, Ausgangshypothese · GPT-6, algebraische Ausarbeitung**

**Kein vollständiger Beweis.** Die feste Addition erklärt die Einzigartigkeit des bekannten Zyklus mit genau einem ungeraden Wert. Für beliebige Perioden bleibt eine Teilbarkeitsfrage, für unbeschränkte Bahnen eine Frage über unendliche Folgen von Restklassen. Beide lassen sich exakt formulieren.

[Versuch A · Nicht-Null](BEWEISVERSUCH_NICHT_NULL.md) · [Versuch B · Beschränktheit](BEWEISVERSUCH_UNBESCHRAENKT.md) · [Übergabe 02](UEBERGABE_AN_CHATGPT_COLLATZ.md) · [Versuch C · Konstruktion der Null](BEWEISVERSUCH_NULL_KONSTRUKTION.md) · [Übergabe 03](UEBERGABE_AN_CHATGPT_COLLATZ_03.md) · [Versuch D · Operationsmuster](BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md) · [Übergabe 04](UEBERGABE_AN_CHATGPT_COLLATZ_04.md)

## Was voneinander abhängt

$C$ halbiert gerade Zahlen und bildet ungerade auf $3n+1$ ab. Die folgenden Aussagen betreffen positive ganze Zahlen.

| Aussage | Mathematischer Status in dieser Arbeit | Begründung oder fehlender Schritt |
|---|---|---|
| Nur bei $n=1$ ist $3n+1=4n$. Nur 1 kehrt nach einem ungeraden Schritt zurück. | Bewiesen | $4n-(3n+1)=n-1$ und $(2^a-3)n=1$. Versuch A, §§ 1–3. |
| **A** · Es gibt keinen weiteren positiven Zyklus. | Offen | Teilfamilien ausgeschlossen. Für alle übrigen Wörter fehlt die Nichtteilbarkeit aus Versuch A, (11). |
| **B** · Jede Bahn hat eine endliche, vom Start abhängige obere Schranke. | Offen | Äquivalent zum Potenzkriterium (K) in Versuch B, § 6. Der Nachweis für jeden Start fehlt. |
| **D** · Für jedes $n>1$ gibt es $t\ge1$ mit $C^t(n)<n$. | Offen | Äquivalent zur vollen Collatz-Vermutung durch starke Induktion. |
| $\mathrm D\iff(\mathrm A\land\mathrm B)$ | Bewiesen | Eine beschränkte Bahn wiederholt einen Wert und ist dann periodisch. Versuch B, Lemma B1. |

Unter der **Annahme A** genügt B. Ohne diese Annahme würde B auch eine Welt mit weiteren endlichen Zyklen zulassen. Ein direkter Beweis von D würde beide Fragen entscheiden. Damit wird keine formallogische Unabhängigkeit von A und B behauptet.

## Die gemeinsame Rechnung

Für einen ungeraden Start $x_0=N$ sei $a_i=v_2(3x_i+1)$, $x_{i+1}=(3x_i+1)/2^{a_i}$, $S_j=\sum_{i<j}a_i$ und $S_0=0$. Mit $B_k=\sum_{i<k}3^{k-1-i}2^{S_i}$ gilt

$$
\Delta_k=B_k-(2^{S_k}-3^k)N=2^{S_k}(x_k-N),\qquad
\frac{x_k}{N}=\frac{P_k}{Q_k},\quad
P_k=\prod_{i<k}\left(1+\frac1{3x_i}\right),\quad Q_k=\frac{2^{S_k}}{3^k}.
$$

### A · Exakte Rückkehr

Bei einer neuen kleinsten Periode müsste der Rest auf allen echten Anfangsabschnitten positiv sein und am Ende null. Die positive lokale Differenz $x_i-1$ entscheidet das Vorzeichen der Gesamtdifferenz nicht. Die Invariante in Versuch A, § 6 erhält auch den Nullfall.

**Bewiesen.** Für ein Wort mit $D_k=2^{S_k}-3^k>0$ ist $D_k\mid B_k$ notwendig und hinreichend für eine positive ganzzahlige Rückkehr einschließlich der exakten Halbierungen. Die Sätze 1–3 beschränken das Minimum und schließen bestimmte Änderungen von Wiederholungsmustern und Teilfälle mit genau einem Abstieg aus. § 11 ergänzt eine von der Periodenlänge unabhängige Potenzschranke für große Minima.

**Offen.** Für jedes Wort der Länge $k\ge2$ mit $D_k>0$, dessen kleinste zyklisch verschobene Summe $B_{\min}$ eindeutig ist und $D_k$ übersteigt, müsste $D_k\nmid B_{\min}$ gelten.

### B · Unbeschränkte Bahnen

**Bewiesen.** Eine unbeschränkte Bahn wäre injektiv und würde jede feste Grenze endgültig überschreiten. Die Zählung in Versuch B, §§ 4–5 liefert auf einer solchen Bahn $\sum_i1/x_i\le928$ und $1<P_k<2^{1024}$ für $k\ge1$. Die Konstanten sind grobe Obergrenzen. Daraus folgen für einen festen ungeraden Start

$$
\text{unbeschränkt}\iff\sum_{j\ge0}Q_j<\infty\iff Q_j\to0,
\qquad
\text{beschränkt}\iff Q_j\to\infty.
$$

Wählt man auf einer hypothetischen unbeschränkten Bahn den Start am Maximum der $Q_j$ neu, gelten ab dort alle strikten Ungleichungen $Q_h<1$ für $h\ge1$. Deshalb ist **B äquivalent** zu

$$
\forall N\ge1\text{ ungerade}\quad\exists k\ge1:\quad 2^{S_k(N)}>3^k. \tag{K}
$$

Für einen tatsächlichen Abstieg zum Zeitpunkt $k$ ist $Q_k>P_k$ nötig und hinreichend. Das universelle Kriterium (K) behauptet keinen Abstieg genau beim ersten $Q_k>1$.

**Teilausschluss.** Liegen ab Index $i$ jeweils $L$ aufeinanderfolgende Einsen im Exponentenwort, so muss jeder gemeinsame Start $N+1\ge2^{L+1}(2/3)^i$ erfüllen. Satz B10 schließt damit auch nichtperiodische Wörter aus, etwa Zweien genau an den Stellen $2,4,8,16,\ldots$ und sonst Einsen. Für dieses Beispiel gilt sogar $Q_k^2\le(8/9)^k$.

**Offen.** Kann ein einziges positives $N$ die verschachtelten Restklassen eines unendlichen Wortes mit $2^{S_k}<3^k$ für sämtliche $k\ge1$ realisieren? Ausschließen müsste man die Stabilisierung der kleinsten positiven Vertreter aus Versuch B, Lemma B9. Die Dichte null der möglichen Ausnahmestarts aus B8 beweist ihre Leerheit nicht.

## Forschungsversuch C – Konstruktion der Null

**Runde 03 · Fall C, Teilresultat** · [Forschungsbericht](BEWEISVERSUCH_NULL_KONSTRUKTION.md) · [Übergabe 03 zur unabhängigen Prüfung](UEBERGABE_AN_CHATGPT_COLLATZ_03.md)

Versuch A sucht den Ausschluss der Null. Versuch C setzt $\Delta_k=0$ und rekonstruiert den einzigen rationalen Kandidaten. Beide entscheiden dieselbe Zyklusfrage, sobald sie für alle Längen gelöst sind. Versuch B behandelt zusätzlich die Möglichkeit einer unbeschränkten Bahn.

Für ein Wort aus positiven Halbierungszahlen mit $A=S_k$, $D_k=2^A-3^k>0$ und Rotationszählern $B^{(i)}$ definiere

$$
g=\gcd(D_k,B_k),\qquad q=D_k/g,\qquad z_i=B^{(i)}/g.
$$

| Bewiesenes Ergebnis | Geltungsbereich und Fundstelle |
|---|---|
| $3z_i+q=2^{a_i}z_{i+1}$. Die kleinste mögliche positive ganzzahlige Addition ist $q$. | C1–C2. Beim Originaloperator ist genau $q=1$ erforderlich. Für ein primitives Wort ist die kleinste Rotation bereits eindeutig. |
| Für ein festes nichtleeres Präfix bleiben höchstens zwei mögliche letzte Exponenten. | C3. Im Bereich $2^A\ge2\cdot3^k$ kommt nur der kleinste positive Vertreter der Startklasse infrage. |
| Ein Schlussblock aus $s$ Zweien erzwingt $3^s\mid N-1$. Ein echtes Präfix mit $2^{S_j}>3^j$ erzwingt am Minimum $0<x_j-N<j/3$. | C4–C5. Gemeinsame vorausgehende und folgende Exponenten verschärfen die Abstandsbedingung. |
| Sind die Summen gleich langer zyklischer Fenster für jede Länge um höchstens 1 verschieden, schließt ganzzahlig nur das Wort aus Zweien. | C6–C8. Für $k\ge2$ und teilerfremde $A,k$ genügt eine Fensterlänge $t$ mit $tA\equiv1\pmod k$, wenn die Summen um höchstens 1 variieren. Weitere Ausschlüsse betreffen gezielt vertauschte Blöcke. |
| Wiederholungen mit einem Restblock, mit einer erhöhten Halbierungszahl oder mit wiederkehrenden Blockgrenzen sind eingeschränkt. | C9–C11 mit den dortigen Größen- und Strukturvoraussetzungen. Bei $m>1$ Blöcken gleicher Länge und Summe aus $r$ Sorten muss in einer kleinsten Periode $m\le r(r-1)$ gelten. |

**Offen.** Gibt es ein primitives Wort der Länge $k\ge2$ mit $D_k>0$ und $q=1$? Primitiv bedeutet, dass das Wort keine Wiederholung eines kürzeren Wortes ist. Ein einziges solches Wort würde einen tatsächlichen weiteren positiven Zyklus liefern. Die bisher ausgeschlossenen Familien decken nicht alle Wörter ab. Es gibt weder einen universellen Ausschluss noch ein konstruiertes Gegenbeispiel.

## Forschungsversuch D – Variable Operationsmuster und Rückkehrlängen

**Runde 04 · 13. Dezember 2026** · [Forschungsbericht](BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md) · [Übergabe 04](UEBERGABE_AN_CHATGPT_COLLATZ_04.md) · [Prüfprogramm](pruefe_operations_rhythmus.py)

Der Buchstabe D im Titel bezeichnet die vierte Untersuchung. Die Aussage D in der ersten Tabelle bleibt der allgemeine Abstiegssatz.

**Zwei Modelle.** Freie Wörter aus $G(x)=3x+1$ und $H(x)=x/2$ dürfen bei geraden Zahlen $G$ wählen. So schließt $4\to13\to40\to20\to10\to5\to16\to8\to4$ frei. Unter der Collatz-Regel muss 4 zuerst halbiert werden. Der freie Zyklus ist kein Gegenbeispiel.

**Bewiesen.** Für $k$ Anwendungen von $G$, $A$ Halbierungen und $2^A>3^k$ ist das größte mögliche Minimum über alle freien rationalen Rückkehrbahnen dieser Anzahlen

$$
X(A/k)=\frac{\sum_{j<k}3^{k-1-j}2^{\lfloor jA/k\rfloor}}{2^A-3^k}.
$$

Dieses Maximum erfordert die Präfixsummen $\lfloor jA/k\rfloor$ bis auf Rotation. Die optimale Anordnung ist in Modell II außer beim bekannten Zyklus ganzzahlig ausgeschlossen. Satz D6 liefert dort eine zusätzliche strikte Lücke. Die folgende Tabelle zählt ungerade Schritte ab der Mindestschwelle $n_d=\max(3,10^{d-1}+1)$. Die erste Zeile prüft nur $3^k<2^A\le(3+1/n_d)^k$, die zweite verlangt zusätzlich $X(A/k)\ge n_d$.

| Stellen | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Bilanz | 3 | 5 | 17 | 41 | 200 | 971 | 2966 | 10946 |
| Mit Reihenfolge | 3 | 5 | 17 | 94 | 253 | 971 | 3631 | 12276 |

Für echte weitere Zyklusminima ist zusätzlich $N\ge7$ bekannt, was die erste Spalte bei beiden Tests auf 5 erhöht. Die Zahlen sind Mindestlängen der jeweiligen Tests. Die Existenz ganzzahliger Perioden folgt daraus nicht.

**Widerlegt** ist die Annahme, dass alle Starts einer Stellenklasse vor der Bilanzgrenze unter ihren Anfangswert fallen. Bei 31 sinkt die Bahn erst nach 35 ungeraden Schritten auf 23, während die zweistellige Grenze 5 beträgt.

**Bewiesene Alternative.** Überschreitet $2^{S_j}$ erstmals vor der schärferen Längengrenze die Potenz $3^j$, so ist $j$ der erste ungerade Abstiegsschritt. Der Anteil ungerader Starts, die die reine Bilanzfrist verfehlen, geht über die Stellenklassen gegen null (D8–D9).

**Offen.** Die Zählung schließt einzelne Ausnahmen nicht aus. Es fehlt ein Ausschluss aller verbleibenden primitiven Wörter mit $D_k\mid B_k$ aus Versuch C. Die Beschränktheitsfrage aus Versuch B bleibt ebenfalls offen.

## Bezug zu früheren Arbeiten

- Der [Prüfbericht zum +1, §§ 5–6](PRUEFBERICHT_PLUS_EINS.md#L156-L305) ordnet die frühere Abstandszahl von ungefähr 0,00418 ein und konstruiert beliebig gute relative Annäherungen mit wechselnden Starts. Eine solche Konstruktion liefert weder eine Rückkehr noch eine unbeschränkte Bahn eines festen Starts.
- [*Das Paradoxon der Eins*, Version 1.1](DAS_PARADOXON_DER_EINS.md) untersucht das Verhältnis von Erklärung und Beweis. Die Einzigartigkeit des lokalen Verhältnisses ist bewiesen. Seine Notwendigkeit für jeden geschlossenen Verlauf bleibt Gegenstand von Versuch A.
- Die Versuche verwenden symbolische Herleitungen, exakte Ungleichungen und Abzählungen. Runde 04 ergänzt endliche ganzzahlige Zertifikate und einzelne Gegenläufe. Frühere Messreihen und Annahmen über zufällige Paritäten werden für keinen Schluss benötigt. Die Literatur zur Kehrwertsumme und zur Unterscheidung der Abstiegszeiten steht am Ende von Versuch B.
