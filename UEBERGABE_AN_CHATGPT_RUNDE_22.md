# Übergabe · Runde 22 · Hebungen und positive Realisierbarkeit

**Offen bleibt, ob E leer ist.** Der universelle Hebungssatz hat genau die Stärke der Collatz-Vermutung. Für periodische Wörter lässt sich dieselbe Frage auf zwei endliche Vertreter reduzieren. Für beide Typen einer möglichen Ausnahme verbinden die neuen Zählargumente eine dünne Startmenge mit häufigen Besuchen entlang der Bahn.

Es seien $\alpha=\log_2 3$, $\beta=\log_2(10/3)$, $S_i$ die vorgegebene und $A_i(n)$ die tatsächliche Exponentensumme. $m_j$ ist der kleinste positive ungerade Vertreter der ersten j Exponenten. E enthält genau die ungeraden $n>1$ mit $A_i(n)\le\beta i$ für alle i. G bezeichnet die ungeraden $n>1$, die auf ihrer U-Bahn nie unterschritten werden.

## Antworten auf die 20 Forschungsfragen

1. **Eigenschaften von E.** Kein Element erreicht 1. Jedes hat Tiefe 1 und hält an jeder Stelle das Restbudget ein. Es gilt $G\subseteq E$. Ein kleinstes Element von E wäre zugleich der kleinste ungerade Nicht-Rückkehrer.
2. **Restklassen.** Es gilt $n\equiv7\bmod8$ oder $n\equiv11\bmod16$. Der kleinste Ausnahmestart wäre zusätzlich nicht $2\bmod3$. Ein Lauf von l Einsen bindet Anfang und Ende gleichzeitig modulo $2^{l+1}$ und $3^l$. [Ausnahmemenge](COLLATZ_AUSNAHMEMENGE_RUNDE_22.md)
3. **Vertreter.** $m_{j+1}=m_j+2^{S_j+1}t_j$ mit $0\le t_j<2^{a_j}$. Die genaue Ziffer folgt aus einer linearen Kongruenz mit invertierbarem Faktor $3^{j+1}$. [Verschachtelung](COLLATZ_VERSCHACHTELTE_RESTKLASSEN_RUNDE_22.md)
4. **Stabilisierung.** Sie ist äquivalent zu einem positiven ganzzahligen Realisierer. Ab $2^{S_j+1}>n$ muss der Vertreter einer durch n realisierten Folge gleich n sein.
5. **Unendlich viele echte Hebungen.** OFFEN. `lowJumps` beweist in Lean die Äquivalenz der universellen Aussage mit Collatz. Eine einheitliche obere Grenze für Hebungspausen ist widerlegt.
6. **Hindernis.** Die einzige Fortsetzung ohne Sprung wird durch die reale Folgebewertung bestimmt. Es fehlt eine Garantie, dass diese irgendwann das Restbudget übersteigt. Beliebig lange Pausen sind durch Einsenblöcke mit nachfolgenden Zweien konstruiert. [2-adische Hebungen](COLLATZ_ZWEIADISCHE_HEBUNGEN_RUNDE_22.md)
7. **Startabhängige Schwelle.** `localBalance` ist formal geprüft. Für Mindeststarts fällt die erlaubte Zusatzhöhe pro Schritt unter $1/(3n\ln2)$. Verschiedene Zustände erlauben eine stärkere Summenschranke. Das global zulässige Präfix 122 entfällt am positiven Minimum.
8. **Ganzzahligkeit.** Ist $k(\beta(n)-\alpha)<\lceil k\alpha\rceil-k\alpha$, kann keine Rückkehr bei k vorliegen. Eine uniforme Sperre für alle Längen folgt daraus nicht. [Präfixschwellen](COLLATZ_PRAEFIXSCHWELLEN_RUNDE_22.md)
9. **Wachstum.** $W_k\le0$ ist exakt $B_k\ge(2^{A_k}-3^k)n$. Bei strikt größerem ungeradem Endwert ist die Differenz mindestens $2^{A_k+1}$. Eine Fluchtbahn verlangt $\limsup A_k/k\le\alpha$. [Wippe](COLLATZ_WIPPE_SYMMETRIEBRUCH_RUNDE_22.md)
10. **Rückwärtsabschluss.** Jede endliche Maske ist zur 1 fortsetzbar. Die zusätzliche Verbindungsbewertung für ein vorgegebenes Ziel kann das verfügbare Budget überschreiten. Vollständige Abdeckung wurde nicht bewiesen.
11. **Symmetriebruch.** Jede zusätzliche primitive Periode hätte $A/k<2$. Die gewünschte Gegenforderung $A/k\ge2$ für sämtliche positiven primitiven Perioden wäre selbst äquivalent zum Zyklusausschluss.
12. **Ganzzahlige Schließung.** Für jedes primitive periodisch fortgesetzte Wort der Länge $k>1$ mit $D>0$ gilt formal
    $$
    \boxed{q=1\iff m_{3k}=m_{2k}.}
    $$
    Der universelle Nachweis einer strikten Hebung in diesem Intervall fehlt.
13. **Treffer von $2N$.** Bereits $m_{j+k}=m_j$ für $j\ge k$ und $D>0$ erzwingt $C^{k+A-1}(m_j)=2m_j$. Erst in der Minimumsrotation wird $m_j=N$ eingesetzt. Bei erster Periode ist der Treffer eindeutig. [Zyklen und 2N](COLLATZ_ZYKLEN_2N_RUNDE_22.md)
14. **Gemeinsame Eigenschaften.** Beide Ausnahmetypen besitzen Mindeststellen in G. Beide müssten E mit positivem unterem Zeitanteil besuchen. Die Aussagen über verschiedene Startwerte verwenden bei Perioden nur den ersten Umlauf.
15. **Schärfere Zählung.** Mit $H(p)=-p\ln p-(1-p)\ln(1-p)$ und $\theta_s=H(1/s)/\ln2$ gilt
    $$
    \#(E\cap[1,X])=O(X^{\theta_\beta}/(\ln X)^{3/2}),\qquad
    \sum_{n\in E}n^{-\theta_\beta}<\infty.
    $$
    Für G gilt die stärkere Potenz $\theta_\alpha<\theta_\beta$. Die Anzahl niedriger Wörter der Länge k hat Größenordnung $k^{-3/2}\exp(k\beta H(1/\beta))$. [Realisierbarkeit](COLLATZ_GANZZAHLIGE_REALISIERBARKEIT_RUNDE_22.md)
16. **Vermehrung.** Auf einer Fluchtbahn liegt der untere Zeitanteil in E mindestens bei $(\beta-\alpha)/(\beta-1)$. In einer primitiven Periode sind mindestens $\lceil(k\beta-A)/(\beta-1)\rceil$ Stellen in E. Eine zu große Menge in einem gemeinsamen Größenbereich wird bisher nicht erzwungen. [Rückwärtsstruktur und Besuche](COLLATZ_RUECKWAERTSSTRUKTUR_RUNDE_22.md)
17. **Mathematische Folgerungen.** Für das Maximum X der ersten L injektiven Stellen einer Fluchtbahn und ebenso für das Maximum einer primitiven Periode der Länge L ergibt sich asymptotisch $X\gg L^{1/\theta_\alpha}(\ln L)^{1/(2\theta_\alpha)}$. Hinzu kommen die Zählungen, Kongruenzen, Pausenkonstruktion und Wiederholungssperren. [Gemeinsamer Beweis](COLLATZ_SYNERGIEN_RUNDE_22.md)
18. **Lean.** 25 Deklarationen zu Klassen, Stabilisierung, Ausnahmeäquivalenz, lokaler Schwelle, Mindeststellen, periodischer Schließung und Treffer. [Prüfbericht](COLLATZ_LEAN_PRUEFUNG_RUNDE_22.md) und [Signaturen mit Axiomen](formal/lean/AXIOMS22.txt). Die analytischen Zählungen wurden außerhalb von Lean bewiesen.
19. **Leerheit.** Weder $E=\varnothing$ noch ein positives Element von E wurde bewiesen. Die Rechnung verwendet keine Simulation und keine empirische Verifikationsgrenze.
20. **Konkrete offene Beweisverpflichtung.** Für jedes feste X muss es eine Tiefe k geben, in der jeder niedrige Knoten $m_k>X$ erfüllt. Gleichwertig muss das Minimum der Vertreter über die gesamte zulässige Ebene gegen unendlich gehen. Die Wortzahl allein kontrolliert die kleinsten Vertreter nicht.

## Nächster gezielter Ansatz

Für periodische Wörter ist der noch nötige Schritt endlich formuliert. Leite $m_{3k}>m_{2k}$ aus Bedingungen her, die keine Nichtteilbarkeit voraussetzen. Für nichtperiodische Wörter ist eine andere Größenkontrolle nötig. Die häufigen Besuche der dünnen Menge lassen sich nur dann zum Widerspruch verstärken, wenn genügend dieser Besuche bei nachweislich kleinen Zuständen stattfinden. Beide Ziele bleiben Forschungsfragen.

## Git-Nachweis

Der [Forschungscommit 1ab0ec30d922566367b6f66ebed961711adab1f7](https://github.com/Clickybunty/Collatz/commit/1ab0ec30d922566367b6f66ebed961711adab1f7) umfasst 17 Dateien. Die erste Prüfung der vorgemerkten Änderungen fand ein nachgestelltes Leerzeichen in der Formel zur Hebungshypothese. Nach Korrektur bestanden `git diff --check` und `git diff --cached --check`. Nach dem Push auf `origin/main` ergaben `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` denselben vollständigen Hash. Die drei historischen Forschungsdateien blieben unverändert und unversioniert. Dieser Nachweis folgt in einem separaten Dokumentationscommit.
