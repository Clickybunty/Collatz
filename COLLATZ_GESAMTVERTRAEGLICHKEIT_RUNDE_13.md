# Runde 13 · Gemeinsame Erfüllbarkeit

## Ein Zeuge für alle Bedingungen

Für jedes $k>1$ betrachte ein primitives zyklisches Wort positiver Exponenten. Die einzige freie Wahl in dieser Darstellung ist das Wort bis auf Rotation. Setze $B^{(i)}$ wie in 00 ab Stelle $i$, $D=2^A-3^k$. Bei $D>0$ erzwingt die affine Schließung
\[
 x_i=B^{(i)}/D,\qquad 2^{a_i}B^{(i+1)}=3B^{(i)}+D.
\]
Die zweite Gleichung folgt durch Verschieben der Summe in 00. Alle Zähler sind ungerade. Da D ungerade ist, propagiert $D\mid B^{(0)}$ durch alle Rotationen. Dann sind alle $x_i$ positive ungerade ganze Zahlen, die Bewertungen exakt. Gleiche Zustände an zwei Stellen erzwängen dieselbe Zukunft, also eine verbotene Wortrotation. Der Fixpunkt 1 ist damit ausgeschlossen. Umgekehrt erzeugt jede primitive Periode ein primitives Wort, denn bei kürzer wiederholtem Wort hätten zwei Rotationen denselben Zähler.

Sortiere genau diese $x_i$ zu $y_j$ und setze $\rho(i)=\operatorname{Rang}(x_i)$, $\pi(\rho(i))=\rho(i+1)$, $\alpha_{\rho(i)}=a_i$, $\beta_{\rho(i+1)}=a_i$. Damit sind $N=y_1,M=y_k$, die Phasen, Gipfel, Täler und sämtliche Abstände fest. Die gewöhnlichen Werte sind $2^j x_{i+1}$ für $0\le j\le a_i$ je Eingang. Überlappungen von Zeitfenstern verwenden denselben Index modulo k. Der Rückweg benutzt $x_i=(2^{a_i}x_{i+1}-1)/3$ mit genau diesem Eingang.

**ÄQUIVALENT ZUM URSPRUNGSPROBLEM · Entscheidung OFFEN.** In diesem Modell gilt für jeden gemeinsamen Zeugen die Konjunktion aller 56 A-Zeilen des [Registers](COLLATZ_REANALYSE_121_BEDINGUNGEN_RUNDE_13.md), der jeweils zutreffenden Einzelteile von B, der definitionsgemäßen D-Beziehungen und Q01–Q10 unter ihren jeweiligen Auslösern. Das folgt durch Einsetzen desselben Zeugen in die dort referenzierten Beweise. Umgekehrt enthält das vollständige Modell schon G03. Das Hinzufügen bewiesener Konsequenzen ändert die Lösungsmenge nicht. Weder die isolierten 56 Zeilen ohne ihre Modellannahmen noch eine Liste passender Schranken wird als hinreichend behauptet. F07 ist ein Vergleich zwischen verschiedenen Wörtern. O01–O04 und Familiengrenzwerte sind keine Eingaben für einen einzelnen Zeugen.

## Teilmodelle mit expliziter Belegung

**BEWIESEN VERTRÄGLICH IM ANGEGEBENEN MODELL · Ganzzahliger offener Abschnitt.** Für eine vorgegebene Länge $l\ge3$ und positives ungerades $m$ setze
\[
 x_i=3^i2^{l+1-i}m-1,\qquad 0\le i\le l.
\]
Alle Werte sind ungerade, positiv und streng steigend. Direkt gilt $3x_i+1=2x_{i+1}$ für $i<l$ und $v_2(x_l+1)=1$. Somit sind die Anstiege exakt und enden dort. Die Starts 0 und 1 tragen dasselbe geordnete Paar. Die drei Spannen für diese beiden Starts erfüllen Q02 mit $a=b=1$ durch Subtraktion. Die Zeitordnung ist die Rangordnung des Abschnitts. C01 gilt für die Bilder und nach Wahl von $m$ als Vielfachem von 3 auch für den Start. Für die Gleichung der Rückkante, Zyklenbudget und interne Vorgänger des Starts wurde nichts gezeigt. Eine beliebige Länge offener Übereinstimmung beweist keinen Schluss.

**BEWIESEN VERTRÄGLICH IM ANGEGEBENEN MODELL · Rationale Schleife.** Der [vollständige affine T3-Weg](FALSIFIKATION_T3_RUNDE_12.md) hat die Etiketten $(1,2,1,2,2,2,2)$ und die Lösung $N=4663/1909$. Die ersten drei Schritte liefern $(3N+1)/2,(9N+5)/8,M=(27N+23)/16$, danach $1+(3/4)^j(M-1)$ für $1\le j\le4$. Wegen $N>1$ liegen die beiden Zwischenwerte strikt über N und unter M, die letzten vier Schritte sinken bis N. Die Zähler der Rotationen sind ungerade und die Nenner ungerade. Gleiche rationale Zustände erzwängen über die Zweierbewertungen der rationalen Gleichungen gleiche Folgeetiketten, was wegen der Primlänge und des nichtkonstanten Wortes unmöglich ist. Damit gelten Permutation, Vorwärts- und Rückwärtsgleichungen, beide Richtungen, Produktteleskopie und die logarithmischen Schnittformeln von Q05 mit denselben Zuständen. Die rationale Rangfolge muss dabei nicht die postulierte Belegung des schwachen T3-Modells sein. Die Ganzzahligkeit fehlt. Das rein ordinale Modell aus Runde 12 fordert noch nicht einmal die drei affinen Kanten.

## Ausschlüsse und offene Kopplungen

| Kombination | Status und Grund |
|---|---|
| Z und ausschließlich verschiedene benachbarte Paare | **BEWIESEN UNVERTRÄGLICH** nach Q01. Der arithmetische Grenzfall benötigt Ganzzahligkeit. |
| Z und T3-Hinweg zum tatsächlichen Maximum | **BEWIESEN UNVERTRÄGLICH** nach J06 und A02, da $16M=27N+23<32N$. Für den ganzen affinen Weg widerspricht schon $1909N=4663$ der Ganzzahligkeit. |
| Z, $8M<27N+19$ und keine 2 | **BEWIESEN UNVERTRÄGLICH** nach Q04. |
| Z, $4M<9N+5$ und drei aufeinanderfolgende Abstiege oder nur eine Abstiegsphasenlänge | **BEWIESEN UNVERTRÄGLICH** nach Q08, jeweils unter der genannten Höhe. |
| Z und ein Schnitt mit $3V(c_h)+2g_h>y_h+1$ | **BEWIESEN UNVERTRÄGLICH** nach Q10. Ein anderer Rang mit ausreichend Platz repariert die Verletzung nicht. |
| Z bei enger Höhe unter Einhaltung von Q08, N04 und P01–P04 | **OFFEN**. Alle Zusatzbedingungen sind an denselben Extremwegen zu erfüllen. |
| Z außerhalb des engen Bereichs mit gleichzeitiger Erfüllung von Q02, Q03, Q05 und Q10 | **OFFEN**. Die mehrfachen Paare müssen nicht gerade am höchstbelasteten Schnitt liegen. |

Die Ausschlüsse verbieten Zusatzannahmen. Sie bilden keine nachgewiesene Überdeckung aller Wörter. Insbesondere sind weder $Z=\varnothing$ noch $Z\ne\varnothing$ gezeigt. Die Beweise erfassen gleichermaßen $1<N<2^{73}$ und $N\ge2^{73}$.
