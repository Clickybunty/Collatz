# Das fehlende Lemma

## Exakte Zielreduktion

Für ein positives primitives Tiefenwort der Länge k>1 setze $D=2^A-3^k$ und $B=\sum_{i<k}3^{k-1-i}2^{S_i}$. Aus [wordRealization](formal/lean/CollatzFormal/ModelCheck.lean) und [target](formal/lean/CollatzFormal/Bridge39.lean) folgt die exakte offene Aussage

$$\forall w\quad \operatorname{Primitive}(w)\land D>0\quad\Longrightarrow\quad D\nmid B.$$

Dies ist eine äquivalente Zielformulierung G. Allgemeine Unteilbarkeit wäre bereits der Durchbruch. Matveev schließt eine zu kleine Differenz der Potenzen aus, gibt aber keinen passenden Rest für B.

## Ein konkretes hinreichendes Zwischenziel E

Betrachte nur Minimumsrotationen mit bestandenen Längen-, Rand-, Injektivitäts- und H2-Tests. Der Rand liefert einen gemeinsamen Vertreter N unter $2^h$, $h=\lfloor k/8\rfloor$. Bilde die in [H3](COLLATZ_RUNDE39_UEBERDECKUNG.md) definierten Ergänzungen. Zeige, dass für mindestens einen zulässigen Abschnitt jede lokale Wahl entweder zu keiner solchen Ergänzung führt oder dass deren kleinstes Produkt strikt über oder deren größtes Produkt strikt unter $2^A$ liegt. Die Seite darf von der lokalen Wahl abhängen.

Diese Aussage impliziert den Ausschluss, denn ein tatsächlicher Zyklus stellt auf jedem Abschnitt eine Ergänzung mit genau dem Zielprodukt. Ihre Notwendigkeit für den Zyklusausschluss ist unbekannt. Die [Gegenfamilie](COLLATZ_RUNDE39_EIGENE_ANSATZE.md) verbietet einen Beweis, der alle Höhenbedingungen verwirft und sich auf feste Tests zurückzieht.

## Nächster entscheidender Versuch

Ermittle die erste freie Position nach dem exakten Rand, an der mehr als ein Kandidat die **beiden** affine Höhenhüllen und die gerichtete Historie erfüllt. Sind alle Positionen eindeutig, entscheidet der exakte Kantentest. Sonst untersuche an diesem ersten Wechsel die kleinste Abweichung vom tatsächlichen Vorgängerbild. Mit t früheren Tiefen und aktueller Tiefe a liegen verschiedene zulässige Werte mindestens $2^{a+1}3^t$ auseinander. Für eine Hülle $[l,u]$ mit $u-l<2^{a+1}3^t$ ist deshalb höchstens ein Kandidat möglich. Der Beweis ist der chinesische Restsatz.

Bei einem Wechsel ist der verlangte Abstand also eine untere Grenze für die Hüllenbreite. Eine große Breite kann durch große Höhe erkauft werden. Dafür sinkt der logarithmische Beitrag der betreffenden Stellen. Gesucht ist ein Beweis, dass die verbleibenden niedrigen Stellen den fehlenden Beitrag unter gemeinsamen Rang- und Restbedingungen nicht mehr erreichen. Ungeklärt bleibt die quantitative Ungleichung für beliebig viele Wechsel. Ein Wechsel ist selbst kein Widerspruch. Bei t wachsend bis zur ganzen Periode würde man zunehmend die exakte Rekonstruktion voraussetzen.
