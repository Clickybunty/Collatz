# Flucht, Referenzwechsel und die Kosten einer Vorzeichenumkehr

## A · Voraussetzungen aus den Runden 21–24

Eine unbeschränkte positive U-Bahn kann keinen Wert wiederholen. Wegen der Endlichkeit beschränkter Mengen positiver ganzer Zahlen folgt $x_i\to\infty$. Für jede feste Referenz $x_h$ gilt somit $Q_{h,j}\to\infty$ und nur endlich viele Besuche eines festen relativen Bandes. Bei laufend neu gesetzter Referenz gibt es diesen unmittelbaren Schluss nicht.

Die [Höhenzählung aus Runde 23](COLLATZ_WACHSTUMSHOEHE_RUNDE_23.md) liefert für eine solche Bahn $\sum_i x_i^{-\theta}<\infty$ mit $\theta=H(1/\alpha)/\ln2<1$ und $H(p)=-p\ln p-(1-p)\ln(1-p)$. Somit konvergiert $R_k$ und
$$
g_k=k\alpha-A_k\longrightarrow+\infty,\qquad
\limsup A_k/k\le\alpha.
$$
Für die Anzahl $h_1(k)$ der Einsen unter den ersten k Tiefen folgt $h_1(k)=(2-\alpha)k+g_k+\sum_{i<k}(a_i-2)_+$. Zu viele tiefe Divisionen erfordern entsprechend mehr Einsen. Das geometrische Startgesetz ist als Zeitgesetz ausgeschlossen. Schon die Anteile $1/2,1/4,1/4$ für Tiefe 1, 2 und mindestens 3 würden im Mittel mindestens 1,75 ergeben.

Der Hauptgewinn hat unendlich viele strikte Schwanzminima. Nach Neusetzen der Referenz an einem solchen Index sind alle späteren Hauptgewinne relativ dazu positiv. Umgekehrt verhindert ein positiver Start mit durchgehend positiven Hauptgewinnen jede Wiederholung, weil eine Schleife negativen Hauptgewinn hat und ihre Wiederholung die untere Schranke verletzen würde. Das ist die Grundlage des Kriteriums
$$
\text{keine positive Flucht}\iff
\forall n>0\ \text{ungerade}\ \exists k\ge1:\quad 2^{A_k(n)}>3^k.
$$
Dies betrifft Flucht. Für allgemeine Rückkehr zur 1 hat [Runde 21](COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md) die stärkere Schwelle $\log_2(10/3)$ verwendet.

## A, B · Summierbarer Preis für abweichende Vorzeichen

Sei $I=[i,i+l)$ ein Fenster, für das $g_{i,l}<0$, aber $Q_{i,i+l}\ge1$ gilt. Wegen Injektivität gilt streng $x_{i+l}\ge x_i+2$. Also
$$
R_I\ge \underbrace{\lceil l\alpha\rceil-l\alpha}_{\delta_l^+}+\log_2(1+2/x_i).
$$
Wenn tatsächlich mehr als $\lceil l\alpha\rceil$ Halbierungen auftreten, wächst die rechte Seite um die betreffende ganze Differenz. Aus $\log_2(1+t)\le t/\ln2$ und der Höhenzählung folgt $\sum_i c(x_i)^\theta<\infty$. Wegen $0<\theta<1$ ist $(\sum u_i)^\theta\le\sum u_i^\theta$ für nichtnegative Summanden. Familien solcher Fenster mit Überdeckungszahl höchstens b erfüllen daher
$$
\boxed{\sum_I\bigl(\delta_{|I|}^++\log_2(1+2/x_{\min I})\bigr)^\theta
\le b\sum_i c(x_i)^\theta<\infty.}
$$
Für alle Fenster einer festen Länge l kann man $b=l$ setzen. Es gibt höchstens $l(\delta_l^+)^{-\theta}\sum c^\theta$ entsprechende Stellen. Für jede feste endliche Längenliste stimmt daher ab einem Zeitpunkt die Richtung aller Fenster mit dem Hauptfaktor überein. Für eine unendliche Folge disjunkter Umkehrungen müssen die Längen gegen unendlich und die positiven Rundungslücken gegen null gehen. Ab hinreichend später Zeit ist bei einer Umkehr nur noch die exakte Aufrundung von $l\alpha$ möglich, da der ganze Korrekturschwanz kleiner als 1 wird.

An einem tatsächlichen Schwanzminimum, das nicht kritisch ist, endet das erste negative Hauptpräfix in genau solch einem Fenster. Daraus folgt keine Summierbarkeit über alle derartigen Minima ohne Kontrolle der Überlappungen. Auch bei inneren Abschnitten eines kritischen Blocks, die zum Endrand hin trotz negativem Suffixgewinn steigen, gilt der Test. Wählt man pro Block höchstens ein solches Suffix, so ist b gleich 1.

## B, C · Bedingung an eine einzige Bahn

An kritischen Rändern müssen alle Anschlussklassen denselben positiven Start tragen. Die Repräsentanten dürfen nur endlich oft springen. Die [relative Korrektur](COLLATZ_PLUS_EINS_STRUKTUR_RUNDE_25.md) muss schließlich strikt wachsen. Zusätzlich muss die Zahl verschiedener [Tiefenfenster](COLLATZ_STRUKTURELLE_KOMPENSATION_RUNDE_25.md) mindestens die dort bewiesene lineare Untergrenze erfüllen. Das schließt eine nichtperiodische Familie mit dauerhaft positiven Hauptgewinnen und endlicher Korrektursumme aus. Eine allgemeine Unvereinbarkeit der Bedingungen ist nicht bewiesen.
