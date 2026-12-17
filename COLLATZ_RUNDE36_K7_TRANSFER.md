# K7 · Gemeinsame Verschiebung beider Fenster

**Satz für Vergleichswörter.** Für jede hinreichend große ganze Prüflänge h lassen sich die starken lokalen Konflikte 3131/1441 und 1221/1441 jeweils in vollständige primitive Vergleichswörter mit exakten ersten 4h und letzten 2h Schritten einbetten. Die Hüllen benutzen h. Die P-Hüllen überlappen, die Z-Projektionen bleiben disjunkt und die gemeinsame positive Belegung bleibt erhalten. Auch 1221/1221 aus dem ersten Lauf lässt sich übertragen. Die Wörter scheitern zusätzlich am Produktbudget. Sie liefern kein Gegenmodell zu H.

## 1. Endliche Stabilitätsrechnung

Schreibe $t_j=3^j/2^{\sum_{\ell<j}W_\ell}$ für die neun lokalen Stellen und nutze danach jeweils Ausgangstiefe 1. Auch der Eingang hat Tiefe 1. Sei $M=3\cdot2^{20}$, außer bei der ersten Zeile mit $M=49152$.

| Vorlage | L | U | Toleranz e | Exponent d |
|---|---:|---:|---:|---:|
|10087|384211|384548|1/8|2|
|25727|7063026|7069740|1/8|7|
|25535|1368964|1370270|1/100|5|

Für jede Stelle mit erstem Wert x, letztem Wert y und Weite m prüft [strip](pruefe_kernel36.py)
$$x-m<t_j(L-e)<t_j(L+e)\le x,\quad y\le t_j(U-e)<t_j(U+e)<y+m,\quad m\mid Mt_j.$$
Somit ändern kleine Randverschiebungen innerhalb e keine Liste. Eine gemeinsame Verschiebung beider Enden um Mz verschiebt jede Liste genau um $Mzt_j$. Die Neunerwerte bleiben in ihren gerichteten Klassen. Aus $2^{W_j}t_{j+1}=3t_j$ folgt die Invarianz jeder Fehlerzeile. Alle Bindungen und beide Nullsummen, Q-Zeugen, P- und Z-Hüllen samt Nahtwert verschieben sich gemeinsam. Verschiedene Positionen haben verschiedene Steigungen. Da die Ausgangslisten paarweise disjunkt sind, vermeidet das Entfernen endlich vieler z sämtliche neuen Kollisionen. Derselbe Schluss gilt für die Weglassproben. Bei 64763 ist bereits die notwendige untere Schranke für U aus der letzten Liste größer als die obere aus der ersten. Diese Vorlage überträgt das konstante Streifenverfahren nicht.

## 2. Herstellung beider Phasen

Wir verwenden die [Konstruktion aus Runde 35](COLLATZ_RUNDE35_STREIFENTRANSFER.md) mit folgenden Änderungen. Setze $\alpha=\log_2 3$, $S_j=\lfloor j\alpha\rfloor$ bis h, dann h Blöcke 112. Bis $4h$ ist der Verlauf exakt. Die homogenen Faktoren sind größer eins nach dem Start. Zwischen h und $4h$ ist der zusätzliche normierte Anstieg kleiner als 2 durch die geometrische Summe mit Quotient 16/27. Bei $i=5h+1$ setze $s=S_i=\lfloor i\alpha\rfloor-d$. Dann $2^d<T_i<2^{d+1}$. Die h Tiefen von $4h$ bis vor die Eingangskante sind Zweien und Dreien, mit $s-S_{4h}-1-2h$ Dreien. Ihr Anteil tendiert gegen $4\alpha-6\in(0,1)$. Die Eingangskante selbst hat Tiefe eins, also $T_{i-1}=2T_i/3$. Dies ist der neue Tiefpunkt auf dieser Strecke. Es folgen acht Fenstertiefen und die Ausgangstiefe eins.

Die Präfixklasse modulo $2^{S_{4h}+1}$ und $N\equiv1\bmod3^{2h+1}$ sind kombinierbar. Der Abstand der Anker ist $Q=2^{S_{4h}+1}3^{2h+1}$. Für $a=x_h/T_h$ ändert sich $aT_i$ um $3^i Q/2^s$. Modulo M ist die Weite der möglichen Phasen $3/2^{s-S_{4h}-1}$, da M genau einen Dreierfaktor besitzt. Sie fällt gegen null. Damit ist $|aT_i-L-Mz|<e$ für beliebig große N und zugehörige z möglich. N darf größer als jede vorab feste Funktion von h gewählt werden.

Setze $H=2h$, beende mit H Zweien und wähle $k=i+9+3m+816+128+H$, $A=\lceil k\alpha\rceil$. Die rückwärtigen Zustände sind $1+(4/3)^j(N-1)$, bis H ungerade, dreierfrei und größer N. Die Randformen haben unterschiedliche Steigungen bis auf den gemeinsamen Anker. Bei festem h lassen sich endlich viele Kollisionen vermeiden. Dasselbe gilt zwischen Fenstern und Randstücken, da die Koeffizienten von N dort $T_{i+j}$ sind und von den Präfix- und Rückwärtssteigungen verschieden sind. Die Abweichung durch die gewählte Restphase bleibt bei festem h beschränkt.

Für $q=k-h,\rho=2^A/3^k$ gilt $b=x_q/T_q=\rho[N-1+(3/4)^h]$. Das Intervall $|bT_i-U-Mz|<e$ für $\rho$ liegt nach Vergrößerung von N in $(1,1.02)$, da $N\le a\le N+h/3$ und $U-L>2e$. Die Rotation um $3\alpha$ ist irrational. Daher treffen beliebig große m dieses jetzt feste offene Intervall. Insbesondere gilt schließlich $\rho<B^k$. Aus den Tabellenwerten folgt für alle drei Fälle $20<b-a<85$.

## 3. Wortergänzung und Hüllen

Nach der Ausgangskante folgen $m-v$ steigende Blöcke 112/121, dann v sinkende 223/232, dann 34 Korrekturblöcke der Länge 24 und 128 Dreier mit erstem Wert $3+r$. Hier ist
$$3v+r=A-S_{i+9}-4m-34\cdot36-384-2H,\quad 0\le r<3.$$
Es gilt $v/m\to\alpha-4/3$. Den ersten steigenden Block fixieren wir als 121, damit die beiden Einsen an der Naht mit höchstens einer weiteren Eins zusammenlaufen. Alle maximalen Einsenläufe haben Länge höchstens drei. Wie in [Runde 35, Abschnitte 4–5](COLLATZ_RUNDE35_UEBERDECKUNG.md) wirken die Korrekturen aus zwölf Paaren 12 mit optionalem ersten Paar 21 modulo 35 als Identität bzw. Verschiebung um acht. Die 35 Wahlen beheben beide Endreste. Die sinkende Phase endet bei
$$\rho^{-1}(4/3)^H 2^{384+r}3^{-128}(8/9)^{408},$$
also bei mit h unbeschränkt wachsender Höhe. Danach fallen die Korrekturpaare intern höchstens um den Faktor 3/4. Die Dreierstrecke endet bei $\rho^{-1}(4/3)^H$.

Die Wiederholungsabschätzung verwendet jetzt die feste Außenlänge $i+9+944+H+3$ einschließlich des fixierten Blocks. Addiere $3\lceil4\log_2 k\rceil+12$ zur Außenlänge und nenne das Ergebnis J. Für genügend großes m ist $J<k/2$. Jedes J-Stück enthält mindestens $\lceil4\log_2 k\rceil$ vollständige freie Blöcke. Beim Vergleich mit einem anderen Start im positiven Abstand bis $k/2$ entscheidet die letzte Stelle jedes dieser Blöcke ein unabhängiges Bit gegen eine später liegende Stelle. Aufdecken von hinten gibt Wahrscheinlichkeit höchstens $k^{-4}$. Die Vereinigung über alle Starts und Korrekturen kostet höchstens $35/k^2$. Also lassen sich Wiederholungen dieser Länge vermeiden. Das erzwingt Primitivität und begrenzt die M02-Kosten bei Maximaltiefe fünf durch $4k2^{5J}3^J$, polynomial bei festem h. Die Gipfelhöhe wächst exponentiell in m.

Von $4h$ bis $k-2h$ sind beide Abstände mindestens h. Bernoulli liefert $aB^h\ge a+h/3>b$, daher ist der V2-Schnitt genau $[a,b]$ in normierter Höhe. Die Mindesthöhe ist unwirksam. Für die breiten Vorlagen ist der kleinste lokale Faktor relativ zum Start $2187/131072$ bzw. $2187/32768$. Multipliziert mit $2^d$ sind beide größer zwei. Die reale Breite ist selbst dort größer als 80. Auch am Eingang, bei der ersten Vorlage und in den übrigen Phasen liegt sie über 50. Da $T_j=2^{a_j}T_{j+1}/3$, passt die gerichtete Gitterweite $6\cdot2^{a_j}$ in die Box, am letzten Mittelindex direkt wegen der großen Höhe. Vorne bleiben die exakten Zusatzschritte wegen Anstieg unter 2 im Budget. Hinten liegt $s_{k-j}=\rho[N-1+(3/4)^j]$ über $b-2>a$ und unter der für große m hinreichenden vorderen Obergrenze. Die alten Hüllen sind mit erfüllt.

Für D03 im Mittelteil wähle bei jeder maximalen Einsenphase der Länge l den kleinsten Vertreter $x\ge aT_j$ mit $x+1\equiv2^{l+1}\bmod2^{l+2}$. Der Überschuss von $x+1$ bleibt unter 33. Das Ende $(3/2)^l(x+1)-1$ passt mit der entsprechend vergrößerten Breite. Der exakte Anfang endet mit einer Zwei. Im reinen Rückweg gibt es keinen Anstieg. In den hohen freien Bereichen auf beiden Seiten gibt es mehrere zulässige exakte Einzelkanten durch beschränkte Gitterweiten und wachsende Höhen. Dies sind lokale Zeugen.

## 4. Rückkopplung auf das globale Produkt

Die exakten Endstücke der Länge h tragen zusammen den Produktfaktor $\rho a/b$. Ein notwendiges Innenprodukt ist daher $b/a$. In allen inneren Listen gilt $x_j\ge aT_j$. Setze $L_*=\sum_{h\le j<q}1/(3T_j)$. Für die drei Familien gilt $L_*<6$ für hinreichend großes h. Bis $4h$ ist der Beitrag kleiner als 2. Die h Abstiege vor dem Eingang tragen höchstens $1/T_{i-1}$ bei, durch Rückwärtssummation mit Quotient höchstens 3/4. Eingang und neun weitere Kanten tragen zusammen weniger als $10/6$. Ab der ersten steigenden Blockgrenze genügt $27/(11T_{i+9})$ durch Summation der drei Stellen je Block. Hier ist $T_{i+9}>3$ in allen Fällen. Die sinkenden Blöcke tragen höchstens eine feste geometrische Summe geteilt durch ihre Endhöhe bei. Die 944 Korrektur- und Dreierstellen sowie die ersten h Suffixschritte tragen $O((944+h)(3/4)^h)$ bei. Alle Abschätzungen sind gleichmäßig in der freien Blockzahl.

Somit gilt für jede Belegung
$$\log\prod_{j=h}^{q-1}(1+1/(3x_j))\le L_*/a<6/a< (b-a)/b\le\log(b/a)$$
für hinreichend großes N. Damit scheitert die ganze Familie bereits am reinen K6-Produktvergleich. Die geometrischen Schranken benötigen keinen exakten Offset des Mittelstücks. Eine exakte Auswertung von $L_*=b-a$ wäre dagegen die normierte vollständige Mittelgleichung. Die Familie erfüllt die lokalen K4-Ziele, aber keine globale Preisverträglichkeit. Außerdem wird h frei gewählt und ist nicht $\lfloor k/8\rfloor$. Der Transfer beansprucht weder globale Injektivität aller Stellen zugleich noch universelle Überdeckung. Die algebraische Translation ist in Lean geprüft, die gesamte Konstruktion ist ein mathematischer Beweis.
