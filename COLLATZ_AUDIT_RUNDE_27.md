# Runde 27 · Auftrag, Audit und Rückkehrgleichungen

**Fragestellung.** Erzwingt $4x-(3x+1)>0$ längs jeder zulässigen Bahn oberhalb eines ungeraden Minimums $N>1$ einen positiven Abstand zur letzten Rückkehrmarke? Gegenstand sind positive Zyklen. Die Frage nach Fluchtbahnen bleibt getrennt.

## Quellen im Arbeitsbaum

Stand vor der Runde war main bei 174e39ee5ff649fab8505f47d67835bdd5acb75f. Die [Einleitung](README.md) unterscheidet den Anteil am Rohwert vom Zuschlag auf das Dreifache. Die [Bilanz 25](COLLATZ_100_PROZENT_BILANZ_RUNDE_25.md) bezeichnet $x_k/N$ als Q. Hier heißt das Verhältnis $P_k/100$, Q bezeichnet ausschließlich den lokalen Rohwert relativ zu $4x$. Die [rotierende Teilbarkeit 25](COLLATZ_ZYKLEN_100_PROZENT_RUNDE_25.md) ist entscheidend. Weder die Gewichtsanteile noch die Fensterzahl für unbeschränkte Bahnen in [Runde 25](UEBERGABE_AN_CHATGPT_RUNDE_25.md) geben einen Zyklusausschluss.

Die [Marken 26](COLLATZ_MODULARE_RUECKKEHRMARKEN_RUNDE_26.md) und die [Formel 26](COLLATZ_ASYMMETRIEFORMEL_RUNDE_26.md) stimmen mit der Rechnung unten überein. Das [enge Intervall 26](COLLATZ_ZYKLENFILTER_RUNDE_26.md) lässt unter $4M_{\max}<9N+5$ die Null ausdrücklich zu. Seine Randwerte sind keine nachgewiesenen Bahntreffer. Zum früheren formalen Umfang siehe [Prüfung 26](COLLATZ_LEAN_PRUEFUNG_RUNDE_26.md). Das [Register](COLLATZ_BEDINGUNGSKATALOG.md) enthält bereits E08 und G03. Die neuen Rechnungen quantifizieren die Voraussetzungen und ersetzen diese Sätze nicht.

Datenprüfung auf Schema- und Bedeutungsebene. Unter [round25](research/visualizations/round25) betreffen means und survival Mittelwerte und Gewichte, model Vertreter und Hebungen, orbits einzelne Bahnwerte mit Offset und Verhältnis. Unter [round26](research/visualizations/round26) enthält steps unter anderem Tiefe a, Halbierungssumme A, Rohwert Y, Marke T und Fehler D. scan vergleicht endliche Tests, minima enthält Grenzen, Prüfanzahlen und Zeugen. Diese CSV sind keine Prämissen der Beweise. Keine erneute Massensimulation oder Zertifizierung der Tabellen.

## Exakte Verkettung und Vorzeichen

Es gilt $n_0=N$, $n_{i+1}=U(n_i)$, $a_i=v_2(3n_i+1)$, $A_i=\sum_{j<i}a_j$. Die positive ungerade Zustandsmenge bleibt erhalten, nach dem ersten Schritt gilt zusätzlich $3\nmid n_i$ durch Reduktion der Schrittgleichung modulo 3. Die Schranke $n_i\ge N$ braucht eine gesonderte Voraussetzung. Schon $5\to1$ verletzt sie.

Mit $r_i=4/2^{a_i}$ und $d_i=(n_i-1)/2^{a_i}$ folgt $n_{i+1}=r_i n_i-d_i$. Jeder neue Schritt multipliziert alle bisherigen Terme mit $r_i$ und subtrahiert $d_i$. Aus leerem Produkt 1 und leerer Summe 0 folgt induktiv
$$
n_k=N\prod_{i<k}r_i-\sum_{j<k}d_j\prod_{j<i<k}r_i
=\frac{4^kN-W_k}{2^{A_k}},\quad
W_k=\sum_{j<k}4^{k-1-j}2^{A_j}(n_j-1).
$$
Der Zähler erfüllt $W_{i+1}=4W_i+2^{A_i}(n_i-1)$. Für $k>0$ und $n_i\ge N>1$ bis $i<k$ folgt aus $A_i\ge i$
$$
W_k\ge(N-1)(4^k-2^k)/2>0.
$$
Der skalierte Verlust wächst, der normierte Verlust muss das nicht. Bei $7\to11\to17\to13\to5$ beträgt er nach drei Schritten $4^3\cdot7/2^4-13=15$ und nach vier Schritten $4^4\cdot7/2^7-5=9$.

Andererseits ergibt Multiplikation der Schrittgleichung mit $2^{A_i}$ die Rekursion $B_0=0$, $B_{i+1}=3B_i+2^{A_i}$ und damit
$$
2^{A_k}n_k=3^kN+B_k,\qquad B_k=\sum_{i<k}3^{k-1-i}2^{A_i}.
$$
Vergleich gibt $W_k=(4^k-3^k)N-B_k$. Der Kompensationsüberschuss
$$
(4^k-2^{A_k})N-W_k=2^{A_k}(n_k-N)=B_k-(2^{A_k}-3^k)N
$$
ist auf einem echten Präfix der ersten Rückkehr zum Minimum mindestens $2^{A_k+1}$ wegen der verschiedenen ungeraden Werte. Diese Voraussetzung fehlt am Ende. Gegenbeispiele für eine feste Vorzeichenrichtung ohne Mindestannahme sind $3\to5$ und $5\to1$. Die positive Untergrenze für W liefert keine Trennung vom ebenfalls positiven Sollwert.

## Prozent, Bewertungen und Markentreffer

$P_i=100n_i/N$ erfüllt $P_{i+1}=(3P_i+100/N)/2^{a_i}$. Aus $100Q(x)=75+25/x$ folgt Gleichheit mit 100 nur bei 1. Für $x>1$ ist der Abstand $25(1-1/x)$ Prozentpunkte. Es gilt $P_k/100=2^{2k-A_k}\prod Q(n_i)$. Bei einer Rückkehr muss der Produktverlust gerade $2^{A_k-2k}$ als verbleibenden Anteil ergeben. Die Quotienten $n_{i+1}/n_i$ teleskopieren auch nach jeder Primzahlbewertung. Dagegen fixiert das Tiefenwort in einem Fenster die Zweierklasse des Anfangs und die Dreierklasse des Endes. Diese Information bleibt nach Kürzen des Gesamtquotienten nutzbar.

Die reduzierten Nenner der Referenzprozente teilen N. Bei $9\to7\to11\to17\to13\to5\to1$ bleibt der Nenner nach dem Start 9. Bei $33\to25\to19\to29\to11$ sinkt die Dezimalperiode im letzten Schritt von 2 auf 1. Denn $2900/33$ hat Nenner 33 mit $10^2\equiv1$ und $10\not\equiv1$ modulo 33, während $1100/33=100/3$ ist. Damit ist monoton zunehmende Periodenkomplexität widerlegt.

Für $k\ge0$ und $a\ge2$ ist
$$
2^{A_k}D_{k,a}=(2^aN-1)2^{A_k}-3^{k+1}N-3B_k.
$$
Wegen ungeradem N gilt $D_{k,a}=0$ genau bei $a=a_k$ und $n_{k+1}=N$. Am Minimum erzwingt $3n_k+1\ge3N+1$ im Trefferfall $a\ge2$. Hier hat die Periode Länge $k+1$, anders als bei der Schließung nach k Schritten. Eine universelle positive Untergrenze auf allen solchen Präfixen wäre äquivalent zum Ausschluss zusätzlicher Zyklen. In Gegenrichtung liefert erst ein unabhängiger Ausschluss die Ganzzahllücke. Das ist keine Herleitung eines Ausschlusses.

## Teilbarkeit für beliebige Wortlängen

Für ein abstraktes positives Tiefenwort sei $G=2^{A_k}-3^k>0$ und $B_i^\circ$ der Offset der Rotation ab i. Abspalten des ersten Summanden und Anhängen am Ende ergibt $2^{a_i}B_{i+1}^\circ=3B_i^\circ+G$. G ist teilerfremd zu 6, jeder Zähler ungerade und wegen seines letzten Summanden kein Vielfaches von 3. Folglich bleibt $\gcd(B_i^\circ,G)$ bei Rotation konstant. Genau bei $G\mid B_0^\circ$ sind sämtliche $B_i^\circ/G$ ganze positive ungerade Zustände. Die Gleichung garantiert dann wegen der ungeraden Zielwerte die exakten Tiefen. Bei primitiver Wortlänge größer eins sind die Zustände verschieden, da eine Wiederholung durch Determinismus eine kleinere Periode des Wortes ergäbe. Ein Zustand 1 ist dann ebenfalls unmöglich. Dies ist die bereits formalisierte Charakterisierung G03.

Das rationale Beispiel $19/5\to31/5\to49/5\to19/5$ hat Tiefen 1,1,3, $G=5,B=19$. Alle Zustände sind größer als 1 und Einheiten bei 2 und 3. Der letzte Abstand ist null. Damit scheitert jeder Beweis allein aus den auf diese rationalen Zustände übertragbaren Prämissen. Das ist kein Modell der Ganzzahligkeit und keine Unabhängigkeitsaussage für die vollständige Hypothese.
