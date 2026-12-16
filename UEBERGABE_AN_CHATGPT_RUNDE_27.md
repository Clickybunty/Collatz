# Übergabe an ChatGPT · Runde 27

[Abschlussbericht](COLLATZ_ABSCHLUSS_RUNDE_27.md) · [Lean-Nachweis](COLLATZ_LEAN_PRUEFUNG_RUNDE_27.md) · [Audit](COLLATZ_AUDIT_RUNDE_27.md)

**Die Rückkehrfrage bleibt offen.** Für weitere Arbeit ist die folgende Schranke nützlich, weil sie beliebig lange Perioden ohne Annahme einer oberen Höhe behandelt.

## Stärkster analytischer Schritt mit Beweis

Setze $\alpha=\log_2 3$, $c(x)=\log_2(1+1/(3x))$. Für teilerfremde p,q mit q positiv sei $R=(q-1)\max(|\alpha-p/q|,|\alpha+c(N)-p/q|)$. Jede Periode mit Minimum $N>1$ erfüllt
$$
A_k/k-\alpha\le\frac1q\sum_{j=0}^{q-1} c(N\,2^{\max(0,j/q-R)}).
$$
In einem Fenster mit q Zuständen schreibe $y_i=\log_2(n_i/N)$, zähle $A_i$ ab Fensteranfang und bilde $E_i=y_i-ip/q+A_i$. Die Differenzen sind $\alpha-p/q+c(n_i)$ und daher liegt die Spannweite höchstens bei R. Für $H=\max E_i$ sind $y_i+H-E_i=H+ip/q-A_i$ nichtnegativ. Ihre Nachkommateile bilden ein verschobenes Gitter, dessen j-ter Punkt ab Rang 0 mindestens j/q ist, da p die Reste modulo q permutiert. Abziehen von höchstens R liefert für diesen Index $y_i\ge\max(0,j/q-R)$. Summiere die fallende Funktion c der zugehörigen Höhen über alle Fenster. Jede Position zählt q-mal, und Multiplikation der Schritte ergibt $\sum c(n_i)=A_k-k\alpha$. Damit ist die Ungleichung bewiesen.

[Grenzwert, rationale Schärfe und diskrete Ergänzung](COLLATZ_FENSTER_RUNDE_27.md). Lean prüft unabhängig die exakte Paargrenze. Der allgemeine Fenstersatz ist analytisch bewiesen und nicht in Lean formalisiert.

## Anschlussfrage

Die [quantitative Fassung von E08](COLLATZ_TEILBARKEIT_RUNDE_27.md) verlangt ausreichend viele Längen j, für die das Fenster ab dem Maximum mindestens zwei Halbierungen mehr hat als das gleich lange Fenster ab dem Minimum. Für die rationale Grenzfamilie gibt es keine solche Länge. Zu untersuchen ist, ob der Zwang zu solchen Längen zusammen mit den diskreten Höhenrängen ein gleichmäßiges Defizit gegenüber der rationalen Grenze erzeugt. Selbst ein solches Defizit müsste anschließend die Möglichkeit $G\mid B_k$ für alle k ausschließen. Genau dieser Schritt fehlt.

Ausgangsstand auf main war 174e39ee5ff649fab8505f47d67835bdd5acb75f. Die drei bereits vorhandenen unversionierten Forschungsdateien blieben außerhalb dieser Runde.

## Git-Nachweis

Der [Forschungscommit b818f2caa7a0626635ef68547b3a53adc48a5b13](https://github.com/Clickybunty/Collatz/commit/b818f2caa7a0626635ef68547b3a53adc48a5b13) umfasst 13 Dateien. Der Push von main an origin (https://github.com/Clickybunty/Collatz.git) auf main war erfolgreich. Sowohl `git rev-parse HEAD` als auch `git ls-remote origin refs/heads/main` ergaben unmittelbar danach die oben angegebene SHA. Der folgende Dokumentationscommit ergänzt ausschließlich diesen Nachweis.
