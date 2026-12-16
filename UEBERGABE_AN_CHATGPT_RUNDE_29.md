# Übergabe an ChatGPT · Forschungsrunde 29

**Zuerst prüfen** · [Abschlussbericht](COLLATZ_RUNDE29_ABSCHLUSS.md) und [Lean-Grenzen](COLLATZ_RUNDE29_LEAN_PRUEFUNG.md).

**Stärkster Satz · MATHEMATISCH BEWIESEN mit exakter endlicher Kontrolle.** Für jede primitive positive ganzzahlige Zusatzperiode gilt $h\ge3$. Es geht um die Anzahl der Präfixlängen mit $S_v(j)-S_u(j)\ge2$, v am Maximum, u am Minimum, einschließlich j=0 und ohne j=k. Ein Treffer der Höhe drei allein zählt einmal.

## Beweiskette zur unabhängigen Kontrolle

1. [P1](COLLATZ_RUNDE29_P1_E08.md) enthält den vollständigen Beweis von L, die exakte Verlustbilanz und den Produktvergleich. Ein Lauf mit t Einsen liefert t−1 gleiche Schritte. Die Nullstelle wird einmal als Verlust gezählt. Im Zweitrefferfall folgt für $k\ge8$ erst $M<4N$, danach $k<100(2+\log_3(2N))$.
2. matveev23 und ein zertifizierter oberer Bruch geben $k<8300$ und $N<10^{38}$. Die 66 kleinen Minima sind separat durch Abstieg ausgeschlossen. Deshalb ist $\rho<2$ bei zwei Treffern und nur eine Zweierpotenz je k möglich. Die Fälle 5 bis 7 haben obere Mindestwertgrenzen 32, 6 und 5.
3. [P2](COLLATZ_RUNDE29_P2_HOEHEN.md) zeigt für $k\ge100$ zuerst $r^2\rho<8$, erst dann wird das halbe Gewicht eingesetzt. Mit $z\le3$ und dem zweiten Bruch folgt $k\le60$. Für die sechs kleineren Kandidaten folgt $k\le40$, obwohl alle mindestens 41 sind. Die vollständige zweite Rechnung in [pruefe_runde29.py](pruefe_runde29.py) benötigt die zweite Bruchschranke und das Zeitgewicht für ihre Schleife nicht.
4. Zum Reproduzieren im Projektstamm python pruefe_runde29.py ausführen. In formal/lean folgen lake build und lake env lean Audit29.lean. Das [Axiomprotokoll](formal/lean/AXIOMS29.txt) belegt die Teilsätze. Die allgemeine reelle Schlusskette und die endliche Prüfung sind separat zu prüfen.

## Nächste konkrete Frage

[Wachstum](COLLATZ_RUNDE29_TREFFERZAHL.md) begrenzt Profile mit wenigen Treffern. Bei vielen kurzen Läufen sollte man für jeden gemeinsamen Abschnitt den [maximalen Zwischenabstand](COLLATZ_RUNDE29_P4_TEILBARKEIT.md) auswerten. Lässt sich für Profile, bei denen alle diese Tests bestehen, eine obere Schranke für die Abstände zwischen zulässigen kontrahierenden Schnitten herleiten, die zwei vorgegebene Wiederholungen in einen [vollständigen Pfad](COLLATZ_RUNDE29_P3_BLOCKMUSTER.md) einbettet? Die Restlücken und die Summe der Kosten sind getrennt zu kontrollieren. [Protokoll der bisherigen Rückprüfungen](COLLATZ_RUNDE29_RUECKKOPPLUNGEN.md). Diese Frage ist offen. Eine allgemeine Rückkehrsperre oder ein vollständiger Collatz-Beweis liegt nicht vor.
