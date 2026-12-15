# Runde 23 · Eine Hebungsfrage nur für Fluchtbahnen

## Die engere Schwelle

Nenne eine positive Exponentenfolge hier kritisch, wenn $2^{S_k}\le3^k$ für alle $k\ge0$. Für $k>0$ ist das wegen der Primfaktoren stets strikt. Es gilt $S_k\le\lfloor k\alpha\rfloor$ mit $\alpha=\log_2 3$. Ein kritischer Start realisiert ein solches Wort. Die Klasse der Wörter ist kleiner als in Runde 22, wo $\beta=\log_2(10/3)$ verwendet wurde.

**MATHEMATISCH BEWIESENE ÄQUIVALENZ**
$$
\boxed{\text{Keine positive Fluchtbahn}\iff
\forall n>0\text{ ungerade}\ \exists k\ge1:\ 2^{A_k(n)}>3^k}
$$
und gleichwertig
$$
\boxed{\forall a\text{ kritisch}:\quad m_k\longrightarrow\infty.}
$$

Beweis der ersten Richtung. Schreibe $g_k=k\alpha-A_k$. Bei einem kritischen Start ist $g_k\ge0$, also $x_k\ge n$. Wäre $x_i=x_{i+d}$ mit $d>0$, so wäre der Zuwachs von g auf diesem Abschnitt genau die negative Summe der positiven Logarithmuskorrekturen. Jede Wiederholung addiert denselben strikt negativen Wert. Das widerspricht sogar jeder festen unteren Schranke für g. Also ist die Bahn injektiv und flieht. Diese Richtung ist ohne analytische Zusatzhypothese formal geprüft.

Umgekehrt gilt auf jeder Fluchtbahn $g_k\to+\infty$ nach dem [Besuchssatz](COLLATZ_AUSNAHMEMENGE_BESUCHSDICHTE_RUNDE_23.md) und der [endlichen Korrektursumme](COLLATZ_WACHSTUMSHOEHE_RUNDE_23.md). Für jedes K existiert ein Minimum von g unter allen Indizes ab K. An einem solchen i gilt $g_{i+j}-g_i\ge0$ für alle j. Das ist genau die kritische Bedingung ab $x_i$. Die U-Bahn besitzt also beliebig spät kritische Starts. Ein positiver gerader Start gelangt nach endlich vielen Halbierungen zu einem ungeraden.

Die zweite Äquivalenz folgt aus [`stableIff` und `jumpsIff`](formal/lean/CollatzFormal/Lifts.lean). [`growthJumps`](formal/lean/CollatzFormal/GrowthMasks.lean) prüft sie mit der ausdrücklich sichtbaren Voraussetzung, dass für jede injektive U-Bahn die Korrekturpartialsummen beschränkt sind. Der Nachweis dieser Voraussetzung ist hier mathematisch und kein Lean-Axiom.

## Die kleinsten Vertreter

Für positive Wörter definiere $B_0=0$, $B_{k+1}=3B_k+2^{S_k}$, $M_k=2^{S_k+1}$. Die Klassenbedingung ist $3^km_k+B_k\equiv2^{S_k}\bmod M_k$, $0<m_k<M_k$. Alle Vertreter lauten $m_k+M_k t$. Nach [Runde 22](COLLATZ_VERSCHACHTELTE_RESTKLASSEN_RUNDE_22.md) gilt $m_{k+1}=m_k+M_k t_k$ mit $0\le t_k<2^{a_k}$. Der Übergang ohne Hebung ist eindeutig und benutzt $a_k=v_2(3U^k(m_k)+1)$. Er bleibt kritisch genau dann, wenn
$$
v_2(3U^k(m_k)+1)\le\lfloor(k+1)\alpha\rfloor-S_k .
$$
Scheitert das, muss jedes kritische Kind heben. Die rechte Seite kann unbeschränkt wachsen. Der Vertreter eines wirklichen Starts n stabilisiert spätestens bei $M_k>n$. Die offene Frage ist, ob der eindeutige Weg ohne weitere Hebung die kritische Schranke auf Dauer halten kann.

## Engere Beschränkung durch dieselbe Reihe in zwei Zahlkörpern

Für ein abstraktes positives Wort setze $d_j=2^{S_j}/3^j$. Exakt gilt bei einem realisierenden Start
$$
d_k x_k=n+\frac13\sum_{j<k}d_j=n\,2^{R_k}.
$$
Auf einer Fluchtbahn folgt $d_j\le n2^{C_0}/x_j$ und damit sogar $\sum_j d_j^\theta<\infty$ mit $\theta=H(1/\alpha)/\ln2<1$. Insbesondere konvergiert die reelle Reihe. Die 2-adische Reihe konvergiert schon wegen $S_j\ge j$ und liefert den Start
$$
\xi=-\frac13\sum_{j\ge0}d_j\quad\text{in }\mathbb Z_2 .
$$
Wird $\xi$ als positive ganze Zahl realisiert, entsprechen alle endlichen Klassen exakt dieser Zahl. Gilt zusätzlich $\sum d_j^\theta<\infty$, dann $d_k\to0$, also $x_k\ge n/d_k\to\infty$. Damit liegt eine weitere **ÄQUIVALENZ** vor.

> Keine Fluchtbahn existiert genau dann, wenn für jedes kritische positive Wort mit $\sum d_j^\theta<\infty$ der 2-adische Wert $\xi$ keine positive ganze Zahl ist.

Die Forderung nach kritischen Wörtern kann hier sogar entfallen, weil jede fliehende Bahn die Summierbarkeit erfüllt. Äquivalent dürfen Wörter mit $d_k\to0$ betrachtet werden. Die reelle Summe mit Minuszeichen ist negativ. Das allein bestimmt das Vorzeichen eines ganzzahligen 2-adischen Grenzwerts nicht. Aus dem gemeinsamen rationalen Ursprung der Partialsummen folgt keine Gleichheit verschiedener Grenzwerte.

## Ein echter Teilausschluss

Bei schließlicher Periodizität mit Blocklänge l und Summe A gilt $d_{j+l}/d_j=2^A/3^l$ im periodischen Teil. Für Summierbarkeit braucht man $2^A<3^l$. Der 2-adische Fixpunkt am Beginn des Schwanzes ist dann $B/(2^A-3^l)<0$ als rationale Zahl. Er ist kein positiver ganzer Zustand. Also erzwingt schließliche Periodizität zusammen mit reeller Summierbarkeit tatsächlich unendlich viele Hebungen. Auch jedes kritische schließlich periodische Wort erfüllt diese Fallbedingung, da eine größere mittlere Tiefe als $\alpha$ unmöglich ist. Offen bleiben die nicht schließlich periodischen Wörter.
