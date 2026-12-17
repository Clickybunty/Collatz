# V6 · Welcher Zuschlag ist erzwungen?

Für festes positives ungerades c gilt $2^ay=3x+c$. Bei c=1 entsteht der Faktor vier am Ausgang nur für x=1. Bei c=N ist N ein Fixpunkt der beschleunigten Abbildung. Für andere x ist die Differenz zur Vierfachreferenz $x-N$. Bei der **variablen** Regel c(x)=x ist jeder ungerade Zustand ein Fixpunkt mit Tiefe zwei. Die Darstellung durch einen einzigen gemeinsamen Zuschlag über ein beliebiges Wort gilt dann nicht.

## Skalierung und Vergleich entlang eines festen Wortes

Für ungerades t bleibt die Bewertung beim Übergang $(x,c)\mapsto(tx,tc)$ erhalten. Nach Division durch c folgt eine rationale klassische Bahn mit ungeradem Nenner. Für einen Abschnitt der Länge l mit Summe s und Plus-eins-Offset P gilt
$$2^s y=3^l x+cP,\qquad
2^s(y-y')=3^l(x-x')+(c-c')P.$$
Die erste Gleichung folgt induktiv mit $P_0=0,P_{j+1}=3P_j+2^{S_j}$. Die zweite subtrahiert zwei solche Gleichungen. Bei gleichem Start N hat c=N gegenüber c=1 den positiven Abstand $(N-1)P/2^s$. Das vergleicht dasselbe **vorgegebene** Wort. Die beiden natürlichen Bewertungsfolgen müssen ihm keineswegs gemeinsam folgen. Beim konstanten Fixpunktwort ist die Tiefe immer zwei. Bei einer tatsächlichen klassischen Rückkehr greift wieder die vollständige Endbedingung. [Lean](formal/lean/CollatzFormal/Capacity.lean) prüft scaleStep, cDifference und shiftOperator mit ausdrücklich vorgegebenen Abschnittsgleichungen.

Für den geschlossenen Fall mit $G=2^A-3^k>0$ gilt $GN=cP$. Mit $g=\gcd(G,P)$ sind $N=tP/g$ und $c=tG/g$ notwendig. Die Klassifikation nach Nenner ist damit wieder die bekannte G03-Rechnung. Für den eingeschränkten Zyklenvergleich siehe [Rational.lean](formal/lean/CollatzFormal/Rational.lean) und [ModelCheck.lean](formal/lean/CollatzFormal/ModelCheck.lean). Die arithmetisch primitive Wahl t=1 garantiert keine minimale Wortperiode.

## Gerichtete Klassen und Beispiele

Weil 2 zu c teilerfremd ist, gilt $\gcd(y,c)=\gcd(3x,c)$. Auf einem Umlauf ist die Folge dieser Teiler konstant, also gehören alle Dreierpotenzen aus c in den gemeinsamen Teiler. Nach vollständiger Kürzung ist c dreierfrei. Modulo $3^m$ gilt über m Schritte $y\equiv cP\,2^{-s}$. Für positives m ist P modulo 3 gleich der letzten Zweierpotenz im Offset und damit eine Einheit. Ein unabhängig bekannter Endrest bestimmt c eindeutig modulo $3^m$. Umgekehrt liefert der vorgegebene Anfang modulo $2^s$ die Klasse $c\equiv-3^lxP^{-1}$, da P ungerade ist. Exakte Bewertung des letzten Quotienten schärft dies modulo $2^{s+1}$ zu $c\equiv(2^s-3^lx)P^{-1}$. Das sind gerichtete Teilwegtests für c=1. Eine Klasse, die aus dem ganz rekonstruierten Fixpunkt stammt, wäre keine unabhängige Eingabe.

Beispielsweise erzwingen $x=3\bmod8$, $y=7\bmod8$ und $2y=3x+c$ den Rest 5 modulo 8, also $c\ge5$. Dies ist localFive. Bei 19,31,49 gelten für c=5 die Rohwerte 62,98,152. Für c=7 schließen 5 und 11 durch 22 und 40. Beide Beispiele sind nach Division rationale klassische Schleifen. Sie zeigen, dass Teilerfremdheit, Dreierfreiheit und positive lokale Verluste allein die Nennerfrage nicht entscheiden. Im zweiten Beispiel ist $x-c$ am Minimum negativ, während $x-1$ positiv bleibt. Das erste Beispiel hat sogar durchweg $x-c>0$.

Im Fehlermodell entspricht ein konstantes c dem Strahl $e_i=c-1$. Die V7-Vorzeichentrennung entfernt diesen Strahl **auf denselben Listen**. Für freie c müssen die Eingangsklassen, die Ausgangsbewertungen und B mit $1+c/(3N)$ neu hergeleitet werden. Auf einer Familie mit unabhängigen Klassen, die den Rest eins nicht zulassen, scheitert c=1 lokal. Eine Begründung solcher Klassen für jedes hypothetische klassische Wort fehlt.
