# P7 · Was trotz wachsender Länge klein bleibt

**A/B.** Mit $b=\lfloor\log_2N\rfloor+1$ liefert [logBarrier](formal/lean/CollatzFormal/Length39.lean) zusammen mit [floorTurn](formal/lean/CollatzFormal/Phase40.lean)
$$F_k\ge k(N-1)/(3N)>10b(N-1)/(3N),\qquad T_k\ge kt(N)>10b\,t(N).$$
Die Kombination ist hier mathematisch gezogen. $1/(3x)$ fällt strikt gegen null und $d(x)$ wächst gegen 1/3, beide Endwerte werden nie erreicht. Für $\alpha=\log_2(4/3)$ gilt
$$T_k=k\alpha-E_k,\quad E_k=\sum_i\log_2(1+1/(3x_i)),\quad 0<E_k<k/(3N\ln2).$$
Die letzte Schranke folgt durch Integration von $1/(1+t)<1$ für t>0. Sie begrenzt den Mittelwert gleichmäßig. Für verschiedene ungerade Werte gilt sogar
$$E_k<\frac{1/N+\tfrac12\ln(1+2(k-1)/N)}{3\ln2}$$
durch Vergleich der fallenden Funktion $1/(N+2t)$ mit dem Integral nach dem ersten Rang. Auch dies ist unbeschränkt in k bei festem N.

**B/G.** Rückkehr verlangt $0<\alpha-m/k=E_k/k$ für $m=2k-A$. Die Näherung liegt unter α, äquivalent liegt A/k über $\log_2 3$. Bei $2k^2<3N\ln2$ erfüllt der gekürzte Bruch das Kettenbruchkriterium von Legendre, da der gekürzte Nenner höchstens k ist. Vielfache eines Konvergenten müssen mitgeprüft werden. Allgemein kann man einseitige Farey-Nachbarn mit Determinante eins verwenden. Zwischen ihnen ist jeder Nenner mindestens die Summe der beiden Nenner, wie die Zerlegung des Zähler-Nenner-Vektors in die zwei ganzzahligen Basisvektoren zeigt. Eine Mindestlänge rechtfertigt keine Beschränkung auf Konvergenten. Erst bei $E_k<1$ ist allein $m=\lfloor k\alpha\rfloor$ möglich.

**C.** Ersetze die Gleichheit $E_k=k\alpha-m$ durch das exakte Produkt $\prod(1+1/(3x_i))=2^A/3^k$. Eine reservierte Auswahl legt einen rationalen Rest fest. Rangextrema, gemeinsame Primschichten und exakte Produktlücken prüfen dessen Erreichbarkeit. Die logarithmische Ausgangsgleichung entspricht [Runde 39](COLLATZ_RUNDE39_KOMPENSATION.md). Zum Vergleich behandelt [Hercher](https://arxiv.org/abs/2201.00406) Zyklusgrenzen unter Zählung lokaler Minima. Diese Blockzahl und k sind zu unterscheiden.
