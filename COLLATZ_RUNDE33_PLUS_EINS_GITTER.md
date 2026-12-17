# Die additive Eins · Eine echte lokale Trennung am Schnitt 77

**Stufe 2.** Die Positivität jeder relativen Zunahme kann in einem gelockerten Modell den letzten Unterschied machen. In der exakten Rekursion wird sie automatisch erfüllt. Eine allgemeine Verhinderung des Ausgleichs ist daraus nicht abzuleiten.

## Gemeinsame Gewichte

Sei $x_0=N>0$, $A_i=3^iN/2^{S_i}$ und $t_i=x_i/A_i-1$. Dann
$$t_{i+1}-t_i=\frac{2^{S_i}}{3^{i+1}N}(1+E_i).$$
Durch Addition über $[u,v)$ und Multiplikation mit $3^vN/2^{S_u}$ entstehen die Abschnittsgewichte
$$w_{uv,j}=3^{v-1-j}2^{S_j-S_u},\quad
2^{S_v-S_u}x_v-3^{v-u}x_u=\sum_{u\le j<v}w_{uv,j}(1+E_j).$$
Die Summe ohne Fehler ist der Offset p. Die Steigung und die Fehlergewichte sind fest. Bei komponentenweise konstantem Fehler tritt die Summe der entsprechenden Gewichte vor ihn. Für $L_i\le x_i\le U_i$ liegt die gewichtete Fehlersumme zwischen $2^{S_v-S_u}L_v-3^{v-u}U_u-p$ und $2^{S_v-S_u}U_v-3^{v-u}L_u-p$. Nur beim ganzen Umlauf und Fehler null entsteht G02 und nach Existenzquantifizierung G03.

Exakt ist jeder Zuwachs positiv (R32.relativeStrict). In der Relaxation entspricht die strikte Monotonie genau $1+E_i>0$, bei ganzzahligem E also $E_i\ge0$. Dies ist eine zusätzliche notwendige Ungleichung für die Suche nach echten Schritten. Negative Fehler dürfen im weiteren Vergleichsmodell vorkommen.

## Die Rechnung

Verwende nur die B-Hülle aus [K2](COLLATZ_RUNDE33_K2_INNERE_SCHNITTE.md), N=4991, $S_{77}=122$, die Tiefen an 76 bis 79 sind 3,1,1,1. Die drei Eingänge kommen von ungeraden Tiefen und haben Rest 2 modulo 3. Ausgangstiefe 1 erfordert Rest 3 modulo 4, insgesamt also 11 modulo 12. Es folgt

| Stelle | äußere Grenzen | Schnitt mit dem Gitter |
|---|---|---|
|77|5139…5165|5147, 5159|
|78|7709…7748|7715, 7727, 7739|
|79|11563…11623|11567, 11579, 11591, 11603, 11615|

Links ist (5159,7739) exakt, rechts (7727,11591). Mit gemeinsamem y und getrennten Fehlern liefert (5147,7727,11591) die Fehler 12 und 0. Beide Zuwächse sind strikt positiv. Mit gemeinsamem Fehler verbleiben genau

| x | y | z | e |
|---:|---:|---:|---:|
|5147|7715|11567|−12|
|5159|7727|11579|−24|

Schreibe $x=5147+12s,\ y=7715+12t,\ z=11567+12u$. Die Transportgleichung wird $5t=3s+2u$ mit $0\le s\le1,\ 0\le t\le2,\ 0\le u\le4$. Für s=0 ist t gerade, t=2 würde u=5 verlangen. Für s=1 bleibt t=1 und u=1. Daher ist $e=-12+12(2t-3s)$ stets negativ. Dieses Argument gilt für alle verschobenen Boxen gleicher Form, deren Grundtripel die Transportgleichung erfüllt und deren Grundfehler höchstens −1 ist. Ohne Gitter funktioniert sogar (5147,7721,11582) mit gemeinsamen Nullfehlern. Ohne positive Zunahme bestehen beide Tabellenzeilen. Ohne Fehlergleichheit besteht der positive getrennte Zeuge. Ohne Zustandskopplung funktionieren die exakten Einzelwege. Diese Kontrollen zeigen die Synergie der drei Prüfungen. Die Identität des Fünferrestes allein würde hier nicht genügen, weil es passende Endpaare gibt.

[positiveJoin, positiveWitness, positiveGrid](formal/lean/CollatzFormal/Inner.lean) prüfen die vollständige Aufzählung im angegebenen Gitter, die arithmetischen Zeugen und den Ausschluss mit Positivität. Der [Prüfer](pruefe_runde33.py) berechnet die Eingabemengen aus dem Wort. Die Projektion setzt keine positive Fehlerbahn vor dem Fenster voraus. Die Vorwärtsgrenzen sind notwendige Außenbedingungen echter Bahnen.

**Rückkopplung.** Auch für $N=4991+2^{126}q$ mit ganzem $q\ge0$ verschieben sich die drei Domänen nur um $3^j2^{126-S_j}q$. An der letzten Stelle ist $S_{79}=124$, also sind alle Verschiebungen durch 12 teilbar. Wie bei Schnitt 40 stimmen die Böden von $T_j(4991+j/3)$ und $4991T_j(1+1/14973)^j$ an allen drei Stellen überein. Das Grundtripel und beide Einzelzeugen werden durch die homogene Verschiebung transportiert. Der Fehler bleibt derselbe. Diese unendliche Klasse ist bereits eine Teilklasse der Ankerprogression von Schnitt 40, wenn das ganze alte Präfix übereinstimmt. Für andere Präfixe genügen Budget und vier lokale Tiefen von Schnitt 77. Eine unabhängige Trennung gegenüber exakter Anfangsprüfung liegt nicht vor.

## Normierung und Teiler

Bei $r_i=x_i/N$ haben ungerade Zustände Abstand mindestens $2/N$, im obigen lokalen Gitter sogar $12/N$. Der reduzierte Nenner ist $N/\gcd(x_i,N)$. Verschiedene Nenner ändern das gemeinsame Gitter nicht. Für jede Primzahlpotenz $p^d\mid N$ bestimmt $2^{S_i}x_i\equiv P_i\bmod p^d$ die gerichtete Klasse. Es gilt $\min(d,v_p(x_i))=\min(d,v_p(P_i))$, da p ungerade ist. Gleichzeitig gewonnene Potenzen verbinden sich per CRT, überlappende Module durch Verträglichkeit modulo ggT. Eine Differenz beider Endreste liefert eine gerichtete Sehnenbedingung. Die Klasse der Bewertungen allein ist schwächer, wie der [Schnitt 134](COLLATZ_RUNDE33_SYNERGIEN.md) zeigt. Die Normierung ist eine umkehrbare Koordinatenänderung. Erst die gemeinsam beibehaltenen Gitterinformationen trennen die Relaxationen. Bei 19,31,49 im skalierten Modell ist der additive Beitrag 5 und die richtige Vorzeichenbedingung $5+E_i>0$. Die Gegenbeispiele 31 und 671 zum dauerhaften Verlust bleiben gültig.
