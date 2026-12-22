# Collatz – Bedingungskatalog für zusätzliche positive Zyklen

[Runde 49](COLLATZ_RUNDE49_ABSCHLUSS.md) · [Graph](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_49.md) · [Prüfung](COLLATZ_RUNDE49_LEAN_PRUEFUNG.md)  
R49. Für N ab vier Millionen gilt die [Intervallschranke](COLLATZ_RUNDE49_GEOMETRISCHE_VERFEINERUNG.md). [Rangpreis](COLLATZ_RUNDE49_KONTINUIERLICHE_OPTIMIERUNG.md) und [Sieb](COLLATZ_RUNDE49_POSITIVES_R.md) haben einen eigenständigen Beweisstatus.

## Nachtrag 48

Notation und Normalisierung wie in [P1](COLLATZ_RUNDE48_GEMEINSAME_BELEGUNG.md), g Hochlaufanfänge. Die Einträge ergänzen den historischen Katalog ohne Neunummerierung.

|ID|Aussage und Geltung|Nachweis|
|---|---|---|
|R48.1|Auf vollständigen Niedriglisten mit Fensterlänge b≤k gilt br≥Σdₛ.|[P2, Lean](COLLATZ_RUNDE48_BELEGUNGSDEFIZIT.md)|
|R48.2|Gleicher Nachfolger bei x<y verlangt y≥4x+1. Offene Wege im 21/20-Startband mit Boden N≥4000000 sind bis 20 injektiv.|[P3](COLLATZ_RUNDE48_INJEKTIVITAET.md), [P4 mit endlicher Prüfung](COLLATZ_RUNDE48_MEHRSTUFIGE_NACHFOLGER.md)|
|R48.3|Bei überlappenden offenen Masken teilt das gemeinsame Gitter den Kantendefekt.|[P7, Lean](COLLATZ_RUNDE48_KANTENDEFEKTE.md)|
|R48.4|u≤27g+29r und u≤15g+17r+12c. Zwölf Einsen ab N≥4000000 erzwingen r≥1.|[P15](COLLATZ_RUNDE48_ERZWUNGENE_ERWEITERUNG.md), [P9](COLLATZ_RUNDE48_PHASENVERSCHIEBUNG.md)|
|R48.5|Bei N≥4000000 höchstens 33 Werte in [2.9N,3N) pro 665er-Fenster. Daraus verschärfter Q-Preis.|[P14 mit formalem Kern](COLLATZ_RUNDE48_KOMPENSATIONSVERLUST.md)|
|R48.6|Schwellenpreis der Wortvielfalt bei bewiesenen Kapazitäten.|[P12](COLLATZ_RUNDE48_MUSTERVIELFALT.md)|

## Nachtrag 47

Für primitive positive Zusatzperioden am Minimum gemäß [Definitionen](COLLATZ_RUNDE47_ZERLEGUNG.md) gelten folgende notwendige Bedingungen.

* R47.1 · E=c+r und 46k≤665v≤47k. Die Phasenschwelle N≥4000000 folgt aus ThirtyFive47.
* R47.2 · k≤(b+1)(u+1)+⌊(N−1)/(2·3^b)⌋ für jedes natürliche b. [Endrang](COLLATZ_RUNDE47_FENSTERZAEHLUNG.md)
* R47.3 · J≥c−⌊r/3⌋ aus der Anschlussrechnung. Bei r=0 gilt J=E=c.
* R47.4 · max(u/4+19r/84,5u/16,U_b/3−1/12)<480k/665−3NK für b≥1. [Beweis](COLLATZ_RUNDE47_KOMPENSATIONSKAPAZITAET.md)
* R47.5 · 4625740E>20863k und E≥35 in Lean. Mit externer Kleinbereichsprüfung und Ausschluss des Einzelpaars k≥79335 und E≥358. [Abhängigkeiten](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_47.md)

## Nachtrag 46

Für K3, bei K4 relativ zum tatsächlichen Minimum N. Alle Zählungen betreffen die ungerade Periode. [Nachweise](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_46.md)

|ID|Bedingung|Reichweite|
|---|---|---|
|46.1|20x≤21N impliziert x mod 12288 in Z|452 Reste, Papier und Rechenprüfung|
|46.2|p,q≥0 und L=8d−5S≥1|Lean cone und price|
|46.3|E=8k−5A−m>0|Lean cycleBudget|
|46.4|Höchstens 21 elementare Abstände am Stück|Lean no22 für Segmentdaten|
|46.5|a≤7p+10q+1≤10(E+1)+1|Lean depth mit lokaler Budgetprämisse|
|46.6|665m≤47k und E≥35|Papier mit exakten Zertifikaten|
|46.7|E≥141|zusätzlich endlicher Befund Runde 41|
|46.8|Quantitativer Rand bei Injektion und Mindesthöhe|Papier, auch für offene Mengen|

Die F7–F9-Siebe betreffen K1/K2. Ein kleinerer externer Vorgänger allein sperrt K3 nicht.

## Stand nach Runde 43

[Zehn neue Einträge](research/round43/catalog.json) erfassen Induktion, elementare Regeln, Dreierfreiheit, Kandidatenmengen und die Grenzen adaptiver Suchfenster. Insgesamt 395 Datensätze mit 393 verschiedenen Kennungen einschließlich der historischen Doppelbelegung G02 und G03. Die Gruppen umfassen A 110, B 163, C 13, D 85 und E 24. [Abhängigkeiten](COLLATZ_RUNDE43_ABHAENGIGKEITSGRAPH.md) und [Beweisarten](COLLATZ_RUNDE43_LEAN_PRUEFUNG.md) sind getrennt ausgewiesen.

## Stand nach Runde 42

[29 neue Datensätze](research/round42/catalog.json) zu inversen Wegen, Einmündungssperre, Bildbelegung, Fensterzählung und Synthese. Insgesamt 385 Datensätze mit 383 verschiedenen Kennungen. G02 und G03 sind im historischen Bestand jeweils doppelt vergeben. Die primären Kataloggruppen umfassen A 106, B 160, C 13, D 83 und E 23. Diese Gruppierung ist von der wissenschaftlichen Beweisklassifikation zu unterscheiden.

[Abhängigkeiten](COLLATZ_RUNDE42_ABHAENGIGKEITSGRAPH.md) · [Audit](COLLATZ_RUNDE42_LEAN_PRUEFUNG.md)

## Stand nach Runde 41

[24 Ergänzungen](research/round41/catalog.json) mit allen 39 neuen Lean-Sätzen. Insgesamt 356 Datensätze, 354 verschiedene Kennungen wegen G02 und G03 in legacy und core. Historische Primärklassen A 103, B 145, C 11, D 77, E 20. Die wissenschaftliche Bewertung steht im [Abschluss](COLLATZ_RUNDE41_ABSCHLUSS.md). [Graph](COLLATZ_RUNDE41_ABHAENGIGKEITSGRAPH.md) · [Verknüpfungen](COLLATZ_RUNDE41_RUECKKOPPLUNGEN.md).

## Stand nach Runde 40

[20 Ergänzungen](research/round40/catalog.json) ordnen alle 28 integrierten und 16 neuen Lean-Sätze zu. 332 Datensätze, 330 verschiedene Kennungen ohne Herkunft. Historische Primärklassen A 101, B 132, C 10, D 71, E 18. Die wissenschaftlichen Klassen A bis G im [Abschluss](COLLATZ_RUNDE40_ABSCHLUSS.md) werden separat geführt. [Widerspruchsmatrix](COLLATZ_RUNDE40_WIDERSPRUCHSMATRIX.md) · [Synergien](COLLATZ_RUNDE40_SYNERGIEN.md) · [Abhängigkeitsgraph](COLLATZ_RUNDE40_ABHAENGIGKEITSGRAPH.md).

## Stand nach Runde 39

[22 Ergänzungen](research/round39/catalog.json) mit Zuordnung aller 61 neuen versionierten Lean-Sätze. Insgesamt 312 Datensätze mit A 100, B 122, C 10, D 64, E 16 nach der historischen Primärklassifikation. Die Kennungen G02 und G03 benötigen die Herkunft legacy oder core. Es gibt 310 verschiedene Kennungen ohne Herkunft. Die Buchstaben der wissenschaftlichen Ergebnisbewertung A bis G sind ein eigenes Schema. [Gesamtaudit](COLLATZ_RUNDE39_GESAMTAUDIT.md) · [Aktualisierter Abhängigkeitsgraph](COLLATZ_RUNDE39_ABHAENGIGKEITSGRAPH.md).

## Stand nach Runde 37

Die [24 Ergänzungen](research/round37/catalog.json) enthalten eine universell notwendige Bedingung, 16 bedingte Aussagen, zwei Modellvergleiche, zwei Identitäten und drei widerlegte oder offene Aussagen. Gesamtbestand 290 mit A 95, B 111, C 8, D 62 und E 14. Alle 33 neuen Lean-Theoreme sind zugeordnet. Die neue Einzelwortwiderlegung betrifft das freie Produktintervall. Die [Überdeckung H](COLLATZ_RUNDE37_HYPOTHESE_H.md) bleibt allgemein offen.

## Stand nach Runde 36

Die [24 Ergänzungen](research/round36/catalog.json) enthalten 3 universell notwendige Bedingungen, 15 bedingte Aussagen, 2 Modellvergleiche, 2 Definitionen bzw. Identitäten und 2 offene oder widerlegte Aussagen. Zusammen mit 242 früheren Einträgen sind es 266 Datensätze, davon A 94, B 95, C 6, D 60 und E 11. Die 18 neuen benannten Lean-Sätze sind direkt zugeordnet. Die Einträge erfassen unterschiedliche Aussagefassungen. Ihre Anzahl misst keine logische Unabhängigkeit. [Formale Reichweite](COLLATZ_RUNDE36_LEAN_PRUEFUNG.md) und [wissenschaftliche Ergebnisse](COLLATZ_RUNDE36_ABSCHLUSS.md).

## Stand nach Runde 35

[219 bisherige Einträge](COLLATZ_RUNDE34_BEDINGUNGSKATALOG.md) und [23 Ergänzungen mit Lean-Zuordnung](research/round35/catalog.json) ergeben 242 Datensätze. Nach Primärklasse sind das 91 universell notwendige Bedingungen (A), 80 bedingte Sätze und Verfahren (B), vier Modellvergleiche (C), 58 Definitionen, Identitäten und Äquivalenzen (D) sowie neun widerlegte oder offene Aussagen (E). Die neuen Einträge verteilen sich auf 5, 9, 2, 5 und 2. Die folgenden älteren Abschnitte behalten ihren historischen Umfang. [Audit](COLLATZ_RUNDE35_AUDIT.md).

[Abhängigkeitsgraph](COLLATZ_ABHAENGIGKEITSGRAPH.md) · [Vertiefungen und Gegenprüfung](COLLATZ_NEUE_HYPOTHETISCHE_BEDINGUNGEN.md) · [Übergabe](UEBERGABE_AN_CHATGPT_BEDINGUNGSFORSCHUNG.md)

## Leseschlüssel und Modell

Die Arbeitsannahme Z ist eine primitive Periode aus $k>1$ verschiedenen positiven ungeraden ganzen Zuständen unter der ursprünglichen beschleunigten Abbildung. Indizes laufen zyklisch. $N=x_0$ ist das Minimum, $M$ das Maximum der **ungeraden** Zustände. Die gewöhnliche Periode enthält zusätzlich die geraden Zwischenwerte. Ihre Schrittzahl ist $k+A$. Alle Herleitungen sind theoretisch und setzen keine Rechengrenze voraus.

In jeder Tabellenzeile stehen links ID, Geltungsbereich und logische Art. **Z** bedeutet die Arbeitsannahme, **W** ein formales Wort positiver Exponenten, **P** ein echter Abschnitt, **R** eine rationale Fixpunktschleife zur algebraischen Prüfung, **F** eine gedachte Familie verschiedener Zyklen. **I** ist eine Identität, **N** eine notwendige Bedingung, **H** eine hinreichende Bedingung für die jeweils ausdrücklich benannte Aussage, **Ä** eine Äquivalenz und **V** eine zu prüfende Vermutung. Status für alle Zeilen in A bis J mit Beweis ist **BEWIESEN**, soweit nicht ausdrücklich **OFFEN** oder **WIDERLEGT** eingetragen. Status bezieht sich bei Z auf die Implikation aus der Annahme.

In der Spalte zur Eigenständigkeit bedeutet „Form“ eine Umformulierung, „Folge“ eine hergeleitete Einschränkung und „Kriterium“ eine Entscheidung im angegebenen Teilproblem. Diese Bezeichnungen beanspruchen keine logische Unabhängigkeit von sämtlichen übrigen Zeilen. Die letzte Spalte benennt den Forschungsbedarf. Verweise auf V1 bis V8 führen zu den nummerierten Beweisen in den [Vertiefungen](COLLATZ_NEUE_HYPOTHETISCHE_BEDINGUNGEN.md).

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| 00 · W · I | $S_j=\sum_{i<j}a_i$, $S_0=0$, $A=S_k$, $D=2^A-3^k$, $B_0=0$, $B_{j+1}=3B_j+2^{S_j}$ | Definitionen. $B=B_k=\sum_{i<k}3^{k-1-i}2^{S_i}$ durch Iteration. | Basis für alle Wortdaten | Welche Daten genügen ohne vollständiges Wort? |
| 01 · P · Ä | $2^{a_i}x_{i+1}=3x_i+1$ mit positivem ungeradem Nachfolger genau bei $a_i=v_2(3x_i+1)$ | Eindeutige Abspaltung der Zweierpotenz | Kriterium für einen Block, keine Wahl am festen Zustand | Rückwärtige Mehrdeutigkeit siehe C04 |
| 02 · P · I | $2^{S_j}x_j=3^jx_0+B_j$ | 00, 01. Multiplikation der Blockgleichung mit $2^{S_i}$ und Induktion | Form, liefert alle Präfixtests | Welche Präfixe sind eng? |
| 03 · W · Ä | Vorgegebenes Wort ab ungeradem $n$ echt genau bei $3^kn+B\equiv2^A\bmod 2^{A+1}$ | 02 vorwärts. Rückwärts hat $Z_k=3^kn+B$ Bewertung $A$. Aus $3Z_i=Z_{i+1}-2^{S_i}$ folgt $v_2(Z_i)=S_i$. | Kriterium, genau eine ungerade Startklasse, beliebig große offene Starts | Wo liegt sie im Minimumsintervall? |
| 04 · Z · N | $N>1$, alle $x_i$ verschieden, jeder hat genau einen internen Vorgänger und Nachfolger | Erster Rücklauf, Determinismus und $U(1)=1$ | Folge, interne Abbildung ist eine einzige zyklische Permutation | Welche Permutationen sind möglich? |

## A – Minimum

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| A01 · Z · N | $a_0=1$, $N\equiv3\bmod4$, $x_1=(3N+1)/2$ | 01, 04. Bereits $(3N+1)/4<N$ | Folge, erster Abstand $(N+1)/2$ | Wie lange hält der Anstieg an? |
| A02 · Z · N | $N\equiv7,11\bmod12$, also $N\ge7$ | A01, C01 und chinesischer Restsatz | Folge, gilt für jedes lokale Minimum | Welche Präfixe schärfen die Klassen? |
| A03 · Z · N | $a_1\le2$, $N\not\equiv3\bmod16$ | A01. Sonst $x_2\le(9N+5)/16<N$. Bei $N\equiv3\bmod16$ wäre $x_1\equiv5\bmod8$. | Folge aus zwei Schritten, auch wenn $x_2=N$ gefordert wäre | Höhere Zweierklassen über 03 |
| A04 · Z · N | Letzter ungerader Vorgänger $y=(2^bN-1)/3>N$, $b=a_{k-1}\ge2$, unmittelbar zuvor im gewöhnlichen Lauf $2N$ | 01, 04. Eine Halbierung ergäbe Anstieg. Der letzte Schritt in eine ungerade Zahl ist eine Halbierung. | Folge, Vorgängerklassen aus C04 | Wie bindet sich $b$ an den Anfang? |
| A05 · P · Ä | Striktes inneres Minimum genau bei $(2^{S_j}-3^j)N<B_j$ für $0<j<k$ | 02 durch Subtraktion. Ist der Koeffizient positiv, ergibt sich eine strikte obere Grenze. | Kriterium, mit 03 exakter offener Minimumstest | Wie viele Vertreter der Startklasse bleiben? |
| A06 · Z · N | Für jeden echten Suffix zum Minimum mit Länge $t$ und Summe $H$ gilt $2^H>3^t$ | 02 am Suffix. $2^HN=3^tx_{k-t}+B_{\rm suf}>3^tN$ | Folge für jede Suffixlänge | Zusammen mit B04 |
| A07 · Z · N | $v_2(N+1)=r+1$ bei genau $r$ anfänglichen Einsen. Enden $s$ Zweien am Minimum, gilt $3^s\mid N-1$. | D03 und D04 | Folge für die beiden Nachbarn desselben Minimums | Gemeinsame Klasse mit A05 |

## B – Maximum

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| B01 · Z · N | Vor $M$ liegt $p=(2M-1)/3$ mit Exponent 1. Nach $M$ liegt $y=(3M+1)/2^b$ mit $b\ge2$. | D01, strikte Extremalität | Folge, $M\equiv1\bmod4$ und $M\equiv2\bmod3$ | Wie eng sind beide Nachbarn? |
| B02 · Z · N | $M\equiv17,29\bmod36$ | B01, C01. $3\nmid p$ verbietet $2M\equiv1\bmod9$. Kombination mit $M\equiv1\bmod4$. | Folge, gilt an jedem lokalen Hochpunkt | Weitere Einschränkungen aus längerem Zulauf |
| B03 · Z · N | $2^bN\le3M+1$ für den Abstieg ab $M$. Für alle $i$ gilt $2^{a_i}\le(3M+1)/N$. | 01, $N\le x_{i+1}$ und $x_i\le M$ | Folge, $M/N\ge(2^{\max a_i}-1/N)/3$ | Große Exponenten ohne große Spitzen? |
| B04 · Z · N | Jedes echte Stück ab $M$ hat $2^H>3^t$. Jeder echte bei $M$ endende Abschnitt hat $2^H<(3+1/N)^t$. | 02 für den Ausgang. Für den Eingang $2^H=\frac{x_{\rm Start}}M\prod(3+1/x_i)$ und $x_{\rm Start}<M$. | Folge, beidseitige Schranken für Fenster | Fenster zwischen $N$ und $M$ koppeln |
| B05 · Z · N | Zwei Schritte vor $M$ steht ein Exponent höchstens 2 | B01. Bei $a\ge3$ wäre $M=(9x+3+2^a)/2^{a+1}\le(9M+3)/16+1/2<M$ für $M\ge7$. | Folge, schränkt die Art des Zulaufs ein | Gilt eine schärfere lokale Klassenfolge? |
| B06 · Z · I | Maximum der gewöhnlichen Periode ist $3M+1$, Minimum ist $N$. | 01. Gerade Blöcke beginnen bei $3x_i+1$ und fallen bis zum nächsten ungeraden Wert. | Form, vermeidet Verwechslung der beiden Maxima | Welche Summen gelten für alle Schritte? |
| B07 · Z · N | $M+1\le(3/2)^r(N+1)$ für insgesamt $r$ Anstiege. $M<2^W k2^A/(3D)$ bei der Phasenbreite $W$ aus E06. | D01, D03 entlang des Weges zu $M$, Abstiege verkleinern. Zweite Grenze in V1. | Zwei Folgen aus verschiedenen Abschätzungen | Welche ist in extremen Lagen stärker? |

## C – Zustandsmenge und Zeitordnung

Schreibe $y_1<\cdots<y_k$ für die sortierten ungeraden Werte. Sie sind von der zeitlichen Liste $x_i$ zu unterscheiden.

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| C01 · Z · N | $x_i\equiv1,5\bmod6$ und $x_{i+1}\equiv(-1)^{a_i}\bmod3$ | 01 modulo 3 und Ungeradheit | Folge, Zahl der $2\bmod3$-Zustände gleich Zahl ungerader Exponenten | Höhere Dreierklassen aus C04 |
| C02 · Z · N | $\gcd(x_i,x_{i+1})=1$, daher Gesamt-ggT 1 | Ein gemeinsamer Teiler teilt $2^{a_i}x_{i+1}-3x_i=1$ | Folge. Für Abstand $t$ gilt sogar $\gcd(x_i,x_{i+t})=\gcd(x_i,B_{\rm Teil})$ nach 02 und Ungeradheit | Welche mehrfachen Teiler sind zeitlich möglich? |
| C03 · Z · N | $y_{j+1}-y_j\ge2$, $y_{j+2}-y_j\ge6$ und $y_j\ge N+3(j-1)-1$ | C01. Zwei erlaubte Stellen je Sechsergruppe, dann Paarbildung | Folge, lineare Mindestspanne | Lokale Verdichtung siehe I01 |
| C04 · P · Ä | Ungerader Vorgänger von $x$ mit Exponent $a$ ist $(2^ax-1)/3$ genau wenn $2^ax\equiv1\bmod3$. Für einen Vorgänger ohne Faktor 3 muss zusätzlich $2^ax\not\equiv1\bmod9$ gelten. | 01 rückwärts. Der Quotient ist positiv ungerade. Für $3\nmid x$ bleiben zwei Klassen modulo 6, da 2 modulo 9 Ordnung 6 hat. | Kriterium für eine Kante, keine ganze Periode | Wie weit reicht Rückwärtsverträglichkeit? |
| C05 · Z · N | $u$ und $4u+1$ können für ungerades $u$ nicht beide vorkommen. Allgemeiner sind mehrere Urbilder desselben Nachfolgers ausgeschlossen. | $3(4u+1)+1=4(3u+1)$, dann 04. Alle weiteren Vorgänger desselben $x$ entstehen bei $a\mapsto a+2$ durch diese Vorschrift. | Folge, begrenzt die Dichte sortierter Werte | Wie viele solcher Familien überlappen ein Intervall? |
| C06 · Z · N | Bei gleichem Exponenten bleibt die Reihenfolge zweier Werte erhalten. Bei verschiedenen Exponenten entscheidet $(3x_i+1)2^{a_j}<(3x_j+1)2^{a_i}$ über $x_{i+1}<x_{j+1}$. | 01, Kreuzmultiplikation | Form, verbindet Ränge und Exponenten | Wie viele Rangwechsel sind nötig? |
| C07 · Z · N | Die Nachfolgerpermutation der Ränge ist ein $k$-Zyklus. Ihre Inversionszahl ist kongruent zu $k-1\bmod2$. | 04. Ein $k$-Zyklus ist Produkt von $k-1$ Transpositionen. | Folge, die Mengenabbildung allein könnte mehrere Zyklen tragen | Welche stärkeren Rangbedingungen gelten? |
| C08 · P · I | $x_{i+1}/x_i=(3+1/x_i)/2^{a_i}$. Über $t$ Schritte multiplizieren sich diese Faktoren. | 01, Kürzen | Form, liefert Extremaltests und G01 | Wie eng sind Teilprodukte? |

## D – Anstiege und Abstiege

Seien $r=\#\{i:a_i=1\}$, $d=k-r$, $E=\sum_i\max(a_i-2,0)$ und $s$ die Zahl maximaler zyklischer Anstiegsphasen.

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| D01 · P · Ä | Für $x>1$ gilt Anstieg genau bei $a=1$, Abstieg genau bei $a\ge2$. | 01, $x' -x=((3-2^a)x+1)/2^a$ | Kriterium, zugleich $x\equiv3$ bzw. $1\bmod4$ | Welche Vorzeichenfolgen schließen? |
| D02 · Z · N | $r,d\ge1$, $A=2k-r+E$, $r-E=2k-A>0$, $d+E=A-k$ | D01, geschlossene nichtkonstante Bahn, Zählen und G01 | Identität mit strikter Folge. Insbesondere $r\ge2k-A$, $d\le A-k$. | Wie groß kann $E$ relativ zu $r$ sein? |
| D03 · P · Ä | Genau $l$ anfängliche Anstiege vor dem nächsten Abstieg ab $x>1$ genau bei $v_2(x+1)=l+1$. Am Ende gilt $x'+1=(3/2)^l(x+1)$. | Ein Anstieg erfüllt $2(y+1)=3(x+1)$ und senkt die Bewertung um eins bis zum Wert 1. | Kriterium, $x\ge2^{l+1}-1$, $3^l\mid x'+1$ | Wie viele solche Starts passen nebeneinander? |
| D04 · P · N | Über $h$ Abstiege gilt $x'-1\le(3/4)^h(x-1)$. Gleichheit genau bei durchgehend $a=2$. | $2^a(y-1)=3(x-1)+4-2^a$. Bei Gleichheit $4^h(x'-1)=3^h(x-1)$. | Folge, $4^h\mid x-1$ und $3^h\mid x'-1$ im Gleichheitsfall | Welche Höhen erzwingen stärkere Abstiege? |
| D05 · Z · N | $1\le s\le\min(r,d)$, genau $s$ lokale Maxima und $s$ lokale Minima. Beide Phasentypen wechseln ab. | Zyklisches Gruppieren von D01. Jede Grenze wechselt das Vorzeichen. | Folge. Längste Phasen mindestens $r/s$ bzw. $d/s$. | Können sehr wenige Phasen ausreichen? |
| D06 · Z · N | $r\le s\log_{3/2}((M+1)/(N+1))$, $d\le s\log_{4/3}((M-1)/(N-1))$ | D03–D05 auf jede Phase, dann summieren | Folge, bindet Phasenzahl an beide Extrema | Asymptotik H03 |
| D07 · Z · N | $\max a_i=b\ge2$ erzwingt $d\ge\lceil(A-k)/(b-1)\rceil$ | D02, jeder Abstieg trägt höchstens $b-1$ zur Extrasumme bei | Folge, viele oder starke Abstiege | Zusammen mit B03 |

## E – Exponentenwort und Fenster

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| E01 · Z · N | $\min a_i=1$, $2\le\max a_i\le A-k+1$. Für $b\ge2$ kommen höchstens $(A-k)/(b-1)$ Exponenten mindestens $b$ vor. | D02 und Verteilung der $A-k$ Extraschritte | Folge, keine konstante Einzelobergrenze aus dem Mittel allein | Optimale Restbudgets |
| E02 · Z · N | Für $v$ verschiedene Exponenten gilt $v\ge2$, $v(v-1)/2\le A-k$. | D01, zusätzlich mindestens $0+1+\cdots+(v-1)$ | Folge, Alphabetgröße höchstens von Ordnung $\sqrt k$ | Wann erzwingt die Häufigkeitsverteilung mehr? |
| E03 · Z · N | Das Wort ist primitiv. Keine nichttriviale Rotation erhält alle Exponenten. | Eine echte Wortpotenz wäre Wiederholung derselben streng wachsenden affinen Blockabbildung. Nach einer ersten Verschiebung in eine Richtung folgt immer dieselbe Richtung. | Folge, verbietet jede echte Teilperiode | Nahe Symmetrien siehe E07 |
| E04 · W · I | Für Länge $l$ haben die $k$ zyklischen Fenstersummen $H_i$ die Summe $lA$ und $H_{i+1}-H_i=a_{i+l}-a_i$. | Doppelte Zählung und Subtraktion | Form, konstante Summen für $0<l<k$ verletzen E03 | Wie lange sind konstante Läufe? |
| E05 · W · N | Die größte Vielfachheit $c_l$ erfüllt $c_l\ge k2^{-lA/k}$. Für $k\ge4,A<2k$ gibt es ein doppeltes Fenster der Länge $\lfloor\log_4 k\rfloor$. | E04. AM-GM für $2^{-H_i}$, während die Summe der Gewichte verschiedener Wörter höchstens $(\sum_{a\ge1}2^{-a})^l=1$ ist. | Folge, keine Suche. Keine Annahme eines festen Alphabets. | Ort statt nur Menge der Wiederholungen |
| E06 · W · I | $W=\max(S_i-iA/k)-\min(S_i-iA/k)$ begrenzt den Betrag jeder Abweichung $H_i-lA/k$. Ab einem Phasenmaximum gilt $S_j\le\lfloor jA/k\rfloor$. | Periodische Fortsetzung der Phase, dann Differenz zweier Phasen | Form mit Extremalfolge, liefert B07 und I04 | Wie weit muss man vom Extremum weg? |
| E07 · Z · N | Für zwei Stellen mit $u$ gleichen früheren und $l$ gleichen folgenden Exponenten der Folgesumme $H$ ist die Differenz durch $2^{H+1}3^u$ teilbar. | 02 subtrahiert auf beiden Seiten des Schnitts, Ungeradheit. V2 schärft den Zweieranteil. | Folge, verknüpft beide Zeitrichtungen | Lokale Überfüllung |
| E08 · Z · N | Es gibt eine Länge, bei der zwei Fenstersummen um mindestens 2 differieren. | E03, E04 und V6 | Echte Wortbeschränkung, kein bloßes Umsortieren | Wie viele unausgeglichene Längen sind notwendig? |

## F – Feste Einheit und Halbierungen

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| F01 · P · I | Beitrag relativ zum Eingang $1/x$, relativ zum Ergebnis $f=1/(3x+1)$, beide streng fallend | Division, beide Nenner wachsen | Form. Am Minimum sind beide maximal, bei 1 sind sie 1 und $1/4$. | Wie koppeln sich Größen und Zeit? |
| F02 · P · Ä | Für positive ungerade ganze $x$ gilt $U(x)=x$ genau für $x=1,a=2$ | $(2^a-3)x=1$ | Kriterium für Einzelfixpunkte, keine Aussage für gemischte Wörter | Welche längeren Wörter eliminieren ihren Nenner? |
| F03 · W · I | $B(uv)=3^{\lvert v\rvert}B(u)+2^{A(u)}B(v)$. $B_j/3^j$ wächst um $2^{S_j}/3^{j+1}$. | 00, Trennen der Summe | Form, Reihenfolge bleibt in den Gewichten | Wann entscheidet bereits ein Schnitt? |
| F04 · P · I | $T_j=1-\prod_{i<j}(1-f_i)=B_j/(2^{S_j}x_j)$ wächst strikt. Alte relative Beiträge sinken durch Multiplikation mit $1-f_j$. | 01, 02 und $1-f_i=3x_i/(2^{a_i}x_{i+1})$ | Form, das Rückkehrziel $1-3^j/2^{S_j}$ bewegt sich ebenfalls | Schnitt mit dem beweglichen Ziel |
| F05 · P · Ä | $\widehat f_0^{(j)}-f_0=3(N-x_j)/(3N+1)$ ist null genau bei $x_j=N$. | F04, Auflösen von $(1-\widehat f_0^{(j)})\prod_{1\le i<j}(1-f_i)=3^j/2^{S_j}$ | Äquivalenz, Fehlergitter enthält null | Kein unabhängiger Test |
| F06 · P · N | Für $x_i>1$ nach Anstieg gilt $f_{i+1}<f_i<f_{i+1}\oplus f_{i+2}$, wobei $u\oplus v=u+v-uv$. Bei Abstieg schon $f_{i+1}>f_i$. | D01. Für $z=x_{i+1}\ge5$ ergibt $x_{i+2}\le(3z+1)/2$ das Verhältnis zur rechten Seite $(f_{i+1}\oplus f_{i+2})/f_i\ge10z/(9z+5)$. Bei $z=5$ ist die Abschätzung strikt wegen $v_2(16)=4$. | Direkte Verknüpfung ist ein anderes Problem als F05 | Keine Identifikation der beiden Tests |
| F07 · W · I | Eine Halbierung vom späteren Exponenten $a_v>1$ zum früheren $a_u$ zu verlegen erhöht $B$ um $\sum_{u<j\le v}3^{k-1-j}2^{S_j}$. | 00, genau diese Präfixsummen steigen um 1 | Form mit Ordnungsfolge. Der Start bleibt dabei im Allgemeinen nicht zulässig. | Welche Änderungen erhalten die Startklasse? |
| F08 · P · I | Auf $z=x+1$ wirkt $(3x+1)/2$ als $3z/2$, jede zusätzliche Halbierung als $(z+1)/2$. | Direktes Einsetzen | Form, alternative Zählung der $A-k$ Zusatzeinheiten | Produktgrenze G08 |

## G – Gesamtbilanz

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| G01 · Z · I/N | $R=2^A/3^k=\prod_i(1+1/(3x_i))$, $(1+1/(3M))^k<R<(1+1/(3N))^k$. Insbesondere $3^k<2^A<4^k$. | C08 über die Periode und Verschiedenheit | Produktform äquivalent zur Rückkehr auf echten Wegen, Extremalschranken schwächer | H01 |
| G02 · P · Ä | $x_k=N$ genau bei $DN=B$. | 02 mit $j=k$ | Kriterium für echte Strecke, gleichwertig mit F05 | Welche Nenner bleiben? |
| G03 · W · Ä | Für primitives $k>1$ erzeugt das Wort einen neuen positiven Zyklus bis auf Rotation genau bei $D>0$ und $D\mid B$. | V1, Rotationsformel. Exakte Bewertung und Minimum folgen dann automatisch. | Vollständiges Wortkriterium. Für eine vorgegebene Anfangslage bleibt die Wahl der Minimumsrotation zu prüfen. | Allgemeiner Teilbarkeitsnachweis oder Ausschluss |
| G04 · Z · I | Für alle ganzen $h\ge1$ gilt $\sum_i 2^{ha_i}x_{i+1}^h=\sum_{j=0}^h\binom hj3^j P_j$ mit $P_j=\sum_i x_i^j$, $P_0=k$. | 01 und Binomialsatz | Allgemeine Momentenform, $h=1$ gibt $\sum_i(2^{a_i}-3)x_{i+1}=k$. | Welche gemischten Momente beschränken die Ränge? |
| G05 · Z · I | Für die gewöhnliche Periode ist die Summe aller Werte $5P_1+2k$, ihr Produkt $2^{\sum a_i(a_i+1)/2}\prod_i x_{i+1}^{a_i+1}$. | V3, disjunkte Blockzerlegung | Form, Mittelwerte durch Division durch $k+A$ bzw. entsprechende Wurzel | Beziehung zu Extremabständen |
| G06 · Z · I | $\sum_i(x_{i+1}-x_i)=0$, $\sum_i\lvert x_{i+1}-x_i\rvert=\sum_{a_i=1}(x_i+1)$. | Teleskopieren, positive Änderungen sind nach D01 $(x_i+1)/2$ | Form, mindestens $2(M-N)$ und höchstens $2s(M-N)$ | I03 |
| G07 · Z · I | $\sum_{i<j}(x_i-x_j)^2=kP_2-P_1^2$. $\sum_i(x_{i+t}-x_i)=0$ für jede Verschiebung. | Ausmultiplizieren und zyklisches Umordnen | Form, Produkt der Differenzen siehe V2 | Lokale Varianzgrenzen |
| G08 · Z · N | $R\le(1+1/(2N+1))^{A-k-E}(1+1/(4N+1))^E$ | F08. Vor jeder der $A-k$ Zusatzhalbierungen steht $w\ge2N$, bei $E$ davon $w\ge4N$. Teleskopieren gibt $R=\prod(1+1/(w+1))$. | Folge, nutzt tatsächliche gerade Werte | Vergleich mit G01 |
| G09 · Z · N | $R\le1+k/(3N)$, also $N\le k/(3(R-1))$ | C03, G01. Sortiert ist $y_{i+1}\ge N+2i$. Faktoren höchstens $(3N+i+1)/(3N+i)$ für $0\le i<k$. | Folge, teleskopierende Längengrenze | H02 |
| G10 · Z · Ä | Die volle Zustandsmenge ist endlich, unter $U$ invariant und besteht aus genau einer Bahn. Umgekehrt ergibt jede solche Menge mit mehr als einem Element eine primitive Periode. | Surjektivität auf der endlichen Menge bedeutet Permutation. Die Einbahnbedingung sichert Transitivität. | Mengenkriterium, nicht bloß Invarianz | Rangdarstellung J01 |

## H – Asymptotik und extreme Verteilungen

Hier sind Grenzaussagen bedingte Sätze über eine gedachte Folge paarweise verschiedener primitiver Perioden. Sie behaupten keine Existenz.

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| H01 · F · N | $0<A/k-\log_2 3<1/(3N\log 2)$, also $A/k\to\log_2 3$ bei $N\to\infty$ | G01 und $\log(1+t)<t$, natürliche Logarithmen | Folge. $(r-E)/k\to2-\log_2 3$. Keine entsprechende Gleichheit für $r/k$ allein. | Wie groß bleibt $E/k$? |
| H02 · F · N | Sowohl $k$ als auch $N$ tendieren gegen unendlich. $N\le k3^{k-1}$, $M\le2^{A-k}(3^k-2^k)$. | Verschiedene Zyklen haben disjunkte Minima. Bei beschränktem $k$ gibt es nach G01 nur endlich viele Wörter. G09 mit $D\ge1$. Für $M$ gilt in jeder Rotation $S_j\le j+A-k$, dann 00 und G03. | Folge ohne Obergrenze für die ganze Familie, $k$ wächst mindestens logarithmisch in $N$. | Kann die Längengrenze verschärft werden? |
| H03 · F · N | Bei beschränktem $M/N$ sind $\max a_i$ und beide maximalen Phasenlängen beschränkt. Dann wachsen $s,r,d$ mindestens linear in $k$. | B03, D06 mit $N\ge7$, $k=r+d$, $s\le r,d$ | Folge. Umgekehrt erzwingt $s=o(k)$ ein unbeschränkt wachsendes Verhältnis. | V7 präzisiert die Rate |
| H04 · F · N | Falls $k/N\to0$, gilt $R\to1$ und $A-k\log_2 3\to0$ von oben. | G09 und $R>1$ | Folge, $A$ dann schließlich die kleinste ganze Zahl über $k\log_2 3$ | Welche Fenster bleiben dabei möglich? |
| H05 · F · N | Bei $\max a_i\to\infty$ gilt $M/N\to\infty$. Bei beschränktem $\max a_i$ kann die Budgetrechnung allein die Höhe nicht kontrollieren. | B03. Für den zweiten Teil V8, Grenzwerte nur im rationalen Modell. | Einseitige Folge | Ist $M/N$ bei echten neuen Perioden universal beschränkt? |
| H06 · Z/F · N | $A-k\log_2 3=\sum_i 1/(3x_i\log 2)$ bis auf einen nichtpositiven Fehler vom Betrag höchstens $\sum_i 1/(18x_i^2\log 2)$. | G01 und $t-t^2/2\le\log(1+t)\le t$ durch Integration | Folge mit kontrolliertem Rest, relative Abweichung vom linearen Hauptterm höchstens $1/(6N)$ | Welche Momentenschranken verschärfen das? |

## I – Kopplungen und Teilbarkeitsprädikate

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| I01 · Z · N | Bei $c$ gleichen Fenstern der Länge $l$ und Summe $H$ ist $M-N\ge2(c-1)\max(2^H,3^l)$. | E07 an Starts und Enden, je $c$ verschiedene Werte in einer Klasse | Folge, kombiniert mit E05 und B07 | Auf welche lokale Teilmenge konzentrieren sich die Treffer? |
| I02 · W · H | Für $D>1$ genügt $\gcd(D,B_{k-1})>1$ zum Ausschluss. Allgemeiner verhindert bei $w=uv$ jeder Teiler $m>1$ von $D$ mit $m\mid B(u)$ und $m\nmid B(v)$ den Schluss. | F03, $D$ ungerade, für einen Schlussblock $B(v)=1$ | Hinreichend für Ausschluss, nicht als notwendiger Konflikt vorausgesetzt | Welcher Schnitt trägt einen fehlenden Faktor? |
| I03 · Z · N | $r(N+1)\le2s(M-N)$ und $2(M-N)\le r(M+1)$ | G06 und $N\le x_i\le M$ | Folge, verknüpft Häufigkeiten und Höhe | Stärkere gewichtete Version nach Rängen |
| I04 · Z · N | $DN<\sum_{j<k}3^{k-1-j}2^{\lfloor jA/k\rfloor}$ | E06 in der Rotation am Phasenmaximum, G03, $N$ ist kleinster Rotationswert, strikte Form in V6 | Folge, die Phasenrotation braucht nicht die Minimumsrotation zu sein | Gleichheit und Verluste siehe V6 |
| I05 · Z · N | Gleiche Wortstücke der Vergangenheit und Zukunft verlangen $2^{H+1}3^u\le \lvert x_{i+t}-x_i\rvert$. Bei $1\le 2^h/3^t\le R$ für die Verbindung ist der Abstand zudem $<2^W k/3$. | E07, V1 | Gemeinsamer lokaler Test ohne Rechengrenze | Wie viele derartige Verbindungen müssen auftreten? |
| I06 · W · Ä | Bei Präfix $u$, Rest $(a,b)$ und $m\mid D$, $m>1$, gilt $m\mid B$ genau bei $2^a\equiv-3-9\cdot2^{-A(u)}B(u)\bmod m$. | F03 zweimal. Bei Primzahlpotenzen müssen die Exponentenklassen modulo ihren Ordnungen zusammenpassen und das Restbudget einhalten. | Modulares Kriterium, nur für $m=D$ volle Teilbarkeit | Welche Konflikte bestehen bei längeren Resten? |

## J – Ordnung, Schwellen und globale Messgrößen

Diese Folgerungen werden nach der Erfassung der Grundbedingungen abgeleitet. Ausführliche Beweise und Gegenprüfungen stehen in den Vertiefungen.

| ID · Bereich · Art | Aussage | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| J01 · Z · Ä | Auf den sortierten Werten ist die Nachfolgerpermutation eindeutig. Die Abbildung in die Menge zusammen mit genau einem Permutationszyklus genügt. | 01, C06, G10, V4 | Kriterium, Zeitordnung ist durch die komplette Menge festgelegt | Was ist aus bloßen Teilinformationen bestimmbar? |
| J02 · Z · I/N | Jeder echte Rangschwellenwert wird gleich oft aufwärts und abwärts und jeweils mindestens einmal überquert. Für $h$ kleinste Zustände und $c_h$ Übergänge je Richtung gilt die scharfe Austauschabschätzung in V4. | 04, C03, V4 | Quantitative Folge über alle Schnitte | Wie schränken sich benachbarte Schnitte ein? |
| J03 · Z · N | Für die eingehenden Exponenten $\beta_j$ an $y_j$ gilt $\sum_{j=1}^h\beta_j>hA/k$ für jedes $1\le h<k$. | G01, J02, V4 | Echte Rangbedingung. Obere Rangenden haben kleineren Mittelwert. | Gemeinsame Realisierbarkeit mit den ausgehenden Exponenten |
| J04 · Z · N | Für jede streng wachsende Funktion $f$ gilt $\sum_j(\beta_j-A/k)f(y_j)<0$. | J03 und Summation nach Teilen in V4 | Folge, in der Gesamtheit verwandt mit den Rangungleichungen | Strikte Schranken für einzelne Funktionen |
| J05 · Z · I/N | $\sum_i(2^{a_i}-3)x_{i+1}^2=P_1-\frac32\sum_i(x_{i+1}-x_i)^2$. | G04, G07, V3 | Identität mit strikten Folgerungen für die Änderungsquadrate | Weitere Gewichtungen über V4 |
| J06 · Z · N | $M>2N$, sogar $M\ge2N+3$. | A01, B01, B03, C06, E08 und V5 | Kombination von Extremum, Rangordnung und Ganzzahligkeit | Welche zusätzlichen Rangwechsel erzwingen größere Breite? |
| J07 · Z · N | Bei ausschließlich 1 und 2 muss mindestens eine der beiden Rangtrennungen aus V5 scheitern. | E03, E08, V5 | Strukturelle Folge selbst ohne Vorgabe des Verhältnisses | Wie viele Ausnahmen sind nötig? |
| J08 · Z · N | Das Produkt aller Paarabstände erfüllt die gemeinsame Schranke in V2. Sie gilt auch für jede Teilmenge mit ihrer eigenen Spannweite. | E07, C03, V2 | Folge, enthält überlappende Fenster ohne Mehrfachzählung | Gibt es immer eine zu enge Teilmenge? |
| J09 · Z · N/I | Mit $c_0=c_k=0$ gilt $\lvert c_{h+1}-c_h\rvert\le1$. Die Summe aller $c_h$ ist der gesamte positive Ranggewinn. | J02, Kantenzählung im Abhängigkeitsgraphen, Abschnitt zum Zusammenwirken, Punkt 3 | Folge, koppelt benachbarte Schwellen | Welche Profile erlauben die lokalen Bewertungen? |

## Gesonderte Fragen und widerlegte Übertragungen

| ID · Bereich · Art | Aussage und Status | Herleitung und Abhängigkeiten | Eigenständigkeit und Folgerung | Folgefrage |
|---|---|---|---|---|
| O01 · W · V | Das Summenbudget beschränkt jeden Exponenten durch eine absolute Konstante. **WIDERLEGT.** | E01. $k-1$ Einsen und der Rest am Ende, $A=\lceil k\log_2 3\rceil$ bei hinreichend großem $k$. | Betrifft nur formale Wörter | Welche Zusatzbedingungen könnten eine Konstante liefern? |
| O02 · R · V | Beschränkte Einzelbewertungen begrenzen bereits $M/N$. **WIDERLEGT** für rationale Schleifen. | V8 | Keine Widerlegung im ganzzahligen Modell | Lassen sich die nötigen Nenner vermeiden? |
| O03 · Z · V | Die Bedingungen schließen jedes neue primitive Wort aus. **OFFEN.** | G03 ist das äquivalente Entscheidungsproblem | Keine zusätzliche bewiesene Restriktion | Vollständigkeit des Ausschlusses |
| O04 · F · V | Es existiert eine Familie echter Perioden mit $M/N\to\infty$. **OFFEN.** | H03, H05 liefern Implikationen, keine Existenz | Stärker als bloße Existenz eines weiteren Zyklus | Uniforme obere Schranke unabhängig von $k$? |

**Erweiterungsregel.** IDs werden nicht umnummeriert. Neue Aussagen erhalten Bereich, Art, Status, Beweisstelle, direkte Voraussetzungen, Folgerung und eine prüfbare Folgefrage. Eine behauptete Unabhängigkeit verlangt ein genanntes Vergleichsmodell und einen Trennbeweis. Die [Abdeckungsübersicht](COLLATZ_ABHAENGIGKEITSGRAPH.md) unterscheidet ein vollständiges Kriterium von einer vollständigen Liste unabhängiger Gesetze.

## Runde 9 – K bis M

[Beweise unter gleicher ID](COLLATZ_NEUE_VORAUSSETZUNGEN_RUNDE_9.md) · [Synergien und Gegenprüfung](COLLATZ_SYNERGIEN_RUNDE_9.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_9.md)

**Status jeder Zeile K01–M05 ist BEWIESEN.** Z und F gelten wie bisher. Die ID ist zugleich der Beweisverweis. Jede Zeile benennt eine notwendige Folge, außer ausdrücklich gekennzeichneten Identitäten und lokalen Kriterien. „Synergie“ benennt die kombinierte Herleitung, ohne Unabhängigkeitsbehauptung. Setze $\delta=M-2N$, $L=M/N$, $\gamma=\log_{4/3}2$. Die Hilfsgrößen sind in den gleichnamigen Beweisabschnitten definiert.

| ID · Bereich · Art | Aussage | Direkte Voraussetzungen | Einordnung und Folgerung | Folgefrage |
|---|---|---|---|---|
| K01 · Z · N | $N\not\equiv11\bmod64$. Bei $N\equiv11\bmod12$ gilt $N\ge23$ und $3M+1\ge8N$. | 01, A01, A04, A05, C01 | Präfixspezialfall plus Rückweg, liefert K02 | Welche Endklassen schärfen den Anfang? |
| K02 · Z · N | $\delta\ge15$, bei $N\equiv11\bmod12$ sogar $\delta\ge19$ | J06, A02, B01, B03, C01, K01 | Synergie, verschärft J06 und ergänzt M04 | Ist die untere Grenze erreichbar? |
| K03 · Z · N | $(M+1)/(N+1)\le(3/2)^{r_+}\lambda^{d_+}2^{-E_+}$ und $L<(4/3)^{d_-}2^{E_-}(3/2)^{-r_-}$ mit $\lambda=3(N+1)/(4N)$ | 01, D01–D03, B03 | Synergie, separate Mindestzeiten für Hinweg und Rückweg | Wo erzwingt die Zeitordnung weitere Umwege? |
| K04 · Z · N | $m$ Gipfel brauchen Spanne $P(m)$, $m$ Täler $V(m)$ mindestens. $M\ge(3N+1)/2+P(s)$, $(2M-1)/3\ge N+V(s)$. | A02, B02, D03–D05 | Synergie, auch für Phasen über einer Mindestlänge | Welche Längen teilen dieselben Restklassen? |
| K05 · Z · N | $r\le\sum U_j$, $d+\gamma E\le\sum D_j$ mit den gepackten Höhen aus K05 | K04, D05 | Synergie, schärfer als D06 bei $s>1$ | Welche Zuordnungen gehen beim Sortieren verloren? |
| K06 · Z/F · N | $s(c\log L+b_0)\ge k+\gamma E$, $18s\le M-(3N+1)/2+24$ | K04, K05, D02, H01, V7 | Synergie, verstärkt die Höhenforderung für $E>0$ | Wie eng sind beide Grenzen zugleich? |
| L01 · Z · I/N | $c_j-c_{j-1}=\mathbf1_{\alpha_j=1}-\mathbf1_{\beta_j=1}$, Variation $2s$, in jedem unteren echten Präfix mehr Täler als Gipfel | J02, J09, D01, D05 | Zählidentität und strikte Folge, schärft J09 | Welche Profile erlauben die Kongruenzen? |
| L02 · Z · N | $2h-z_h+c_h+e_h>hA/k+3T_h/((3M+1)\log 2)$ für $0<h<k$ | L01, V4, J02, G01 | Synergie, quantifiziert J03 mit Nachbarlücken | Wann springt die ganzzahlige Grenze? |
| L03 · Z · N | $\sum c_i w_i\le s(M-N)-\sum_{j=1}^s(P(j)+V(j))$ sowie rekursive Rundung der Abstände auf ungerade Vielfache für jede Teilmenge | V2, G06, K04, J02 | Synergie, gewichtet gemeinsame Fenster nach Durchquerungen | Welche Teilmenge bindet am stärksten? |
| L04 · Z · N | $\sum(A/k-\beta_j)y_j>3\sum c_h w_h^2/((3M+1)\log 2)$ und $P_1-\sum(2^{\beta_j}-3)y_j^2\ge3\sum c_h w_h^2$ | L02, L03, J04, J05 | Synergie, gemeinsame quadratische Untergrenze nach Normierung | Welche gemischten Momente sind stärker? |
| L05 · Z · N | Unter $(4N-1)/3$ liegen nur Täler, über $(3M+1)/4$ nur Gipfel. Dort steigen bzw. fallen die Schnittzahlen je Rang um eins. | 01, D01, L01, K04 | Synergie, Einzelrangtest und Dichtegrenzen | Wie weit reichen diese Zonen? |
| M01 · P/Z · Ä | Bei $m$ Vorgängerschritten und $G$ künftigen Halbierungen bleiben zwei Kongruenzklassen modulo $2^{G+1}3^{m+1}$. Zusammen mit den Intervallen exakter offener Test für dreierfreien ältesten Start | 02, 03, C01, F03 | Lokales Kriterium, liefert M02 | Wie erzwingt man die Identifikation am Periodenrand? |
| M02 · Z · N | $c$ gleiche beidseitige Kontexte verlangen Spanne mindestens $2^{G+1}3^m(3\lfloor(c-1)/2\rfloor+((c-1)\bmod2))$ | M01, D03 für Gipfel | Synergie, strikter als einfache Klassenpackung für $c\ge3$ | Wie viele Treffer liegen in engen Rangintervallen? |
| M03 · Z · N | Die zweite Grenze K05 trägt links zusätzlich mindestens $s\log_{4/3}((M-1)/(M-1-4(2^{E/s}-1)/3))$ | D04, F07, K04, K05 | Synergie, positiver Verlust bei $E>0$ | Welche Lagen der Zusatzhalbierungen sind erzwungen? |
| M04 · Z/F · N | $N\le4\delta\,3^{v_3(\delta)}\le4\delta^2$. Bei $0<\delta<N/2$ erste abweichende Eingangstiefe nach dem ersten Schritt bei $j=v_3(\delta)$, gezählt ab den Extrema. | J06, B03, A04, B01, C01, L05, 01, K02 für kombinierte Grenze | Synergie, bei $L\to2$ wächst die Dreierbewertung unbeschränkt | Welche Einschränkungen hat der erste rückwärtige Unterschied? |
| M05 · Z/F · N | Falls $4M<9N+5$, dann $s=2k-A$, $M\ge(3N+1)/2+36(s-1)$. Bei $L\to2$ gilt $\limsup k/N\le1/(72(2-\log_2 3))$. | D02, D03, B03, C01, K04, H01, H02 | Synergie, schärft die Gipfelpackung in schmalen Perioden | Gemeinsame Wirkung mit M04 und M02? |

## Runde 10 – Gegebenheiten, Voraussetzungen und Synergien

[Einzelprüfung aller 101 Alt-IDs](COLLATZ_EINZELPRUEFUNG_ALLER_BEDINGUNGEN.md) · [Gegebenheiten](COLLATZ_GEGEBENHEITEN_REGISTER.md) · [Beweise und Rückrichtungen](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_10.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_10.md)

**BEWIESEN** im jeweiligen Geltungsbereich. Jede ID verweist auf den gleichnamigen Beweis. Alle zehn Einträge enthalten Synergien. I und Ä kennzeichnen zusätzlich Identitäten und Äquivalenzen, N bezeichnet notwendige Folgen. Die Größen $h,j,S,w,m_j$ beziehen sich in N01–N04 auf die beiden Extremwege, $\delta=M-2N$. N03 verwendet zusätzlich den dort belegten Satz von Matveev. Die Einzelprüfung dokumentiert Geltungspräzisierungen und Umkehrungen. Kein historischer Eintrag wurde geändert.

| ID · Bereich · Art | Aussage | Voraussetzungen | Unmittelbare und mittelbare Folgen | Forschungsbedarf |
|---|---|---|---|---|
| N01 · Z · Ä/N | Bei $0<\delta<N/2$ gilt am ersten erneuten Ausgangsunterschied $S=v_2(3\delta-1)-2$. | A01, B01, B03, J06, V2 | Der erste Unterschied fixiert die Halbierungssumme, mit bekanntem Präfix gilt die Rückrichtung. N02 und N04 binden Tiefe und Überschuss. | Welche gemeinsame Reihenfolge ist erzwungen? |
| N02 · Z/F · N | Für $\delta<N/2$ gilt $N<3\delta\,2^{v_2(3\delta-1)}/2$. Bei $M/N\to2$ wachsen beide Bewertungen $v_2(3\delta-1)$ und $v_3(\delta)$ gegen unendlich. | N01, L05, 02, C08, M04 | Zwei Bewertungen legen zwei mögliche Restklassen im gemeinsamen Modul fest. N04 koppelt die Phasen an beide Richtungen. | Wie groß ist die kleinste gleichzeitig mögliche Differenz? |
| N03 · Z/F · N | Für die Konstante $\kappa$ aus N03 gilt $\delta>3N/(4[\mathrm e(1+2\log_3 N)]^\kappa)$ und $N<k(2\mathrm e k)^\kappa/3$. | M04 bzw. G01 und G09 mit Matveev | Die additive Lücke übertrifft asymptotisch jede feste Potenz $N^{1-\eta}$ für $\eta>0$ im Verhältnis. Eine Familie mit $\delta=O(N^{1-\eta})$ ist ausgeschlossen. | Ist ein fester relativer Abstand erzwingbar? |
| N04 · Z/F · N | Bei $4M<9N+5$ und $M-1<(4/3)^3(N-1)$ gemäß M05 liegen $w-2$ und $m_j$ jeweils zwischen $2n-\lceil n/2\rceil$ und $2n-\lfloor n/3\rfloor$ für $n=h$ bzw. $j$. | M05, N01, N02, M04 | Beide Wege enthalten isolierte Anstiege und kurze Abstiege. Bei $M/N\to2$ ergeben sich zwei gekoppelte logarithmische Grenzwerte. | Wie interagieren überlappende Wege? |
| N05 · Z · I/Ä/N | Die volle Matrix $W$ bestimmt die Rangpermutation und umgekehrt. $W_{ht}\ge\max(0,c_h-\lvert h-t\rvert,c_t-\lvert h-t\rvert)$. | J02, L01, L02, V4 | Jeder Eintrag zählt einen konkreten Überschuss bei zwei Schwellen. N06 nutzt die Nebendiagonalen und schärft L04. | Welche Matrixprofile sind arithmetisch zulässig? |
| N06 · Z · I/Ä/N | Für $I=(a,b]$ gilt $c(I)=W_{bb}+W_{aa}-W_{ab}-W_{ba}$. Der Verlust in J05 ist $3\sum g_hW_{ht}g_t$. | N05, J05, L03, G10 | Alle echten Teilmengen müssen einen Austritt haben, äquivalent zur Transitivität einer Permutation. Bei einer mehrfach gequerten Schwelle folgt eine strikte Verbesserung der diagonalen Grenze. | Welche Intervalle erzwingen die größten Kreuzterme? |
| N07 · Z · N | Für jede Abstiegsphase gilt $e_i\le b_i=\lfloor\log_2((M+1/3)/((4/3)^{h_i}(N-1)+4/3))\rfloor$. | K03–K06, M03 | Jede Phasenauswahl trägt höchstens die Summe ihrer Kapazitäten. Die kleinsten zulässigen diskreten Kostenzuwächse verschärfen das gemeinsame Verlustbudget. | Wann ist die formale Minimierung dynamisch erreichbar? |
| N08 · Z · I/Ä/N | Schichtzahlen $n_h$ geben für $h\ge1$ genau $n_h-n_{h+1}$ Exponenten der Höhe $h$. Benachbarte gewöhnliche Werte erfüllen $z'\le2z$, ungerade $y_{i+1}\le(3y_i+1)/2$. | 01, B06, G05, J02 | Die vollständige Periode zerfällt in Schichten mit bekannten Kernen. N10 schärft die Produktgrenze je Schicht. | Welche Schichtintervalle sind maximal dicht? |
| N09 · Z · I/N | Für $c$ Zentren gleicher Vergangenheit und Zukunft mit Spanne $d$ enthält das Bildintervall zur Zeit $t$ höchstens $1+\lfloor(\rho_t d+1)/3\rfloor$ und mindestens $c$ Zustände. | M01, M02, C03, C06, E07, L03 | Alle Gruppenmitglieder behalten ihre Reihenfolge und überqueren gemeinsame Schnitte gleichgerichtet. Existiert ein gemeinsamer Schnitt, gilt $s\ge c$ und N06 erfasst seine Kreuzterme. | Wann erzwingen die Kontexte eine gemeinsame Schwelle? |
| N10 · Z/F · N/Ä | Die geordnete Schichtproduktgrenze in N10 verschärft G08. Bei beschränktem $M/N$ gilt $R\to1\iff k/N\to0$. | F08, G08, N08, C03, G01, G09 | Verschiedene Kerne verringern den maximalen Beitrag pro Schicht. Die Umkehr von H04 gilt mit Höhenbindung und ohne diese zunächst für $k/M\to0$ als Folge. | Wann genügt eine schwächere Höhenannahme? |

## Runde 11 – Gemeinsame Erfüllbarkeit

[Modell und Klassifikation der 111 Alt-IDs](COLLATZ_GESAMTSYSTEM_RUNDE_11.md) · [Erfüllbarkeitsprüfung](COLLATZ_GEMEINSAME_ERFUELLBARKEIT_RUNDE_11.md) · [Beweise P01–P10](COLLATZ_SYNERGIEN_GESAMTSYSTEM_RUNDE_11.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_11.md)

**BEWIESEN** unter den angegebenen Nebenbedingungen. Die ID bezeichnet den Beweisabschnitt. P im ID-Namen ist eine Bereichskennung, kein Hinweis auf das ältere Abschnittsmodell P. Im engen Bereich steht $d$ für die Zeit vom Minimum zum Maximum, $j,h$ für Rückwärts- und Vorwärtstiefe, $w=v_2(3\delta-1)$, $S=w-2$, $\delta=M-2N$. Es gelten die Typen des Leseschlüssels. Gemischte Typen bezeichnen mehrere Aspekte eines Eintrags. Die Präzisierung zu N01 in P02 nutzt zusätzliche Extremaldaten. Es wurde keine alte Kennung geändert.

| ID · Bereich · Art | Aussage | Voraussetzungen | Unmittelbare und mittelbare Folgen | Forschungsbedarf |
|---|---|---|---|---|
| P01 · Z · N | Bei $0<\delta<N/2$ gilt $\min(d,k-d)> \max(j,h)$. | J06, B03, M04, N01 | Die verglichenen Paare sind von $-j$ bis $h$ streng geordnet. Beide Wege haben eine Mindestzeit. P03 begrenzt die Überschneidung. | Wann ist die Mindestzeit scharf? |
| P02 · Z · N | Im Bereich P01 sind $h=\lfloor\log_3((5/3)2^{w-2})\rfloor$ und $m_j=\lfloor\log_2((7/3)3^j)\rfloor$. | P01, N01, N02, M04, L05 | Die beiden Bewertungen fixieren beide Schrittzahlen und beide Summen. P05 bestimmt bei zusätzlicher Größenbedingung auch die inneren Wörter. | Welche Bewertungen lassen die Randexponenten zu? |
| P03 · Z · I/Ä/N | Unter $0<\delta<N/2$ mit $L=j+h+1$ ist die Schnittgröße $(L-d)_++(L-k+d)_+$. Bei Treffern ist $A_+=S_i+m_r-1$ oder $A_-=S_i+1+m_r$ je Weg. | P01, M04, N01, L03 | Jeder gemeinsame Zeitpunkt erzeugt eine geordnete Dreierkette. Alle Zerlegungen desselben Weges erzwingen identische Summen, siehe P05. | Welche Ranglücken erlauben diese Ketten? |
| P04 · Z/F · N | Im Bereich P01 gilt $k-L\ge\max(2,\gcd(k,d))$. In F dort gilt $L/k\to0$. | P01, J07, 04, nur im Familienzweig N03 oder Zusatzannahme | Jede Bahn der zeitlichen Verschiebung enthält einen Rangabstieg. Beidseitige Überlappung scheidet schließlich aus. | Kann ein einzelner kurzer Weg bleiben? |
| P05 · Z/F · N | Bei P01 und $N>\max((5h/6)2^S,(2j/3)3^j)$ sind $S_i=\lfloor i\log_2 3\rfloor$ und $m_r=\lceil r\log_2 3\rceil$ auf beiden Innenbereichen. | 02, M04, N01, P02, P03, C08 | Alle inneren Exponenten sind durch Differenzen fixiert. Ein Wechsel der gebrochenen Ordnung auf einem Überlappungsweg ist ausgeschlossen. | Sind die Zusatzgrenzen entbehrlich? |
| P06 · Z · I/Ä/N | Der Schnittüberschuss zweier Rangmengen ist die Zahl der Kanten zwischen ihren exklusiven Teilen. | 04, N05, N06 | Bei je einem Austritt und echtem nichtleerem Schnitt und echter Vereinigung entfallen alle solchen Kanten. Schnitt und Vereinigung bilden dann zyklische Zeitintervalle. | Welche Wertklassen erzwingen gerade solche Austritte? |
| P07 · Z · I/N | Über alle positiven Verschiebungen unter $k$ summieren sich die Schwellenmatrizen zu $k\min(a,b)-ab$ je Eintrag. | N05, N06, G07, P01 für Extremfenster | Jede Verschiebung verbraucht einen Teil derselben Gesamtzahl von Querungen. Die geordneten Extrempaare begrenzen alle verbleibenden Verschiebungen. | Welche weiteren Verschiebungen haben hohe Mindestbeiträge? |
| P08 · Z · N | Für jede Phasenauswahl gilt $\sum H_i(N)+\sum_l a^*_l V(l)\le bM-\sum_l P(l)$ mit den Gewichten aus P08. | K04, M03, N07, D02 | Gipfel und Folgetäler müssen zugleich in ihre jeweiligen Rangplätze passen. Die Einzelkapazitäten unterliegen einer gemeinsamen Auswahlgrenze. | Erzwingt die tatsächliche Paarung noch größere Verluste? |
| P09 · Z · I/N | Für $b_i=(2^{a_i}-2)/3$ absteigend sortiert gilt $R+2b_*/((N+1)(N+3))\le\prod_i(1+b_i/(y_i+1))$ mit $b_*=\max b_i$. | F08, G01, A01, C03, D02, J07 im Binärfall | Das Nullgewicht am Minimum erzwingt einen positiven Sortierverlust. Untere Gleichheit erzwingt im Binärfall den Bruch der zweiten Rangtrennung. | Wie viel Verlust erzwingen alle Täler gemeinsam? |
| P10 · W · I/Ä/N | Für primitives Wort mit $D>0,k>1$ teilt der normierte Differenzen-ggT $T$ die Zahl $2^{a_{\min}}(2^b-1)$ mit $b=\gcd_i(a_i-a_{\min})$. Bei Exponenten 1 und 2 im Wort ist $T=2$. | 00, V1, V2, G03 | Alle normierten Zähler haben einen gemeinsamen invertierbaren Rest modulo T. Im binären Fall ist die ggT-Prüfung mit $2D$ äquivalent zur Ganzzahligkeit. | Wie groß kann der ungerade Teil ohne Exponent 2 sein? |

**Revisionsvermerk zu Runde 12.** [Audit der 121 Einträge](COLLATZ_KATALOG_AUDIT_RUNDE_12.md). Bei H06 ist die endliche Restschranke bereits für einen Einzelzyklus gültig. N04 nennt nun beide Höhenannahmen ausdrücklich, P03 den engen Bereich aus P01. Die Formeln und die Zahl der IDs blieben erhalten. [J06 wurde vollständig nachgeprüft](FALSIFIKATION_EXTREMWERTSATZ_RUNDE_12.md). Die [T3-Gleichung](FALSIFIKATION_T3_RUNDE_12.md) ist eine Aussage über den affinen Hinweg.

## Runde 13 · Zusätzliche Folgerungen

[Beweise und Gegenprüfungen](COLLATZ_NEUE_NOTWENDIGKEITEN_RUNDE_13.md) · [Reanalyse des Altbestands](COLLATZ_REANALYSE_121_BEDINGUNGEN_RUNDE_13.md) · [Anwendungen](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_13.md)

**BEWIESEN** im angegebenen Bereich. $p(c)=3\lfloor(c-1)/2\rfloor+((c-1)\bmod2)$, $V=4p$, $P=12p$, $C=\max c_h$, $g_h=y_{h+1}-y_h$. Alle Summen über Ränge beginnen bei 1. Die Zuordnung zu den alten IDs bleibt erhalten. Bei P10 war im Audit die Rückrichtung für $T=2$ zu stark, siehe Q09. Q08 reduziert die Zusatzannahmen von N04. Q07 enthält eine Zusammenfassung von I02 und eine Häufigkeitsfolge. Die 131 Katalogzeilen bilden keine Unabhängigkeitsbasis.

| ID | Aussage | Beweisgrundlage | Folgen | Offen |
|---|---|---|---|---|
| Q01 · Z · N | Bei $t$ Paartypen gilt $k-t\ge\max(1,\lceil(2k-A-2)/2\rceil)$. | 00, A02, E04, G01–G03 → Q01 | Ein geordnetes Paar wiederholt sich. Q02 aktiviert M02 und N09. | Welcher Typ ist erzwungen? |
| Q02 · Z · N | Bei $c\ge2$ Treffern eines Paares $(a,b)$ sind die drei Spannen $2n(2^{a+b},3\cdot2^b,9)$ mit demselben ganzen $n\ge p(c)$. | Q01, 02, C01, C06, E07 → Q02 | Die Randzeugen bleiben gleich. Drei Rangintervalle hängen an einer Skala. | Ist I05 zugleich aktiv? |
| Q03 · Z · N | $M\ge(3N+1)/2+6p(r)$ und $r(N+1)+\sum_{j\le r}V(j)\le2s(M-N)-2\sum_{j\le s}(P(j)+V(j))$. | A01, B01, C01, D01, G06, J02, K04, L03 → Q03 | Alle Anstiegsstarts benötigen Gitterplätze. Q10 lokalisiert die Belegung. | Wann sind alle Gitter gleichzeitig scharf? |
| Q04 · Z · N | Für Dreieranstiegsstarts und Zweien gilt $t_3\ge k-3d\ge k-3(A-k+n_2)/2$. | D02, D03, D05, Q01, P10 → Q04 | Ohne Dreieranstieg muss eine 2 auftreten. Bei $8M<27N+19$ gilt $T=2$. | Welche Phase trägt die 2? |
| Q05 · Z · N | $s\ge C\ge\max(r\ln(3/2)/\ln((M+1)/(N+1)),(d\ln(4/3)+E\ln2)/\ln((M-1)/(N-1)))$. | J02, D01, D04, F08, L01 → Q05 | Viele Phasen müssen denselben Schnitt queren. L04 und Q10 binden Moment und Ort. | Wann ist der zweite Quotient scharf? |
| Q06 · Z/F · N | $U=\sum_{\rm Tal}1/x$ erfüllt $U/4\le\ln R<2NU/(N-1)$. | G01, D01, D04, D05 → Q06 | Talmasse kontrolliert den absoluten Logarithmusfehler. In F gilt $R\to1$ genau bei $U\to0$. | Wann genügt die Dichte der Täler? |
| Q07 · Z · N | $\gcd(D,B(u))=\gcd(D,B(v))$ bei jedem Schnitt. Mindestens $r$ Zweierrest-Schnitte liefern $\gcd(D,5)$. | 00, 04, A01, D02, F03, G02, Q01 → Q07 | Komplementäre Teiler stimmen mit Vielfachheiten überein. I02 wirkt an allen Rotationen. | Welche Schnitte erzwingen dieselben Reste? |
| Q08 · Z bedingt · N | $4M<9N+5$ genügt für beide N04-Grenzen und genau $2A-3k>0$ doppelte sowie $5k-3A>0$ einfache Abstiegsphasen. | K02, B03, D03, D04, Q01, P10 → Q08 | Beide Phasenlängen treten auf. N04 und der enge Zweig P01 greifen. | Welche Überlappungen bleiben? |
| Q09 · Z · N | Für $b=\gcd_i(a_i-1)$ gilt $(M+1)/(N+1)\ge(3/2)^{\lfloor3b/2\rfloor}$. | D02, D03, D05, Q01, P10 → Q09 | Der Exponententeiler erzwingt lange Anstiegsphasen. Auch die Ordnung modulo $T/2>1$ begrenzt die Höhe von unten. | Wie scharf ist die Ordnungsschranke? |
| Q10 · Z · N | $3V(c_h)+2g_h\le y_h+1$ und $y_{h+1}+3V(c_h)/2\le M$ an jeder inneren Schwelle. | J02, C03, D01, Q03, Q05 → Q10 | Die Schnittzahl beschränkt Lücke und Ranglage gemeinsam. $M\ge9V(C)/2+5$. | Welche gemeinsamen Fenster treffen diesen Schnitt? |

## Runde 14 · Ganzzahlige Schließbarkeit

[Beweise R01–R05](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md) · [Beweise R06–R09](COLLATZ_SYNERGIEN_RUNDE_14.md)

**BEWIESEN** unter den angegebenen Voraussetzungen. R bezeichnet hier die positive rationale Schleife eines primitiven Wortes mit $k>1,D>0$, $q=D/\gcd(D,B)$, $z_i=qx_i$. Für $\rho=A/k$ ist $\theta(\rho)=\ln(\rho^\rho/(\rho-1)^{\rho-1})/\ln3$. Eng bedeutet $4M<9N+5$, $L=(2M-1)/3$, $u=2A-3k$, $v=5k-3A$. Die sechste Dimension fragt nach der Rolle jeder Aussage für $q=1$. Äquivalenzen sind keine unabhängigen Ausschlüsse.

| ID | Aussage | Beweisgrundlage | Folgen | Offen |
|---|---|---|---|---|
| R01 · P/R · Ä | $m$ Kopien ab n genau bei $2^{mA+1}\mid qn-z_0$. | 02, 03, G03 → R01 | Jede endliche Wiederholung hat offene Starts. Ein fester Start für alle m ist äquivalent zur Rückkehr. | Welche offenen Starts halten zusätzlich die Rangfolge? |
| R02 · R · I/Ä | Ein Abstand über l Schritte mit Summe H hat Nenner $q/\gcd(q,2^H-3^l)$. | 02, G03, Rotationen → R02 | Ein teilerfremder Verbindungsfaktor lässt q vollständig sichtbar. R03–R05 testen ausgewählte Abstände. | Welche Ranglücken sehen q? |
| R03 · R mit $N\ge7$ · N | Mindestens $\lceil(5k-3A)/2\rceil$ Verbindungen aufeinanderfolgender Anstiegsstarts tragen q. | D01, G01, R02 → R03 | Einzelanstieg und Block (1,2) genügen für die Messung. R05 bindet die Messung an Schnitte. | Welche Starts sind Extremstellen? |
| R04 · R binär, $k>4$ · Ä | Das kgV der Abstandnenner zwischen Starts gleicher Exponentenpaare ist q. | E03, C06, R02 → R04 | Höchstens zwei ausgewählte Abstände genügen. Ganzzahligkeit aller dieser Abstände entscheidet den Schluss. | Welche weiteren Alphabete erlauben dies? |
| R05 · R mit $N\ge7$ · N/Ä | Mindestens $(5k-3A-3(r-s)-E-2(r-c_h))_+$ Verbindungen wie in R05 an Schnitt h. | R03, D02, J02, B01, Q08 nur in Z → R05 | Unter $4M<9N+5$ queren alle Anstiege denselben maximalen Schnitt. Dort hat ein Abstand zweier (1,2)-Starts Nenner q. | Was folgt bei nichtpositiver Zählgrenze? |
| R06 · R · N | $q(M-N)\ge(2/3)k^{1/\theta(A/k)}$. | E04, E05, I01, G03 → R06 | Das Vorfenstergewicht begrenzt die Länge. Zu kleine rationale Spanne schließt ganze Werte aus. | Wie stark wirkt eine eingeschränkte Symbolmenge? |
| R07 · F · N | Bei $k\to\infty$ gilt $(M-N)/k\to\infty$. | R06, H01, H02, G01 → R07 | Beschränkte relative Höhe erzwingt $k/N\to0$. Dann H04, Q06 und schließlich Aufrundung von $k\log_2 3$. | Welche hohen Familien bleiben möglich? |
| R08 · Z eng · N | $N+384(v-1)\le(8L-5)/9$, $(32N-23)/27+1536(u-1)\le L$. | Q08, A01, B01, C01, 02 → R08 | Zwei Startgitter binden Phasen an zulässige Intervalle. R09 liest die Vorgeschichte jeder Talstelle. | Wie überlagern sich beide Teilintervalle? |
| R09 · Z eng · N | $s\le(27(L-N)/48)^\sigma$ bei $9^{-\sigma}+27^{-\sigma}=1$. | R08, Q08, E07, D02 → R09 | Gestoppte Talvergangenheiten sind präfixfrei. Im engen Bereich gilt $k=O(N^\sigma)$ mit $\sigma<1/3$. | Wie wirken die beiden tatsächlichen Phasenhäufigkeiten? |

## Runde 15 · Gemeinsame Nennertests und Fenstergrenzen

[Kontrolle R06–R09](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md) · [S01–S04](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_15.md) · [S05–S07](COLLATZ_SYNERGIEN_RUNDE_15.md)

R06–R09 sind in ihren ursprünglichen Bereichen **BESTÄTIGT**. In R09 wird aus R08 nur die gemeinsame Talstruktur benötigt. Die 140 früheren IDs bleiben unverändert. **BEWIESEN** sind die folgenden Aussagen in den jeweils angegebenen Modellen. R, Z und die enge Höhenannahme wie in Runde 14. $X=M-N$, $T$ aus P10, $H_0,H_1$ aus den Symbol- und Übergangshäufigkeiten in S05, $\eta(p)$ aus S07. Für R sind die normierten Abstände diejenigen der $z_i=qx_i$.

| ID | Aussage | Beweisgrundlage | Folgen | Offen |
|---|---|---|---|---|
| S01 · R · N/H | Für das kgV e ausgewählter Abstandnenner gilt bei Rang zwei $q/e\mid\gcd(D,2^m-1,3^m-1)$ mit m als ggT der Minoren der Zeit- und Budgetzeilen samt Periodenzeile. | 02, G03, R02 → S01 | Bei m bis 3 ist e gleich q. Gemeinsamer Test auch bei Einzelkürzungen. | Wann entstehen kleine Minoren in gemeinsamen Fenstern? |
| S02 · R mit $N>1$ · Ä | Benachbarte verschiedene Testblöcke (1) und (1,2) haben normierte Abstände mit ggT 4. Ihre Rotationszählerdifferenzen haben ggT $4D/q$. | 00, 02, D01, R02, R03 für die Anzahl → S02 | Gemeinsame Endpunkte legen die Differenzrekursion fest. Der gemischte Test entscheidet die Ganzzahligkeit. | Welche Wörter erzwingen einen Wechsel? |
| S03 · R mit $N\ge7$ · N | $m_1(N+1)/2+m_2(N+5)/8\le(r-m_1-m_2)((2M-1)/3-N)$ und $\sum b_h\ln((y_{h+1}-1)/(y_h-1))=m_2\ln(4/3)$ für gemeinsame Querungen der V-Verbindungen. | B01, J02, R03, S02 → S03 | Markierte Testkanten bilden Pfade. Ein Schnitt trägt mindestens die aufgerundete mittlere Anzahl von V-Verbindungen. | Wann fällt er mit dem Q05-Maximum zusammen? |
| S04 · R · H | Für Paarstartabstände mit kgV e der Nenner gilt $q/e\mid 3^{\lvert j\rvert}-2^{a\lvert j\rvert}$ bei alternierender Lauflängensumme j im Flankengraphen. | 01, G03, R02, R04 als Vergleich → S04 | Geschlossene Kantenzüge schränken verborgene Nennerfaktoren ein. Einheitsdifferenz für Symbol 1 oder 2 genügt. | Welche Graphen folgen aus der Budgetgrenze? |
| S05 · R · N | Mit $l=1+\lfloor\log_3(qX/T)\rfloor$ gilt $\ln k\le H_0+(l-1)H_1$ und $qX\ge(T/3)k^{1/\theta(\rho)}$. | E04, E05, I01, P10, R06 → S05 | Übergangshäufigkeiten begrenzen mögliche Fensterzahlen. B07 liefert eine wortbasierte Ausschlussprüfung. | Lässt sich der Gewinn gleichmäßig abschätzen? |
| S06 · R · N | Für jede Teilmenge I mit mindestens zwei Stellen gilt $qX_I\ge(T/3)(\# I)^{1/\theta(\rho_I)}$ mit der tatsächlichen lokalen Fenstermittelhöhe. | S05, R06, J02, Q03 und Q05 bei Anwendung in Z → S06 | Am Schnitt gilt zugleich die obere Intervallgrenze. Q10 und R05 betreffen dieselben querenden Starts. | Welche lokale Mittelhöhe erzwingt die Ranglage? |
| S07 · Z eng · N/F | $k\le12(X/2)^{\eta(p)}$ für $p=(2A-3k)/(2k-A)$. Bei wachsendem k liegt der Grenzwert von $\eta(p)$ strikt unter dem Exponenten von R09. | R06, R08, R09 zum Vergleich, R07 im Grenzwert → S07 | Die Phasenhäufigkeiten beschränken die Vielfalt der Fenster. Streng kleinerer asymptotischer Exponent in der engen Familie. | Welche Abfolge der Phasentypen verbessert die Grenze weiter? |

## Runde 16 · Universelle Reichweite und Extremabstände

[Einordnung der 147 Alt-IDs](COLLATZ_UNIVERSALITAET_RUNDE_16.md) · [T01–T05](COLLATZ_SYNERGIEN_RUNDE_16.md) · [T06–T09](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_16.md) · [Lücken](COLLATZ_FEHLENDER_BAUSTEIN_RUNDE_16.md)

**BEWIESEN** unter den angegebenen Hypothesen. Nur in diesen Zeilen bezeichnen $H=\log_2(M/N)$, $\alpha=\log_2 3$, $E=A-k\alpha$, $t=k/\gcd(A,k)$, $X=M-N$ und J eine positive ganze Gruppenzahl. $K=1+\kappa$ aus N03. T02 und T03 nutzen den veröffentlichten Satz von Matveev. Die alten bedingten Aussagen zum Grenzfall $M/N\to2$ bleiben dokumentiert. T02 schließt diese Familienannahme für Z aus. Die alten Beweisformeln bleiben unverändert.

| ID | Aussage | Beweisgrundlage | Folgen | Offen |
|---|---|---|---|---|
| T01 · R bedingt · N | Bei $1\le H+1/J+E<2$ gilt $\log_2(k/J)\le(l+1)(H-1+2/J+E+1/t)$ mit $l=1+\lfloor\log_3(qX/2)\rfloor$. | 02, E04, G01, R06 → T01 | Ganzzahlige Präfixsummen besitzen je Position höchstens zwei Möglichkeiten. T02, T03 und T09 binden die Zahl der Doppelwahlen. | Wie viele Wahlen bleiben unter den Restklassen frei? |
| T02 · F · N | Für Z mit $N\to\infty$ oder $k\to\infty$ gilt $\liminf M/N\ge2\cdot3^{1/K}$. | T01, J06, R07, N03 mit Matveev → T02 | Annäherung an die doppelte Höhe ist ausgeschlossen. Der Familienzweig von N02 mit Limes 2 entfällt. | Wie weit lässt sich die Grenze erhöhen? |
| T03 · Z · N | $M-2N>cN$ mit der expliziten absoluten Konstante $c>0$ aus T03. | T01, J06, G01, R06, N03 mit Matveev → T03 | Eine feste relative Zone über 2N ist leer. T07 ergänzt Restklassen und Längengrenze. | Ist eine schärfere endliche Konstante erreichbar? |
| T04 · R · I/N | Für b Schritte vor einer Gruppe in $[Y,Z_0]$ gilt $a_M+\log_2(N/Z_0)/b\le\rho_I\le a_N+\log_2(M/Y)/b$, $a_x=\log_2(3+1/x)$. | 01, C08, E04, G01 → T04 | Randwerte kontrollieren die örtliche mittlere Exponentenhöhe. Bei beschränkter relativer Höhe gleichmäßiger Grenzwert für wachsende b und N. | Was gilt bei großer relativer Höhe und niedriger Schwelle? |
| T05 · Z · N | An jeder maximal belegten Schwelle beginnen mindestens $\lceil C/\lfloor\log_2((3M+1)/N)\rfloor\rceil$ Querungen mit gleichem Paar. | B03, Q01, Q02, Q05, Q10, S06, T04 → T05 | Ohne Wiederholung wächst die nötige logarithmische Höhe mindestens wie die Wurzel aus k. Bei beschränkter Höhe superlineare Spanne der gemeinsamen Gruppe in wachsenden Familien. | Welche Paare tragen den ganzen Nenner? |
| T06 · R mit $N>1$ · Ä/N | Für jeden Anstieg ist das kgV der überquerten Ranglückennenner q. Jeder volle Primzahlanteil von q tritt in mindestens $\lceil r/C\rceil$ Lücken auf. | N05, N06, R02, S01, J02 → T06 | Der Zeilenverband enthält (1,1). Die Rangzählerdifferenzen haben gemeinsam mit D den ggT $D/q$. | Ist dieser ggT stets kleiner als D? |
| T07 · R · I/Ä | Die Nenner von $M-N$ und $M-2N$ haben kgV q und teilerfremde Kürzungsfaktoren relativ zu q. | 02, G03, R02 → T07 | Jeder Primzahlanteil bleibt mindestens einmal vollständig erhalten. T03 und S05 schränken in Z denselben Abstand ein. | Welcher Rest ist am Extrempaar unvermeidbar? |
| T08 · R bedingt · N/H | Bei $N\ge7$ und unvollständiger Erkennung durch Paarstarts gilt $k\le m(7+4\ln(M/N)/\lambda)$ mit m Exponenten ab 3 und $\lambda$ aus T08. | R02, R04, S04, G01 → T08 | Innere binäre Läufe haben fixe Längen pro Symbol. Bei beschränkter Höhe und $m=o(k)$ schließlich vollständige Erkennung. | Wie wirkt eine positive Dichte großer Exponenten? |
| T09 · R bedingt · N/H | Unter T01 mit $k>J$ gilt $q\ge2(k/J)^{\alpha/\Psi}/(9X)$ mit $\Psi=H-1+2/J+E+1/t$. | T01, T07 für den Extremtest → T09 | Eine rechte Seite über eins schließt Z aus. Die Extremabstände erkennen gemeinsam die erforderliche Nennergröße. | Welche weiteren Wörter überschreiten die Grenze? |
