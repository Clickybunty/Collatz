# Welche Information trägt die Geometrie zur Fluchtfrage bei?

## Drei verschiedene Reichweiten

1. **Universell.** Für eine Kante der Tiefe 1 gilt $3d(x)+2d(Ux)\ge\varphi^{-2}$. An unendlich vielen kritischen Stellen einer Fluchtbahn muss deshalb mindestens ein Punkt des Paares außerhalb des offenen Sektors $d<\varphi^{-2}/5$ liegen. Jeder Punkt gehört höchstens zwei solchen Paaren an. Unter den ersten L+1 Zuständen liegen also wenigstens $\lceil J_L/2\rceil$ außerhalb, wenn $J_L$ kritische Stellen unter L zählt. Das ist eine Winkelhäufigkeit mit einer arithmetischen Untergrenze, ohne Annahme statistischer Unabhängigkeit. Sie bleibt mit einer Flucht vereinbar.
2. **Nur für markierte Knoten.** Die Fibonacci-Identität erklärt den Arm. Die Perioden modulo 16 und 3 koppeln bei einem inneren kritischen Fibonacci-Knoten die Eingangstiefe an 112 oder 111. Fibonacci-Primzahlen fallen vollständig weg. Für 12|112122 muss eine Kette mindestens einen zusammengesetzten Wert enthalten. Kein Dichteargument erzwingt die jeweilige Markierung.
3. **Nur für die Darstellung.** Gleiche Farben, überdeckte Kanten, annähernd logarithmische Bögen und zufällige Schnittpunkte liefern keine weiteren Masken.

## Summierbarkeit über Blockformen

Hier ist eine notwendige Bedingung, die auch ohne jede Familienmarkierung gilt. Sie setzt den [Höhensatz aus Runde 23](COLLATZ_WACHSTUMSHOEHE_RUNDE_23.md) voraus. Beginne an einem kritischen Punkt n einer hypothetischen Fluchtbahn. Sei $\theta=H(1/\log_2 3)/\ln2$ mit $H(p)=-p\ln p-(1-p)\ln(1-p)$. Für Block j seien $L_j$ der Anfang, $l_j$ die Länge, $G_j=\sum_{h<j}\delta_{l_h}$ und $h_{jt}=g_{L_j+t}-G_j$.

Da $0\le R_k\le R_\infty<\infty$ und $\sum x_k^{-\theta}<\infty$, gilt durch Vergleich mit $x_k=n2^{g_k+R_k}$ und Gruppieren
$$
\boxed{\sum_j 2^{-\theta G_j} E_j<\infty,\qquad
E_j=\sum_{0\le t<l_j}2^{-\theta h_{jt}}.}
$$
Damit ist die innere Form relevant. Jeder Block trägt mindestens 1 zu $E_j$ bei. Liegen $m_j$ Präfixe höchstens c Bit über dem Anfang, so $E_j\ge m_j2^{-\theta c}$. Für jedes feste c muss daher $\sum m_j2^{-\theta G_j}$ konvergieren. Weil $G_j$ steigt, folgt außerdem $j2^{-\theta G_j}\to0$ durch Summieren von $\lfloor j/2\rfloor$ bis j. Das verlangt $\theta G_j-\log_2 j\to+\infty$.

**Beispiel für die Trennschärfe.** Es gibt beliebig kleine positive $\{l\alpha\}$ für irrationales $\alpha=\log_2 3$. Dazu zwei der ersten M+1 Vielfachen modulo 1 in dasselbe von M Intervallen legen. Ist der positive Indexunterschied knapp unter einem ganzen Wert mit Abstand e, so hat sein $\lfloor1/e\rfloor$-faches einen positiven Rest kleiner als e. Wähle je Stufe m eine zugelassene Länge mit Gewinn $\delta<2^{-2m}$ und wiederhole ihren konstruierten Einsenpräfixblock $\lceil1/\delta\rceil$-mal. Der Stufengewinn liegt zwischen 1 und $1+2^{-2m}$. Der Gesamtgewinn divergiert und alle Blöcke sind lokal zulässig. Doch allein die Anfangspunkte der Stufe tragen mindestens $2^{2m}2^{-\theta(m+1)}$ bei, wenn m bei 1 beginnt. Die Reihe divergiert. Damit kann dieses unendliche Wort keinen positiven ganzzahligen Start haben. Der Ausschluss benutzt die Höhenzählung, die lokale Blockform allein reicht dafür nicht.

## Nächster Beweisschritt

Für die nach der Summierbarkeit verbleibenden Wörter ist der [Dreierrest-Test](COLLATZ_BLOCKVERKETTUNG_RUNDE_24.md) ein konkretes Ziel. Zeige zunächst für ausschließlich aus 1 und 12 zusammengesetzte, nicht schließlich periodische Folgen, dass für jedes feste K nur endlich viele korrigierte Reste $D_j$ in $[1,K]$ liegen. Hier ist $G_j\ge j(2\alpha-3)$, $E_j\le2$. Der Summierbarkeitstest greift also gerade nicht. Der Modellfall verlangt echte Information über die ganzzahligen Hebungen. Sein Erfolg wäre ein Teilergebnis, kein allgemeiner Fluchtausschluss.
