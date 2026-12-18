# P4 · Welche Zweierpotenzen kommen infrage?

**A/G.** [productPath](formal/lean/CollatzFormal/Phase40.lean) ergibt $4^jNQ_j=2^{A_j}x_j$. Für beliebige ungerade Enden ist Q genau dann dyadische Potenz, wenn sie übereinstimmen. Jedes echte Präfix einer ersten Periode verfehlt daher alle Zweierpotenzen. Sogar zwei unterschiedliche innere Stellen können keine kongruente Phase haben, weil ihr Quotient eine Zweierpotenz und zugleich Quotient ungerader Zahlen wäre.

**B.** Für eine Periode k>1 mit Minimum N>1 ist $Q_k=2^{-m}$ mit
$$k\,t(N)<m=2k-A<k\log_2(4/3),\qquad m=c_1-\sum_{a\ge3}(a-2)c_a,$$
wobei $c_a$ die Tiefenzahlen sind. Alle ganzen m in diesem offenen Intervall sind zunächst zu prüfen. Für festes k gibt es endlich viele positive Kompositionen von $2k-m$ in k Teile. Teste Primitivität, $D=2^A-3^k>0$, $D\mid B_k$, Minimumsrotation und exakte Schritte. Diese Charakterisierung ist vollständig, die allgemeine Leere offen. Keine kontinuierliche Wahl einzelner Faktoren ersetzt den simultanen Test.

Vor der Rückkehr gilt $T_j<2j-A_j$ und damit $A_j\le 2j-1-\lfloor T_j\rfloor$. Insbesondere scheitert jedes Präfix mit $A_j\ge2j-jt(N)$ am strikten Minimum. Für die verbleibenden r=k−j Faktoren braucht man $Q_j(3/4)^r<2^{-m}\le Q_j q(N+2)^r$ für j≥1. Ist $Q_j$ bereits kleiner oder gleich dem Ziel, ist die Fortsetzung ausgeschlossen. Prim- und Rangfilter verkleinern das Restintervall. Monotonie fordert bei diskreten Schritten keine Annahme eines Zwischenwerts.

**C.** Für eine vorgegebene endliche Zustandsauswahl ist $Q=\prod(3x+1)/(4^k\prod x)$. Von $2^{-m}$ verschieden liegt es für $0\le m\le2k$ mindestens $1/(4^k\prod x)$ entfernt. Bei richtigen Tiefen ist der Abstand zum Ziel $2^{A-2k}$ sogar mindestens $2^{A-2k}·2/\prod x$, da die Produkte der ungeraden Bilder und Quellen bei Ungleichheit um mindestens zwei differieren. Auf einem exakten Weg kürzt sich der Nenner auf N. Siehe [P6](COLLATZ_RUNDE40_WINKELABSTAND.md).
