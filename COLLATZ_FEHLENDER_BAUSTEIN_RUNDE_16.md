# Runde 16 · Welcher Beweisschritt fehlt?

**OFFEN.** Ein universeller Ausschluss ist nicht gelungen. Das Ergebnis dieser Runde verändert aber die offene Frage am unteren Höhenrand. [T02 und T03](COLLATZ_SYNERGIEN_RUNDE_16.md) verbieten die Grenzlage $M/N\to2$ in Z und geben sogar eine explizite, sehr kleine positive relative Lücke für jeden einzelnen Zyklus. Sie entscheiden keine Existenz jenseits dieser Lücke.

## 1. Was über den Nenner jetzt ausreicht und was fehlt

**BEWIESEN.** Für jeden Anstieg ist nach [T06](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_16.md) das kgV der Nenner aller überquerten Ranglücken gleich q. Damit ist die Suche nach irgendeiner universell vorhandenen Familie gemeinsam vollständiger Nennertests beantwortet. Für das tatsächliche Extrempaar genügt auch T07. Beide Tests erkennen q selbst dann, wenn manche Einzelabstände beim Kürzen Faktoren verlieren.

Der nächste Schluss bräuchte eine **strikte** Schranke. Bezeichne die Rangzähler mit $b_j=Dy_j$. Für einen Anstieg von Rang a zu Rang b ist
$$
 \gcd(D,b_{a+1}-b_a,\ldots,b_b-b_{b-1})=D/q.
$$
Der Nachweis, dass dieser Ausdruck für irgendeinen Anstieg kleiner als D ist, wäre bereits äquivalent zu $q>1$. Die Wahl eines Anstiegs durch die Rangmatrix allein ergibt keine strikte Ungleichung. Auf Primzahlpotenzebene fehlt ein $p^u\Vert D$ und eine der betreffenden Differenzen mit Bewertung kleiner als u. Bei $q=1$ sind alle in T06 formulierten Anforderungen an Primteiler von q leer. Sie dürfen nicht zur Erzeugung eines solchen Primteilers verwendet werden.

## 2. Eine hinreichende messbare Lücke bei den Fensterzahlen

Sei $P_w(l)$ die Zahl verschiedener zyklischer Wörter der Länge l eines primitiven Wortes w. In R kann man $X$ rational bestimmen, ohne q zu kürzen. Setze bei $X\ge2$ die hypothetische ganzzahlige Tiefe $l_0=1+\lfloor\log_3(X/2)\rfloor$. Bei $X<2$ scheitert Z schon an der Parität. Aus R06 folgt
$$
 q=1\ \Longrightarrow\ P_w(l_0)=k .
$$
**Hinreichend, nicht als notwendig erwiesen** wäre ein Beweis, dass für jedes verbleibende Wort $P_w(l_0)<k$ gilt. Die Umkehr des R06-Arguments wäre unzulässig. Verschiedene Fenster können auch bei rationalen Zuständen vorliegen.

T01 begrenzt diese Vielfalt durch den Spielraum der ganzzahligen Präfixsummen. Genauer lässt sich derselbe Beweis unter der Annahme $P_w(l_0)=k$ mit $l_0$ statt l ausführen, weil nur die Verschiedenheit verwendet wird. Im engen Grenzfall fehlen fast alle Doppelwahlen. Für festes $H>1$ bleibt dagegen in der Abschätzung ein Anteil $H-1$ übrig. Bei $L=M/N<4$ und wachsendem N erhält man auf einer Teilfolge mit $L\to L_*<4$ die Obergrenze
$$
 \limsup\frac{\ln k}{\ln N}\le \frac{\ln(L_*/2)}{\ln3}.
$$
Die untere Schranke $1/K$ aus Matveev widerspricht ihr nur bei $L_*<2\cdot3^{1/K}$. Eine Verbesserung müsste beispielsweise zeigen, dass von den gezählten Doppelwahlen wegen der gemeinsamen Zweier- und Dreierklassen nur ein kleinerer Anteil gleichzeitig frei ist. T01 überschätzt bewusst die Zahl der Folgen durch Multiplikation lokaler Wahlzahlen. Ob ein Modell alle diese Wahlen realisiert, bleibt offen.

## 3. Warum die bisherige Spannweite noch keinen allgemeinen Widerspruch liefert

Mit $T$ aus P10 und $H_0,H_1$ aus S05 benötigt Z bei $H_1>0$
$$
 T\exp((\ln k-H_0)\ln3/H_1)\le X<M.
$$
Eine obere Wortschranke unter dieser Schwelle schlösse die betreffende Klasse aus. Der Faktor $2^W$ in B07 hängt aber von der gesamten Reihenfolge der Exponenten ab und kann durch den bloßen Mittelwert nicht beseitigt werden. Für eine gemeinsame Gruppe I an der Schwelle h wäre stattdessen die strikte Verletzung von
$$
 (T/3)|I|^{1/\theta(\rho_I)}\le y_h-(2y_{h+1}-1)/3
$$
ausreichend. T04 kontrolliert $\rho_I$ nun gleichmäßig bei beschränkter Höhe und wachsender Fenstertiefe. Das fehlende Stück ist dort eine hinreichend kleine **lokale verfügbare Breite**, nicht mehr nur die fehlende Kenntnis des Mittelwerts. Bei unbeschränkter Höhe kann zusätzlich der Randterm $\log_2(M/Y)/b$ groß bleiben.

## 4. Fallprüfung und nächste Beweisfragen

| Bereich | Gesicherter Ausschluss oder aktive Kontrolle | Fehlende Information |
|---|---|---|
| $L\le2+c$ | **BEWIESEN UNVEREINBAR** mit Z, T03 | Keine Restfälle innerhalb dieses Bereichs |
| $2+c<L$ und $4M<9N+5$ | Q08, R05, R08, R09, S07, T01 bei passendem J | Können die Phasen an den wenigen mehrdeutigen Positionen zugleich die erlaubten Talrestklassen treffen? |
| Fest beschränktes L außerhalb des engen Zweigs | R07, T04, T05, T06 | Sind die gemeinsamen Paarstarts im maximalen Schnitt in einem zu kleinen Teilintervall konzentriert? |
| Unbeschränkte Höhen entlang einer Teilfolge | R06, S05, T04–T08 mit ihren Einzelhypothesen | Welche Kontrolle begrenzt hohe Einzelbewertungen und den Ursprung langer Rückwärtsfenster zugleich? |
| Keine Paarwiederholung an einem maximalen Schnitt | T05 erzwingt logarithmische Höhe mindestens von Größenordnung $\sqrt{k}$ | Eine unabhängige kleinere obere Höhengrenze in genau dieser Ausnahmeklasse fehlt. |

Die Zeilen sind Prüfbereiche mit Überschneidungen, keine Behauptung ihrer Existenz. Eine offene ganzzahlige Bahn mit beliebig vielen Wiederholungen (R01), die rationale Schleife aus R02 und das Rangmodell T3 belegen nur ihre jeweiligen Teilfragen. Unter den Vollbedingungen bleiben $Z=\varnothing$ und $Z\ne\varnothing$ beide unbewiesen. Selbst ein Ausschluss aller weiteren Zyklen würde unbeschränkte nichtperiodische Bahnen nicht behandeln.
