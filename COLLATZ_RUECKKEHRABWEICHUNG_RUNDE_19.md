# Runde 19 · Abweichungen vor und bei der Rückkehr

**Ergebnis.** Es gibt universelle positive Mindestabweichungen an inneren Stellen und an benachbarten Abschnitten. Für den vollständigen Umlauf ist die natürliche affine Abweichung identisch null unter der Schließungsannahme. Einen positiven Endfehler für jedes mögliche Wort zu beweisen bleibt offen.

## 1. Zwei Messungen desselben Zustands

Rotiere den ersten ungeraden Umlauf zu $x_0=N$, $x_k=N$. Für $0\le i\le k$ seien $S_i,B_i$ die Präfixdaten mit $B_0=0$, $B_{i+1}=3B_i+2^{S_i}$. Der Suffix ab i habe Länge $h=k-i$, Summe $L_i=A-S_i$ und eigenen Zähler $Q_i$. Setze
$$
P_i=3^iN+B_i-2^{S_i}N,\qquad
R_i=2^{L_i}N-3^{k-i}N-Q_i.
$$
Dann gilt
$$
\frac{P_i}{2^{S_i}}=x_i-N=\frac{R_i}{3^{k-i}}=:d_i .
$$
Die rechte Gleichung ist `Cycle.suffixResidual`, die linke folgt aus `openPath`. Die Subtraktion in Lean ist in den natürlichen Zahlen zulässig, weil N minimal ist. Für $0<i<k$ sind $d_i$ positive gerade Zahlen. Folglich $P_i\ge2^{S_i+1}$ und $R_i\ge2\cdot3^{k-i}$. Die erste und letzte Stelle haben $d_0=d_k=0$. Das sind keine zwei unabhängigen Fehlerquellen. Vor einer Schließung ergibt die Subtraktion für formale Wörter exakt
$$
3^{k-i}P_i-2^{S_i}R_i=B-DN
$$
durch F03. Der Rest ist von der Schnittstelle unabhängig.

## 2. Eine lokale Schranke ohne Matveev

**FORMAL VERIFIZIERT** ist `Cycle.adjacentBarrier`, also
$$
3\max(x_i,x_{i+1})+1\ge4N.
$$
Bei einem Abstieg ist der linke Zustand mindestens $(4N-1)/3$, bei einem Anstieg ist der rechte mindestens $(3N+1)/2$. Damit
$$
\max(d_i,d_{i+1})\ge(N-1)/3.
$$
Diese Aussage gilt auch über die Periodennaht. Durch Summation ist $\sum_i d_i\ge k(N-1)/6$. Mindestens $\lceil k/2\rceil$ Stellen erreichen die Schranke, denn jede Kante muss an mindestens eine solche Stelle grenzen. Die Herleitung ist unabhängig von der relativen Extremwertschranke. Sie entspricht der lokalen Talbedingung aus L05 mit einer quantitativen Folgerung für sämtliche Suffixe.

Am letzten ungeraden Vorgänger y erfordert sie $y-N\ge(N-1)/3$. Exakt ist $y-N=((2^a-3)N-1)/3$. Für $a=2$ wird die Untergrenze angenommen. Die direkte Kante zu N ist mit der lokalen Schranke vereinbar. Im gewöhnlichen Verlauf gilt nach `viaDouble` $C^a(y)=2N$ und $C(2N)=N$. Die Größe von M untersagt keinen dieser beiden Schritte.

## 3. Verstärkung durch die relative Höhe

**MATHEMATISCH BEWIESEN** aus `strongerGap` und den affinen Identitäten ist für die Stelle m des ungeraden Maximums
$$
R_m>3^{k-m}(1+336555c)N,\qquad
2^{L_m}N>3^{k-m}(2+336555c)N+Q_m.
$$
Bei $a=2$ hat der Vorgänger p von M den Abstand $p-y=2\delta/3>224370cN$ zu y. Für $a\ge3$ gilt nur die allgemeine Eingangsgleichung $3(p-y)=2M-2^aN$, die kein gleiches Vorzeichen erzwingt.

Der [Zählsatz](COLLATZ_KONSTANTENSTRUKTUR_RUNDE_19.md) liefert an mindestens $p_0k$ Stellen $R_i>3^{k-i}(2^{1+\eta}-1)N$. Dies ist eine Aussage über die Häufigkeit großer Abweichungen auf dem ganzen Umlauf. Auch zahlreiche große innere Abweichungen erzwingen keinen Fehler am Endpunkt. Der Faktor $3/2^{a_i}$ kann unter eins liegen. Konkret
$$
2^{a_i}d_{i+1}=3d_i+1-(2^{a_i}-3)N .
$$
Die letzte Subtraktion löscht bei $x_i=y$ genau die positive Abweichung. Für einen Ausschluss müsste gezeigt werden, dass der notwendige Wert von $d_i$ dort niemals mit allen vorausgehenden Schritten vereinbar ist.

## 4. Bewertungen, Überlappungen und ein echter Endtest

Gleiche Fenster der Länge l mit Summe H erzwingen bei verschiedenen Startstellen $2^{H+1}\mid(x_i-x_j)$ und $2\cdot3^l\mid(x_{i+l}-x_{j+l})$. Überlappen die Fenster, bleiben dieselben Indizes identifiziert. Die Differenzgleichung gilt auch dann. Die [neuen Klassen](COLLATZ_RESTKLASSEN_RUNDE_19.md) verwenden genau diese simultane Zeitordnung an beiden Extrema. Bei innerer Höhe sind $v_3(\delta)\ge5$ und $v_2(3\delta-1)\ge11$. Damit sind M04, N01–N02 und die bedingten Wege P01–P03 gemeinsam einzusetzen. Es folgt keine unendliche Fortsetzung der erzwungenen Exponenten.

Für ein formales Wort mit $D>0$ und $n=\lfloor B/D\rfloor$ ist $B-Dn$ der kleinste nichtnegative Abschlussrest. Ein positiver Rest würde die ganzzahlige Rückkehr ausschließen. [Der neue Sprungtest](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_19.md) zeigt äquivalent, wann eine lokale ganzzahlige Ungleichung der abgerundeten Rotationen strikt verletzt wird. Er braucht keine Extremannahme. Entscheidend bleibt der Nachweis eines solchen Sprungs für jedes primitive Wort.
