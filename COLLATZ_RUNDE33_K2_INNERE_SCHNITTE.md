# K2 · Ein echter innerer Schnitt

**Stufe 2.** Bei allen vier vorab festgelegten Ankern des [200er-Worts](matrix32.py) gibt es getrennte exakte Einzelwege und eine gemeinsame Belegung mit getrennten Fehlern. Die Identifikation der Fehler zerstört die Erfüllbarkeit. Die wichtigsten Rechnungen sind in [Inner.lean](formal/lean/CollatzFormal/Inner.lean) geprüft. [Alle Domänen und Zeugen](research/round33/witnesses.json) lassen sich mit [pruefe_runde33.py](pruefe_runde33.py) reproduzieren.

## Elimination

Für zwei aufeinanderfolgende echte Abschnitte $0\le u<v<w<k$ seien $D_i=2^{s_i}$ und $A_i=3^{l_i}$ bei Budget $s_i$ und Länge $l_i$. Für eine Komponente C ist b bzw. c die Summe der lokalen Gewichte $3^{l_i-1-j}2^{S^{lok}_j}$ an ihren Stellen, $p_i$ dieselbe Summe über alle Stellen. Übrige Fehler seien null. Das folgt durch Einsetzen der Rekursion, siehe [Offsetrechnung](COLLATZ_RUNDE33_PLUS_EINS_GITTER.md). Bei
$$D_1y=A_1x+p_1+be,\quad D_2z=A_2y+p_2+ce$$
ergibt c mal erste minus b mal zweite Gleichung
$$K y=c(A_1x+p_1)+b(D_2z-p_2),\qquad K=cD_1+bA_2.$$
Für $b,c>0$ ist K positiv und die Gleichung bei gegebenen Zuständen hinreichend für einen gemeinsamen rationalen Fehler. Für ganzzahliges e ist zusätzlich $b\mid D_1y-A_1x-p_1$ nötig und hinreichend. Für $e\in d\mathbb Z$ entsprechend bd. Bei nur einem verschwindenden Gewicht entscheidet die fehlerfreie Zeile und die andere bestimmt e. Bei zwei Nullgewichten beide Originalzeilen behalten.

Für $m>1,\ x\equiv r,z\equiv t\bmod m$ ersetze x und z auf der rechten Seite durch r und t. Nennt man das Resultat R, muss $g=\gcd(K,m)$ den Wert R teilen. Andernfalls Widerspruch. Sonst liefert Division durch g mit Inversion eine Klasse modulo $m/g$ (eins bedeutet keine Einschränkung). Mit $y\equiv h\bmod n$ muss die Differenz der Vertreter durch $\gcd(n,m/g)$ teilbar sein. Im Erfolgsfall schneidet man die resultierende Klasse $s\bmod l$ mit dem Intervall über $s+l\lceil(L-s)/l\rceil\le U$. Äußere Klassen können mehr Werte enthalten als tatsächlich erreichbar sind. Die umgekehrte Existenz folgt daraus nicht. Lean elimCut und residue benötigen keine Inversion.

## Die unabhängige Hülle B

Bei einem minimalen Start $N>1$ liefert jeder Faktor $(3+1/x_i)/2^{a_i}$ die Grenzen
$$NT_i\le x_i\le NT_i(1+1/(3N))^i.$$
Innere Zustände liegen außerdem mindestens bei $N+2$. Das benötigt weder den exakten Anfangswert der rationalen Schließung noch einen Suffixwert. Die obere und untere Grenze beziehen sich auf dieselbe Lauflänge. In den folgenden Fenstern erzwingen die Intervalle bereits $x<y<z$. Die Eingangsklasse aus Tiefe a lautet $x_{\rm neu}\equiv(-1)^a\bmod3$. Zwei vorausgehende Einsen geben $4x=9x_{i-2}+5$, also $x\equiv8\bmod9$. Für Ausgangstiefe a wird $3x+1\equiv2^a\bmod2^{a+1}$ gefordert. Diese Restvorgaben sind notwendige Projektionen echter Schritte, auch wenn die Relaxation deren Fehler noch variieren lässt.

Bei $N=4991$ und $u=40$ gilt $S_{40}=62$, $a_{38},\ldots,a_{42}=1,1,1,1,2$. Für die beiden Schritte $40,41$ ist Gleichheit der Fehler die Sehnengleichung $2(z-y)=3(y-x)$ der Verschiebung eins. Sie ist bereits aus dem früheren Transport bekannt. Die neue Trennung betrifft die gemeinsame Projektion mit Zustandshüllen.

| Variable | B ganzzahlig | Klassen | zulässige Werte |
|---|---|---|---|
| x | 13158…13192 | 3 mod 4 und 8 mod 9 | 13175 |
| y | 19737…19790 | 3 mod 4 und 2 mod 3 | 19739, 19751, 19763, 19775, 19787 |
| z | 29605…29687 | 1 mod 8 und 2 mod 3 | 29609, 29633, 29657, 29681 |

Links ist $(13175,19763)$ exakt, rechts etwa $(19739,29609)$. In M2s funktioniert $(13175,19763,29657)$ mit Fehlern 0 und 24. Beide Fehler sind Vielfache von 12, wie die lokalen Bewertungen und Eingangsreste verlangen. Ein gemeinsamer Fehler erfordert $5y=3x+2z$, folglich $z\equiv x\bmod5$. Alle vier z verfehlen die Nullklasse. Mit ganzzahligen Zuständen scheitern **selbst reelle Fehler**. Bei freiem rationalem y und den äußeren x=13175, z=29633 ergibt sich dagegen $y=98791/5$ durch die Formel (Zähler siehe Rechenkontrolle unten). Die y-Klassen sind dann aufgehoben. Ganz ohne Gitter kann man auch beide Fehler null setzen, etwa mit z=29645 und y=19763.

Die Herkunft der verbotenen Restklasse ist sichtbar. Die Ausgangstiefe 2 bei z verbietet 29645. Ein anderer x-Wert wird durch die Kombination von Hülle und Dreiervergangenheit ausgeschlossen. Der Beweis enthält weder einen Rückkehrschritt noch ein überdeckendes System von Fenstern. Schon die exakte gemeinsame Verdoppelungsfolge wäre stärker. Das vorherige Anfangsverfahren widerspricht N bereits bei Index 6.

## Wiederholung und Grenzen

| N | u | exakter linker Zeuge | exakter rechter Zeuge | getrennte Fehler, gemeinsame Zustandsbelegungen |
|---:|---:|---|---|---:|
|1919|20|(6239,9359)|(9371,14057)|8|
|2687|20|(8735,13103)|(13115,19673)|12|
|4223|30|(12367,18551)|(18563,27845)|8|
|4991|40|(13175,19763)|(19739,29609)|20|

Bei den ersten drei Zeilen genügt überall ein Eingangsschritt, beim letzten nur an x zwei. Alle vier benutzen dieselbe Hüllenregel B, keine Schnittwahl wird auf einen anderen Anker übertragen. Das ist eine vollständige Überdeckung **dieser endlichen Ankerliste**, keine unabhängige Herleitung ihrer Vollständigkeit. Im Profil A gibt es zusätzlich bei 4991 und u=140 zwei Zweien. $X=\{9281,9305\}$, $Y=\{6961,6985\}$, $Z=\{5227,5239\}$. Exakt sind die Paare (9281,6961) und (6985,5239). $7y=3x+4z$ scheitert an disjunkten Endresten modulo 7. A benutzt die Rückkehrhülle, B kommt ohne sie aus.

## Unendliche Ankerklasse

Die Vorwärtsrechnung bei 40 gilt auch mit $N=4991+2^{67}t,\ t\ge0$ ganz. Für $j=40,41,42$ verschieben sich die Grenzen um die ganzen Zahlen $b_j=3^j2^{67-S_j}t$. Nach Abzug von $b_j$ bleibt die untere Grenze gleich. Die obere liegt zwischen $T_j(4991+j/3)$ und $4991T_j(1+1/(3\cdot4991))^j$ durch die Binomialformel. Beide haben jeweils denselben Boden (13192,19790,29687). Alle verwendeten Klassen sind invariant. Wegen $2b_{j+1}=3b_j$ bleiben auch die getrennten Fehler der Zeugen erhalten. translateConflict prüft den linearen Teil. Der Nachweis braucht vom Wort lediglich das Präfixbudget und die fünf Tiefen. Das alte Präfix scheitert bei gleicher Anfangsfolge weiterhin. Die Klasse betrifft Paare aus Wort und Anker, keinen Ausschluss aller Anker eines Worts. Für eine ganze Wortfamilie siehe [Überdeckung](COLLATZ_RUNDE33_UEBERDECKUNG.md).

## Kontrollrechnung

$3\cdot13175+2\cdot29633=98791$, also ist der rationale Schnitt $98791/5$ und der gemeinsame Fehler $-48/5$. Die Minimalitätszeugen und der unabhängige Startteiler-Versuch stehen im [Synergiebericht](COLLATZ_RUNDE33_SYNERGIEN.md).
