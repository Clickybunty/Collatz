# Wissenschaftliche Beratung · Runde 51

Projektleitung Stevan Menicanin · wissenschaftliche Zusammenarbeit mit ChatGPT und AG Codex · Clickybunty/Collatz

**Entscheidungsvorlage.** Ich empfehle zwei miteinander verknüpfte Prüfungen. Erstens die Trennung nach den letzten beiden Tiefen an einem tatsächlich gerechneten Vorwärtspräfix. Zweitens den Vergleich der kumulativen Anzahlfunktionen von Quellen und Nachfolgern innerhalb jedes Zweigs. Die Streuungsformel ist korrekt und als preiswerter Vorfilter sinnvoll. Sie ist kein selbstständiger Beweis der Nichtkompensierbarkeit.

**Status.** Nur Beratung und begrenzte Vorprüfungen. Runde 51 ist nicht begonnen. Zusätzliche positive Zyklen, unbeschränkte Bahnen und die vollständige Vermutung bleiben offen. Die Statusbezeichnung Papierbeweis bedeutet eine Herleitung mit den angegebenen Voraussetzungen, keine formale Verifikation. Endliche Rechnungen sind auf die genannten Daten beschränkt. Hypothesen und vorgeschlagene Tests sind kein projektweiter Ausschluss. Frühere Lean-Sätze behalten genau ihre früheren Voraussetzungen.

## Was aus der Intuition folgt

$W(n)=1/n=e^{-\ln n}$ stimmt. In der Koordinate $t=\ln n$ ist der Verlauf exponentiell. Die Bahnzeit ist ein anderer Parameter. Schon $7\to11\to17\to13$ zeigt, dass W entlang der Bahn wieder wachsen kann. Der reale Beitrag ist $f(n)=\ln(1+W(n)/3)$. Die additive Eins wird im Wachstum pro Kante vollständig erfasst. Sie kann weder noch einmal als unabhängige Energiequelle noch als zusätzliche Verlustgebühr gezählt werden.

### Beurteilung A bis G

|Ansatz|Ergebnis der Vorprüfung|Entscheidende Grenze|
|---|---|---|
|A Diskrete Kurve|Bei festem k sind die erreichten Summen isoliert. Es gibt eine effektive endliche Abfrage für festes A,k.|Eine konkrete 17er-Liste trifft den Sollwert exakt, ohne geschlossen zu sein.|
|B Streuung|Strenge Jensen-Verschärfung und relative Mindeststreuung aus den gerichteten Kanten.|Kleiner Gewinn bei hohem N, kein neuer bewiesener Periodenrekord.|
|C Endpaare|Bei gleichem Modulus trennen zwei bedingte Intervalle einen zuvor offenen Fall.|Ein stärkerer Modulus oder mehr Vorwärtsdaten können denselben Fall erledigen.|
|D Muster|Gleiche Paritätsstücke begrenzen die Größe der Wiederholung auf einer Fluchtbahn.|Wörter ohne hinreichende Wiederholung verbleiben.|
|E Exponentialform|Genaue Endbilanz und bedingte Kontraktionen.|Die Wahl einer universell erfolgreichen Abstiegszeit ist ungelöst.|
|F Gemeinsame Belegung|Eine gemeinsame Auswahl aller Zeugen ist entscheidend.|Exakte Schließung bereits in den Prämissen wäre zirkulär.|
|G Integralrechnung|Die kumulative Treppe liefert exakte Gewichte und eine simultan erreichbare Hülle im reinen Listenmodell.|Bei Pfadbindungen ist die punktweise beste Hülle möglicherweise unerreichbar.|

[Anlage mit A und C](COLLATZ_RUNDE51_MATHEMATISCHE_ANLAGE.md) · [B mit Faktoren und Gegenprobe](COLLATZ_RUNDE51_STREUUNG_VORPRUEFUNG.md) · [G einschließlich G1–G15](COLLATZ_RUNDE51_INTEGRALRECHNUNG_VORPRUEFUNG.md) · [20 Einzelantworten](COLLATZ_RUNDE51_EIGENE_FORSCHUNGSIDEEN.md) · [Matrix und Auftragsentwurf](COLLATZ_RUNDE51_STRATEGIEVORSCHLAG.md).

## D1–D10 · Welche Muster kann ein Start tragen?

**D1–D3 und D6–D8.** Für T beginnt eine Folge von m ungeraden Quellen genau bei $2^m\mid n+1$. Induktion über $T(x)+1=3(x+1)/2$ liefert die vorgeschlagene Formel für $2^m-1$. Ein beliebiges vorgeschriebenes Paritätswort der Länge m bestimmt genau eine Klasse modulo $2^m$. Induktiv ändern zwei Vertreter im Abstand $2^m$ nach m Schritten das Ziel um eine ungerade Dreierpotenz und wählen so entgegengesetzte nächste Bits. Ein einziges unendliches Wort hat konsistente nichtnegative Vertreter $r_m$, und $r_{m+1}\in\{r_m,r_m+2^m\}$. Genau die Stabilisierung auf einen positiven Wert liefert eine natürliche Bahn. Das Wort ab eins zeigt die Verträglichkeit unendlich vieler Forderungen. Nur Wachstum erzwingt dagegen $r_m=2^m-1$.

Bei einem periodischen Schwanz mit Blocklänge l und a ungeraden Quellen schreibe $F(x)=(3^a x+B)/2^l$. An jedem Wiederbeginn verliert die Zweierbewertung von $(3^a-2^l)x+B$ genau l, solange der Ausdruck nicht null ist. Unendliche Wiederholung erfordert also den rationalen Fixpunkt, dessen positive ganzzahlige Realisierung gesondert zu prüfen ist. Expandierende periodische Schwänze sind unmöglich. Bei Wechseln zwischen verschiedenen Typen kann die Bewertung eines anderen Polynoms wieder hoch sein. R50 gibt für die Blöcke aus r ungeraden und zwei geraden Schritten bei echtem Typwechsel r nach s die Schnittbewertungen $\min(r,s)$ und $1+\min(r,s)$ der dort definierten Polynome bei zwei und drei. Kein einfacher globaler Verbrauch folgt.

**D4–D5 und D9–D10. Papierableitung für gemischte, nichtperiodische Wörter.** Wiederhole sich ein Paritätsstück der Länge L ab Zeiten $i<j$ einer injektiven T-Bahn ab n. Dann
$$2^L\le |T^j(n)-T^i(n)|<(3/2)^j(n+1).$$
Die erste Schranke ist die Paritätsmaske, die zweite folgt aus $T(x)+1\le3(x+1)/2$. Insbesondere $n+1>2^L(2/3)^j$. Bei unbeschränktem Überschuss $L-j\log_2(3/2)$ ist eine injektive natürliche Realisierung unmöglich. Die Schranke betrifft jeden Vertreter mit ungleichen beiden Zuständen. Sie ist keine Untergrenze für einen periodischen Vertreter mit gleichen Zuständen.

Beispiel für ein gemischtes unendliches Wort. Beginne mit 1110 und ersetze jeweils den bisherigen Präfix P durch PP11110. Jeder Präfix hat mindestens drei Viertel Einsen, weil das Wort aus 1110 und 11110 zusammengesetzt ist. Damit wäre eine natürliche Bahn exponentiell wachsend im Sinne einer positiven unteren Rate, also injektiv. Die Kopien mit $L=j=|P|$ widersprechen der Schranke. Das Wort ist nicht schließlich periodisch. Die Abstände der Nullen sind vier oder fünf, und ein schließlich periodisches Wort mit den beliebig langen Anfangskopien wäre von Beginn an periodisch. Eine feste Periode d würde für große P die Verschiebung um $|P|$ als Periode des unendlichen Wortes erzwingen, da mindestens d Stellen übereinstimmen. Dann müssten die fünf Bits ab $2|P|$ wie der Anfang 11101 aussehen, dort steht aber 11110. Diese Familie zeigt eine echte Übertragung auf gemischte Muster.

Auf jeder injektiven Bahn gilt mit $g_m=k_m\log_2 3-m$ und der Zahl $k_m$ ungerader T-Quellen sogar $L\le\max(g_i,g_j)+O_n(1)$ unter der R50-Summierbarkeit der Kehrwerte. Denn $\log_2 T^m n=\log_2 n+g_m+O_n(1)$. Ohne W23 genügt eine harmonische Korrektur $O(\log(j+1))$ aus der Verschiedenheit der ersten j Werte. Bei subexponentieller Flucht ist also $L=o(j)$ für j gegen unendlich. Das schließt keine allgemeinen Wörter mit kurzen Wiederholungen aus. Der Ausschluss aller dauerhaft fluchtfähigen stabilisierten Wörter wäre bereits der Ausschluss unbeschränkter Bahnen.

## E1–E7 · Was eine Rate aussagt

$F_k=-D_k\ln2$ und $D_k=\log_2(N/x_k)$ gelten mit den Zeichen des Auftrags. $D_k\le0$ an allen Zeiten heißt genau, dass N nie unterschritten wird. Die Präfixsummen müssen $S_j\le j\log_2 3+\sum_{i<j}f(x_i)/\ln2$ erfüllen, dazu die stabilisierenden Masken. Auf verschiedenen Quellen kann die Rangsumme der ersten zulässigen j Werte die rechte Korrektur von oben begrenzen. Auf einer Fluchtbahn gilt $\liminf k_m/m\ge1/\log_2 3$ und unter W23 sogar $g_m\to\infty$ mit der R50-Zählhülle. Der Grenzfall mit sublinear wachsendem Gewinn bleibt möglich im abstrakten Frequenzmodell, ebenso schwankende Frequenzen. Die natürliche Dichte der Tiefen über Starts liefert keinen individuellen Mittelwert zwei.

Auf einem U-Abschnitt vor der Eins mit l einfachen und h tieferen Schritten gilt $x_{\rm Ende}-1\le (x_{\rm Anfang}-1)2^l(3/4)^h$ durch die einzelnen Kanten. Jeder positive Überschuss $h\ln(4/3)-l\ln2$ genügt ab dem Start. Ein universeller Abstieg von jedem Start >1 wäre durch Induktion äquivalent zur Vermutung. Für offene Abschnitte ist die periodische Streuungsschranke ohne Randkorrektur unzulässig. Die R50-Flipperbilanz und der Exponent sind endpunktäquivalent. Neu zu prüfen sind Wiederholungslängen im Verhältnis zum tatsächlich erzielten Gewinn und symbolische Dynamik mit Höhe der kleinsten Vertreter, keine neue Zeitparametrisierung.

## F · Unabhängigkeit und Entscheidung

1. Die Punkte 1 und 2 fixieren Teile des Wegs. 3 und 4 sind Folgen der jeweiligen exakten Kanten, aber wirksame Siebe bei ausgelassenen Kanten. 5–7 sind globale Belegungsbedingungen. Die Dreierfreiheit folgt für alle echten Ziele direkt.
2. 8–10 beschränken Höhe und Reihenfolge. Die 665er-Schranke zählt virtuelle Lagen. Eine reale Zahl unterhalb der Niedrigbandschwelle braucht zusätzlich Stufe null. Die Typen 12,17,29 sind keine freie Auswahl von Lücken.
3. 11–14 messen Budgets und Verteilungen derselben Stellen. Präfixverluste sind bei festem Wort eine affine Zerlegung. Q und V dürfen nur gemäß der gemeinsamen Herleitung eingesetzt werden. Die exakte Treppe enthält bereits alle symmetrischen Summen der Quellen.
4. 15 und 16 sind auf einem exakten Weg dieselbe Zielgleichung in verschiedenen Koordinaten. Auf freien Listen ist 15 viel schwächer als Schließung. Die 17er-Liste widerlegt ihre Hinlänglichkeit. Ein vollständiger einfacher Hinweg und ein exakter verträglicher Rückweg ergeben per Definition einen Zyklus. Sie als Bedingungen zu verlangen verlagert die Beweislast.

Die kleinste **bekannte hinreichende Ausschlussregel für einen Zweig** ist schon eine leere notwendige Liste oder eine verletzte notwendige Ungleichung. Eine universell ausreichende minimale Teilmenge kennt die Beratung nicht. Für endliche Kandidaten werden die Endpaare partitioniert und pro Ast eine leere Schnittliste, ein Hall-Defizit, ein Offsetabstand oder ein streng unzureichendes integrales Budget zertifiziert. Der universelle Schritt wäre die Abdeckung aller k,N,A. Er bleibt offen.

**Gesamturteil.** Eine positive Streuung ist mit vollständiger logarithmischer Kompensation vereinbar. Selbst ganzzahlige Einzelkanten genügen dafür im gelockerten Modell. Ob alle diese Kanten in derselben positiven primitiven Zusatzperiode liegen können, wird durch keine der geprüften Identitäten entschieden.
