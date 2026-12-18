# Gemeinsame Konsequenzen

## A · Lange Anfangsmuster am Minimum

Für eine Tiefe 1 und danach 2 gilt $8(x_{i+2}+5)=9(x_i+5)$. Nach r Wiederholungen ab dem Minimum folgt
$$8^r(x_{2r}+5)=9^r(N+5).$$
Da 8 und 9 teilerfremd sind, teilt $8^r$ den Wert $N+5$. Der Quotient ist gerade, weil $x_{2r}+5$ gerade und $9^r$ ungerade ist. Somit $2\cdot8^r\le N+5$ und wegen $N\ge7000$ auch $8^r\le N$. Mit $N^{10}<2^k$ folgt **$30r<k$**. [run12](formal/lean/CollatzFormal/Length39.lean) prüft den ganzen Schluss für jede Minimumsposition u.

Damit sind alle Wörter ausgeschlossen, deren Minimumsrotation mit mindestens $\lceil k/30\rceil$ solchen Paaren beginnt. Der Rest des Wortes ist beliebig. Diese Aussage über eine ausgezeichnete Rotation ist keine Behauptung über jedes Auftreten eines solchen Blocks in großer Höhe.

## B · Allgemeine Blockform

Sei ein fester Block mit l Schritten, Tiefensumme s und affiner Konstante B vorgegeben. Schreibe $c=3^l-2^s\ne0$. Die transformierte Koordinate $cx+B$ wird pro Block mit $3^l/2^s$ multipliziert. Bei r Wiederholungen ab N teilt $2^{sr}$ also $cN+B$. Falls dieser Ausdruck null ist, fixiert der Block N bereits. Dieser Sonderfall erfordert den Erstperiodentest und darf nicht durch Division gestrichen werden. Bei $c>0$ ist er unmöglich. Bei $c<0$ und $cN+B<0$ widerspricht schon der erste Block der Minimalität.

Im verbleibenden positiven Fall folgt $2^{sr}\le |c|N+B$. Wenn $|c|+B/7000\le 2^b$, dann $10(sr-b)<k$. Für jeden festen solchen Block ergibt sich eine unendliche Klasse verbotener Anfänge. Das verbesserte spezielle Ergebnis für 12 nutzt zusätzlich die Parität des Quotienten. Bei beliebigen Blöcken hängt b vom Block ab.

## B · Niedrige Zustände tragen unterscheidbare Geschichten

Setze $h=\lfloor k/8\rfloor$. Zwei Zustände unter $2^h$ mit denselben h folgenden Tiefen sind gleich, weil ihre Differenz durch $2^{S_h}$ teilbar ist. Mit denselben h vorherigen Tiefen sind sie ebenfalls gleich, da $3^h$ die Differenz teilt. In einer ersten Periode können verschiedene niedrige Stellen daher weder die komplette Vor- noch die komplette Rückgeschichte dieser Länge teilen.

Es existiert ein ganzer Bereich solcher Stellen. Aus $U(x)+1\le(3/2)(x+1)$ folgt $x_j+1\le(3/2)^j(N+1)$ ab dem Minimum. Schreibe $b=\lfloor\log_2N\rfloor+1$. Für $0\le j\le h-b$ ist dies höchstens $2^h$. Der Bereich hat mindestens $h-b+1$ Positionen. Das verlangt entsprechend viele verschiedene Geschichten in beiden Richtungen. Die Zahl möglicher Geschichten ist bislang größer als diese Untergrenze.

## Konsequenz für die Suchstrategie

Die zwei Anker sind durch unabhängige Kongruenzen einzeln scharf bestimmt. Die [Kollision bei 306](COLLATZ_RUNDE39_GEGENMODELLE.md) verhindert den direkten Schluss aus dieser Eindeutigkeit. Die Aufgabe ist, die erzwungenen niedrigen Zwischenwerte mit dem rückwärts festgelegten Ende zu verbinden. Dafür liefern Rangbedingungen und diskrete Schichten unterschiedliche Tests derselben Wahl. Ein positiver Test auf separaten Kopien reicht nicht.
