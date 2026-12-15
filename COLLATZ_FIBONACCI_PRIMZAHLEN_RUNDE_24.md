# Schnittmenge der beiden Zahlenfamilien

Bis 100 000 ergeben Rekursion und Sieb folgende vollständige Liste.

| Index |3|4|5|7|11|13|17|23|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Wert |2|3|5|13|89|233|1597|28657|
| Tiefe am Start |–|1|4|3|2|2|3|2|

Die 2 besitzt keinen ungeraden Startschritt. Die beiden Einsen sind keine Primzahlen. Die Schnittmenge ist in [G03](research/visualizations/round24/G03-100000.png) und [V06](research/visualizations/round24/V06-100000.png) markiert.

## Teilbarkeit und Index

Aus der Matrixmultiplikation folgt $F_{m+n}=F_{m-1}F_n+F_m F_{n+1}$ für $m\ge1$. Aufeinanderfolgende Werte sind durch Rückwärtssubtraktion teilerfremd. Daher reduziert sich $\gcd(F_m,F_{m+n})$ auf $\gcd(F_m,F_n)$ und der euklidische Algorithmus liefert $\gcd(F_i,F_j)=F_{\gcd(i,j)}$. Insbesondere teilt $F_d$ jeden Wert mit Indexvielfachem von d.

Jeder zusammengesetzte Index $i>4$ hat einen echten Teiler $d\ge3$ (teile durch den kleinsten Primfaktor). Damit $1<F_d<F_i$. Ausnahme ist $F_4=3$. Primindex allein genügt nicht, etwa $F_{19}=4181=37\cdot113$.

## Keine Fibonacci-Primzahl ist kritisch

Jeder Primindex über 3 ist 1 oder 5 modulo 6. Beide Klassen geben $F_i\equiv1\bmod4$, also mindestens zwei Halbierungen. Die Ausnahme 3 führt über 5 zur 1 und scheitert bereits mit Summe 5 bei Länge 2. Damit ist jede ungerade Fibonacci-Primzahl als kritischer Start oder kritischer Blockrand ausgeschlossen. Dies schließt etwa die 233 im Inneren der endlichen Bahn ab 27 nicht aus. Eine Aussage über beliebige Primzahlen folgt daraus nicht.

Die Winkelkonzentration der acht Werte (Resultierende 0,824) ist bei der kleinen primen Kontrollgruppe ebenfalls hoch (0,704). Der exakte Winkelmechanismus stammt aus der Fibonacci-Identität, eine Verstärkung durch Primalität ist hier nicht belegt.
