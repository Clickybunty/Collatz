# Die Kapazität eines Präfixes

Setze $\alpha=\log_2 3$, $h_i=\lfloor i\alpha\rfloor$, $e_i=2^{h_i}/3^i$, $r_i=2^{A_i}/3^i$. Der Buchstabe α bezeichnet hier die Steigung der Exponentenfolge. **A** · Aus der Rekursion folgt

$$c_j=B_j/3^j=\frac13\sum_{i<j}r_i,\qquad c=c_\ell\le C_\ell=\frac13\sum_{i<\ell}e_i.$$

Vor ℓ ist $A_i\le h_i$, am Schnitt ist $A_\ell\ge h_\ell+1$. Die Rechnung verwendet die Bitlänge von $3^i$ und braucht keine gerundeten Logarithmen. Für positive Tiefen gilt auch **B**

$$1-(2/3)^\ell\le c\le C_\ell.$$

Links genügen $A_i\ge i$ und die geometrische Summe. Beide Grenzen sind exakt für freie Schnittwörter. Wähle alle früheren Tiefen eins oder alle früheren Summen $h_i$, dann $A_\ell=h_\ell+1$ oder größer. Die oberen Differenzen sind eins oder zwei, die letzte bei minimalem Schnitt zwei oder drei. Auch ℓ=1 ergibt beidseitig 1/3.

**B · Erreichbarkeit.** Jede endliche Extremalfolge realisiert die binäre Startklasse aus [L1](COLLATZ_RUNDE41_KOEFFIZIENTENSCHNITT.md). Chinesische Reste erlauben beliebig große dreierfreie Starts. Bei ℓ>1 ist die erste Tiefe eins. Alle echten Präfixwerte sind größer als N, Kollisionen kosten nur endlich viele Ausnahmen. Für genügend großes N fällt der Endwert wegen $D_\ell>0$. Diese Konstruktion bietet beliebig lange echte Präfixe und garantiert keine Rückkehr. [Injektivität bei Nichtabstieg](COLLATZ_RUNDE41_KOMPENSATION.md) verbietet sogar das exakte obere Extremum für die fraglichen Zyklen.

## Endlicher Fehlerterm und Mittelwert B

Für teilerfremde p,q mit $|\alpha-p/q|<1/q^2$ liegen in jedem q-Block die Phasen auf dem Kreis um weniger als $1/q$ von einem verschobenen q-Gitter entfernt. Vergrößern und Verkleinern eines Kreisintervalls an beiden Enden um $1/q$ begrenzt den Zählfehler durch 3 einschließlich Gitterrundung. Bei leerer Verkleinerung oder voller Erweiterung gilt dieselbe einseitige Schranke. Integration der Niveauintervalle von $2^{-t}$ über die Wertespanne 1/2 gibt einen Summenfehler höchstens 3/2. Für $\ell=nq+t$, $0\le t<q$, folgt

$$\left|C_\ell-\ell/(6\ln2)\right|\le n/2+t/6.$$

Der Rest kann rekursiv mit kleineren Nennern aufgeteilt werden. Die [Kontrollen](controls41.py) belegen für q=12,53,306,665,15601 die Voraussetzung durch $2q|3^q-2^p|<\min(3^q,2^p)$ und $\ln2>1/2$ (Kürzbarkeit würde die rationale Approximation nur verbessern). Die zugehörigen p sind 19,84,485,1054,24727. Einseitigkeit für d separat per Potenzvergleich prüfen.

Solche Nenner wachsen unbegrenzt. Unter q₀+1 Vielfachen von α liegen zwei im selben von q₀ gleich langen Fächern, also $|q\alpha-p|<1/q₀$ mit $q\le q₀$. Kürzen und Irrationalität liefern unbeschränkte Nenner, ebenso die Kettenbruchkonvergenten. Erst ℓ und dann q wachsen lassen ergibt Gleichverteilung und $C_\ell/\ell\to 1/(6\ln2)\approx0{,}24044917$. Der Grenzwert betrifft die Hülle. Eine einzelne endliche Bahn ist über die rationale Summe oder die bewiesene Fehlergrenze zu prüfen.
