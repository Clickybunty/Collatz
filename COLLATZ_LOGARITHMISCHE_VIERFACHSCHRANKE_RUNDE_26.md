# Logarithmische Entfernung und Vorzeichenwechsel

Für $\alpha=\log_2 3$ und $R_j=\sum_{i<j}\log_2(1+1/(3x_i))$ gilt nach [Runde 25](COLLATZ_100_PROZENT_BILANZ_RUNDE_25.md)
$$
\log_2(x_k/(4N))=k\alpha-A_k+R_k-2.
$$
Der nächste Rohwert enthält eine weitere Multiplikation und eine weitere Eins [A,C nach Basiswechsel]
$$
\boxed{L_k=(k+1)\alpha-A_k-2+R_{k+1}=\log_2(1-d_k).}
$$
Der Zusatz zur ersten Zeile ist $\alpha+\log_2(1+1/(3x_k))$. Das Vorzeichen von L ist entgegengesetzt zu D. Für $2^aN$ ersetzt a die 2.

## Quantitative Vorhersage [A]

Aus $Y_k=3^{k+1}N/2^S+E_k$ folgt
$$
R_{k+1}=\log_2(1+2^S E_k/(3^{k+1}N)).
$$
Für festes S und k erhält man durch Einsetzen von $1\le E_k\le3(3/2)^k-2$ ein explizites Intervall. Schärfer gilt $\log_2(l(S)/(4N))\le L_k\le\log_2(u(S)/(4N))$ mit den [Extremalformeln](COLLATZ_VORHERSAGEFORMEL_RUNDE_26.md). Auf einem Abschnitt mit $x_i\ge N$ bis einschließlich k gilt zusätzlich $0<R_{k+1}\le(k+1)\log_2(1+1/(3N))$. Bei Rückkehr zum Minimum mit letzter Tiefe a muss daher
$$
0<S+a-(k+1)\alpha\le(k+1)\log_2(1+1/(3N)).
$$
Das allein garantiert keine Ganzzahligkeit.

Schon eine summenfreie Schranke $|D|\ge h$ erzwingt $|L_k|\ge\log_2(1+h/(4N))$. Auf der unteren Seite ist der Betrag mindestens $-\log_2(1-h/(4N))$ für $h<4N$, was wegen $(1-t)(1+t)\le1$ genügt. Darüber ist die untere Seite unmöglich. So überträgt sich die arithmetische Lücke ohne lineare Approximation auf die logarithmische Skala.

## Bewegliche Referenz auf einer Fluchtbahn [A]

Fixiere k und setze an jeder Stelle i die Referenz auf $x_i$. Wenn der Hauptterm für den Rohwert unter 100 % liegt, der wirkliche Wert aber mindestens 100 % erreicht, muss das Korrekturfenster der Länge $k+1$ mindestens $\eta=\lceil(k+1)\alpha\rceil-(k+1)\alpha>0$ beitragen. Jeder Summand gehört höchstens $k+1$ Fenstern an. Aus der endlichen Gesamtkorrektur [Runde 23](COLLATZ_WACHSTUM_UND_MINIMA_RUNDE_23.md) folgt für die Zahl dieser Ereignisse die Schranke $(k+1)R_\infty/\eta$. Ein Vorzeichenwechsel in Gegenrichtung ist wegen der positiven Korrektur ausgeschlossen. Dies liefert keine gleichmäßige Kontrolle für wachsende Fensterlängen.
