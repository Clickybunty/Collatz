# P6 · Phasen, Stufen und Ränge

Im [Phasenfenster](COLLATZ_RUNDE47_PHASEN665.md) sortiere nach den verschiedenen ganzen Marken φ. Die j-te Marke ab null liegt mindestens j über der kleinsten. Die zugehörige reduzierte Höhe ist ≥N·2^(j/665)/w. Mit t=1001042869/1000000000 und w=10001/10000 gilt t^665<2 und w(1−t^(−665))/(1−1/t)<480 (returns.py). Die 665 Beiträge N/y summieren sich also zu weniger als 480. Summiere über alle k Fenster und dividiere durch 665. Wegen ln(1+s)<s folgt 3NK<∑N/x<480k/665−Q.

Die einfache Stufenrechnung liefert 3NK<k−∑_{j≥1}uⱼ/2^j. Für Q gilt stärker als die Einpunktrechnung

    Q ≥ ∑_{j≥1}uⱼ/2^(j+1) + 19r/84.

Denn jede Quelle der Höhe h trägt in der Summe (1−2^(−h))/2. Beim erhöhten Treffer ist der Zusatz mindestens (20/21−1/2)/2. Die Summen enden an der maximalen Stufe.

Für feste Besetzungen n_h=u_h−u_{h+1} mit u₀=k ordne in jeder Schale [2^h N,2^(h+1)N) die erlaubten ungeraden 1- und 5-Reste modulo 6 aufsteigend. Sind weniger als n_h vorhanden, scheitert die Belegung. Sonst liefert die Summe über die n_h kleinsten Werte z eine obere Schranke für K durch

    ∑ (s−s²/2+s³/3),   s=1/(3z).

Der Rest ist strikt negativ, denn die Ableitungsdifferenz Polynom minus Logarithmus ist s³/(1+s)>0. Das Polynom wächst in s. Reservierte exakte Zustände vorab abbuchen und aus der Liste entfernen. Weitere verbotene Masken dürfen nur nach einschlägigem Beweis entfernt werden. Bei gröberen Schalen gilt dasselbe Sortierprinzip. Die so gewonnene Grenze und die Phasengrenze sind alternative Obergrenzen. Innerhalb der Phasenrechnung darf zusätzlich 3N∑(s²/2−s³/3) von der rechten Seite abgezogen werden, sofern diese Korrektur an den tatsächlichen Quellen nach unten begrenzt wird, etwa mit den oberen Schalenenden. Eine zweite Subtraktion der Ranggewinne wäre unzulässig.
