# Collatz · Historische Beweisansätze

Quellenrekonstruktion zur unabhängigen Auswertung · Stand vor diesem Bericht am 15. Dezember 2026

**Der erste erhaltene Wachstumsversuch und die erste vollständige Rechnung zur negativen mittleren Logarithmusänderung liegen in unterschiedlichen Fassungen.** Der Wurzelcommit vom 29. Januar 2025 argumentiert mit dem Übergang zur geraden Zahl, wiederholten Halbierungen, einer logarithmischen Schwelle, einer geometrischen Summe und Induktion. Er beansprucht einen allgemeinen Abstieg. Runde 21 vom 15. Dezember 2026 führt ausdrücklich die 50:50-Aufspaltung von Startklassen, den Mittelwert 2, die logarithmische Wippe und die negative Hauptbilanz zusammen. Die zeitliche Übertragung auf jede einzelne Bahn wird im selben Stand ausdrücklich verneint.

Für die ursprüngliche Argumentation siehe Abschnitt 2, für die vollständige Rechnung zur negativen Bilanz Abschnitt 5. Die beiden Fassungen werden getrennt wiedergegeben. Der Ausdruck „vollständig“ bezeichnet hier die dokumentierte Argumentationsfolge. Ob ein Beweis mathematisch trägt, wird in diesem Bericht nicht beurteilt.

## 1. Bestand und Leseschlüssel

Nach `git fetch --all --tags` umfasst die nicht flache Historie 80 erreichbare Commits, einen Wurzelcommit und einen Merge. Lokal existiert nur `main`, remote nur `origin/main` mit symbolischem `origin/HEAD`. Es gibt keine Tags. Die Bestandsgrenze ist der letzte in Abschnitt 7 aufgeführte Commit. Der vorliegende Bericht gehört noch nicht zu diesem Bestand.

Die Datumsangaben sind Git-Autorzeiten mit Offset +01:00. Ein im Dokument genanntes Datum, eine Versionsnummer oder ein Dateiname kann davon abweichen. Die Quellenlinks zeigen auf historische Blobs. Die Textblöcke enthalten jeweils zusammenhängende Originalzeilen einschließlich historischer Schreibweisen, Formeln und damaliger Bewertungen. Leerraum an Zeilenenden und äußere Leerzeilen sind entfernt. Markdown-Links innerhalb eines Zitats gehören zur damaligen Datei. Die verbindenden Absätze berichten, wie die Quellen aufeinander folgen.

Die Suche umfasste den vollständigen Graphen, Pfade, Änderungen und Committexte. Verwendet wurden unter anderem

```sh
git log --all --oneline --graph --decorate
git branch -a
git tag
git log --all --find-renames --diff-filter=DR --name-status
git log --all -S'50:50'
git log --all -S'0{,}415' -- '*.md'
git log --all -S'P_k = \frac{1}{2^k}' -- '*.TeX'
git log --all -G'Wippe|50 *[:/] *50|negative.{0,30}(Bilanz|Wachstum|Drift)'
git show cdd8c42:27JanuarCollatzSchrankeDe.TeX
git reflog --all
git rev-list --reflog --not --all
git fsck --no-reflogs --unreachable
```

Ergänzend wurden die Textänderungen u. a. nach „Hälfte“, „hälftig“, „kompens“, „Erwartungswert“, „Drift“, „50 %“, „50-50“, Dezimalschreibweisen und englischen Entsprechungen durchsucht. Treffer wurden im Kontext der jeweiligen Fassung gelesen. Die 14 PDF-Stände der vier PDF-Pfade wurden im Speicher auf extrahierbaren Text und Erstellungsdaten untersucht. PDF-Textextraktion kann mathematische Zeichen auseinanderziehen. Maßgeblich für die wörtlichen Formeln sind die versionierten TeX- und Markdown-Quellen.

## 2. Januar 2025 · Früheste erhaltene Argumentation gegen unbegrenztes Wachstum

### Erste Einlieferung · Collatz-Universal-Bound

2025-01-29 · 11:55:10 · [`cdd8c425a842adf273bb06ae5950e4956ac91315`](https://github.com/Clickybunty/Collatz/commit/cdd8c425a842adf273bb06ae5950e4956ac91315)

Der Dateiname beginnt mit „27Januar“. Der erste nachweisbare Git-Stand ist vom **29. Januar**. Der deutsche PDF-Erstellungsvermerk nennt ebenfalls den 29. Januar 2025 um 11:50:08 Uhr. Die damalige [`README.md` · Z. 1](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/README.md#L1-L1) besteht allein aus „Collatz“. Die ausführliche Argumentation steckt bereits in den beiden TeX- und PDF-Paaren.

**Anspruch und Vorbehalt im Abstract.**

[`27JanuarCollatzSchrankeDe.TeX` · Z. 19–23](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeDe.TeX#L19-L23)

```tex
    Die Collatz-Vermutung, auch bekannt als das (3n+1)-Problem, ist eines der faszinierendsten offenen Probleme der Mathematik. Diese Arbeit untersucht die zentralen Mechaniken der Collatz-Transformation und zeigt, wie der \(+1\)-Operator, die logarithmische Schranke und die Struktur der Transformation genutzt werden, um die universelle Konvergenz zu erklären.

    Es wird eine allgemeine Schranke entwickelt, die garantiert, dass jede natürliche Zahl \( n \) nach endlich vielen Schritten reduziert wird. Zudem wird durch eine präzise Kongruenzanalyse bewiesen, dass keine neuen stabilen Zyklen außerhalb des bekannten Zyklus \( \{4, 2, 1\} \) existieren. Der \(+1\)-Operator spielt hierbei eine Schlüsselrolle, indem er Asymmetrie erzeugt und exponentielle Reduktionen ermöglicht.

    Die vorgestellten Ergebnisse liefern starke Hinweise auf die Gültigkeit der Collatz-Vermutung und zeigen die zugrunde liegende mathematische Ordnung. Diese Arbeit versteht sich als Beitrag zur mathematischen Diskussion und erfordert eine unabhängige Überprüfung durch die wissenschaftliche Gemeinschaft.
```

**Vom +1 zur Halbierung.** Der Text benutzt T für die gewöhnliche Abbildung. Er behandelt das Gerade-Werden und die nachfolgenden Divisionen als Mechanismus der Asymmetrie.

[`27JanuarCollatzSchrankeDe.TeX` · Z. 70–80](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeDe.TeX#L70-L80)

```tex
\subsection{Mathematische Analyse des \(+1\)-Operators}
Für ungerade Zahlen \( n \) gilt:
\[
T(n) = 3n + 1.
\]
Das Ergebnis ist stets eine gerade Zahl, da:
\[
3n \mod 2 = 1 \quad \text{und daher} \quad (3n + 1) \mod 2 = 0.
\]

Die Asymmetrie ergibt sich, da der \(+1\)-Operator verhindert, dass ungerade Zahlen direkt zu ungeraden Zahlen zurückgeführt werden. Dies ermöglicht die exponentielle Reduktion durch wiederholte Divisionen.
```

**Schwelle und Wahrscheinlichkeit.** Hier steht die früheste zusammenhängende Passage mit beiden Rechnungen. Die Bezeichnung von k folgt dem Original.

[`27JanuarCollatzSchrankeDe.TeX` · Z. 94–132](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeDe.TeX#L94-L132)

```tex
\section{Die logarithmische Schranke}
Die logarithmische Schranke besagt, dass für jede Zahl \( n \in \mathbb{N} \) ein \( k \in \mathbb{N} \) existiert, sodass:
\[
T_k(n) = \frac{3n + 1}{2^k} < n.
\]
Dies garantiert, dass jede Zahl nach endlich vielen Schritten reduziert wird.

\subsection{Beweis der Schranke}
Für ungerade Zahlen gilt:
\[
T_k(n) = \frac{3n + 1}{2^k}.
\]
Die Bedingung \( T_k(n) < n \) führt zu:
\[
2^k > 3 + \frac{1}{n}.
\]
Durch Logarithmierung erhalten wir:
\[
k > \log_2(3 + \frac{1}{n}).
\]
Für große \( n \) nähert sich \( \frac{1}{n} \to 0 \), sodass:
\[
k > \log_2(3) \approx 1.585.
\]

\subsection{Kumulative Wahrscheinlichkeiten der Reduktion}
Die Wahrscheinlichkeit, dass eine Zahl nach $k$ Schritten reduziert wird, beträgt:
\[
P_k = \frac{1}{2^k}.
\]
Die kumulative Wahrscheinlichkeit, dass eine Zahl nach $k$ Schritten reduziert wird, ergibt sich als Summe:
\[
P_{\text{kumulativ}} = \sum_{i=1}^k \frac{1}{2^i}.
\]
Im Grenzfall konvergiert diese Summe gegen 1:
\[
\lim_{k \to \infty} P_{\text{kumulativ}} = 1.
\]
Dies zeigt, dass die Wahrscheinlichkeit einer langfristigen Reduktion nahezu 1 erreicht, wodurch das Wachstum effektiv begrenzt wird.
```

**Warum genügend Halbierungen eintreten sollten.** Die Fassung schließt eine eigene erweiterte Induktion an. Sie ist hier einschließlich Anfang, beiden Fällen und Schluss wiedergegeben, damit sich die damalige Beweiskette unabhängig lesen lässt.

[`27JanuarCollatzSchrankeDe.TeX` · Z. 144–209](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeDe.TeX#L144-L209)

```tex
\section{Sicherstellung der ausreichenden Schrittanzahl \( k \)}

\subsection{Analyse der Schranke und Erweiterung des Beweises}
Die zentrale Aufgabe ist es sicherzustellen, dass die Anzahl der Schritte \( k \) in der Transformation \( T_k(n) \) immer groß genug ist, um \( T_k(n) < n \) zu garantieren. Hierzu betrachten wir die logarithmische Schranke:
\[
k > \log_2\left(3 + \frac{1}{n}\right).
\]
Für \( n \to \infty \) konvergiert der rechte Ausdruck gegen \(\log_2(3) \approx 1.585\). Da \( k \) eine natürliche Zahl ist, muss gelten \( k \geq 2 \). Wir zeigen, dass \( k \) in allen Fällen groß genug bleibt, um die Bedingung zu erfüllen.

\subsection{Erweiterung des Induktionsbeweises}
\subsubsection{Induktionsanfang (erweitert)}
Für \( n = 1 \) gilt:
\[
T(1) = 4, \quad T(4) = 2, \quad T(2) = 1.
\]
Nach genau \( k = 3 \) Schritten erreicht die Transformation den Zyklus \(\{4, 2, 1\}\). Es gilt:
\[
T_3(1) = 1 < 4.
\]
Somit ist der Induktionsanfang für \( k = 3 \) erfüllt.

\subsubsection{Induktionsannahme (erweitert)}
Angenommen, für alle \( n \leq m \) existiert ein \( k \), sodass \( T_k(n) < n \) gilt. Dabei sei \( k \) immer ausreichend groß, um die Schranke
\[
k > \log_2\left(3 + \frac{1}{n}\right)
\]
zu erfüllen.

\subsubsection{Induktionsschritt (erweitert)}
Wir zeigen, dass die Aussage auch für \( n = m + 1 \) gilt.

\paragraph{Fall \( m + 1 \) ist gerade:}
In diesem Fall gilt:
\[
T(m + 1) = \frac{m + 1}{2}.
\]
Die Anzahl der Schritte \( k \) ist gegeben durch:
\[
k \geq \log_2(m + 1).
\]
Da \(\log_2(m + 1)\) für alle \( m + 1 \geq 2 \) größer oder gleich der Schranke \(\log_2(3)\) ist, ist \( k \) immer ausreichend groß, um \( T_k(m + 1) < m + 1 \) zu gewährleisten.

\paragraph{Fall \( m + 1 \) ist ungerade:}
In diesem Fall gilt:
\[
T(m + 1) = 3(m + 1) + 1.
\]
Das Ergebnis ist eine gerade Zahl, die durch wiederholte Division durch 2 exponentiell reduziert wird:
\[
T_k(m + 1) = \frac{3(m + 1) + 1}{2^k}.
\]
Für \( k \geq \log_2\left(3 + \frac{1}{m + 1}\right) \) ist die Bedingung
\[
T_k(m + 1) < m + 1
\]
stets erfüllt. Dabei verhindert die Schranke \( k > \log_2\left(3 + \frac{1}{n}\right) \), dass \( k \) zu klein ist.

\subsubsection{Schlussfolgerung}
Da sowohl der Induktionsanfang als auch der Induktionsschritt gezeigt wurden, folgt durch vollständige Induktion, dass \( k \) für alle \( n \in \mathbb{N} \) groß genug ist, um die Schranke
\[
T_k(n) < n
\]
zu erfüllen.

\subsection{Fazit zur ausreichenden Schrittanzahl}
Die logarithmische Schranke und die erweiterte Induktionsargumentation zeigen, dass \( k \) niemals zu klein sein kann, um \( T_k(n) < n \) sicherzustellen. Der Schlüssel ist die exponentielle Reduktion durch \( 2^k \), die für jede natürliche Zahl \( n \) gewährleistet, dass \( T_k(n) \) nach endlich vielen Schritten kleiner als \( n \) wird.
```

Eine weitere Induktionsfassung folgt in [`27JanuarCollatzSchrankeDe.TeX` · Z. 211–246](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeDe.TeX#L211-L246). Die ausdrückliche Schlussfolgerung zum unendlichen Wachstum und der Satz zur Überkompensation lauten wie folgt.

[`27JanuarCollatzSchrankeDe.TeX` · Z. 301–306](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeDe.TeX#L301-L306)

```tex
\subsection{Verhinderung unendlichen Wachstums}
Ohne den \(+1\)-Operator könnte \( T(n) = 3n \) für ungerade \( n \) theoretisch unendlich wachsen. Durch den \(+1\)-Operator wird jedoch sichergestellt, dass jede ungerade Zahl in eine gerade Zahl überführt wird, die dann exponentiell reduziert wird:
\[
T_k(n) = \frac{3n + 1}{2^k} \quad \text{führt zu } \quad T_k(n) < n \quad \text{nach endlich vielen Schritten}.
\]
Dies zeigt, dass der \(+1\)-Operator nicht nur die Asymmetrie erzeugt, sondern auch das exponentielle Schrumpfen der Zahlenstruktur ermöglicht.
```

[`27JanuarCollatzSchrankeDe.TeX` · Z. 385](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeDe.TeX#L385-L385)

```tex
    \item \textbf{Logarithmische Schranke:} Für jede Zahl \( n \in \mathbb{N} \) existiert ein \( k \in \mathbb{N} \), sodass \( T_k(n) < n \). Diese Schranke stellt sicher, dass jede positive ganze Zahl nach endlich vielen Schritten reduziert wird. Sie demonstriert, wie das Wachstum des \( 3n+1 \)-Operators durch die exponentielle Reduktion kontrolliert und überkompensiert wird.
```

Die englische Parallelfassung enthält [`27JanuarCollatzSchrankeEn.TeX` · Z. 119–131](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeEn.TeX#L119-L131) und [`27JanuarCollatzSchrankeEn.TeX` · Z. 298–303](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeEn.TeX#L298-L303). Die zugehörigen PDF-Pfade heißen `27JanuarCollatzSchrankeDe.pdf` und `27JanuarCollatzSchrankeEn.pdf`. Beide haben hier 13 Seiten.

**Grenze des frühen Wortlauts.** Die Quelle nennt $P_k=2^{-k}$ die Wahrscheinlichkeit der Reduktion nach k Schritten. Eine explizite Aufteilung in zwei gleich große fortgesetzte Startklassen, die Rechnung mit dem Mittelwert 2 und der Ausdruck $\log_2 3-2$ stehen hier nicht zusammen. Die spätere Terminologie wird daher nicht in diese Fassung eingefügt.

### Öffentliche Kurzfassung am selben Tag

2025-01-29 · 12:05:39 · [`8dd3fdff0035d4adc8f6094a21fc845910792fab`](https://github.com/Clickybunty/Collatz/commit/8dd3fdff0035d4adc8f6094a21fc845910792fab)

[`README.md` · Z. 7–13](https://github.com/Clickybunty/Collatz/blob/8dd3fdff0035d4adc8f6094a21fc845910792fab/README.md#L7-L13)

```text
Die **Collatz-Vermutung** (auch bekannt als das (3n+1)-Problem) gehört zu den faszinierendsten ungelösten Problemen der Mathematik.
Diese Arbeit untersucht die zentralen Mechanismen der **Collatz-Transformation** und entwickelt eine allgemeine Schranke, die die universelle Konvergenz erklärt.

Es wird mathematisch gezeigt, dass:
- Jede natürliche Zahl \( n \) nach einer endlichen Anzahl von Schritten reduziert wird.
- Keine neuen stabilen Zyklen außerhalb von {4,2,1} existieren.
- Die Asymmetrie in der Transformation eine Schlüsselrolle bei der Abfolge der Zahlen spielt.
```

Die README übernahm den allgemeinen Anspruch. Die folgenden Änderungen im Januar und am 1. Februar betreffen die Projektbeschreibung, Namen, Rechte und Diskussion. Die beiden TeX-Quellen ändern sich erst am 3. Februar.

## 3. Februar 2025 · Korrekturen und Rücknahme einer Schranke

### Version 1.1 · logarithmische statt exponentieller Reduktion

2025-02-03 · 22:08:03 · [`e77f9d577e53f6f782ece82b18d936d03ece0182`](https://github.com/Clickybunty/Collatz/commit/e77f9d577e53f6f782ece82b18d936d03ece0182)

[`README.md` · Z. 8–11](https://github.com/Clickybunty/Collatz/blob/e77f9d577e53f6f782ece82b18d936d03ece0182/README.md#L8-L11)

```text
## ✭ Version Note (Version 1.1)

**Current Version:** 1.1 – *Logarithmic instead of exponential reduction*
After further numerical analysis, it was determined that the number of reduction steps grows on average with \( O(\log_2 n) \), which describes a logarithmic decrease instead of an exponential one. The corresponding textual description has been adjusted in the paper without affecting the mathematical validity of the statements.
```

Die damalige README spricht über die durchschnittliche Zahl der Reduktionsschritte und erklärt die Änderung für eine Textkorrektur ohne Einfluss auf die mathematische Gültigkeit. Die folgenden vier Commits aktualisierten die Fassungen getrennt.

- 2025-02-03 · 22:13:02 · [`87ee487b9ea97cceebf1ecc27aa909b333242c48`](https://github.com/Clickybunty/Collatz/commit/87ee487b9ea97cceebf1ecc27aa909b333242c48) · `27JanuarCollatzSchrankeDe.TeX`

- 2025-02-03 · 22:14:03 · [`e9f6c32737777d5e6095cf25035dab800386c499`](https://github.com/Clickybunty/Collatz/commit/e9f6c32737777d5e6095cf25035dab800386c499) · `27JanuarCollatzSchrankeEn.TeX`

- 2025-02-03 · 22:23:16 · [`4c9e528c8661b75231037447efaff2ae5944f640`](https://github.com/Clickybunty/Collatz/commit/4c9e528c8661b75231037447efaff2ae5944f640) · `27JanuarCollatzSchrankeDe.pdf`

- 2025-02-03 · 22:23:49 · [`8d260a2f1c18e814a9d73235b6c36e685fa76f25`](https://github.com/Clickybunty/Collatz/commit/8d260a2f1c18e814a9d73235b6c36e685fa76f25) · `27JanuarCollatzSchrankeEn.pdf`

[`27JanuarCollatzSchrankeDe.TeX` · Z. 322–327](https://github.com/Clickybunty/Collatz/blob/87ee487b9ea97cceebf1ecc27aa909b333242c48/27JanuarCollatzSchrankeDe.TeX#L322-L327)

```tex
\subsection{Verhinderung unendlichen Wachstums}
Ohne den \(+1\)-Operator könnte \( T(n) = 3n \) für ungerade \( n \) theoretisch unendlich wachsen. Durch den \(+1\)-Operator wird jedoch sichergestellt, dass jede ungerade Zahl in eine gerade Zahl überführt wird, die dann logarithmisch reduziert wird:
\[
T_k(n) = \frac{3n + 1}{2^k} \quad \text{führt zu } \quad T_k(n) < n \quad \text{nach endlich vielen Schritten}.
\]
Dies zeigt, dass der \(+1\)-Operator nicht nur die Asymmetrie erzeugt, sondern auch das logarithmische Schrumpfen der Zahlenstruktur ermöglicht.
```

Die Überschrift zum Ausschluss unendlichen Wachstums blieb erhalten. Auch die geometrische Einzelwahrscheinlichkeit blieb in [`27JanuarCollatzSchrankeDe.TeX` · Z. 141–145](https://github.com/Clickybunty/Collatz/blob/87ee487b9ea97cceebf1ecc27aa909b333242c48/27JanuarCollatzSchrankeDe.TeX#L141-L145) stehen.

### Version 1.2 · Wahrscheinlichkeit und Kompensation

2025-02-05 · 05:37:36 · [`55dd4824278db609300b4a7b4298e7a867a2e876`](https://github.com/Clickybunty/Collatz/commit/55dd4824278db609300b4a7b4298e7a867a2e876)

[`README.md` · Z. 7–10](https://github.com/Clickybunty/Collatz/blob/55dd4824278db609300b4a7b4298e7a867a2e876/README.md#L7-L10)

```text
## ✭ Version Note (Version 1.2)

**Current Version:** 1.2 – *Probability Analysis of Convergence and Reference to Terence Tao*
After further numerical analysis, it was determined that the probability of forming a new stable cycle is exponentially decreasing. The paper has been extended to include a probabilistic analysis, confirming that the probability of deviation from the known cycle \( \{4,2,1\} \) converges exponentially to zero.
```

[`27JanuarCollatzSchrankeDe.TeX` · Z. 111](https://github.com/Clickybunty/Collatz/blob/55dd4824278db609300b4a7b4298e7a867a2e876/27JanuarCollatzSchrankeDe.TeX#L111-L111)

```tex
    \item Er bewirkt, dass Wachstumsphasen durch logarithmische Reduktion kompensiert werden.
```

[`27JanuarCollatzSchrankeDe.TeX` · Z. 190–199](https://github.com/Clickybunty/Collatz/blob/55dd4824278db609300b4a7b4298e7a867a2e876/27JanuarCollatzSchrankeDe.TeX#L190-L199)

```tex
Da \( k \) eine natürliche Zahl ist, folgt daraus, dass jede Zahl nach endlich vielen Transformationen auf einen Wert unterhalb ihres Startwerts fällt.

\subsection{Exponentiell abnehmende Wahrscheinlichkeit für alternative Zyklen}
Die Wahrscheinlichkeit, dass eine Zahl nach \( k \) Schritten nicht in den Zyklus \( \{4,2,1\} \) übergeht, nimmt exponentiell ab. Diese Wahrscheinlichkeit kann durch die Funktion:
\[
P(k, m) \approx e^{-k/2^m}
\]
beschrieben werden, wobei \( k \) die Anzahl der Transformationen und \( m \) die Anzahl der betrachteten Bitstellen (Anzahl der Binärstellen der Zahl) ist.

Für sehr große Zahlen fällt die Wahrscheinlichkeit einer Nicht-Konvergenz auf nahezu null, was bedeutet, dass praktisch jede natürliche Zahl in endlicher Zeit den Zyklus \( \{4,2,1\} \) erreicht. Dieses Resultat wurde durch numerische Simulationen bestätigt.
```

Die damalige Version fügt der Einzelwahrscheinlichkeit ein Modell für das Ausbleiben des Zykluseintritts hinzu. Die Abschätzung ist im Original mit einem Näherungszeichen versehen. Sie wird in der folgenden Revision ausdrücklich abgelöst.

### Version 3.0 · Wechsel zur Distanz von 2n

2025-02-11 · 01:51:17 · [`ab09225dc8529a09e8ad669812952dc0d28cef92`](https://github.com/Clickybunty/Collatz/commit/ab09225dc8529a09e8ad669812952dc0d28cef92)

[`27JanuarCollatzSchrankeDe.TeX` · Z. 29–32](https://github.com/Clickybunty/Collatz/blob/ab09225dc8529a09e8ad669812952dc0d28cef92/27JanuarCollatzSchrankeDe.TeX#L29-L32)

```tex
\section*{Anmerkung zur Revision (Version 3.0)}
Diese überarbeitete Version ersetzt die vorherige vollständig. Frühere Versionen verwendeten eine Wahrscheinlichkeitsabschätzung zur Existenz neuer stabiler Zyklen. Neue Erkenntnisse zur Distanzfunktion $d(n)$ zeigen jedoch, dass $2n$ niemals in der Collatz-Folge von $n$ auftritt, wodurch die Wahrscheinlichkeitsannahme obsolet wird und neue Zyklen strukturell ausgeschlossen sind.

Die Argumentation wurde daher überarbeitet und basiert nun vollständig auf einer deterministischen Beweisführung unter Verwendung von $d(n)$. Diese Version verstärkt den Konvergenzbeweis, indem sie die Notwendigkeit probabilistischer Annahmen eliminiert.
```

Gleichzeitig kommt `filtered_collatz_results.csv` hinzu. Die Suche nach der genauen TeX-Zeichenfolge für $P_k$ zeigt die Einführung im Wurzelcommit und den Wegfall in dieser Revision. Eine separat eingecheckte Version 2.x der beiden Paper liegt zwischen 1.2 und 3.0 nicht vor.

### Version 3.1 · Verhältnis zwischen Multiplikationen und Divisionen

2025-02-12 · 11:58:54 · [`6c470fda48f860fbd48ab7459feefb5e7aca7ad7`](https://github.com/Clickybunty/Collatz/commit/6c470fda48f860fbd48ab7459feefb5e7aca7ad7)

[`27JanuarCollatzSchrankeDe.TeX` · Z. 203–212](https://github.com/Clickybunty/Collatz/blob/6c470fda48f860fbd48ab7459feefb5e7aca7ad7/27JanuarCollatzSchrankeDe.TeX#L203-L212)

```tex
\begin{enumerate}
    \item \textbf{Jede Multiplikation wird sofort durch eine Division kompensiert:}
    Sobald eine ungerade Zahl \( n \) auftritt, wird sie durch den \( 3n+1 \)-Operator in eine gerade Zahl umgewandelt. Da jede gerade Zahl durch \( 2 \) teilbar ist, folgt direkt eine Division durch 2.
    \textbf{Ergebnis:} Nach jeder Multiplikation mit 3 folgt mindestens eine Division, wodurch das Verhältnis \( m/d \) sinkt.

    \item \textbf{Der \( +1 \)-Operator verschiebt die Werte zusätzlich:}
    Der Term \( 3n+1 \) sorgt dafür, dass die Zahlen auf eine neue Restklasse modulo \( 2^k \) verschoben werden, wodurch die Verteilung der Divisionen ungleichmäßig wird. Dadurch werden zusätzliche Divisionen notwendig, die das Verhältnis weiter verringern.
\end{enumerate}

Da sowohl der direkte Ausgleich durch eine Division als auch die strukturelle Verschiebung durch den \( +1 \)-Operator eine Rolle spielen, bleibt das gemessene Verhältnis bei etwa \( m/d \approx 0.639 \) statt der erwarteten \( 1.261 \).
```

[`27JanuarCollatzSchrankeDe.TeX` · Z. 224–228](https://github.com/Clickybunty/Collatz/blob/6c470fda48f860fbd48ab7459feefb5e7aca7ad7/27JanuarCollatzSchrankeDe.TeX#L224-L228)

```tex
    \item Die theoretische Formel \( 3^m \cdot 2^{-d} = 2 \) beschreibt den idealisierten Fall, in dem genau 200\% erreicht werden.
    \item Die Simulation zeigt jedoch eine systematische Abweichung, sodass in der Realität \( 3^m \cdot 2^{-d} \approx 2.00418 \) gilt.
    \item Die minimale Differenz von \( 0.00418 \) ist genau die empirisch bestätigte Schranke, die eine zyklische Rückführung zu \( 2n \) verhindert.
    \item Das optimale Verhältnis von \( m/d \approx 1.261 \) kann nicht erreicht werden, da jede Multiplikation sofort durch eine Division kompensiert wird und der \( +1 \)-Operator zusätzliche Verschiebungen verursacht.
    \item Dieses Ungleichgewicht zwischen Multiplikation und Division zeigt, dass die Collatz-Transformation strukturell asymmetrisch ist und keine perfekten Rückkehrpunkte zu \( 2n \) zulässt.
```

Die unmittelbare Kompensation durch eine Division und der damals behauptete zusätzliche Effekt des +1 sind hier ausdrücklich verknüpft. Die Zahlen 0.639, 1.261 und 2.00418 sind Angaben der damaligen Fassung. Die anschließend zurückgenommene Schranke betrifft die Distanz zu 2n.

### Parallelstand der README · Downloadpfade

2025-02-12 · 12:17:08 · [`a21b28a18ba1c25ebc727b246f57d8449e53e501`](https://github.com/Clickybunty/Collatz/commit/a21b28a18ba1c25ebc727b246f57d8449e53e501)

Der zweite Elternzweig des späteren Merges ersetzt in `README.md` die Linkziele mit Namen wie `Collatz_Bound_DE.pdf` durch die realen Pfade mit Präfix `27JanuarCollatzSchranke`. Eine entsprechende Umbenennung der Paper ist in Git nicht verzeichnet.

### Zweifel an der Wachstumsgrenze

2025-02-13 · 09:24:08 · [`2a927f86d65ef34af45621988844f0f09e5bfec9`](https://github.com/Clickybunty/Collatz/commit/2a927f86d65ef34af45621988844f0f09e5bfec9)

[`README.md` · Z. 108–124](https://github.com/Clickybunty/Collatz/blob/2a927f86d65ef34af45621988844f0f09e5bfec9/README.md#L108-L124)

```text
# Wachstumsgrenze von d(n) sind derzeit nicht als bestätigt anzusehen.
Eine 145-stellige Zahl hat die **Schranke unterschritten**,
was eine erneute Prüfung der Methodik erforderlich macht.

Zur Verifikation wurden naheliegende Zahlen im Bereich von ±500.000 um diesen Wert herum getestet.
Dabei wurden weitere Zahlen mit **identischer Wachstumsrate** gefunden.
Dies wirft Fragen auf,
ob ein **Messfehler, ein methodischer Fehler oder eine grundsätzliche Ungültigkeit der Schranke** vorliegt.

Besondere Aufmerksamkeit gilt möglichen **Rundungsfehlern** sowie der Genauigkeit der Berechnungen,
insbesondere im Umgang mit extrem großen Zahlen.
Da nicht ausgeschlossen werden kann,
dass numerische Ungenauigkeiten oder eine **fehlerhafte Methodik** das Ergebnis beeinflusst haben,
wird die Analyse fortgesetzt.
Ziel ist es,
die Ursachen zu klären und
eine belastbare Aussage zur Stabilität der Schranke zu treffen.
```

### Zusammenführung der beiden README-Stände

2025-02-13 · 09:25:35 · [`a96f27f0ac5165b8fee1bd49c841e7209aea2b46`](https://github.com/Clickybunty/Collatz/commit/a96f27f0ac5165b8fee1bd49c841e7209aea2b46)

Der Merge hat die Eltern 2025-02-13 · 09:24:08 · [`2a927f86d65ef34af45621988844f0f09e5bfec9`](https://github.com/Clickybunty/Collatz/commit/2a927f86d65ef34af45621988844f0f09e5bfec9) und 2025-02-12 · 12:17:08 · [`a21b28a18ba1c25ebc727b246f57d8449e53e501`](https://github.com/Clickybunty/Collatz/commit/a21b28a18ba1c25ebc727b246f57d8449e53e501). Beide zweigen beim Stand 3.1 ab. Gegenüber dem ersten Elternstand wurden in `README.md` sechs Zeilen ersetzt. Der Committext nennt den eingebundenen Branch main. Ein anders benannter Forschungsbranch ist daraus nicht belegt.

### Commitbetreff „FALSE“ · ausdrückliche Rücknahme

2025-02-13 · 15:08:34 · [`29a6af241a3598972f9163a3098bf85fe3d7f8bf`](https://github.com/Clickybunty/Collatz/commit/29a6af241a3598972f9163a3098bf85fe3d7f8bf)

[`README.md` · Z. 7–12](https://github.com/Clickybunty/Collatz/blob/29a6af241a3598972f9163a3098bf85fe3d7f8bf/README.md#L7-L12)

```text
# Current Status of the Investigation (February 13, 2025)

## The Problem:
The old bound assumed that d(n) could not fall below 0.00418.
**However, due to a strong dominance of n/2-steps, d(n) drops to 0.002.**
**This contradicts the old theory** and proves that the initial bound is **not universally valid**.
```

### Commitbetreff „0.002“ · konkrete Zahlen nachgetragen

2025-02-14 · 09:04:28 · [`5ee6b6884f77d0a63987547cbe5da3fa9431df67`](https://github.com/Clickybunty/Collatz/commit/5ee6b6884f77d0a63987547cbe5da3fa9431df67)

[`README.md` · Z. 14–23](https://github.com/Clickybunty/Collatz/blob/5ee6b6884f77d0a63987547cbe5da3fa9431df67/README.md#L14-L23)

```text
n  =
43045749691519391662234871502175203525367331558768944682108381055353238270094588347601511591952251440777223207432030508159293304623794342789536763

2n =
86091499383038783324469743004350407050734663117537889364216762110706476540189176695203023183904502881554446414864061016318586609247588685579073526

closest_value = 86003538249760689946722862766177585044545149542931578918802111142788731229001367707983513921922704035507783219652064879004836428627681981666156114

growth =
0.002043433646955925550320348222048043390260034632581369821679007207949020041491836522183881807635519538
```

Die Überschrift der README blieb auf den 13. Februar datiert. Der Zahlenblock kam laut Git am 14. Februar hinzu. Die Rücknahme bezieht sich im Wortlaut auf die alte Schranke 0.00418. Die Paper wurden in diesen README-Commits nicht neu geschrieben. Der nächste erhaltene Commit folgt am 13. Dezember 2026.

## 4. Dezember 2026 · Rückblick und Trennung der Beweisziele

### Rückprüfung der frühen Argumentation

2026-12-13 · 15:44:02 · [`9813cf9a62eb6166a0e23a2b1dec8c3ed9df8f43`](https://github.com/Clickybunty/Collatz/commit/9813cf9a62eb6166a0e23a2b1dec8c3ed9df8f43)

Der Bericht nennt ausdrücklich den Stand vom 14. Februar 2025 als Prüfgrundlage. Er unterscheidet den relativen Abstand von der Frage einer exakten Rückkehr. Seine eigene spätere Korrektur der früheren Induktion ist für die Quellenlage zentral.

[`PRUEFBERICHT_PLUS_EINS.md` · Z. 227](https://github.com/Clickybunty/Collatz/blob/9813cf9a62eb6166a0e23a2b1dec8c3ed9df8f43/PRUEFBERICHT_PLUS_EINS.md#L227-L227)

```text
Die Rate $d(N)/N\approx0{,}00204343364695592555$ stimmt auf alle 100 angezeigten signifikanten Stellen mit der README überein. Bereits der exakte Vergleich $50\,000d(N)<209N$ widerlegt die punktweise Schranke. Der relative Rückkehrfehler bei $t=791$ ist $d(N)/(2N)$. Die Unterschreitung ist kein Rundungsartefakt.
```

[`PRUEFBERICHT_PLUS_EINS.md` · Z. 229–232](https://github.com/Clickybunty/Collatz/blob/9813cf9a62eb6166a0e23a2b1dec8c3ed9df8f43/PRUEFBERICHT_PLUS_EINS.md#L229-L232)

```text
Die [ältere README, Commit 2a927f8, Z. 10–14](https://github.com/Clickybunty/Collatz/blob/2a927f8/README.md#L10-L14) erwähnt eine 145-stellige Zahl und gleiche Raten in einer Umgebung von $\pm500\,000$. Die Identität der damals gemeinten Zahl mit $N$ ist dort nicht belegt. Für das später veröffentlichte $N$ lässt sich beides trennen:

- $d(N-2)=d(N)-1$ und $d(N+2)=d(N)-2$. Beide Nachbarn erreichen ihr Minimum ebenfalls bei 790. Alle drei Quotienten erscheinen auf 100 signifikante Stellen gleich.
- Exakte Gleichheit mit $g(N)$ ist für **jeden anderen** Start in diesem Fenster unmöglich. Wegen $\gcd(d(N),N)=19$ hat der gekürzte Bruch Nenner $N/19$. Dieser müsste jeden Start mit gleichem Quotienten teilen. Zwei verschiedene Vielfache dieses Nenners liegen mehr als 500.000 auseinander. Dieses Argument deckt die ganze Umgebung für die Gleichheitsfrage ab. Wie viele Dezimalausgaben dort übereinstimmen, wurde nicht ausgezählt.
```

[`PRUEFBERICHT_PLUS_EINS.md` · Z. 306–312](https://github.com/Clickybunty/Collatz/blob/9813cf9a62eb6166a0e23a2b1dec8c3ed9df8f43/PRUEFBERICHT_PLUS_EINS.md#L306-L312)

```text
## 7. Vom Zyklenausschluss zur vollen Vermutung

**Beschränktheit.** Eine beschränkte Bahn in $\mathbb N_+$ hat endlich viele mögliche Werte. Zwei Zeiten müssen denselben Wert haben. Determinismus bewirkt von da an dieselbe Zukunft, also schließliche Periodizität. Umgekehrt ist jede schließlich periodische Bahn einschließlich ihres endlichen Anfangs beschränkt. Eine unbeschränkte Bahn könnte somit keinen Wert wiederholen und müsste jede endliche Menge schließlich verlassen. Einzelne Abstiege wären dabei möglich.

Zusätzlich zum Ausschluss neuer Zyklen wäre daher für jedes $n$ eine Schranke $H(n)$ mit $C^t(n)\le H(n)$ für alle $t\ge0$ zu beweisen. Alternativ reicht ein direkter Abstiegsbeweis $\forall n>1\ \exists t>0:C^t(n)<n$. Starke Induktion ab 1 ergibt dann die volle Vermutung. Umgekehrt impliziert das Erreichen von 1 diesen Abstieg für $n>1$.

[DE, Z. 395–447](27JanuarCollatzSchrankeDe.TeX#L395-L447) vergleicht im Anfang $1<4$, obwohl ein Abstieg unter 1 unmöglich ist. Im ungeraden Fall ist die Zahl der Halbierungen durch $v_2$ festgelegt, etwa $7\to22\to11$ ohne Abstieg unter 7. Der Verweis auf empirisch genügend Schritte liefert die fehlende Existenzaussage nicht. Auch die Halbierung einer geraden Zahl endet zunächst beim ungeraden Anteil, etwa $6\to3$ ([DE, Z. 254–264](27JanuarCollatzSchrankeDe.TeX#L254-L264)). Ein gemeinsames $k$ für alle Starts wie in [DE, Z. 481–489](27JanuarCollatzSchrankeDe.TeX#L481-L489) wäre schon wegen $C^k(2^{k+3})=8$ falsch. Eine allgemeine logarithmische Laufzeitschranke ist hier ebenfalls nicht bewiesen.
```

Zum Umfang des überlieferten Datenmaterials hält der Bericht fest

[`PRUEFBERICHT_PLUS_EINS.md` · Z. 337](https://github.com/Clickybunty/Collatz/blob/9813cf9a62eb6166a0e23a2b1dec8c3ed9df8f43/PRUEFBERICHT_PLUS_EINS.md#L337-L337)

```text
- In der von `5ee6b68` erreichbaren Historie sind README, zwei TeX-Quellen mit PDFs und die gefilterte CSV vorhanden. Ein Auswertungsprogramm oder eine vollständige Liste der bis 50 Millionen untersuchten Starts liegt dort nicht vor. Die Auswahl der CSV vor den sieben dokumentierten Ausschlüssen bleibt unbekannt. Die Prüfung reproduziert die gespeicherten Befunde und beansprucht keinen erneuten Gesamtlauf bis 50 Millionen.
```

### Das Paradoxon der Eins · Version 1.0

2026-12-13 · 16:55:29 · [`13e08af10156535be0ec1572f0071da0a1f2e32e`](https://github.com/Clickybunty/Collatz/commit/13e08af10156535be0ec1572f0071da0a1f2e32e)

[`DAS_PARADOXON_DER_EINS.md` · Z. 8](https://github.com/Clickybunty/Collatz/blob/13e08af10156535be0ec1572f0071da0a1f2e32e/DAS_PARADOXON_DER_EINS.md#L8-L8)

```text
**Zusammenfassung.** Könnte die Schwierigkeit der Collatz-Vermutung weniger in der einzigartigen Struktur des bekannten Zyklus liegen als in den Anforderungen an die Anerkennung eines Beweises? Wir verfolgen die Differenz $4n-(3n+1)=n-1$ über eine ganze Periode. Sie beweist die Einzigartigkeit des bekannten Zyklus unter allen positiven Zyklen mit durchschnittlich mindestens zwei Halbierungen je ungeradem Schritt. Ob jede positive ganzzahlige Periode diesen Mittelwert erreichen muss, ist eine zusätzliche arithmetische Frage. Die Geschichte einer widerlegten Abstandsschranke verdeutlicht, wie sich Erklärung, Beweis und wissenschaftliche Anerkennung zueinander verhalten. Ein vollständiger Beweis der Vermutung wird nicht beansprucht.
```

Die Zusammenfassung nennt zwei Halbierungen im Durchschnitt als Bedingung für die Aussage über positive Zyklen. Sie stellt die Erfüllung dieser Bedingung für jede Periode als weitere Frage dar. Die PDF-Ausgaben heißen `Das_Paradoxon_der_Eins_DE.pdf` und `The_Paradox_of_One_EN.pdf` und umfassen je 15 Seiten.

### Version 1.1 · erster algebraischer Nicht-Null-Versuch

2026-12-13 · 20:20:06 · [`34d935f30a6cfd2e26d81c3e3d9291ea4ed79800`](https://github.com/Clickybunty/Collatz/commit/34d935f30a6cfd2e26d81c3e3d9291ea4ed79800)

[`BEWEISVERSUCH_NICHT_NULL.md` · Z. 9–11](https://github.com/Clickybunty/Collatz/blob/34d935f30a6cfd2e26d81c3e3d9291ea4ed79800/BEWEISVERSUCH_NICHT_NULL.md#L9-L11)

```text
**Status: nicht abgeschlossener allgemeiner Beweisversuch mit bewiesenen Teilsätzen.** Die feste Addition und die Wahl des Minimums liefern konkrete Ausschlüsse. Ein allgemeiner Widerspruch zur exakten Rückkehr ist nicht hergeleitet.

Menicanin vermutet, dass die bei jeder Anwendung von $3x+1$ fortbestehende Asymmetrie jeden weiteren positiven ganzzahligen Zyklus verhindert. Der Versuch prüft, ob die positive Differenz $4x-(3x+1)=x-1$ bei $x>1$ einen von null verschiedenen Rückkehrrest erzwingt. Die entscheidende Schwierigkeit liegt darin, dass sich bei jedem ungeraden Schritt zugleich die Anzahl der Halbierungen ändern kann.
```

Die beiden Ausgaben umfassen nun 16 Seiten. Die Hypothese wird ausdrücklich einem Autor zugeschrieben, die Formalisierung gesondert bezeichnet. In der nachfolgenden Runde wird der Versuch mit dem Beschränktheitsproblem zusammengeführt.

### Versuch B · Beschränktheit und tatsächliche Halbierungen

2026-12-13 · 21:08:11 · [`61de7e8abed9f7b6ad372abad8d65767a68c8053`](https://github.com/Clickybunty/Collatz/commit/61de7e8abed9f7b6ad372abad8d65767a68c8053)

[`BEWEISVERSUCH_UNBESCHRAENKT.md` · Z. 7](https://github.com/Clickybunty/Collatz/blob/61de7e8abed9f7b6ad372abad8d65767a68c8053/BEWEISVERSUCH_UNBESCHRAENKT.md#L7-L7)

```text
**Ergebnis.** Ein allgemeiner Ausschluss unbeschränkter Bahnen gelingt hier nicht. Bewiesen wird eine Reduktion der offenen Frage. Sämtliche positiven Bahnen sind genau dann beschränkt, wenn bei **jedem** ungeraden Start irgendwann die *tatsächlich angefallenen* Halbierungen im reinen Potenzvergleich überwiegen, also $2^{S_k}>3^k$. Die Addition verschwindet in diesem Kriterium nur deshalb aus der abschließenden Ungleichung, weil sich ihr gesamter relativer Beitrag auf einer hypothetischen unbeschränkten Bahn kontrollieren lässt. Sie bestimmt weiterhin jeden Exponenten.
```

[`BEWEISVERSUCH_UNBESCHRAENKT.md` · Z. 41–66](https://github.com/Clickybunty/Collatz/blob/61de7e8abed9f7b6ad372abad8d65767a68c8053/BEWEISVERSUCH_UNBESCHRAENKT.md#L41-L66)

```text
## 2. Zwei exakte Darstellungen desselben Wachstums

Setze

$$
Q_k=\frac{2^{S_k}}{3^k},\quad
P_k=\prod_{i=0}^{k-1}\left(1+\frac1{3x_i}\right),\quad
B_k=\sum_{i=0}^{k-1}3^{k-1-i}2^{S_i}.
$$

Dabei $P_0=Q_0=1$, $B_0=0$. Der Buchstabe $B_k$ bezeichnet eine Summe, der Buchstabe B ohne Index das Beschränktheitsziel.

**Lemma B2.** Durch Multiplikation der einzelnen Quotienten und Kürzen erhält man

$$
\boxed{\frac{x_k}{N}
=\prod_{i=0}^{k-1}\frac{3+1/x_i}{2^{a_i}}
=\frac{P_k}{Q_k}.} \tag{1}
$$

Andererseits gilt $Q_{i+1}x_{i+1}=Q_i x_i+Q_i/3$. Summieren liefert

$$
\boxed{Q_k x_k=NP_k=N+\frac{B_k}{3^k}
=N+\frac13\sum_{i=0}^{k-1}Q_i.} \tag{2}
$$
```

Diese Produktdarstellung steht vor der späteren Benennung „Wippe“. Sie beschreibt bereits die tatsächlich aufgetretenen Tiefen und den Beitrag der Addition. Die Frage nach einem einzelnen positiven Start wird im selben Text als offenes Lemma formuliert.

[`BEWEISVERSUCH_UNBESCHRAENKT.md` · Z. 296](https://github.com/Clickybunty/Collatz/blob/61de7e8abed9f7b6ad372abad8d65767a68c8053/BEWEISVERSUCH_UNBESCHRAENKT.md#L296-L296)

```text
**Offenes Lemma, äquivalent zu B.** Für jedes unendliche Wort mit $2^{S_k}<3^k$ für alle $k\ge1$ müsste $c_k>0$ unendlich oft auftreten. Das würde nach Lemma B9 und Satz B7 genau alle unbeschränkten Bahnen ausschließen. Äquivalent kann man die Wörter mit $\sum_k Q_k<\infty$ betrachten, wie (9) zeigt. Die beiden Beschreibungen sind als globale Ausschlussziele äquivalent. Sie müssen für abstrakte Wörter nicht dieselbe Klasse definieren.
```

[`UEBERGABE_AN_CHATGPT_COLLATZ.md` · Z. 11](https://github.com/Clickybunty/Collatz/blob/61de7e8abed9f7b6ad372abad8d65767a68c8053/UEBERGABE_AN_CHATGPT_COLLATZ.md#L11-L11)

```text
**Kein vollständiger Beweis.** Menicanin vermutet, dass die bei jeder ungeraden Eingabe fortbestehende additive Asymmetrie eine weitere positive ganzzahlige Rückkehr verhindert. Die zweite Frage lautet, ob selbst unter diesem hypothetischen Zyklenausschluss eine unbeschränkte Bahn möglich bleibt. Bitte prüfe die folgenden Argumente von den Definitionen aus. Die Formulierung eines äquivalenten Beweisziels zählt dabei noch nicht als Beweis dieses Ziels.
```

### Versuch C · rationale Rückkehr

2026-12-13 · 21:48:27 · [`a3a2ac08a66f2d3c3d9c3b484e4f16e6128a41f3`](https://github.com/Clickybunty/Collatz/commit/a3a2ac08a66f2d3c3d9c3b484e4f16e6128a41f3)

[`BEWEISVERSUCH_NULL_KONSTRUKTION.md` · Z. 400](https://github.com/Clickybunty/Collatz/blob/a3a2ac08a66f2d3c3d9c3b484e4f16e6128a41f3/BEWEISVERSUCH_NULL_KONSTRUKTION.md#L400-L400)

```text
**Schlussbewertung.** Fall C. Die Konstruktion liefert überprüfbare Ausschlüsse und positive rationale Rückkehrwerte. Ein Gegenbeispiel zur Collatz-Vermutung liegt nicht vor. Auch eine Lösung von (12) würde erst die Zyklusfrage entscheiden. Der in Versuch B untersuchte Ausschluss unbeschränkter Bahnen bliebe offen.
```

### Versuch D · Rückkehrbilanz und Abstiegsfrist

2026-12-13 · 22:40:21 · [`33b05fe98ab860aaad56807bc1b4ac2a70215b2c`](https://github.com/Clickybunty/Collatz/commit/33b05fe98ab860aaad56807bc1b4ac2a70215b2c)

[`BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md` · Z. 13](https://github.com/Clickybunty/Collatz/blob/33b05fe98ab860aaad56807bc1b4ac2a70215b2c/BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md#L13-L13)

```text
**Die vorgeschlagene allgemeine Abstiegsfrist ist falsch.** Bei 31 sinkt die ungerade Bahn erst im 35. Schritt unter den Start. Die zweistellige Bilanzgrenze liegt bei 5. Für alle Stellenklassen lässt sich jedoch ein exakter Zusammenhang zwischen einer frühen Überschreitung im Potenzvergleich und dem ersten Abstieg beweisen. Außerdem geht der Anteil der Starts, die die Frist verfehlen, mit wachsender Stellenzahl gegen null. Eine einzelne Ausnahme könnte für die Zyklusfrage entscheidend sein.
```

Der Bericht trennt die erste Unterschreitung vom reinen Koeffiziententest. Die zuvor vorgeschlagene Frist wird am Beispiel 31 zurückgenommen. Der damalige Hinweis auf eine nicht auffindbare Tabelle steht in [`BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md` · Z. 376](https://github.com/Clickybunty/Collatz/blob/33b05fe98ab860aaad56807bc1b4ac2a70215b2c/BEWEISVERSUCH_OPERATIONS_RHYTHMUS.md#L376-L376).

### Zwischenbericht der neu nummerierten Zyklusforschung

2026-12-14 · 17:14:06 · [`a4254cd6fb54234d146f73d0abb1bf607e1987a4`](https://github.com/Clickybunty/Collatz/commit/a4254cd6fb54234d146f73d0abb1bf607e1987a4)

[`UEBERGABE_AN_CHATGPT_ZYKLUSFORSCHUNG.md` · Z. 7–9](https://github.com/Clickybunty/Collatz/blob/a4254cd6fb54234d146f73d0abb1bf607e1987a4/UEBERGABE_AN_CHATGPT_ZYKLUSFORSCHUNG.md#L7-L9)

```text
Ausgangsstand auf main war `265c042c1d4b8237a9510eefec20b0c1eca630f8`. Drei unverfolgte Vorarbeiten zu geschlossenen Komponenten, zur Synthese und zum Produkt aus Anstiegen und Abstiegen bleiben lokal unverändert. Die neuen Dokumente sind ohne diese Dateien verständlich.

**BEWIESEN.** Alle zulässigen Summen und primitiven Wortklassen bis einschließlich zehn ungerader Schritte wurden geprüft. Kein positiver ganzzahliger Treffer über 1. Die Rotationsgleichung widerlegt die Hoffnung, eine rationale Periode mit einigen ganzzahligen Zwischenwerten konstruieren zu können. Alle Glieder haben denselben gekürzten Nenner.
```

Nach den Versuchen A bis D folgen Bruchrekonstruktion und eine erneut mit Runde 1 beginnende Serie. Die anschließenden Wort-, Abstands-, Rang- und Nennertests sind im Commitverzeichnis einzeln datiert. „Runde 02“ der Versuche und „Runde 2“ der späteren Serie bezeichnen verschiedene Stände.

### Runde 17 · Umfang der formalen Aussagen

2026-12-15 · 05:14:36 · [`e7ad8dd4f33b2effffd6ff5d63e9ce80406e3fd7`](https://github.com/Clickybunty/Collatz/commit/e7ad8dd4f33b2effffd6ff5d63e9ce80406e3fd7)

[`UEBERGABE_AN_CHATGPT_RUNDE_17.md` · Z. 3](https://github.com/Clickybunty/Collatz/blob/e7ad8dd4f33b2effffd6ff5d63e9ce80406e3fd7/UEBERGABE_AN_CHATGPT_RUNDE_17.md#L3-L3)

```text
**Der explizite relative Abstand ist formal verifiziert.** Für jede zusätzliche primitive positive ganzzahlige Periode gilt $M>(2+c)N$ mit der Konstante aus Runde 16. Der Beweis reicht bis zur ersten Rückkehr eines ungeraden Werts unter der tatsächlichen Abbildung. Es ist weiterhin offen, ob eine solche Rückkehr mit $k>1$ existiert.
```

### Runde 19 · Einschätzung des Widerspruchs

2026-12-15 · 11:05:28 · [`5dbe63ba949b14e50589e939e2519ad4b5ae35b0`](https://github.com/Clickybunty/Collatz/commit/5dbe63ba949b14e50589e939e2519ad4b5ae35b0)

[`UEBERGABE_AN_CHATGPT_RUNDE_19.md` · Z. 3–6](https://github.com/Clickybunty/Collatz/blob/5dbe63ba949b14e50589e939e2519ad4b5ae35b0/UEBERGABE_AN_CHATGPT_RUNDE_19.md#L3-L6)

```text
**Kein allgemeiner Widerspruch.** Die universelle relative Abstandskonstante lässt sich mit der bestehenden Definition von c um den Faktor 336555 erhöhen. Der stärkste neue formale Satz lautet
$$
\boxed{M>(2+336555c)N.}
$$
```

### Runde 20 · Vorgeschichte der hälftigen Aufspaltung

2026-12-15 · 12:39:30 · [`f2afbde2464957510c0b3636b887f8c6fdb50f8c`](https://github.com/Clickybunty/Collatz/commit/f2afbde2464957510c0b3636b887f8c6fdb50f8c)

[`COLLATZ_OPERATIONSSTRUKTUR_RUNDE_20.md` · Z. 5–7](https://github.com/Clickybunty/Collatz/blob/f2afbde2464957510c0b3636b887f8c6fdb50f8c/COLLATZ_OPERATIONSSTRUKTUR_RUNDE_20.md#L5-L7)

```text
Im gewöhnlichen Wort bedeutet O die Operation $3x+1$, H eine Halbierung. Nach O ist H zwingend, sofern ein weiterer Schritt angegeben ist. Die Abbildung T fasst OH zu $(3x+1)/2$ zusammen und lässt H bei geradem Eingang einzeln stehen. Die Abbildung U fasst jeweils $OH^{a_i}$ zum nächsten ungeraden Zustand zusammen. Ihre Zeiten sind verschieden. Ein vollständiger Umlauf hat $k+A$ gewöhnliche Operationen, A T-Schritte und k U-Schritte.

**ANWENDBARES THEOREM.** Die Paritätskodierung von T nach [Terras](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/30/3/101028/a-stopping-time-problem-on-the-positive-integers) und die [2-adische Konjugation von Bernstein und Lagarias](https://doi.org/10.4153/CJM-1996-060-x) erklären die Struktur. Für jedes endliche T-Paritätswort der Länge m gibt es genau eine Startklasse modulo $2^m$. Elementar sieht man dies beim Anhängen eines Bits. Zwei bisherige Vertreter mit Differenz $2^m$ haben nach m T-Schritten Differenz $3^r$ bei r Einsen. Das nächste Paritätsbit trennt die beiden Hebungen. Die Induktion beginnt bei der einzigen Klasse modulo eins.
```

Die Darstellung trennt die gewöhnlichen Operationen, T und U. Sie beschreibt bereits das Aufspalten der zwei Hebungen eines Paritätswortes. Die explizite Frage „50:50“ wird im folgenden Forschungscommit beantwortet.

## 5. Früheste belegte vollständige Argumentation zur negativen logarithmischen Bilanz

### Runde 21 · gemeinsamer Quellenstand

2026-12-15 · 13:17:10 · [`2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50`](https://github.com/Clickybunty/Collatz/commit/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50)

**Sämtliche Auszüge dieses Abschnitts gehören zu dem oben genannten Commit.** Die Reihenfolge folgt der Argumentation. Eine zeitliche Reihenfolge der vier Dateien innerhalb des Commits ist nicht feststellbar. Die exakten Suchen nach „50:50“ und der Dezimalschreibweise „0{,}415“ führen erstmals hierher. Auch die frühe Kurzfassung des Ergebnisses ist erhalten.

[`UEBERGABE_AN_CHATGPT_RUNDE_21.md` · Z. 1–10](https://github.com/Clickybunty/Collatz/blob/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50/UEBERGABE_AN_CHATGPT_RUNDE_21.md#L1-L10)

```text
# Übergabe · Runde 21 · Die mathematische Wippe

**Das Startgesetz ist exakt. Eine universelle Rückkehr folgt daraus bisher nicht.** Der wichtigste formale Schritt ist ein gemeinsames Äquivalenzkriterium für beide Ausnahmetypen. Schreibe $x_i=U^i(n)$, $a_i=v_2(3x_i+1)$, $A_k=\sum_{i<k}a_i$, $\alpha=\log_2 3$ und $\beta=\log_2(10/3)$. Dann gilt

$$
\boxed{\mathcal R=\mathbb N_{>0}
\iff \forall n>1\ \text{ungerade}\ \exists k\ge1:\ A_k(n)>\beta k.}
$$

Für einen einzelnen ungeraden Start gilt sogar $n\in\mathcal R\iff\exists k:\ A_k(n)>\beta k+\log_2 n$. Lean prüft beide Äquivalenzen mit ganzen Potenzen. Die schwierigere Richtung der Forschung bleibt der Nachweis, dass jeder Start die geforderte Schwelle überschreitet.
```

[`UEBERGABE_AN_CHATGPT_RUNDE_21.md` · Z. 14–23](https://github.com/Clickybunty/Collatz/blob/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50/UEBERGABE_AN_CHATGPT_RUNDE_21.md#L14-L23)

```text
1. **50:50 für beliebig viele feste Runden.** Ja. Nach h ungeraden Ausgängen hat die überlebende Startklasse relative Masse $2^{-h}$. Die beiden nächsten Hebungen teilen die Masse hälftig.
2. **Restklassen.** Überleben bedeutet $n\equiv-1\bmod2^{h+1}$. Die [allgemeine Paritätskodierung](COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md) bestimmt für ein U-Wort die einzige ungerade Klasse modulo $2^{A_k+1}$.
3. **Geometrisches Gesetz.** Ja, `depthDensity` beweist die natürliche Dichte $2^{-r}$ für jedes $r\ge1$ als reellen Grenzwert.
4. **Mittelwert.** Genau 2. Die formal geprüfte zweite Momentensumme ist 6. Die Varianz ist 2. Der [Momentenbericht](COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md) behandelt auch höhere Momente und die Grenzwerte der endlichen Startmittel.
5. **Unabhängigkeit.** Ja, bei festem k ist die gemeinsame Masse $2^{-A_k}=\prod_i2^{-a_i}$. Beliebige feste Koordinaten folgen durch Summation. Die Summe hat Masse $\binom{s-1}{k-1}2^{-s}$ für $s\ge k$, Mittel $2k$ und Varianz $2k$.
6. **Grenzen.** Das Gesetz betrifft Startzahlen. Bedingung auf eine Summe, periodische Schließung oder die Wahl einer bestimmten Bahn kann Abhängigkeiten erzeugen. Das Haar-Nullmengenproblem bleibt bestehen.
7. **Negative Hauptbilanz.** $\alpha-2\approx-0{,}4150375$ ist der Grenzwert der mittleren logarithmischen Hauptänderung pro U-Schritt über Starts bei festem k. Ein vorgegebenes Wort hat den Wert $\alpha-A_k/k$.
8. **Term $+1$.** Er liefert $c(x)=\log_2(1+1/(3x))>0$. Beim Fixpunkt 1 kompensiert er exakt die Hauptabnahme. Bei Flucht geht sein Zeitmittel gegen null. Siehe [logarithmische Wippe](COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md).
9. **Divergenz.** Eine positive Bahn ohne Wiederholung geht gegen unendlich. Es gilt $\limsup A_k/k\le\alpha$. Zusätzlich ergibt Injektivität $A_k-k\alpha-(\ln k)/(9\ln2)\to-\infty$. Die logarithmischen Phasen müssen modulo eins gleichverteilt sein. [Beweise](COLLATZ_UNENDLICHES_WACHSTUM_RUNDE_21.md).
10. **Dauerhafte Abweichung.** Sie wäre für eine Fluchtbahn zwingend. Ihre Realisierung durch eine positive ganze Startzahl ist offen. Die Forderung $\liminf A_k/k>\alpha$ für alle ungeraden Starts wäre bereits äquivalent zum Ausschluss von Flucht.
```

### 5.1 Was jeweils zur Hälfte gezählt wurde

[`COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md` · Z. 3–22](https://github.com/Clickybunty/Collatz/blob/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50/COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md#L3-L22)

```text
## Vier verschiedene Aussagen

Wir zählen unter den ersten X positiven ungeraden Zahlen $2j+1$, $0\le j<X$. Für eine Eigenschaft P ist $d_o(P)$ der Grenzwert ihrer Trefferzahl geteilt durch X. Das ist dieselbe relative natürliche Dichte wie beim Abschneiden nach dem Zahlenwert. Die folgenden Resultate brauchen keine untere Verifikationsgrenze.

1. **Endliche Periode.** Für $n=4b+1$ ist $f(n)=6b+2$, für $n=4b+3$ ist $f(n)=6b+5$. Jedes vollständige Paar ungerader Reste liefert beide Ausgänge je einmal.
2. **Natürliche Dichte.** Das unvollständige letzte Paar ändert die Zahl der Treffer gegenüber $X/2$ um höchstens $1/2$. Beide Grenzwerte sind $1/2$.
3. **Bedingte Verteilung.** Unter den Starts mit bisher nur ungeraden Ausgängen teilt sich die nächste Stufe wieder genau hälftig im vollständigen verfeinerten Modul und im Grenzwert. Gewichtet werden ursprüngliche Starts.
4. **Zeitliche Verteilung.** Der Start 1 hat bei U immer Tiefe 2 und nie Tiefe 1. Damit ist eine allgemeine zeitliche 50:50-Forderung **WIDERLEGT**.

Die ersten h Ausgänge sind genau dann ungerade, wenn $n\equiv-1\bmod 2^{h+1}$. Denn entlang dieser Fortsetzung gilt $f^i(n)+1=3^i(n+1)/2^i$, und Ungeradheit verlangt einen weiteren Faktor 2. Die Überlebensdichte ist $2^{-h}$. Die beiden Hebungen modulo $2^{h+2}$ trennen Abbruch und Fortsetzung. Alle endlichen Stufen sind besetzt, ihr Schnitt unter positiven ganzen Zahlen ist leer. Im 2-adischen Raum verbleibt $-1$.

## Beliebige Paritätsmuster

Für Muster nach einem geraden Ergebnis muss die Fortsetzung definiert werden. Verwende $T(n)=n/2$ für gerade n und $T(n)=f(n)$ für ungerade n. T liest die Parität **vor** jedem Schritt. Zu einem Wort $e_0,\dots,e_{L-1}$ gehören $s_i=\sum_{j<i}e_j$ und
$$
2^L T^L(n)=3^{s_L}n+\sum_{j<L}e_j2^j3^{s_L-s_{j+1}}.
$$
Der Zähler muss modulo $2^L$ verschwinden. Weil 3 invertierbar ist, ergibt das einen Rest. Die Bedingung genügt auch. Reduktion modulo 2 gibt die erste Parität, Einsetzen des ersten Schrittes und Kürzen von 2 liefert die verkürzte Bedingung. Induktion beendet den Beweis. Bei $e_0=1$ ist die relative Dichte $2^{1-L}$, bei $e_0=0$ unter ungeraden Starts null. h vorgeschriebene Folgeparitäten nach der Startparität haben also Dichte $2^{-h}$. Bei C ist nach einem ungeraden Schritt eine Halbierung zwingend. Für dessen Zeitachse darf man keine unabhängigen Paritätsbits ansetzen.

Das ist die endliche Kodierung von [Terras](https://doi.org/10.4064/aa-30-3-241-252). Die verträglichen Klassen für alle L identifizieren den 2-adischen Start mit einer Bitfolge, und T verschiebt diese Folge. Vgl. [Bernstein und Lagarias](https://doi.org/10.4153/CJM-1996-060-x). Das normierte Haarmaß gibt jeder Klasse Gewicht $2^{-L}$. Die Unabhängigkeit der Bits folgt auf Zylindern. Die positiven ganzen Zahlen bilden eine abzählbare Haar-Nullmenge. Ein Fast-überall-Satz darf alle diese Starts ausnehmen.
```

### 5.2 Wie die Startmaske und ihre Häufigkeit hergeleitet wurden

[`COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md` · Z. 24–46](https://github.com/Clickybunty/Collatz/blob/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50/COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md#L24-L46)

```text
## Die vollständige U-Maske

**FORMAL VERIFIZIERT** in [Distribution](formal/lean/CollatzFormal/Distribution.lean). Für positive $a_0,\ldots,a_{k-1}$ seien $S_i=\sum_{j<i}a_j$, $A=S_k$, $B_0=0$, $B_{i+1}=3B_i+2^{S_i}$. Die vollständige Maske ist äquivalent zu
$$
3^k n+B_k\equiv 2^A\pmod{2^{A+1}}.
$$
Denn der Quotient ist dann positiv ungerade, und `maskIff` aus Runde 20 erzwingt alle Einzelbewertungen. Die umgekehrte Richtung folgt aus den tatsächlichen Schritten. Für $k>0$ erfüllt $j=(n-1)/2$ somit
$$
j\equiv (3^k)^{-1}\left(2^{A-1}-\frac{3^k+B_k}2\right)\pmod{2^A}.
$$
Für das leere Wort gilt der Modul 1. In der T-Kodierung gibt es pro Exponent eine 1 und $a_i-1$ Nullen, gefolgt von der nächsten 1 als gemeinsamem Rand. Dieser letzte Rand erklärt den zusätzlichen Faktor 2 im Modul für n.

Für $m=2^A$, $0\le r<m$ und die entsprechende Klasse ist die Trefferzahl genau
$$
C_X=\lfloor X/m\rfloor+\mathbf1_{r<X\bmod m}.
$$
Der formale Satz `classCount` verwendet die äquivalente multiplizierte Gleichung. `classDensity` beweist den Grenzwert durch Einschließung mit Fehler höchstens $1/X$. `patternDensity` liefert
$$
d_o(a_0,\ldots,a_{k-1})=2^{-A}=\prod_{i<k}2^{-a_i}.
$$
Eine Verlängerung um r hat bedingtes Gewicht $2^{-r}$. Jedes vollständige Exponentenwort entspricht einer eigenen Klasse. Verschiedene Exponentensummen erfordern verschiedene Moduln.

**MATHEMATISCH BEWIESEN.** Für beliebige Teilmengen des abzählbaren Wortraums fester Länge gilt die Summenregel hier tatsächlich. Endliche Teilmengen geben untere Dichteschranken durch Addition. Dasselbe für das Komplement gibt obere Schranken, die zusammentreffen, weil die Gesamtmasse $(\sum_{r\ge1}2^{-r})^k=1$ ist. Damit folgen auch die Unabhängigkeit beliebiger fest ausgewählter Koordinaten und die Randgesetze. Dies ist kein allgemeiner Satz über abzählbare Additivität natürlicher Dichte. Die Länge bleibt beim Grenzübergang fest.
```

### 5.3 Halbierungstiefe, Erwartungswert und Übergang zu endlichen Startintervallen

[`COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md` · Z. 3–11](https://github.com/Clickybunty/Collatz/blob/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50/COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md#L3-L11)

```text
## Einzelgesetz

Für $r\ge1$ bedeutet $a(n)=r$ genau $3n+1\equiv2^r\bmod 2^{r+1}$. Die Lösung ist die einzige ungerade Klasse $3^{-1}(2^r-1)$ in diesem Modul. Mit relativer natürlicher Dichte unter ungeraden Starts gilt deshalb
$$
p_r=2^{-r},\qquad P(a\le r)=1-2^{-r},\qquad P(a\ge r)=2^{1-r}.
$$
Die ersten Massen sind $1/2,1/4,1/8$. Ferner $P(a-h=r\mid a>h)=2^{-r}$ für ganzes $h\ge0$. Schon erfolgte Halbierungen ohne Erreichen der nächsten ungeraden Stelle ändern das Restgesetz unter dieser Konditionierung nicht.

**FORMAL VERIFIZIERT.** `depthDensity` beweist das Einzelgesetz als Grenzwert. `depthMean` und `depthSecond` liefern die Reihenwerte 2 und 6. Der Index 0 trägt in beiden Reihen null bei. Die Varianz ist folglich $6-2^2=2$.
```

[`COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md` · Z. 19–26](https://github.com/Clickybunty/Collatz/blob/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50/COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md#L19-L26)

```text
## Summen für feste Länge

Die [Klassenrechnung](COLLATZ_PARITAETSVERTEILUNG_RUNDE_21.md) ergibt für $k\ge1$ unabhängige geometrische Koordinaten. Mit $A_k=\sum_{i<k}a_i$ folgt durch Kompositionen einer ganzen Zahl
$$
P(A_k=s)=\binom{s-1}{k-1}2^{-s}\quad(s\ge k),\qquad
E[z^{A_k}]=G(z)^k,\qquad E[A_k]=2k,\quad \mathrm{Var}(A_k)=2k.
$$
Bedingt auf $A_k=s$ sind alle positiven Kompositionen gleich gewichtet. Die Koordinaten sind dann im Allgemeinen abhängig. Zum Beispiel bestimmt nach Festlegung der ersten $k-1$ die Summe die letzte eindeutig. Eine zusätzliche Bindung an Schließung oder Primitivität ändert die Auswahl nochmals.
```

[`COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md` · Z. 40–44](https://github.com/Clickybunty/Collatz/blob/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50/COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md#L40-L44)

```text
## Mittelwerte über tatsächliche endliche Startintervalle

Das Verteilungsgesetz allein würde die Konvergenz unbeschränkter Momente nicht garantieren. Hier gilt sie für jedes feste k und jede feste Momentordnung. Für $1\le n\le2X-1$ ist $U(x)\le2x$, folglich $a_i\le\log_2(3\cdot2^i(2X-1)+1)$ und $A_k\le L_X=O_k(\ln(2X))$. Wähle als $L_X$ die aufgerundete Summe dieser oberen Grenzen. Bis dahin gibt es $\binom{L_X}k$ Wörter. Jedes hat absoluten Häufigkeitsfehler höchstens $1/X$. Für $A_k^d$ ist der summierte Fehler höchstens $L_X^d\binom{L_X}k/X\to0$. Der Rest der theoretischen Reihe verschwindet wegen exponentiell abfallender Massen. Das Argument gilt auch für Koordinatenmomente. Es liefert keine uniforme Aussage bei beliebig mit X wachsendem k.

**Grenze.** Die Summenformel ist ein Dichtesatz für jedes feste k. Auf dem Haarraum folgt aus summierbaren Abweichungen per Borel–Cantelli fast sicher $A_k/k\to2$. Bei natürlicher Dichte gibt es keine entsprechende allgemeine abzählbare Vereinigungskontrolle. Die [Übertragungsfrage](COLLATZ_UNENDLICHES_WACHSTUM_RUNDE_21.md) bleibt eigenständig.
```

### 5.4 Die Wippe und die Rechnung mit dem negativen Mittelwert

Der folgende Auszug enthält den vollständigen damaligen Definitions-, Drift- und Übertragungsabschnitt. Die Quelle verwendet das Vorzeichen von W für **Höhenverlust**. Den negativen Mittelwert schreibt sie für die logarithmische **Höhenänderung**. Die Unterscheidung ist im zitierten Wortlaut erhalten.

[`COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md` · Z. 3–31](https://github.com/Clickybunty/Collatz/blob/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50/COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md#L3-L31)

```text
## Definition

Für $x_i=U^i(n)$, n positiv ungerade, setze
$$
\alpha=\log_2 3,\quad \beta=\log_2(10/3),\quad
c(x)=\log_2(1+1/(3x)),\quad R_k=\sum_{i<k}c(x_i).
$$
Die Wippe sei $W_k=A_k-k\alpha-R_k$. Positive Werte bedeuten einen Höhenverlust. Aus $2^{a_i}x_{i+1}=3x_i+1$ folgt durch Logarithmieren und Teleskopieren
$$
-W_k=\log_2(x_k/n)=k\alpha-A_k+R_k.
$$
`logBudget` beweist die äquivalente Gleichung in natürlichen Logarithmen. Für $k>0$ gelten exakt Wachstum bei $W_k<0$, Schrumpfung bei $W_k>0$ und Rückkehr bei $W_k=0$. Divergenz gegen unendlich bedeutet $W_k\to-\infty$. Eine einzelne Zunahme genügt dafür nicht.

Gewöhnliche Zeit verbraucht k ungerade und $A_k$ gerade Schritte. Der Halbierungsanteil ist $A_k/(k+A_k)$, die Tiefe ist $A_k/k$, die logarithmische Änderung pro gewöhnlichem Schritt ist $-W_k/(k+A_k)$. Bei mittlerer Tiefe 2 ist der Anteil $2/3$. Die Hälfte der Startzahlen einer Klasse und die Hälfte der Operationszeiten sind verschiedene Größen. Auf dem bekannten Zyklus gilt ebenfalls Anteil $2/3$, aber logarithmische Änderung null.

## Mittlere Drift über Starts

Für jedes feste $k>0$ ist der Grenzwert des arithmetischen Mittels von $(k\alpha-A_k)/k$ unter den ersten X ungeraden Starts $\alpha-2\approx-0{,}415037499$. Die [Momentenkontrolle](COLLATZ_HALBIERUNGSTIEFE_RUNDE_21.md) rechtfertigt den Grenzübergang. Auch die mittlere tatsächliche logarithmische Änderung pro U-Schritt hat diesen Grenzwert. Auf jeder festen Maske wächst $x_i=(3^in+B_i)/2^{S_i}$ mit n gegen unendlich. Somit verschwindet dort der mittlere Korrekturanteil, weil er beschränkt ist und punktweise gegen null geht. Endlich viele Masken tragen beliebig nahe an Gesamtmasse eins. Auf dem Rest genügt $0<c(x)\le 2-\alpha$. Erst X, dann die erfasste Masse gegen den Grenzwert führen.

Für **eine festgehaltene Maske** ist der Hauptwert dagegen $\alpha-A_k/k$. Über eine einzelne konvergierende Bahn dominiert langfristig der Fixpunkt mit $c(1)=2-\alpha$. Der mittlere tatsächliche Drift geht dort gegen null. Eine auf Dauer strikt negative logarithmische Drift mit festem Abstand von null wäre für jede positive ganzzahlige Bahn unmöglich, weil $x_k\ge1$.

## Eine präzise hinreichende Übertragungsbedingung

Angenommen, die ungeraden Zustände einer einzelnen Bahn besuchen jede ungerade Klasse modulo $2^h$ mit Zeitanteil $2^{1-h}$ für jedes feste h. Dann gelten die endlichen Wortfrequenzen durch die Startklassenrechnung auch zeitlich. Für den Mittelwert unbeschränkter Tiefen genügt zusätzlich
$$
\lim_{L\to\infty}\limsup_{k\to\infty}
\frac1k\sum_{i<k,\ a_i>L}a_i=0.
$$
Tatsächlich konvergiert der abgeschnittene Anteil für jedes L gegen $\sum_{r=1}^L r2^{-r}$, und die Zusatzannahme kontrolliert den Rest. Damit folgt $A_k/k\to2$. Bereits ohne die Zusatzannahme wäre der Limes inferior mindestens 2. Die exakte Bilanz mit $x_k\ge1$ und $c(x)\le2-\alpha$ liefert für positive Bahnen ohnehin $\limsup A_k/k\le2$. Im konkreten System reicht also die Klassenannahme alleine für den Mittelwert. Sie scheitert jedoch bei jedem schließlich periodischen Verlauf, und der Fluchtsatz schließt sie auch für jede hypothetische nichtperiodische positive Bahn aus. Der Transfer über vollständige zeitliche Gleichverteilung kann damit keine universelle Beweisvoraussetzung sein.
```

### 5.5 Welche Schlussfolgerung im selben Stand offen blieb

[`COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md` · Z. 42–53](https://github.com/Clickybunty/Collatz/blob/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50/COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md#L42-L53)

```text
## Universelles Kriterium · FORMAL VERIFIZIERT

`universalBalance` in [OrbitDrift](formal/lean/CollatzFormal/OrbitDrift.lean) beweist
$$
\boxed{\mathcal R=\mathbb N_{>0}
\iff \forall n>1\ \text{ungerade}\ \exists k\ge1:\ A_k(n)>\beta k.}
$$
Die rechte Seite ist schwächer pro Start als das individuelle Zertifikat. Falls ein kleinstes Gegenbeispiel n existiert, ist es ungerade und alle seine Folgezahlen sind mindestens n. Dann gilt $3^k2^{A_k}n\le10^kn$ für jedes k. Die Gegenrichtung folgt aus dem individuellen Kriterium. Beim Quantor über jeden Start entfällt also der Term $\log_2 n$. Die Äquivalenz beweist keine ihrer beiden Seiten.

**MATHEMATISCH BEWIESENE Verschärfung der Anforderung an einen Ausnahmestart.** Ersetze $\beta$ rechts durch $\beta(n)=\log_2(3+1/n)$ für $n>1$. Derselbe Beweis gilt, da bis zum ersten Abstieg unter n stets $3+1/x_i\le3+1/n$ gilt. Die Gegenrichtung benutzt $\beta(n)\le\beta$. Somit genügt bereits die kleinere, startabhängige Schwelle. Auf einer Bahn mit globalem Minimum n sind alle Präfixe daran gebunden. Auch die bekannte 1 bleibt korrekt ausgenommen, denn $\beta(1)=2$.

**OFFEN.** Eine positive ganze Zahl, deren sämtliche Präfixe unter der jeweiligen Schwelle bleiben, ist durch die Dichteaussagen nicht ausgeschlossen. Die [gemeinsame Prüfung](COLLATZ_SYNERGIEN_RUNDE_21.md) quantifiziert die verbleibende Ausnahme.
```

Das erste ausführliche Vorkommen der negativen Startbilanz enthält also bereits den Vorbehalt zur Einzelbahn. In der erreichbaren Historie ließ sich keine getrennte vorangehende Fassung sichern, in der diese konkrete negative Mittelwertrechnung als abgeschlossener universeller Beweis ausgegeben worden wäre. Frühere Behauptungen über allgemeinen Abstieg sind in Abschnitt 2 in ihrem eigenen Wortlaut dokumentiert.

## 6. Spätere Verwendung und Korrekturen des Geltungsbereichs

### Runde 22 · Gleichung für den tatsächlichen Abstieg

2026-12-15 · 14:23:28 · [`1ab0ec30d922566367b6f66ebed961711adab1f7`](https://github.com/Clickybunty/Collatz/commit/1ab0ec30d922566367b6f66ebed961711adab1f7)

[`COLLATZ_WIPPE_SYMMETRIEBRUCH_RUNDE_22.md` · Z. 3–12](https://github.com/Clickybunty/Collatz/blob/1ab0ec30d922566367b6f66ebed961711adab1f7/COLLATZ_WIPPE_SYMMETRIEBRUCH_RUNDE_22.md#L3-L12)

```text
## Der richtige Test für einen Abstieg

Für die tatsächliche Bahn eines positiven ungeraden n seien $\alpha=\log_2 3$, $R_k=\sum_{i<k}\log_2(1+1/(3x_i))$ und $W_k=A_k-k\alpha-R_k$. Aus [`logBudget`](formal/lean/CollatzFormal/OrbitDrift.lean) folgt $-W_k=\log_2(x_k/n)$. Nach [`affineGround`](formal/lean/CollatzFormal/MinimumBudget.lean) gilt sogar
$$
W_k\le0\iff x_k\ge n\iff B_k\ge(2^{A_k}-3^k)n.
$$
Der genaue Abstand ist
$$
B_k-(2^{A_k}-3^k)n=2^{A_k}(x_k-n)\in 2^{A_k+1}\mathbb Z .
$$
```

[`UEBERGABE_AN_CHATGPT_RUNDE_22.md` · Z. 3–5](https://github.com/Clickybunty/Collatz/blob/1ab0ec30d922566367b6f66ebed961711adab1f7/UEBERGABE_AN_CHATGPT_RUNDE_22.md#L3-L5)

```text
**Offen bleibt, ob E leer ist.** Der universelle Hebungssatz hat genau die Stärke der Collatz-Vermutung. Für periodische Wörter lässt sich dieselbe Frage auf zwei endliche Vertreter reduzieren. Für beide Typen einer möglichen Ausnahme verbinden die neuen Zählargumente eine dünne Startmenge mit häufigen Besuchen entlang der Bahn.

Es seien $\alpha=\log_2 3$, $\beta=\log_2(10/3)$, $S_i$ die vorgegebene und $A_i(n)$ die tatsächliche Exponentensumme. $m_j$ ist der kleinste positive ungerade Vertreter der ersten j Exponenten. E enthält genau die ungeraden $n>1$ mit $A_i(n)\le\beta i$ für alle i. G bezeichnet die ungeraden $n>1$, die auf ihrer U-Bahn nie unterschritten werden.
```

Die Übergabe stellt den Hebungssatz als äquivalente offene Forderung dar. Die Startdichte aus Runde 21 bleibt als Aussage über Starts erhalten.

### Runde 23 · Flucht und zusätzliche Periodizität

2026-12-15 · 15:30:38 · [`1ca6f7ae237da6b5e4804a356b0befc3b5082059`](https://github.com/Clickybunty/Collatz/commit/1ca6f7ae237da6b5e4804a356b0befc3b5082059)

[`UEBERGABE_AN_CHATGPT_RUNDE_23.md` · Z. 3–10](https://github.com/Clickybunty/Collatz/blob/1ca6f7ae237da6b5e4804a356b0befc3b5082059/UEBERGABE_AN_CHATGPT_RUNDE_23.md#L3-L10)

```text
**Ein universeller Widerspruch bleibt offen.** Der wichtigste Schritt ist eine Zählung aller verschiedenen Zustände unter einer gemeinsamen Höhe. Sie liefert eine endliche Gesamtkorrektur und trennt die Fluchtfrage von der Schließung zusätzlicher Perioden.

Für $x_i=U^i(n)$ ab positivem ungeradem n seien $A_k=\sum_{i<k}v_2(3x_i+1)$, $\alpha=\log_2 3$, $\beta=\log_2(10/3)$ und $g_k=k\alpha-A_k$. Mathematisch folgt
$$
\boxed{\text{Keine positive Fluchtbahn}
\iff \forall n>0\text{ ungerade}\ \exists k\ge1:\ 2^{A_k(n)}>3^k.}
$$
Damit ist die niedrigere Schwelle $\alpha$ genau für den Ausschluss von Flucht geeignet. Eine zusätzliche Periode überschreitet sie automatisch. Das Kriterium unterscheidet sich deshalb von der Bedingung mit $\beta$ aus Runde 21.
```

Der Bericht führt das Potenzkriterium aus Versuch B in der Sprache der logarithmischen Bilanz fort. Der frühere Index $S_k$ erscheint für tatsächliche Tiefen jetzt als $A_k$. Die Übergabe unterscheidet die Schwellen für Flucht und allgemeine Rückkehr.

### Runde 24 · Wirkung der Darstellung

2026-12-15 · 18:49:03 · [`ea995d425cf8072ccda60433537c68770f94ddba`](https://github.com/Clickybunty/Collatz/commit/ea995d425cf8072ccda60433537c68770f94ddba)

[`UEBERGABE_AN_CHATGPT_RUNDE_24.md` · Z. 3](https://github.com/Clickybunty/Collatz/blob/ea995d425cf8072ccda60433537c68770f94ddba/UEBERGABE_AN_CHATGPT_RUNDE_24.md#L3-L3)

```text
**Eine gemeinsame arithmetische Struktur ist nachweisbar. Ein Ausschluss aller Fluchtbahnen bleibt offen.** Am stärksten greifen die zusätzlichen Filter bei vorgegebenen Zahlenfamilien. Für freie endliche Verkettungen gibt es immer positive Vertreter.
```

[`COLLATZ_WACHSTUMSSPIRALE_RUNDE_24.md` · Z. 5–11](https://github.com/Clickybunty/Collatz/blob/ea995d425cf8072ccda60433537c68770f94ddba/COLLATZ_WACHSTUMSSPIRALE_RUNDE_24.md#L5-L11)

```text
Der Radius ist $r_i=\log_2 x_i$ mit Ursprung bei 1. Der Winkel $i\pi/8$ schafft 16 Schritte pro Umdrehung. Er kodiert nur die Zeit. In der [Tabelle](research/visualizations/round24/orbit.csv) steht jede ausgehende Tiefe. Die geraden Verbindungen interpolieren zwischen diskreten Punkten, Zwischenwerte sind keine Zustände.

Aus $2^{a_i}x_{i+1}=3x_i+1$ folgt
$$
r_{i+1}-r_i=\log_2 3-a_i+\log_2(1+1/(3x_i)).
$$
Summieren ergibt $r_k-r_0=k\log_2 3-A_k+R_k=g_k+R_k$. Dabei ist A die kumulierte Tiefe und R die Summe der positiven letzten Terme. Grün steht für Tiefe 1, Rot für größere Tiefen, Strichbreite für a. Ab $x>1$ schrumpft jeder Schritt mit $a\ge2$. Der Fixpunkt 1 mit Tiefe 2 hat Differenz null.
```

Die ausgewählte Bahn ist eine endliche Illustration. Der Forschungsstand zu den verbleibenden Fragen ist in [`UEBERGABE_AN_CHATGPT_RUNDE_24.md` · Z. 25–26](https://github.com/Clickybunty/Collatz/blob/ea995d425cf8072ccda60433537c68770f94ddba/UEBERGABE_AN_CHATGPT_RUNDE_24.md#L25-L26) festgehalten. Der anschließende Dokumentationscommit änderte die Übergabe und den Lean-Prüfbericht.

## 7. Überlieferungslücken und vollständiges Commitverzeichnis

- **Vor dem 29. Januar 2025** gibt es keinen erreichbaren Elterncommit. Das Namensfragment „27Januar“ liefert keinen eigenständigen Git-Beleg für einen Textstand vom 27. Januar. Ursprüngliche Gespräche, private Notizen und ein etwaiger früherer Beweisentwurf sind durch diese Historie nicht datierbar.
- **Zwischen 14. Februar 2025 und 13. Dezember 2026** fehlt ein eingecheckter Zwischenstand. Aus der zeitlichen Lücke lässt sich keine Aussage über Arbeiten außerhalb von Git ableiten.
- **Gelöschte oder umbenannte Dateien** ergab die vollständige Statussuche mit Umbenennungserkennung nicht. Frühere Formulierungen sind durch Änderungen an denselben Pfaden erhalten. Der Merge enthält die beiden oben aufgeführten Entwicklungslinien. Weitere frühere Branch-Namen lassen sich aus den verfügbaren Referenzen nicht belegen.
- **Reflog und Objekte.** Das lokale HEAD-Reflog beginnt beim Klon des Standes vom 14. Februar 2025. Es erschließt keine weiteren Commit-IDs. Die Objektprüfung meldete keinen unerreichbaren Commit, aber einen einzelnen unverbundenen Blob `fa08532301e0437b600eeee590bc7f595121329b` mit dem Textanfang „Runde 22 · Stabilisierung und beliebig lange Pausen“. Ihm fehlen ein belegter Commit, ein Pfad und ein Datum. Er wird nicht als früherer Stand einsortiert. Entfernte und bereits bereinigte Objekte sowie fremde lokale Reflogs sind damit nicht rekonstruierbar.
- **Unversionierte Vorarbeiten.** `FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md`, `FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md` und `FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md` bleiben unberührt. Die historische Übergabe nennt die drei Themen. Für den jeweiligen lokalen Text liegt kein Git-Datierungsbeleg vor. Er ist nicht als historische Fassung in die Zitate eingeflossen.
- **Versionsstand.** Die nachfolgende Liste enthält alle erreichbaren Commits vor Erstellung dieses Berichts, einschließlich reiner Nachweiscommits. Datum und Uhrzeit stammen aus dem Autorenfeld. Die Kurzbeschreibungen sind die ursprünglichen Git-Betreffzeilen. Die Verweise führen zu den jeweiligen Änderungen und Dateipfaden.

| Nr. | Autorzeit (+01:00) | Vollständiger Commit | Originalbetreff |
|---:|---|---|---|
| 1 | 2025-01-29 11:55:10 | [`cdd8c425a842adf273bb06ae5950e4956ac91315`](https://github.com/Clickybunty/Collatz/commit/cdd8c425a842adf273bb06ae5950e4956ac91315) | Collatz-Universal-Bound |
| 2 | 2025-01-29 12:05:39 | [`8dd3fdff0035d4adc8f6094a21fc845910792fab`](https://github.com/Clickybunty/Collatz/commit/8dd3fdff0035d4adc8f6094a21fc845910792fab) | Readme mit Download |
| 3 | 2025-01-29 12:22:12 | [`98f0445a6b1900be39031755a8a1292fb541a744`](https://github.com/Clickybunty/Collatz/commit/98f0445a6b1900be39031755a8a1292fb541a744) | Englisch Readme |
| 4 | 2025-01-29 12:31:54 | [`e10cc2e2d64ce6dc9aea72577fd2bc9721264f20`](https://github.com/Clickybunty/Collatz/commit/e10cc2e2d64ce6dc9aea72577fd2bc9721264f20) | README Update |
| 5 | 2025-01-29 12:40:39 | [`3ce6c129368272551c29ef46cdf5952a77914599`](https://github.com/Clickybunty/Collatz/commit/3ce6c129368272551c29ef46cdf5952a77914599) | copyright update |
| 6 | 2025-02-01 22:27:39 | [`a2cff512ade2116d68259a4ac053ca5ddef3fd41`](https://github.com/Clickybunty/Collatz/commit/a2cff512ade2116d68259a4ac053ca5ddef3fd41) | Update Discussions README.md |
| 7 | 2025-02-03 22:08:03 | [`e77f9d577e53f6f782ece82b18d936d03ece0182`](https://github.com/Clickybunty/Collatz/commit/e77f9d577e53f6f782ece82b18d936d03ece0182) | Update README for Version 1.1 |
| 8 | 2025-02-03 22:13:02 | [`87ee487b9ea97cceebf1ecc27aa909b333242c48`](https://github.com/Clickybunty/Collatz/commit/87ee487b9ea97cceebf1ecc27aa909b333242c48) | Korrektur: Logarithmische statt exponentielle Reduktion in der deutschen TeX-Datei |
| 9 | 2025-02-03 22:14:03 | [`e9f6c32737777d5e6095cf25035dab800386c499`](https://github.com/Clickybunty/Collatz/commit/e9f6c32737777d5e6095cf25035dab800386c499) | Correction: Logarithmic instead of exponential reduction in the English TeX file |
| 10 | 2025-02-03 22:23:16 | [`4c9e528c8661b75231037447efaff2ae5944f640`](https://github.com/Clickybunty/Collatz/commit/4c9e528c8661b75231037447efaff2ae5944f640) | "Neue PDF-Version 1.1 für die deutsche Fassung |
| 11 | 2025-02-03 22:23:49 | [`8d260a2f1c18e814a9d73235b6c36e685fa76f25`](https://github.com/Clickybunty/Collatz/commit/8d260a2f1c18e814a9d73235b6c36e685fa76f25) | "New PDF version 1.1 for the English paper |
| 12 | 2025-02-05 05:37:36 | [`55dd4824278db609300b4a7b4298e7a867a2e876`](https://github.com/Clickybunty/Collatz/commit/55dd4824278db609300b4a7b4298e7a867a2e876) | Refinement of Probabilistic Analysis and Logarithmic Bound in Collatz Proof |
| 13 | 2025-02-11 01:51:17 | [`ab09225dc8529a09e8ad669812952dc0d28cef92`](https://github.com/Clickybunty/Collatz/commit/ab09225dc8529a09e8ad669812952dc0d28cef92) | Updated Collatz paper (v3.0), improved README, and added filtered_collatz_results.csv for further analysis. |
| 14 | 2025-02-12 11:58:54 | [`6c470fda48f860fbd48ab7459feefb5e7aca7ad7`](https://github.com/Clickybunty/Collatz/commit/6c470fda48f860fbd48ab7459feefb5e7aca7ad7) | Correction of the derivation of the multiplication-to-division ratio considering the 2.00418 bound. Adjustment of the theoretical formula for 𝑚 / 𝑑 m/d to mathematically confirm the experimentally observed deviation. Review and refinement of the logarithmic derivation for a more precise representation of the structural asymmetry in the Collatz transformation. |
| 15 | 2025-02-12 12:17:08 | [`a21b28a18ba1c25ebc727b246f57d8449e53e501`](https://github.com/Clickybunty/Collatz/commit/a21b28a18ba1c25ebc727b246f57d8449e53e501) | Update README.md |
| 16 | 2025-02-13 09:24:08 | [`2a927f86d65ef34af45621988844f0f09e5bfec9`](https://github.com/Clickybunty/Collatz/commit/2a927f86d65ef34af45621988844f0f09e5bfec9) | Re-evaluating Growth Boundary Untersuchung der Wachstumsgrenze |
| 17 | 2025-02-13 09:25:35 | [`a96f27f0ac5165b8fee1bd49c841e7209aea2b46`](https://github.com/Clickybunty/Collatz/commit/a96f27f0ac5165b8fee1bd49c841e7209aea2b46) | Merge branch 'main' of https://github.com/Clickybunty/Collatz |
| 18 | 2025-02-13 15:08:34 | [`29a6af241a3598972f9163a3098bf85fe3d7f8bf`](https://github.com/Clickybunty/Collatz/commit/29a6af241a3598972f9163a3098bf85fe3d7f8bf) | FALSE |
| 19 | 2025-02-14 09:04:28 | [`5ee6b6884f77d0a63987547cbe5da3fa9431df67`](https://github.com/Clickybunty/Collatz/commit/5ee6b6884f77d0a63987547cbe5da3fa9431df67) | 0.002 |
| 20 | 2026-12-13 15:44:02 | [`9813cf9a62eb6166a0e23a2b1dec8c3ed9df8f43`](https://github.com/Clickybunty/Collatz/commit/9813cf9a62eb6166a0e23a2b1dec8c3ed9df8f43) | Prüfe die +1-Zyklusgleichung und widerlege eine feste relative Collatz-Distanzschranke |
| 21 | 2026-12-13 16:55:29 | [`13e08af10156535be0ec1572f0071da0a1f2e32e`](https://github.com/Clickybunty/Collatz/commit/13e08af10156535be0ec1572f0071da0a1f2e32e) | Veröffentliche Das Paradoxon der Eins v1.0 auf Deutsch und Englisch mit zweisprachiger Projektübersicht |
| 22 | 2026-12-13 20:20:06 | [`34d935f30a6cfd2e26d81c3e3d9291ea4ed79800`](https://github.com/Clickybunty/Collatz/commit/34d935f30a6cfd2e26d81c3e3d9291ea4ed79800) | Dokumentiere den algebraischen Nicht-Null-Beweisversuch und integriere Teilsätze in beide Ausgaben v1.1 |
| 23 | 2026-12-13 21:08:11 | [`61de7e8abed9f7b6ad372abad8d65767a68c8053`](https://github.com/Clickybunty/Collatz/commit/61de7e8abed9f7b6ad372abad8d65767a68c8053) | Runde 02: Reduziere Beschränktheit auf das Potenzkriterium und dokumentiere die offenen Schritte |
| 24 | 2026-12-13 21:48:27 | [`a3a2ac08a66f2d3c3d9c3b484e4f16e6128a41f3`](https://github.com/Clickybunty/Collatz/commit/a3a2ac08a66f2d3c3d9c3b484e4f16e6128a41f3) | Runde 03: Konstruiere rationale Collatz-Rückkehrwerte und beweise Ausschlüsse für Exponentenwörter |
| 25 | 2026-12-13 21:49:09 | [`b3cceaf2727b5cf5c77e7ad6f9a76a748b9f8d2a`](https://github.com/Clickybunty/Collatz/commit/b3cceaf2727b5cf5c77e7ad6f9a76a748b9f8d2a) | Dokumentiere die bestätigten GitHub-Stände der Forschungsrunden 02 und 03 |
| 26 | 2026-12-13 22:40:21 | [`33b05fe98ab860aaad56807bc1b4ac2a70215b2c`](https://github.com/Clickybunty/Collatz/commit/33b05fe98ab860aaad56807bc1b4ac2a70215b2c) | Runde 04: Bestimme Rückkehrgrenzen für variable Operationsmuster und prüfe die Abstiegsfrist |
| 27 | 2026-12-13 22:41:00 | [`918d8d27353491b404ad4244f844cc1776d706a3`](https://github.com/Clickybunty/Collatz/commit/918d8d27353491b404ad4244f844cc1776d706a3) | Dokumentiere den verifizierten GitHub-Push von Runde 04 in der Übergabe |
| 28 | 2026-12-14 11:53:14 | [`2713fb34fd81398c54b64409efce77aa75ea2e2a`](https://github.com/Clickybunty/Collatz/commit/2713fb34fd81398c54b64409efce77aa75ea2e2a) | Leite die Bruchrekonstruktion und eine Zyklenschranke aus gemeinsamen Nachfolgern her |
| 29 | 2026-12-14 11:53:40 | [`962248d73ab4a31c8a36d466269ecb8f6772ae42`](https://github.com/Clickybunty/Collatz/commit/962248d73ab4a31c8a36d466269ecb8f6772ae42) | Dokumentiere den verifizierten Push der Bruchrekonstruktion |
| 30 | 2026-12-14 12:07:35 | [`0e1ce6b7f8e4aa802d48b3f7565fc0896cd15c7e`](https://github.com/Clickybunty/Collatz/commit/0e1ce6b7f8e4aa802d48b3f7565fc0896cd15c7e) | Beweise Fehlerkongruenzen und einen bedingten Nichtgleichheitssatz für den Ausgangsbruch |
| 31 | 2026-12-14 12:07:47 | [`fea40ddae588ae2e326e39cc33a1ff774b09a057`](https://github.com/Clickybunty/Collatz/commit/fea40ddae588ae2e326e39cc33a1ff774b09a057) | Bestätige GitHub-Stand des Nichtgleichheitssatzes in der Übergabe |
| 32 | 2026-12-14 12:21:17 | [`6dd880d258c2671969b0b0ad7ff82dbe78032900`](https://github.com/Clickybunty/Collatz/commit/6dd880d258c2671969b0b0ad7ff82dbe78032900) | Beweise Ausschlüsse über Blockpaare und die Grenze fester Primzahllisten |
| 33 | 2026-12-14 12:21:30 | [`4428511b227bf866afaade5731114ef2f3ab8dfd`](https://github.com/Clickybunty/Collatz/commit/4428511b227bf866afaade5731114ef2f3ab8dfd) | Dokumentiere verifizierten GitHub-Stand zur strukturellen Bruchasymmetrie |
| 34 | 2026-12-14 16:26:34 | [`a3b19daa639bfdd3d526a562a6b7ff0207a810e8`](https://github.com/Clickybunty/Collatz/commit/a3b19daa639bfdd3d526a562a6b7ff0207a810e8) | Beweise das Überspringen direkter Folgeanteile und einen Ausschluss am letzten Block |
| 35 | 2026-12-14 16:26:50 | [`8a552088cf87f124bd8cfd8a9ff04d6a8119bb96`](https://github.com/Clickybunty/Collatz/commit/8a552088cf87f124bd8cfd8a9ff04d6a8119bb96) | Dokumentiere Kontrollrechnung und bestätigten GitHub-Stand zur erzwungenen Rekonstruktion |
| 36 | 2026-12-14 16:41:19 | [`814da4feb3feb45b33b725e58a85af5de84eb1a0`](https://github.com/Clickybunty/Collatz/commit/814da4feb3feb45b33b725e58a85af5de84eb1a0) | Beweise Exponentenkonflikte und gemeinsame Wiederherstellung von Teilbarkeiten |
| 37 | 2026-12-14 16:41:33 | [`265c042c1d4b8237a9510eefec20b0c1eca630f8`](https://github.com/Clickybunty/Collatz/commit/265c042c1d4b8237a9510eefec20b0c1eca630f8) | Dokumentiere bestätigten GitHub-Stand zur Wiederherstellbarkeit |
| 38 | 2026-12-14 17:02:49 | [`2e8d257e42da9771f506aae8f36e8fef3d04c9dc`](https://github.com/Clickybunty/Collatz/commit/2e8d257e42da9771f506aae8f36e8fef3d04c9dc) | Runde 1 – Prüfe primitive kurze Wörter und die vollständige Rotationsbedingung |
| 39 | 2026-12-14 17:04:07 | [`1384e933fbd86377a11f3595de9e426e38553ca5`](https://github.com/Clickybunty/Collatz/commit/1384e933fbd86377a11f3595de9e426e38553ca5) | Runde 2 – Leite die Packungsgrenze für wiederholte Teilwörter her |
| 40 | 2026-12-14 17:05:58 | [`dfb96308f98a252c05618047e7ed03363494f7d7`](https://github.com/Clickybunty/Collatz/commit/dfb96308f98a252c05618047e7ed03363494f7d7) | Runde 3 – Konstruiere eine rationale Schleife jenseits der globalen Packungsprüfung |
| 41 | 2026-12-14 17:07:16 | [`69aff76ea9f558c3132ddbbadefdfd33afcc9437`](https://github.com/Clickybunty/Collatz/commit/69aff76ea9f558c3132ddbbadefdfd33afcc9437) | Runde 4 – Schließe zu nahe Stellen durch lokale Abstände aus |
| 42 | 2026-12-14 17:10:20 | [`8ef1ab520c0935f5fa08830f3440638399c9f238`](https://github.com/Clickybunty/Collatz/commit/8ef1ab520c0935f5fa08830f3440638399c9f238) | Runde 5 – Beweise die Mindestzahl abweichender Präfixe und den Verlust am Minimum |
| 43 | 2026-12-14 17:12:27 | [`e658f93676350f4ca496d3195636e7d7650bf90d`](https://github.com/Clickybunty/Collatz/commit/e658f93676350f4ca496d3195636e7d7650bf90d) | Runde 6 – Konstruiere unbeschränkte Kürzung und beweise Wachstum des Restnenners |
| 44 | 2026-12-14 17:14:06 | [`a4254cd6fb54234d146f73d0abb1bf607e1987a4`](https://github.com/Clickybunty/Collatz/commit/a4254cd6fb54234d146f73d0abb1bf607e1987a4) | Führe acht Vorarbeiten kritisch zusammen und dokumentiere die sechs verifizierten Forschungsstände |
| 45 | 2026-12-14 17:51:29 | [`d0e4bcf948752e31f20874ab2b7fa931f702a64c`](https://github.com/Clickybunty/Collatz/commit/d0e4bcf948752e31f20874ab2b7fa931f702a64c) | Runde 7 – Beweise globale Abstandstests und konstruiere wiederholungsarme Wörter |
| 46 | 2026-12-14 17:51:46 | [`0351c8ae8b631810c4f0d5e68e3a5e389c314cd4`](https://github.com/Clickybunty/Collatz/commit/0351c8ae8b631810c4f0d5e68e3a5e389c314cd4) | Dokumentiere den verifizierten GitHub-Stand der theoretischen Runde 7 |
| 47 | 2026-12-14 18:19:41 | [`dc90676918355f51f836327c7fd9982dd2aa2297`](https://github.com/Clickybunty/Collatz/commit/dc90676918355f51f836327c7fd9982dd2aa2297) | Erfasse Zyklusbedingungen und beweise Rang- und Höhenschranken |
| 48 | 2026-12-14 18:20:01 | [`38d0c1bff695b9924da1fee2cdd3753aaacfce44`](https://github.com/Clickybunty/Collatz/commit/38d0c1bff695b9924da1fee2cdd3753aaacfce44) | Dokumentiere den verifizierten Stand des Bedingungskatalogs |
| 49 | 2026-12-14 18:49:03 | [`3b8d5409a1842be546be136a9e3e984e60d6f0f7`](https://github.com/Clickybunty/Collatz/commit/3b8d5409a1842be546be136a9e3e984e60d6f0f7) | Runde 9 – Verbinde Extremwerte, Rückwärtstiefe, Phasen und Rangabstände |
| 50 | 2026-12-14 18:49:22 | [`d488f72fb39fbc68d68d467f4d71e18ede416b4d`](https://github.com/Clickybunty/Collatz/commit/d488f72fb39fbc68d68d467f4d71e18ede416b4d) | Dokumentiere den verifizierten Forschungsstand der Runde 9 |
| 51 | 2026-12-15 00:50:58 | [`d20e5a9a62174531ff5a0a3f27ca58ba69bbbebd`](https://github.com/Clickybunty/Collatz/commit/d20e5a9a62174531ff5a0a3f27ca58ba69bbbebd) | Runde 10 – Prüfe 101 Einträge und verknüpfe Extremwege, Rangmatrix und Phasenkosten |
| 52 | 2026-12-15 00:51:19 | [`ceeb1846596d81cd1c6bf4cef3665060c549aacf`](https://github.com/Clickybunty/Collatz/commit/ceeb1846596d81cd1c6bf4cef3665060c549aacf) | Dokumentiere den verifizierten Forschungsstand der Runde 10 |
| 53 | 2026-12-15 01:34:46 | [`a048c00723f08df77c652f5c5c14893cf03daee9`](https://github.com/Clickybunty/Collatz/commit/a048c00723f08df77c652f5c5c14893cf03daee9) | Runde 11 – Klassifiziere das Gesamtsystem und prüfe überlappende Extremwege |
| 54 | 2026-12-15 01:35:04 | [`ddaac1bebea693fa5082ebff21cd2731429ddfa6`](https://github.com/Clickybunty/Collatz/commit/ddaac1bebea693fa5082ebff21cd2731429ddfa6) | Dokumentiere den verifizierten Forschungsstand der Runde 11 |
| 55 | 2026-12-15 02:07:42 | [`2d7f7b88dd1329f9462627ba17bc659898394091`](https://github.com/Clickybunty/Collatz/commit/2d7f7b88dd1329f9462627ba17bc659898394091) | Runde 12 – Prüfe J06, T3 und die Reichweite aller 121 Katalogeinträge |
| 56 | 2026-12-15 02:08:01 | [`6d52e01fc45cca70e6aaeca09ce1239c67898094`](https://github.com/Clickybunty/Collatz/commit/6d52e01fc45cca70e6aaeca09ce1239c67898094) | Dokumentiere den verifizierten Revisionsstand der Runde 12 |
| 57 | 2026-12-15 02:40:23 | [`e57791ba16787673014e91dca603d5e1b29c92df`](https://github.com/Clickybunty/Collatz/commit/e57791ba16787673014e91dca603d5e1b29c92df) | Runde 13 – Prüfe 121 Aussagen und verbinde Paarwiederholung, Rangschwellen und Talgewichte |
| 58 | 2026-12-15 02:41:06 | [`0171b00db939a0093a5a80eabca516fa65c91254`](https://github.com/Clickybunty/Collatz/commit/0171b00db939a0093a5a80eabca516fa65c91254) | Runde 13 – Dokumentiere Commit und verifizierten Remote-Stand |
| 59 | 2026-12-15 03:06:25 | [`ee05d59cb76faaa9299c5248cf9d3b8996b15c98`](https://github.com/Clickybunty/Collatz/commit/ee05d59cb76faaa9299c5248cf9d3b8996b15c98) | Runde 14 – Verbinde ganzzahlige Schließbarkeit mit Abständen, Rangschnitten und Rückwärtsfenstern |
| 60 | 2026-12-15 03:08:17 | [`807920e9d3f4a70df02aee0a823eb2e9d1f744cd`](https://github.com/Clickybunty/Collatz/commit/807920e9d3f4a70df02aee0a823eb2e9d1f744cd) | Runde 14 – Dokumentiere geprüften Forschungsstand auf origin/main |
| 61 | 2026-12-15 03:43:42 | [`666260853d7c0bfdd5ab5128ee97fd92074dd1e0`](https://github.com/Clickybunty/Collatz/commit/666260853d7c0bfdd5ab5128ee97fd92074dd1e0) | Runde 15 – Prüfe R06 bis R09 und verbinde Nennertests mit Phasen und Übergängen |
| 62 | 2026-12-15 03:44:46 | [`efbc8ef24b87cf5b3d31345da66f53508e368cf0`](https://github.com/Clickybunty/Collatz/commit/efbc8ef24b87cf5b3d31345da66f53508e368cf0) | Runde 15 – Dokumentiere Prüfprotokoll und verifizierten Forschungscommit |
| 63 | 2026-12-15 04:19:30 | [`f796ba8dcc7fdf936df7f00226f85153a1f8af28`](https://github.com/Clickybunty/Collatz/commit/f796ba8dcc7fdf936df7f00226f85153a1f8af28) | Runde 16 – Beweise eine feste relative Extremwertlücke und prüfe gemeinsame Nennertests |
| 64 | 2026-12-15 04:19:56 | [`f7138c61394d730d56d4662614cd393ad02e60af`](https://github.com/Clickybunty/Collatz/commit/f7138c61394d730d56d4662614cd393ad02e60af) | Runde 16 – Dokumentiere Commit und Remote-Verifikation |
| 65 | 2026-12-15 05:14:36 | [`e7ad8dd4f33b2effffd6ff5d63e9ce80406e3fd7`](https://github.com/Clickybunty/Collatz/commit/e7ad8dd4f33b2effffd6ff5d63e9ce80406e3fd7) | Runde 17 – Verifiziere G03, J06, R06 und T01 bis T03 mit Lean und Mathlib |
| 66 | 2026-12-15 05:15:42 | [`edd6233d3384a7bde1ecb8c6ff29c3860ad26f3d`](https://github.com/Clickybunty/Collatz/commit/edd6233d3384a7bde1ecb8c6ff29c3860ad26f3d) | Runde 17 – Dokumentiere Forschungscommit und Remote-Prüfung |
| 67 | 2026-12-15 10:24:04 | [`2e10a187d8c972c23e7c7f0741d8364c69cdd1a3`](https://github.com/Clickybunty/Collatz/commit/2e10a187d8c972c23e7c7f0741d8364c69cdd1a3) | Runde 18 – Beweise die Rückkehr über 2N und die engen Restklassen in Lean |
| 68 | 2026-12-15 10:24:31 | [`4c302b8f6b60e95cdbba851da74521a71e8e38f1`](https://github.com/Clickybunty/Collatz/commit/4c302b8f6b60e95cdbba851da74521a71e8e38f1) | Runde 18 – Dokumentiere den verifizierten Forschungscommit |
| 69 | 2026-12-15 11:05:28 | [`5dbe63ba949b14e50589e939e2519ad4b5ae35b0`](https://github.com/Clickybunty/Collatz/commit/5dbe63ba949b14e50589e939e2519ad4b5ae35b0) | Runde 19 – Verstärke die relative Lücke und beweise Restklassen und Nennertests in Lean |
| 70 | 2026-12-15 11:05:48 | [`fdaed8d0e5bb754e74e21eee512bcfad7f82257f`](https://github.com/Clickybunty/Collatz/commit/fdaed8d0e5bb754e74e21eee512bcfad7f82257f) | Runde 19 – Dokumentiere Forschungscommit und Remote-Prüfung |
| 71 | 2026-12-15 12:39:30 | [`f2afbde2464957510c0b3636b887f8c6fdb50f8c`](https://github.com/Clickybunty/Collatz/commit/f2afbde2464957510c0b3636b887f8c6fdb50f8c) | Runde 20 – Lokalisiere den Treffer bei 2N und verschärfe Restklassen und Längentests |
| 72 | 2026-12-15 12:40:01 | [`62f178d04e091a50493295ac9980107a39a42c6d`](https://github.com/Clickybunty/Collatz/commit/62f178d04e091a50493295ac9980107a39a42c6d) | Runde 20 – Dokumentiere Forschungscommit und Remote-Prüfung |
| 73 | 2026-12-15 13:17:10 | [`2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50`](https://github.com/Clickybunty/Collatz/commit/2b3d0c2c2e49d58ff1721b0bbf0a724b29d71f50) | Runde 21 – Beweise Wortdichten und ein universelles Halbierungskriterium |
| 74 | 2026-12-15 13:17:36 | [`a5a1dcf37adb348204058a3a7a324e87c5785b5c`](https://github.com/Clickybunty/Collatz/commit/a5a1dcf37adb348204058a3a7a324e87c5785b5c) | Runde 21 – Dokumentiere Forschungscommit und Remote-Prüfung |
| 75 | 2026-12-15 14:23:28 | [`1ab0ec30d922566367b6f66ebed961711adab1f7`](https://github.com/Clickybunty/Collatz/commit/1ab0ec30d922566367b6f66ebed961711adab1f7) | Runde 22 – Beweise Hebungskriterien und verschärfe die Ausnahmezählung |
| 76 | 2026-12-15 14:36:25 | [`b1addc03b3b2aef94bff90efe027e26cae0f1402`](https://github.com/Clickybunty/Collatz/commit/b1addc03b3b2aef94bff90efe027e26cae0f1402) | Runde 22 – Dokumentiere Forschungscommit und Remote-Prüfung |
| 77 | 2026-12-15 15:30:38 | [`1ca6f7ae237da6b5e4804a356b0befc3b5082059`](https://github.com/Clickybunty/Collatz/commit/1ca6f7ae237da6b5e4804a356b0befc3b5082059) | Runde 23 – Begrenze Bahnbesuche und isoliere das kritische Wachstumsbudget |
| 78 | 2026-12-15 15:30:56 | [`21f7d5202951435ae61d088b82808c8fb2dcf62c`](https://github.com/Clickybunty/Collatz/commit/21f7d5202951435ae61d088b82808c8fb2dcf62c) | Runde 23 – Dokumentiere Forschungscommit und Remote-Prüfung |
| 79 | 2026-12-15 18:49:03 | [`ea995d425cf8072ccda60433537c68770f94ddba`](https://github.com/Clickybunty/Collatz/commit/ea995d425cf8072ccda60433537c68770f94ddba) | Runde 24 – Klassifiziere kritische Blöcke und prüfe Fibonacci- und Primzahlanschlüsse |
| 80 | 2026-12-15 18:49:47 | [`781ca2de29496fa76ece8e68aae641b711458ada`](https://github.com/Clickybunty/Collatz/commit/781ca2de29496fa76ece8e68aae641b711458ada) | Runde 24 – Dokumentiere Forschungscommit und Remote-Prüfung |
