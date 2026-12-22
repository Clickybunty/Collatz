# Gegebenheitenregister

[Runde 49](COLLATZ_RUNDE49_ABSCHLUSS.md) · [Graph](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_49.md) · [Prüfung](COLLATZ_RUNDE49_LEAN_PRUEFUNG.md)  
G49. Die Rangkosten verlangen den gemeinsamen Rastervergleich. Die [Abdeckung bei r gleich null](COLLATZ_RUNDE49_POSITIVES_R.md) ist ein endliches Zertifikat bis exklusiv 2 hoch 39.

## Nachtrag 48

G-R48.1 bis G-R48.6 verweisen auf die gleichnamigen [Katalogbedingungen](COLLATZ_BEDINGUNGSKATALOG.md). Unmittelbar festgelegt sind die Mindestkosten einer gegebenen Defizitdeckung, lokale Injektivität, Defektgitter und notwendige Hochlaufzahlen. Mittelbar folgt eine strengere analytische Kostenregion. Nicht festgelegt sind ein positives r für alle Minima, eindeutige Höhen aus bloßen Phasenintervallen oder der Ausschluss jeder geschlossenen Bahn. [Beweisabhängigkeiten](COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_48.md) · [Kontrollen](COLLATZ_RUNDE48_WIDERLEGUNGSPRUEFUNG.md)

[Einzelprüfungen](COLLATZ_EINZELPRUEFUNG_ALLER_BEDINGUNGEN.md) · [Katalog](COLLATZ_BEDINGUNGSKATALOG.md) · [Neue Beweise](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_10.md)

Die Kennung G-ID ist eine Sicht auf dieselbe ID im Katalog und im Prüfregister. Sie wird nicht erneut als Bedingung gezählt. Die zugehörige Ausgangsaussage und die genannten Nachweise sind gemeinsam zu lesen. „Unmittelbar“ meint die durch den Ausgangssatz festgelegte Größe oder Einschränkung. „Mittelbar“ verwendet zusätzlich die genannten Satzvoraussetzungen. Die jeweilige Tabelle nennt die Beweiskette, das Prüfregister die Grenzen der Umkehr. Keine Zeile setzt die Existenz einer weiteren Periode als bewiesen voraus.

Z steht für die hypothetische zusätzliche primitive Periode, P für einen echten Abschnitt, W für ein positives Exponentenwort, F für eine gedachte Familie, R für ein rationales Modell. I bezeichnet eine Identität, Ä eine Äquivalenz, H eine hinreichende Bedingung, N eine notwendige Bedingung und V eine Hypothese. Alle Einträge außerhalb des Abschnitts O sind in ihrem jeweiligen Modell **BEWIESEN**. O01 und O02 sind **WIDERLEGT** im angegebenen Vergleichsmodell, O03 und O04 sind **OFFEN**. Der Abschnitt O hält deshalb nur die Grenze der jeweiligen Schlussfolgerung fest.

## Neue Gegebenheiten der Runde 10

Jede Kennung nennt die Voraussetzungen und verweist zugleich auf den Beweis unter der ID ohne das vorangestellte G-. Alle zehn Fälle verknüpfen mehrere Eingaben. Die Katalogzeile bleibt die maßgebliche Form der Voraussetzung.

| Kennung und Bereich | Aussage | Voraussetzungen und Beweis | Unmittelbar | Mittelbar |
|---|---|---|---|---|
| G-N01 · Z · Ä/N | Bei $0<\delta<N/2$ gilt am ersten erneuten Ausgangsunterschied $S=v_2(3\delta-1)-2$. | A01, B01, B03, J06, V2 → N01 | Der erste Unterschied fixiert die Halbierungssumme, mit bekanntem Präfix gilt die Rückrichtung. | N02 und N04 binden Tiefe und Überschuss. |
| G-N02 · Z/F · N | Für $\delta<N/2$ gilt $N<3\delta\,2^{v_2(3\delta-1)}/2$. Bei $M/N\to2$ wachsen beide Bewertungen $v_2(3\delta-1)$ und $v_3(\delta)$ gegen unendlich. | N01, L05, 02, C08, M04 → N02 | Zwei Bewertungen legen zwei mögliche Restklassen im gemeinsamen Modul fest. | N04 koppelt die Phasen an beide Richtungen. |
| G-N03 · Z/F · N | Für die Konstante $\kappa$ aus N03 gilt $\delta>3N/(4[\mathrm e(1+2\log_3 N)]^\kappa)$ und $N<k(2\mathrm e k)^\kappa/3$. | M04 bzw. G01 und G09 mit Matveev → N03 | Die additive Lücke übertrifft asymptotisch jede feste Potenz $N^{1-\eta}$ für $\eta>0$ im Verhältnis. | Eine Familie mit $\delta=O(N^{1-\eta})$ ist ausgeschlossen. |
| G-N04 · Z/F · N | Bei $4M<9N+5$ und $M-1<(4/3)^3(N-1)$ gemäß M05 liegen $w-2$ und $m_j$ jeweils zwischen $2n-\lceil n/2\rceil$ und $2n-\lfloor n/3\rfloor$ für $n=h$ bzw. $j$. | M05, N01, N02, M04 → N04 | Beide Wege enthalten isolierte Anstiege und kurze Abstiege. | Bei $M/N\to2$ ergeben sich zwei gekoppelte logarithmische Grenzwerte. |
| G-N05 · Z · I/Ä/N | Die volle Matrix $W$ bestimmt die Rangpermutation und umgekehrt. $W_{ht}\ge\max(0,c_h-\lvert h-t\rvert,c_t-\lvert h-t\rvert)$. | J02, L01, L02, V4 → N05 | Jeder Eintrag zählt einen konkreten Überschuss bei zwei Schwellen. | N06 nutzt die Nebendiagonalen und schärft L04. |
| G-N06 · Z · I/Ä/N | Für $I=(a,b]$ gilt $c(I)=W_{bb}+W_{aa}-W_{ab}-W_{ba}$. Der Verlust in J05 ist $3\sum g_hW_{ht}g_t$. | N05, J05, L03, G10 → N06 | Alle echten Teilmengen müssen einen Austritt haben, äquivalent zur Transitivität einer Permutation. | Bei einer mehrfach gequerten Schwelle folgt eine strikte Verbesserung der diagonalen Grenze. |
| G-N07 · Z · N | Für jede Abstiegsphase gilt $e_i\le b_i=\lfloor\log_2((M+1/3)/((4/3)^{h_i}(N-1)+4/3))\rfloor$. | K03–K06, M03 → N07 | Jede Phasenauswahl trägt höchstens die Summe ihrer Kapazitäten. | Die kleinsten zulässigen diskreten Kostenzuwächse verschärfen das gemeinsame Verlustbudget. |
| G-N08 · Z · I/Ä/N | Schichtzahlen $n_h$ geben für $h\ge1$ genau $n_h-n_{h+1}$ Exponenten der Höhe $h$. Benachbarte gewöhnliche Werte erfüllen $z'\le2z$, ungerade $y_{i+1}\le(3y_i+1)/2$. | 01, B06, G05, J02 → N08 | Die vollständige Periode zerfällt in Schichten mit bekannten Kernen. | N10 schärft die Produktgrenze je Schicht. |
| G-N09 · Z · I/N | Für $c$ Zentren gleicher Vergangenheit und Zukunft mit Spanne $d$ enthält das Bildintervall zur Zeit $t$ höchstens $1+\lfloor(\rho_t d+1)/3\rfloor$ und mindestens $c$ Zustände. | M01, M02, C03, C06, E07, L03 → N09 | Alle Gruppenmitglieder behalten ihre Reihenfolge und überqueren gemeinsame Schnitte gleichgerichtet. | Existiert ein gemeinsamer Schnitt, gilt $s\ge c$ und N06 erfasst seine Kreuzterme. |
| G-N10 · Z/F · N/Ä | Die geordnete Schichtproduktgrenze in N10 verschärft G08. Bei beschränktem $M/N$ gilt $R\to1\iff k/N\to0$. | F08, G08, N08, C03, G01, G09 → N10 | Verschiedene Kerne verringern den maximalen Beitrag pro Schicht. | Die Umkehr von H04 gilt mit Höhenbindung und ohne diese zunächst für $k/M\to0$ als Folge. |

## Bereits dokumentierte Ausgangspunkte und erneut geprüfte Folgen

## 00–04

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-00 · W · I | Definitionen. $B=B_k=\sum_{i<k}3^{k-1-i}2^{S_i}$ durch Iteration. | Rekursion gibt jedes Gewicht exakt. Basis für alle Wortdaten | 00 → F03 → M03 ordnet die Verluste. |
| G-01 · P · Ä | Eindeutige Abspaltung der Zweierpotenz | Der ungerade Quotient fixiert den Exponenten. Kriterium für einen Block, keine Wahl am festen Zustand | 01 + C04 → M01 → N09 bindet beide Seiten. |
| G-02 · P · I | 00, 01. Multiplikation der Blockgleichung mit $2^{S_i}$ und Induktion | Induktion fixiert den Endwert bei bekanntem Start und Wort. Form, liefert alle Präfixtests | 02 + A01 + B01 → N02 begrenzt die linearen Anteile. |
| G-03 · W · Ä | 02 vorwärts. Rückwärts hat $Z_k=3^kn+B$ Bewertung $A$. Aus $3Z_i=Z_{i+1}-2^{S_i}$ folgt $v_2(Z_i)=S_i$. | Rückwärtsinduktion über die Präfixzähler prüft jede Bewertung. Kriterium, genau eine ungerade Startklasse, beliebig große offene Starts | 03 + C01 → M01 → N09 begrenzt Gruppen. |
| G-04 · Z · N | Erster Rücklauf, Determinismus und $U(1)=1$ | Eine frühere Wiederholung verkürzt die Periode. Folge, interne Abbildung ist eine einzige zyklische Permutation | 04 → J02 → N05 und N06 erzwingen Ein- und Austritte. |

## A

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-A01 · Z · N | 01, 04. Bereits $(3N+1)/4<N$ | Zweite Halbierung würde N unterschreiten. Folge, erster Abstand $(N+1)/2$ | A01 + B01 → N01 bestimmt die erste Bilddifferenz. |
| G-A02 · Z · N | A01, C01 und chinesischer Restsatz | Ausschluss der Dreierklasse lässt zwei Klassen. Folge, gilt für jedes lokale Minimum | A02 + K01 → K02 → N02 begrenzt die Breite. |
| G-A03 · Z · N | A01. Sonst $x_2\le(9N+5)/16<N$. Bei $N\equiv3\bmod16$ wäre $x_1\equiv5\bmod8$. | Der zweite Block mit mindestens drei Halbierungen fällt unter N. Folge aus zwei Schritten, auch wenn $x_2=N$ gefordert wäre | A03 + A05 → Präfixprüfung wie K01. |
| G-A04 · Z · N | 01, 04. Eine Halbierung ergäbe Anstieg. Der letzte Schritt in eine ungerade Zahl ist eine Halbierung. | Der letzte Exponent legt den Vorgänger fest. Folge, Vorgängerklassen aus C04 | A04 + B01 → M04 → N03 begrenzt die Rückwärtstiefe. |
| G-A05 · P · Ä | 02 durch Subtraktion. Ist der Koeffizient positiv, ergibt sich eine strikte obere Grenze. | Subtraktion prüft alle echten inneren Positionen. Kriterium, mit 03 exakter offener Minimumstest | A05 + 03 → M01 → N09 verkleinert mögliche Zentren. |
| G-A06 · Z · N | 02 am Suffix. $2^HN=3^tx_{k-t}+B_{\rm suf}>3^tN$ | Der größere Start und der positive Zähler erzwingen Schrumpfung des linearen Teils. Folge für jede Suffixlänge | A06 + 02 → M01 begrenzt Rückwege. |
| G-A07 · Z · N | D03 und D04 | Exakte Anfangslänge und Dreierfaktor am Ende sind lokal. Folge für die beiden Nachbarn desselben Minimums | A07 + D03 → M05 → N04 beschränkt gemeinsame Stücke. |

## B

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-B01 · Z · N | D01, strikte Extremalität | Ankunft und Abgang haben entgegengesetzte Richtung. Folge, $M\equiv1\bmod4$ und $M\equiv2\bmod3$ | B01 + A01 → N01 und M04 verbinden beide Extreme. |
| G-B02 · Z · N | B01, C01. $3\nmid p$ verbietet $2M\equiv1\bmod9$. Kombination mit $M\equiv1\bmod4$. | Die verbotene Hebung modulo 9 entfernt eine Gipfelklasse. Folge, gilt an jedem lokalen Hochpunkt | B02 → K04 → K05 → N07 begrenzt Zusatzschritte. |
| G-B03 · Z · N | 01, $N\le x_{i+1}$ und $x_i\le M$ | Aus dem kleinsten Ziel folgt eine Exponentenobergrenze. Folge, $M/N\ge(2^{\max a_i}-1/N)/3$ | B03 + kleine Breite → binäres Alphabet → N01. |
| G-B04 · Z · N | 02 für den Ausgang. Für den Eingang $2^H=\frac{x_{\rm Start}}M\prod(3+1/x_i)$ und $x_{\rm Start}<M$. | Das Teilprodukt verwendet verschiedene Start- und Zielrollen. Folge, beidseitige Schranken für Fenster | B04 + K03 begrenzt beide Zeitbudgets. |
| G-B05 · Z · N | B01. Bei $a\ge3$ wäre $M=(9x+3+2^a)/2^{a+1}\le(9M+3)/16+1/2<M$ für $M\ge7$. | Zwei Schritte mit starkem Abstieg vor dem letzten Anstieg erreichen M nicht. Folge, schränkt die Art des Zulaufs ein | B05 + B01 → M01 mit eingeschränktem Suffix → N09. |
| G-B06 · Z · I | 01. Gerade Blöcke beginnen bei $3x_i+1$ und fallen bis zum nächsten ungeraden Wert. | Alle geraden Blöcke fallen nach ihrem ersten Wert. Form, vermeidet Verwechslung der beiden Maxima | B06 + G05 → N08 setzt die Schwellenenden fest. |
| G-B07 · Z · N | D01, D03 entlang des Weges zu $M$, Abstiege verkleinern. Zweite Grenze in V1. | Anstiegsprodukt und Phasenbreite liefern getrennte Obergrenzen. Zwei Folgen aus verschiedenen Abschätzungen | B07 + I05 → Abstandsvergleich, K03 trennt Wege. |

## C

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-C01 · Z · N | 01 modulo 3 und Ungeradheit | Modulo 3 entscheidet die Eingangsparität exakt. Folge, Zahl der $2\bmod3$-Zustände gleich Zahl ungerader Exponenten | C01 + Binärbedingung → M04 → N03. |
| G-C02 · Z · N | Ein gemeinsamer Teiler teilt $2^{a_i}x_{i+1}-3x_i=1$ | Die Eins erzwingt Nachbarteiler 1, allgemein entscheidet der Teilzähler. Folge. Für Abstand $t$ gilt sogar $\gcd(x_i,x_{i+t})=\gcd(x_i,B_{\rm Teil})$ nach 02 und Ungeradheit | C02 + F03 prüft gemeinsame Teiler entlang längerer Kontexte. |
| G-C03 · Z · N | C01. Zwei erlaubte Stellen je Sechsergruppe, dann Paarbildung | Zwei Plätze pro Sechsergruppe begrenzen die lokale Dichte. Folge, lineare Mindestspanne | C03 + C06 → N09, C03 + N08 → N10. |
| G-C04 · P · Ä | 01 rückwärts. Der Quotient ist positiv ungerade. Für $3\nmid x$ bleiben zwei Klassen modulo 6, da 2 modulo 9 Ordnung 6 hat. | Der gewählte Exponent fixiert das Urbild, modulo 9 scheidet eine Hebung aus. Kriterium für eine Kante, keine ganze Periode | C04 + 03 → M01 → N09. |
| G-C05 · Z · N | $3(4u+1)+1=4(3u+1)$, dann 04. Alle weiteren Vorgänger desselben $x$ entstehen bei $a\mapsto a+2$ durch diese Vorschrift. | Gemeinsames Ziel verletzt interne Injektivität. Folge, begrenzt die Dichte sortierter Werte | C05 + 04 → G10 mit Transitivität → N06. |
| G-C06 · Z · N | 01, Kreuzmultiplikation | Positive Steigung erhält den Rang innerhalb einer Klasse. Form, verbindet Ränge und Exponenten | C06 + E07 → N09 schränkt die Wanderung einer Gruppe ein. |
| G-C07 · Z · N | 04. Ein $k$-Zyklus ist Produkt von $k-1$ Transpositionen. | Die Parität folgt aus der Transpositionszerlegung. Folge, die Mengenabbildung allein könnte mehrere Zyklen tragen | C07 + J01 → N05 liefert die ganze Rangabbildung. |
| G-C08 · P · I | 01, Kürzen | Das Verhältnis bestimmt bei gegebenen Enden die Zweierpotenz. Form, liefert Extremaltests und G01 | C08 + 02 → lineare Fehlerkontrolle in N02. |

## D

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-D01 · P · Ä | 01, $x' -x=((3-2^a)x+1)/2^a$ | Das Vorzeichen entscheidet Anstieg oder Abstieg genau. Kriterium, zugleich $x\equiv3$ bzw. $1\bmod4$ | D01 + J02 → L01 → N05 legt die Diagonale fest. |
| G-D02 · Z · N | D01, geschlossene nichtkonstante Bahn, Zählen und G01 | Zählen ergibt die exakte Differenz von Anstiegen und Extras. Identität mit strikter Folge. Insbesondere $r\ge2k-A$, $d\le A-k$. | D02 + K05 → K06 → N07 beschränkt Verteilungen. |
| G-D03 · P · Ä | Ein Anstieg erfüllt $2(y+1)=3(x+1)$ und senkt die Bewertung um eins bis zum Wert 1. | Jeder Anstieg senkt die Bewertung der verschobenen Zahl um eins. Kriterium, $x\ge2^{l+1}-1$, $3^l\mid x'+1$ | D03 + M05 → N04 begrenzt Einsen je Stück. |
| G-D04 · P · N | $2^a(y-1)=3(x-1)+4-2^a$. Bei Gleichheit $4^h(x'-1)=3^h(x-1)$. | Der negative Zusatz verschwindet genau bei lauter Zweien. Folge, $4^h\mid x-1$ und $3^h\mid x'-1$ im Gleichheitsfall | D04 + F07 → M03 → N07 begrenzt Phasenkosten. |
| G-D05 · Z · N | Zyklisches Gruppieren von D01. Jede Grenze wechselt das Vorzeichen. | Wechsel der Vorzeichen gibt gleich viele Gipfel und Täler. Folge. Längste Phasen mindestens $r/s$ bzw. $d/s$. | D05 + L01 → N05 bindet Schwellen an s. |
| G-D06 · Z · N | D03–D05 auf jede Phase, dann summieren | Jede Phase ist durch beide Extremwerte begrenzt. Folge, bindet Phasenzahl an beide Extrema | D06 + K04 → K05 → N07 verteilt Höhenverluste. |
| G-D07 · Z · N | D02, jeder Abstieg trägt höchstens $b-1$ zur Extrasumme bei | Pro Abstieg sind höchstens b−1 weitere Halbierungen verfügbar. Folge, viele oder starke Abstiege | D07 + B03 → untere Abstiegszahl, N07 verfeinert nach Phasen. |

## E

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-E01 · Z · N | D02 und Verteilung der $A-k$ Extraschritte | Die Extrasumme begrenzt jede Häufigkeit. Folge, keine konstante Einzelobergrenze aus dem Mittel allein | E01 + N08 identifiziert die Schichtzahlen als begrenzte Häufigkeiten. |
| G-E02 · Z · N | D01, zusätzlich mindestens $0+1+\cdots+(v-1)$ | Die kleinsten verschiedenen Exponenten verbrauchen das geringste Budget. Folge, Alphabetgröße höchstens von Ordnung $\sqrt k$ | E02 + B03 begrenzt das Alphabet auf zwei Weisen. |
| G-E03 · Z · N | Eine echte Wortpotenz wäre Wiederholung derselben streng wachsenden affinen Blockabbildung. Nach einer ersten Verschiebung in eine Richtung folgt immer dieselbe Richtung. | Eine streng wachsende Wiederholungsabbildung kann keinen nichttrivialen Umlauf haben. Folge, verbietet jede echte Teilperiode | E03 + E04 → E08 → J06 → N01. |
| G-E04 · W · I | Doppelte Zählung und Subtraktion | Verschobene Fenster tauschen genau zwei Randterme. Form, konstante Summen für $0<l<k$ verletzen E03 | E04 + E03 schließt konstante echte Fensterlängen aus. |
| G-E05 · W · N | E04. AM-GM für $2^{-H_i}$, während die Summe der Gewichte verschiedener Wörter höchstens $(\sum_{a\ge1}2^{-a})^l=1$ ist. | Die Summe der Gewichte verschiedener Wörter ist höchstens eins. Folge, keine Suche. Keine Annahme eines festen Alphabets. | E05 + I01 erzwingt Breite, bei bekanntem Kontext zusätzlich N09. |
| G-E06 · W · I | Periodische Fortsetzung der Phase, dann Differenz zweier Phasen | Differenzen periodischer Phasen begrenzen jede Fenstersumme. Form mit Extremalfolge, liefert B07 und I04 | E06 + E08 → I04 mit striktem Verlust. |
| G-E07 · Z · N | 02 subtrahiert auf beiden Seiten des Schnitts, Ungeradheit. V2 schärft den Zweieranteil. | Subtraktion trennt die beiden Zeitrichtungen. Folge, verknüpft beide Zeitrichtungen | E07 + V2 → L03 → N06 und N09. |
| G-E08 · Z · N | E03, E04 und V6 | V6 beseitigt beide Fälle des gemeinsamen Teilers. Echte Wortbeschränkung, kein bloßes Umsortieren | E08 → J07 → J06 → M04 → N03. |

## F

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-F01 · P · I | Division, beide Nenner wachsen | Beide relativen Anteile bestimmen x einzeln über Inversion. Form. Am Minimum sind beide maximal, bei 1 sind sie 1 und $1/4$. | F01 + D01 → F06 unterscheidet den direkten Anteil. |
| G-F02 · P · Ä | $(2^a-3)x=1$ | Die positive Faktorisierung von 1 lässt nur einen Block. Kriterium für Einzelfixpunkte, keine Aussage für gemischte Wörter | F02 + 04 → G03 trennt den Fixpunkt von längeren Wörtern. |
| G-F03 · W · I | 00, Trennen der Summe | Trennung der gewichteten Summe gibt die Verkettung. Form, Reihenfolge bleibt in den Gewichten | F03 + C01 → M01 → N09. |
| G-F04 · P · I | 01, 02 und $1-f_i=3x_i/(2^{a_i}x_{i+1})$ | Teleskopieren bestätigt die strikte Zunahme. Form, das Rückkehrziel $1-3^j/2^{S_j}$ bewegt sich ebenfalls | F04 → F05 zeigt das bewegliche Ziel. |
| G-F05 · P · Ä | F04, Auflösen von $(1-\widehat f_0^{(j)})\prod_{1\le i<j}(1-f_i)=3^j/2^{S_j}$ | Für j mindestens 1 ist Nullfehler exakt Rückkehr. Äquivalenz, Fehlergitter enthält null | F05 ↔ G02 auf echter Strecke, keine weitere Einschränkung. |
| G-F06 · P · N | D01. Für $z=x_{i+1}\ge5$ ergibt $x_{i+2}\le(3z+1)/2$ das Verhältnis zur rechten Seite $(f_{i+1}\oplus f_{i+2})/f_i\ge10z/(9z+5)$. Bei $z=5$ ist die Abschätzung strikt wegen $v_2(16)=4$. | Einsetzen der größtmöglichen nächsten Zahl gibt die Quote, im Grenzfall ist der Schritt strikt kleiner. Direkte Verknüpfung ist ein anderes Problem als F05 | F06 + F04 schließt direktes Treffen durch ein oder mindestens zwei spätere Beiträge aus. |
| G-F07 · W · I | 00, genau diese Präfixsummen steigen um 1 | Nur die überdeckten Präfixgewichte verdoppeln sich. Form mit Ordnungsfolge. Der Start bleibt dabei im Allgemeinen nicht zulässig. | F07 → M03 → N07 quantifiziert die Verteilungskosten. |
| G-F08 · P · I | Direktes Einsetzen | Die Verschiebung macht Zusatzhalbierungen affin. Form, alternative Zählung der $A-k$ Zusatzeinheiten | F08 → G08 → N10 verteilt Beiträge nach Schichten. |

## G

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-G01 · Z · I/N | C08 über die Periode und Verschiedenheit | Das Produkt teleskopiert, verschiedene Extreme geben strikte Grenzen. Produktform äquivalent zur Rückkehr auf echten Wegen, Extremalschranken schwächer | G01 + G09 → N03 und N10 verknüpfen Länge und Minimum. |
| G-G02 · P · Ä | 02 mit $j=k$ | Subtraktion am Ende entscheidet den Schluss. Kriterium für echte Strecke, gleichwertig mit F05 | G02 + Rotation → G03, F05 ist äquivalent. |
| G-G03 · W · Ä | V1, Rotationsformel. Exakte Bewertung und Minimum folgen dann automatisch. | Der gemeinsame Nenner aller Rotationen entscheidet Ganzzahligkeit. Vollständiges Wortkriterium. Für eine vorgegebene Anfangslage bleibt die Wahl der Minimumsrotation zu prüfen. | G03 + E03 → J01 → N06 schließt mehrere Komponenten aus. |
| G-G04 · Z · I | 01 und Binomialsatz | Binomialentwicklung ergibt jedes reine Potenzmoment. Allgemeine Momentenform, $h=1$ gibt $\sum_i(2^{a_i}-3)x_{i+1}=k$. | G04 für h=1 mit lokaler Gewichtung → J05 → N06. |
| G-G05 · Z · I | V3, disjunkte Blockzerlegung | Disjunkte Kerne erklären Summe und Produkt. Form, Mittelwerte durch Division durch $k+A$ bzw. entsprechende Wurzel | G05 + B06 → N08 → N10 verfeinert nach Schichten. |
| G-G06 · Z · I | Teleskopieren, positive Änderungen sind nach D01 $(x_i+1)/2$ | Die Gesamtvariation ist das Doppelte aller Gewinne. Form, mindestens $2(M-N)$ und höchstens $2s(M-N)$ | G06 + L03 → N06 ergänzt Querprodukte. |
| G-G07 · Z · I | Ausmultiplizieren und zyklisches Umordnen | Das Ausmultiplizieren eliminiert die Zeitordnung. Form, Produkt der Differenzen siehe V2 | G07 + V2 vergleicht quadratische Summe und Produkt über AM-GM. |
| G-G08 · Z · N | F08. Vor jeder der $A-k$ Zusatzhalbierungen steht $w\ge2N$, bei $E$ davon $w\ge4N$. Teleskopieren gibt $R=\prod(1+1/(w+1))$. | Zusatzhalbierungen liegen auf verschiedenen Höhen. Folge, nutzt tatsächliche gerade Werte | G08 + N08 → N10 ordnet die Kerne je Schicht. |
| G-G09 · Z · N | C03, G01. Sortiert ist $y_{i+1}\ge N+2i$. Faktoren höchstens $(3N+i+1)/(3N+i)$ für $0\le i<k$. | Die sortierten Faktoren werden durch ein Teleskopprodukt dominiert. Folge, teleskopierende Längengrenze | G09 + G01 → N10, mit Matveev → N03. |
| G-G10 · Z · Ä | Surjektivität auf der endlichen Menge bedeutet Permutation. Die Einbahnbedingung sichert Transitivität. | Endliche Surjektivität und eine einzige Bahn geben eine Permutation mit einem Zyklus. Mengenkriterium, nicht bloß Invarianz | G10 ↔ J01 → N06 Teilmengenkriterium. |

## H

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-H01 · F · N | G01 und $\log(1+t)<t$, natürliche Logarithmen | Logarithmieren begrenzt den mittleren Überschuss. Folge. $(r-E)/k\to2-\log_2 3$. Keine entsprechende Gleichheit für $r/k$ allein. | H01 + D02 → M05 → N04. |
| G-H02 · F · N | Verschiedene Zyklen haben disjunkte Minima. Bei beschränktem $k$ gibt es nach G01 nur endlich viele Wörter. G09 mit $D\ge1$. Für $M$ gilt in jeder Rotation $S_j\le j+A-k$, dann 00 und G03. | Disjunkte Minima und endlich viele Wörter je Länge erzwingen Wachstum. Folge ohne Obergrenze für die ganze Familie, $k$ wächst mindestens logarithmisch in $N$. | H02 + G09 → N03 verbessert die Größenordnung. |
| G-H03 · F · N | B03, D06 mit $N\ge7$, $k=r+d$, $s\le r,d$ | Begrenzte Höhe beschränkt jede Phasenlänge. Folge. Umgekehrt erzwingt $s=o(k)$ ein unbeschränkt wachsendes Verhältnis. | H03 + K06 → N07, bei beschränkter Höhe auch N10. |
| G-H04 · F · N | G09 und $R>1$ | Die obere R-Grenze konvergiert gegen eins. Folge, $A$ dann schließlich die kleinste ganze Zahl über $k\log_2 3$ | H04 + G01 → N10 liefert bedingte Umkehr. |
| G-H05 · F · N | B03. Für den zweiten Teil V8, Grenzwerte nur im rationalen Modell. | Der größte Exponent erzwingt Höhe. Einseitige Folge | H05 + K03 verlangt wachsende Hinzeit bei wachsendem Exponenten. |
| G-H06 · Z/F · N | G01 und $t-t^2/2\le\log(1+t)\le t$ durch Integration | Integration liefert einen nichtpositiven Rest zweiter Ordnung. Folge mit kontrolliertem Rest, relative Abweichung vom linearen Hauptterm höchstens $1/(6N)$ | H06 + N10 kontrolliert den Kehrwertsummengrenzwert. |

## I

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-I01 · Z · N | E07 an Starts und Enden, je $c$ verschiedene Werte in einer Klasse | Die Starts und Enden sind jeweils in einer Restklasse. Folge, kombiniert mit E05 und B07 | I01 + M02 → N09 bindet zusätzlich Zwischenlagen. |
| G-I02 · W · H | F03, $D$ ungerade, für einen Schlussblock $B(v)=1$ | Ein gemeinsamer Teiler bleibt im ersten Summanden und fehlt im zweiten. Hinreichend für Ausschluss, nicht als notwendiger Konflikt vorausgesetzt | I02 + F03 prüft jeden Schnitt, kein neuer allgemeiner Konflikt. |
| G-I03 · Z · N | G06 und $N\le x_i\le M$ | Gesamtgewinne liegen zwischen den Extremabschätzungen. Folge, verknüpft Häufigkeiten und Höhe | I03 + K04 → L03 → N06 nutzt Lücken statt bloßer Höhe. |
| G-I04 · Z · N | E06 in der Rotation am Phasenmaximum, G03, $N$ ist kleinster Rotationswert, strikte Form in V6 | Das Phasenmaximum dominiert den kleinsten Rotationszähler, E08 verbietet Gleichheit. Folge, die Phasenrotation braucht nicht die Minimumsrotation zu sein | I04 + G02 begrenzt N bei gegebenem Budget. |
| G-I05 · Z · N | E07, V1 | Die Verbindung muss im angegebenen Verhältnisfenster liegen. Gemeinsamer lokaler Test ohne Rechengrenze | I05 + L03 → lokale obere und untere Spanne, N09 prüft Zwischenränge. |
| G-I06 · W · Ä | F03 zweimal. Bei Primzahlpotenzen müssen die Exponentenklassen modulo ihren Ordnungen zusammenpassen und das Restbudget einhalten. | Der vorletzte Exponent wird modular durch den Präfixterm eingeschränkt. Modulares Kriterium, nur für $m=D$ volle Teilbarkeit | I06 + 03 trennt Kongruenz von realer Fortsetzung. |

## J

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-J01 · Z · Ä | 01, C06, G10, V4 | Alle konkreten Werte legen ihre Bildränge fest. Kriterium, Zeitordnung ist durch die komplette Menge festgelegt | J01 + N05 → N06 prüft Transitivität. |
| G-J02 · Z · I/N | 04, C03, V4 | Jeder echte Schnitt tauscht mindestens einen Wert je Richtung. Quantitative Folge über alle Schnitte | J02 + L01 → N05 verbessert die Austauschbilanz. |
| G-J03 · Z · N | G01, J02, V4 | Der strikte Mittelüberschuss folgt aus dem positiven Austausch und fallenden Faktoren. Echte Rangbedingung. Obere Rangenden haben kleineren Mittelwert. | J03 + L02 → N05 verstärkt die Untergrenze. |
| G-J04 · Z · N | J03 und Summation nach Teilen in V4 | Partielle Summation nutzt sämtliche positiven Präfixüberschüsse. Folge, in der Gesamtheit verwandt mit den Rangungleichungen | J04 + L04 → N06 verknüpft gewichtete Lücken. |
| G-J05 · Z · I/N | G04, G07, V3 | Quadratische Änderungen folgen aus der gewichteten Kante und zyklischen Quadratsummen. Identität mit strikten Folgerungen für die Änderungsquadrate | J05 + N05 → N06 liefert Kreuzterme. |
| G-J06 · Z · N | A01, B01, B03, C06, E08 und V5 | V5 und V6 verbinden die Rangrotation mit der Teilbarkeit. Kombination von Extremum, Rangordnung und Ganzzahligkeit | J06 → M04 → N03 verschärft den Abstand. |
| G-J07 · Z · N | E03, E08, V5 | Beide Trennungen würden ein ausgeglichenes Wort erzwingen. Strukturelle Folge selbst ohne Vorgabe des Verhältnisses | J07 + B03 → J06 bei enger Breite. |
| G-J08 · Z · N | E07, C03, V2 | Paarbewertungen und Fakultätsanteil werden durch Maxima kombiniert. Folge, enthält überlappende Fenster ohne Mehrfachzählung | J08 + N09 bindet Produkt und Bildintervalle. |
| G-J09 · Z · N/I | J02, Kantenzählung im Abhängigkeitsgraphen, Abschnitt zum Zusammenwirken, Punkt 3 | Ein einbezogener Rang ändert die Zahl um höchstens eins. Folge, koppelt benachbarte Schwellen | J09 + L01 → N05 macht die fehlenden Matrixdaten sichtbar. |

## O

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-O01 · W · V | E01. $k-1$ Einsen und der Rest am Ende, $A=\lceil k\log_2 3\rceil$ bei hinreichend großem $k$. | Eine konzentrierte Extrasumme widerlegt die absolute Grenze im Wortmodell. Betrifft nur formale Wörter | O01 + B03 zeigt den Bedarf an einer zusätzlichen Höhenbindung. |
| G-O02 · R · V | V8 | V8 erzeugt unbeschränkte rationale Höhe bei binären Exponenten. Keine Widerlegung im ganzzahligen Modell | O02 + H05 trennt im rationalen Modell die Richtungen. |
| G-O03 · Z · V | G03 ist das äquivalente Entscheidungsproblem | G03 entscheidet ein Wort, keine Quantifikation über alle Wörter. Keine zusätzliche bewiesene Restriktion | O03 bleibt auch nach N03 und N06 unentschieden. |
| G-O04 · F · V | H03, H05 liefern Implikationen, keine Existenz | H03 und H05 sind nur konditionale Familienfolgen. Stärker als bloße Existenz eines weiteren Zyklus | O04 würde O03 verneinen, umgekehrt reichte ein einziger Zyklus nicht als Familienbeweis. |

## K

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-K01 · Z · N | 01, A01, A04, A05, C01 | Die Anfangsklasse erzwingt einen dritten Schritt unter das Minimum. Präfixspezialfall plus Rückweg, liefert K02 | K01 → K02 → N02 kombiniert beide Enden. |
| G-K02 · Z · N | J06, A02, B01, B03, C01, K01 | Die Lage plus drei erzwingt einen durch 3 teilbaren Vorgänger. Synergie, verschärft J06 und ergänzt M04 | K02 + M04 → N03 verbindet festen und wachsenden Abstand. |
| G-K03 · Z · N | 01, D01–D03, B03 | Hin- und Rückzeiten folgen aus verschiedenen Koordinaten. Synergie, separate Mindestzeiten für Hinweg und Rückweg | K03 + K04 → N07 begrenzt die Extras je Weg. |
| G-K04 · Z · N | A02, B02, D03–D05 | Zwei Rangschritte kosten bei Gipfeln mindestens 36, bei Tälern 12. Synergie, auch für Phasen über einer Mindestlänge | K04 → K05 → N07 und M05 → N04. |
| G-K05 · Z · N | K04, D05 | Getrennte Sortierung ist nach dem Multiplizieren zulässig. Synergie, schärfer als D06 bei $s>1$ | K05 + M03 → N07 verstärkt den Mindestverlust. |
| G-K06 · Z/F · N | K04, K05, D02, H01, V7 | Die beiden Phasenbudgets addieren sich mit positivem Extragewicht. Synergie, verstärkt die Höhenforderung für $E>0$ | K06 + M03 → N07 diskretisiert das Verlustbudget. |

## L

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-L01 · Z · I/N | J02, J09, D01, D05 | Die Differenz der Schnittzahlen liest Gipfel und Täler ab. Zählidentität und strikte Folge, schärft J09 | L01 + J02 → N05 rekonstruiert mit Zusatzdaten die Permutation. |
| G-L02 · Z · N | L01, V4, J02, G01 | Der minimale Austausch liefert die dreieckigen Gewichte. Synergie, quantifiziert J03 mit Nachbarlücken | L02 → N05 verwendet auch die Nachbardiagonale. |
| G-L03 · Z · N | V2, G06, K04, J02 | Jede Lücke zählt pro positiver Überquerung, Rundung nutzt exakte Zweierpotenzen. Synergie, gewichtet gemeinsame Fenster nach Durchquerungen | L03 + J05 → N06 verstärkt die Momentengrenze. |
| G-L04 · Z · N | L02, L03, J04, J05 | Partielle Summation und positive Lückenquadrate liefern zwei Untergrenzen. Synergie, gemeinsame quadratische Untergrenze nach Normierung | L04 + N05 → N06 ergänzt die gemischten Produkte. |
| G-L05 · Z · N | 01, D01, L01, K04 | Beide Nachbarn erzwingen den Typ an den Rändern. Synergie, Einzelrangtest und Dichtegrenzen | L05 + V2 → N02 begrenzt den Zeitpunkt der ersten Abweichung. |

## M

| Kennung und Bereich | Auslöser, Voraussetzung und Ableitung | Unmittelbare Gegebenheit | Mittelbare Folge oder Grenze |
|---|---|---|---|
| G-M01 · P/Z · Ä | 02, 03, C01, F03 | CRT und die Suffixhebungen genügen lokal bei eingeschlossenem Zentrum. Lokales Kriterium, liefert M02 | M01 + C06 → N09 erweitert auf Gruppen. |
| G-M02 · Z · N | M01, D03 für Gipfel | Jede dritte Hebung ist verboten. Synergie, strikter als einfache Klassenpackung für $c\ge3$ | M02 + N09 begrenzt die Ränge aller gemeinsamen Bilder. |
| G-M03 · Z · N | D04, F07, K04, K05 | Verschieben einer Zusatzhalbierung nach vorne senkt bei festem Ziel den Startwert. Synergie, positiver Verlust bei $E>0$ | M03 + K04 → N07 gibt ganzzahlige Kosten und Kapazitäten. |
| G-M04 · Z/F · N | J06, B03, A04, B01, C01, L05, 01, K02 für kombinierte Grenze | Der erste abweichende Eingang liefert genau die Dreierbewertung. Synergie, bei $L\to2$ wächst die Dreierbewertung unbeschränkt | M04 + N01 → N02, mit Matveev → N03. |
| G-M05 · Z/F · N | D02, D03, B03, C01, K04, H01, H02 | Die schmale Lage schließt Doppelanstiege aus und erzwingt die Gipfelklasse. Synergie, schärft die Gipfelpackung in schmalen Perioden | M05 + N01 + M04 → N04 koppelt beide Richtungen. |

## Runde 11 – Gemeinsame Wirkungen

[Beweis je ID ohne G-Präfix](COLLATZ_SYNERGIEN_GESAMTSYSTEM_RUNDE_11.md) · [Einordnung der Verträglichkeit](COLLATZ_GEMEINSAME_ERFUELLBARKEIT_RUNDE_11.md). **BEWIESEN** im angegebenen Geltungsbereich. Die Zusatzannahmen aus der jeweiligen Aussage gelten für die gesamte Zeile.

| Kennung und Bereich | Aussage | Voraussetzungen und Beweis | Unmittelbar | Mittelbar |
|---|---|---|---|---|
| G-P01 · Z · N | Bei $0<\delta<N/2$ gilt $\min(d,k-d)> \max(j,h)$. | J06, B03, M04, N01 → P01 | Die verglichenen Paare sind von $-j$ bis $h$ streng geordnet. | Beide Wege haben eine Mindestzeit. P03 begrenzt die Überschneidung. |
| G-P02 · Z · N | Im Bereich P01 sind $h=\lfloor\log_3((5/3)2^{w-2})\rfloor$ und $m_j=\lfloor\log_2((7/3)3^j)\rfloor$. | P01, N01, N02, M04, L05 → P02 | Die beiden Bewertungen fixieren beide Schrittzahlen und beide Summen. | P05 bestimmt bei zusätzlicher Größenbedingung auch die inneren Wörter. |
| G-P03 · Z · I/Ä/N | Unter $0<\delta<N/2$ mit $L=j+h+1$ ist die Schnittgröße $(L-d)_++(L-k+d)_+$. Bei Treffern ist $A_+=S_i+m_r-1$ oder $A_-=S_i+1+m_r$ je Weg. | P01, M04, N01, L03 → P03 | Jeder gemeinsame Zeitpunkt erzeugt eine geordnete Dreierkette. | Alle Zerlegungen desselben Weges erzwingen identische Summen, siehe P05. |
| G-P04 · Z/F · N | Im Bereich P01 gilt $k-L\ge\max(2,\gcd(k,d))$. In F dort gilt $L/k\to0$. | P01, J07, 04, nur im Familienzweig N03 oder Zusatzannahme → P04 | Jede Bahn der zeitlichen Verschiebung enthält einen Rangabstieg. | Beidseitige Überlappung scheidet schließlich aus. |
| G-P05 · Z/F · N | Bei P01 und $N>\max((5h/6)2^S,(2j/3)3^j)$ sind $S_i=\lfloor i\log_2 3\rfloor$ und $m_r=\lceil r\log_2 3\rceil$ auf beiden Innenbereichen. | 02, M04, N01, P02, P03, C08 → P05 | Alle inneren Exponenten sind durch Differenzen fixiert. | Ein Wechsel der gebrochenen Ordnung auf einem Überlappungsweg ist ausgeschlossen. |
| G-P06 · Z · I/Ä/N | Der Schnittüberschuss zweier Rangmengen ist die Zahl der Kanten zwischen ihren exklusiven Teilen. | 04, N05, N06 → P06 | Bei je einem Austritt und echtem nichtleerem Schnitt und echter Vereinigung entfallen alle solchen Kanten. | Schnitt und Vereinigung bilden dann zyklische Zeitintervalle. |
| G-P07 · Z · I/N | Über alle positiven Verschiebungen unter $k$ summieren sich die Schwellenmatrizen zu $k\min(a,b)-ab$ je Eintrag. | N05, N06, G07, P01 für Extremfenster → P07 | Jede Verschiebung verbraucht einen Teil derselben Gesamtzahl von Querungen. | Die geordneten Extrempaare begrenzen alle verbleibenden Verschiebungen. |
| G-P08 · Z · N | Für jede Phasenauswahl gilt $\sum H_i(N)+\sum_l a^*_l V(l)\le bM-\sum_l P(l)$ mit den Gewichten aus P08. | K04, M03, N07, D02 → P08 | Gipfel und Folgetäler müssen zugleich in ihre jeweiligen Rangplätze passen. | Die Einzelkapazitäten unterliegen einer gemeinsamen Auswahlgrenze. |
| G-P09 · Z · I/N | Für $b_i=(2^{a_i}-2)/3$ absteigend sortiert gilt $R+2b_*/((N+1)(N+3))\le\prod_i(1+b_i/(y_i+1))$ mit $b_*=\max b_i$. | F08, G01, A01, C03, D02, J07 im Binärfall → P09 | Das Nullgewicht am Minimum erzwingt einen positiven Sortierverlust. | Untere Gleichheit erzwingt im Binärfall den Bruch der zweiten Rangtrennung. |
| G-P10 · W · I/Ä/N | Für primitives Wort mit $D>0,k>1$ teilt der normierte Differenzen-ggT $T$ die Zahl $2^{a_{\min}}(2^b-1)$ mit $b=\gcd_i(a_i-a_{\min})$. Bei Exponenten 1 und 2 im Wort ist $T=2$. | 00, V1, V2, G03 → P10 | Alle normierten Zähler haben einen gemeinsamen invertierbaren Rest modulo T. | Im binären Fall ist die ggT-Prüfung mit $2D$ äquivalent zur Ganzzahligkeit. |

**Revisionsvermerk zu Runde 12.** [Audit der 121 Einträge](COLLATZ_KATALOG_AUDIT_RUNDE_12.md). Bei H06 ist die endliche Restschranke bereits für einen Einzelzyklus gültig. N04 nennt nun beide Höhenannahmen ausdrücklich, P03 den engen Bereich aus P01. Die Formeln und die Zahl der IDs blieben erhalten. [J06 wurde vollständig nachgeprüft](FALSIFIKATION_EXTREMWERTSATZ_RUNDE_12.md). Die [T3-Gleichung](FALSIFIKATION_T3_RUNDE_12.md) ist eine Aussage über den affinen Hinweg.

## Runde 13 · Erzwungene Gegebenheiten

[Beweise und Gegenprüfungen](COLLATZ_NEUE_NOTWENDIGKEITEN_RUNDE_13.md) · [Reanalyse des Altbestands](COLLATZ_REANALYSE_121_BEDINGUNGEN_RUNDE_13.md) · [Anwendungen](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_13.md)

**BEWIESEN** im angegebenen Bereich. $p(c)=3\lfloor(c-1)/2\rfloor+((c-1)\bmod2)$, $V=4p$, $P=12p$, $C=\max c_h$, $g_h=y_{h+1}-y_h$. Alle Summen über Ränge beginnen bei 1. Die Zuordnung zu den alten IDs bleibt erhalten. Bei P10 war im Audit die Rückrichtung für $T=2$ zu stark, siehe Q09. Q08 reduziert die Zusatzannahmen von N04. Q07 enthält eine Zusammenfassung von I02 und eine Häufigkeitsfolge. Die 131 Katalogzeilen bilden keine Unabhängigkeitsbasis.

| ID | Aussage | Herleitung | Direkt | Mittelbar |
|---|---|---|---|---|
| G-Q01 · Z · N | Bei $t$ Paartypen gilt $k-t\ge\max(1,\lceil(2k-A-2)/2\rceil)$. | 00, A02, E04, G01–G03 → Q01 | Ein geordnetes Paar wiederholt sich.  | Q02 aktiviert M02 und N09. |
| G-Q02 · Z · N | Bei $c\ge2$ Treffern eines Paares $(a,b)$ sind die drei Spannen $2n(2^{a+b},3\cdot2^b,9)$ mit demselben ganzen $n\ge p(c)$. | Q01, 02, C01, C06, E07 → Q02 | Die Randzeugen bleiben gleich.  | Drei Rangintervalle hängen an einer Skala. |
| G-Q03 · Z · N | $M\ge(3N+1)/2+6p(r)$ und $r(N+1)+\sum_{j\le r}V(j)\le2s(M-N)-2\sum_{j\le s}(P(j)+V(j))$. | A01, B01, C01, D01, G06, J02, K04, L03 → Q03 | Alle Anstiegsstarts benötigen Gitterplätze.  | Q10 lokalisiert die Belegung. |
| G-Q04 · Z · N | Für Dreieranstiegsstarts und Zweien gilt $t_3\ge k-3d\ge k-3(A-k+n_2)/2$. | D02, D03, D05, Q01, P10 → Q04 | Ohne Dreieranstieg muss eine 2 auftreten.  | Bei $8M<27N+19$ gilt $T=2$. |
| G-Q05 · Z · N | $s\ge C\ge\max(r\ln(3/2)/\ln((M+1)/(N+1)),(d\ln(4/3)+E\ln2)/\ln((M-1)/(N-1)))$. | J02, D01, D04, F08, L01 → Q05 | Viele Phasen müssen denselben Schnitt queren.  | L04 und Q10 binden Moment und Ort. |
| G-Q06 · Z/F · N | $U=\sum_{\rm Tal}1/x$ erfüllt $U/4\le\ln R<2NU/(N-1)$. | G01, D01, D04, D05 → Q06 | Talmasse kontrolliert den absoluten Logarithmusfehler.  | In F gilt $R\to1$ genau bei $U\to0$. |
| G-Q07 · Z · N | $\gcd(D,B(u))=\gcd(D,B(v))$ bei jedem Schnitt. Mindestens $r$ Zweierrest-Schnitte liefern $\gcd(D,5)$. | 00, 04, A01, D02, F03, G02, Q01 → Q07 | Komplementäre Teiler stimmen mit Vielfachheiten überein.  | I02 wirkt an allen Rotationen. |
| G-Q08 · Z bedingt · N | $4M<9N+5$ genügt für beide N04-Grenzen und genau $2A-3k>0$ doppelte sowie $5k-3A>0$ einfache Abstiegsphasen. | K02, B03, D03, D04, Q01, P10 → Q08 | Beide Phasenlängen treten auf.  | N04 und der enge Zweig P01 greifen. |
| G-Q09 · Z · N | Für $b=\gcd_i(a_i-1)$ gilt $(M+1)/(N+1)\ge(3/2)^{\lfloor3b/2\rfloor}$. | D02, D03, D05, Q01, P10 → Q09 | Der Exponententeiler erzwingt lange Anstiegsphasen.  | Auch die Ordnung modulo $T/2>1$ begrenzt die Höhe von unten. |
| G-Q10 · Z · N | $3V(c_h)+2g_h\le y_h+1$ und $y_{h+1}+3V(c_h)/2\le M$ an jeder inneren Schwelle. | J02, C03, D01, Q03, Q05 → Q10 | Die Schnittzahl beschränkt Lücke und Ranglage gemeinsam.  | $M\ge9V(C)/2+5$. |

## Runde 14 · Ganzzahlige Schließbarkeit

[Beweise R01–R05](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md) · [Beweise R06–R09](COLLATZ_SYNERGIEN_RUNDE_14.md)

**BEWIESEN** unter den angegebenen Voraussetzungen. R bezeichnet hier die positive rationale Schleife eines primitiven Wortes mit $k>1,D>0$, $q=D/\gcd(D,B)$, $z_i=qx_i$. Für $\rho=A/k$ ist $\theta(\rho)=\ln(\rho^\rho/(\rho-1)^{\rho-1})/\ln3$. Eng bedeutet $4M<9N+5$, $L=(2M-1)/3$, $u=2A-3k$, $v=5k-3A$. Die sechste Dimension fragt nach der Rolle jeder Aussage für $q=1$. Äquivalenzen sind keine unabhängigen Ausschlüsse.

| ID | Aussage | Herleitung | Direkt | Mittelbar |
|---|---|---|---|---|
| G-R01 · P/R · Ä | $m$ Kopien ab n genau bei $2^{mA+1}\mid qn-z_0$. | 02, 03, G03 → R01 | Jede endliche Wiederholung hat offene Starts.  | Ein fester Start für alle m ist äquivalent zur Rückkehr. |
| G-R02 · R · I/Ä | Ein Abstand über l Schritte mit Summe H hat Nenner $q/\gcd(q,2^H-3^l)$. | 02, G03, Rotationen → R02 | Ein teilerfremder Verbindungsfaktor lässt q vollständig sichtbar.  | R03–R05 testen ausgewählte Abstände. |
| G-R03 · R mit $N\ge7$ · N | Mindestens $\lceil(5k-3A)/2\rceil$ Verbindungen aufeinanderfolgender Anstiegsstarts tragen q. | D01, G01, R02 → R03 | Einzelanstieg und Block (1,2) genügen für die Messung.  | R05 bindet die Messung an Schnitte. |
| G-R04 · R binär, $k>4$ · Ä | Das kgV der Abstandnenner zwischen Starts gleicher Exponentenpaare ist q. | E03, C06, R02 → R04 | Höchstens zwei ausgewählte Abstände genügen.  | Ganzzahligkeit aller dieser Abstände entscheidet den Schluss. |
| G-R05 · R mit $N\ge7$ · N/Ä | Mindestens $(5k-3A-3(r-s)-E-2(r-c_h))_+$ Verbindungen wie in R05 an Schnitt h. | R03, D02, J02, B01, Q08 nur in Z → R05 | Unter $4M<9N+5$ queren alle Anstiege denselben maximalen Schnitt.  | Dort hat ein Abstand zweier (1,2)-Starts Nenner q. |
| G-R06 · R · N | $q(M-N)\ge(2/3)k^{1/\theta(A/k)}$. | E04, E05, I01, G03 → R06 | Das Vorfenstergewicht begrenzt die Länge.  | Zu kleine rationale Spanne schließt ganze Werte aus. |
| G-R07 · F · N | Bei $k\to\infty$ gilt $(M-N)/k\to\infty$. | R06, H01, H02, G01 → R07 | Beschränkte relative Höhe erzwingt $k/N\to0$.  | Dann H04, Q06 und schließlich Aufrundung von $k\log_2 3$. |
| G-R08 · Z eng · N | $N+384(v-1)\le(8L-5)/9$, $(32N-23)/27+1536(u-1)\le L$. | Q08, A01, B01, C01, 02 → R08 | Zwei Startgitter binden Phasen an zulässige Intervalle.  | R09 liest die Vorgeschichte jeder Talstelle. |
| G-R09 · Z eng · N | $s\le(27(L-N)/48)^\sigma$ bei $9^{-\sigma}+27^{-\sigma}=1$. | R08, Q08, E07, D02 → R09 | Gestoppte Talvergangenheiten sind präfixfrei.  | Im engen Bereich gilt $k=O(N^\sigma)$ mit $\sigma<1/3$. |

## Runde 15 · Gemeinsame Nennertests und Fenstergrenzen

[Kontrolle R06–R09](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md) · [S01–S04](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_15.md) · [S05–S07](COLLATZ_SYNERGIEN_RUNDE_15.md)

R06–R09 sind in ihren ursprünglichen Bereichen **BESTÄTIGT**. In R09 wird aus R08 nur die gemeinsame Talstruktur benötigt. Die 140 früheren IDs bleiben unverändert. **BEWIESEN** sind die folgenden Aussagen in den jeweils angegebenen Modellen. R, Z und die enge Höhenannahme wie in Runde 14. $X=M-N$, $T$ aus P10, $H_0,H_1$ aus den Symbol- und Übergangshäufigkeiten in S05, $\eta(p)$ aus S07. Für R sind die normierten Abstände diejenigen der $z_i=qx_i$.

| ID | Aussage | Herleitung | Direkt | Mittelbar |
|---|---|---|---|---|
| G-S01 · R · N/H | Für das kgV e ausgewählter Abstandnenner gilt bei Rang zwei $q/e\mid\gcd(D,2^m-1,3^m-1)$ mit m als ggT der Minoren der Zeit- und Budgetzeilen samt Periodenzeile. | 02, G03, R02 → S01 | Bei m bis 3 ist e gleich q. | Gemeinsamer Test auch bei Einzelkürzungen. |
| G-S02 · R mit $N>1$ · Ä | Benachbarte verschiedene Testblöcke (1) und (1,2) haben normierte Abstände mit ggT 4. Ihre Rotationszählerdifferenzen haben ggT $4D/q$. | 00, 02, D01, R02, R03 für die Anzahl → S02 | Gemeinsame Endpunkte legen die Differenzrekursion fest. | Der gemischte Test entscheidet die Ganzzahligkeit. |
| G-S03 · R mit $N\ge7$ · N | $m_1(N+1)/2+m_2(N+5)/8\le(r-m_1-m_2)((2M-1)/3-N)$ und $\sum b_h\ln((y_{h+1}-1)/(y_h-1))=m_2\ln(4/3)$ für gemeinsame Querungen der V-Verbindungen. | B01, J02, R03, S02 → S03 | Markierte Testkanten bilden Pfade. | Ein Schnitt trägt mindestens die aufgerundete mittlere Anzahl von V-Verbindungen. |
| G-S04 · R · H | Für Paarstartabstände mit kgV e der Nenner gilt $q/e\mid 3^{\lvert j\rvert}-2^{a\lvert j\rvert}$ bei alternierender Lauflängensumme j im Flankengraphen. | 01, G03, R02, R04 als Vergleich → S04 | Geschlossene Kantenzüge schränken verborgene Nennerfaktoren ein. | Einheitsdifferenz für Symbol 1 oder 2 genügt. |
| G-S05 · R · N | Mit $l=1+\lfloor\log_3(qX/T)\rfloor$ gilt $\ln k\le H_0+(l-1)H_1$ und $qX\ge(T/3)k^{1/\theta(\rho)}$. | E04, E05, I01, P10, R06 → S05 | Übergangshäufigkeiten begrenzen mögliche Fensterzahlen. | B07 liefert eine wortbasierte Ausschlussprüfung. |
| G-S06 · R · N | Für jede Teilmenge I mit mindestens zwei Stellen gilt $qX_I\ge(T/3)(\# I)^{1/\theta(\rho_I)}$ mit der tatsächlichen lokalen Fenstermittelhöhe. | S05, R06, J02, Q03 und Q05 bei Anwendung in Z → S06 | Am Schnitt gilt zugleich die obere Intervallgrenze. | Q10 und R05 betreffen dieselben querenden Starts. |
| G-S07 · Z eng · N/F | $k\le12(X/2)^{\eta(p)}$ für $p=(2A-3k)/(2k-A)$. Bei wachsendem k liegt der Grenzwert von $\eta(p)$ strikt unter dem Exponenten von R09. | R06, R08, R09 zum Vergleich, R07 im Grenzwert → S07 | Die Phasenhäufigkeiten beschränken die Vielfalt der Fenster. | Streng kleinerer asymptotischer Exponent in der engen Familie. |

## Runde 16 · Universelle Reichweite und Extremabstände

[Einordnung der 147 Alt-IDs](COLLATZ_UNIVERSALITAET_RUNDE_16.md) · [T01–T05](COLLATZ_SYNERGIEN_RUNDE_16.md) · [T06–T09](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_16.md) · [Lücken](COLLATZ_FEHLENDER_BAUSTEIN_RUNDE_16.md)

**BEWIESEN** unter den angegebenen Hypothesen. Nur in diesen Zeilen bezeichnen $H=\log_2(M/N)$, $\alpha=\log_2 3$, $E=A-k\alpha$, $t=k/\gcd(A,k)$, $X=M-N$ und J eine positive ganze Gruppenzahl. $K=1+\kappa$ aus N03. T02 und T03 nutzen den veröffentlichten Satz von Matveev. Die alten bedingten Aussagen zum Grenzfall $M/N\to2$ bleiben dokumentiert. T02 schließt diese Familienannahme für Z aus. Die alten Beweisformeln bleiben unverändert.

| ID | Aussage | Herleitung | Direkt | Mittelbar |
|---|---|---|---|---|
| G-T01 · R bedingt · N | Bei $1\le H+1/J+E<2$ gilt $\log_2(k/J)\le(l+1)(H-1+2/J+E+1/t)$ mit $l=1+\lfloor\log_3(qX/2)\rfloor$. | 02, E04, G01, R06 → T01 | Ganzzahlige Präfixsummen besitzen je Position höchstens zwei Möglichkeiten. | T02, T03 und T09 binden die Zahl der Doppelwahlen. |
| G-T02 · F · N | Für Z mit $N\to\infty$ oder $k\to\infty$ gilt $\liminf M/N\ge2\cdot3^{1/K}$. | T01, J06, R07, N03 mit Matveev → T02 | Annäherung an die doppelte Höhe ist ausgeschlossen. | Der Familienzweig von N02 mit Limes 2 entfällt. |
| G-T03 · Z · N | $M-2N>cN$ mit der expliziten absoluten Konstante $c>0$ aus T03. | T01, J06, G01, R06, N03 mit Matveev → T03 | Eine feste relative Zone über 2N ist leer. | T07 ergänzt Restklassen und Längengrenze. |
| G-T04 · R · I/N | Für b Schritte vor einer Gruppe in $[Y,Z_0]$ gilt $a_M+\log_2(N/Z_0)/b\le\rho_I\le a_N+\log_2(M/Y)/b$, $a_x=\log_2(3+1/x)$. | 01, C08, E04, G01 → T04 | Randwerte kontrollieren die örtliche mittlere Exponentenhöhe. | Bei beschränkter relativer Höhe gleichmäßiger Grenzwert für wachsende b und N. |
| G-T05 · Z · N | An jeder maximal belegten Schwelle beginnen mindestens $\lceil C/\lfloor\log_2((3M+1)/N)\rfloor\rceil$ Querungen mit gleichem Paar. | B03, Q01, Q02, Q05, Q10, S06, T04 → T05 | Ohne Wiederholung wächst die nötige logarithmische Höhe mindestens wie die Wurzel aus k. | Bei beschränkter Höhe superlineare Spanne der gemeinsamen Gruppe in wachsenden Familien. |
| G-T06 · R mit $N>1$ · Ä/N | Für jeden Anstieg ist das kgV der überquerten Ranglückennenner q. Jeder volle Primzahlanteil von q tritt in mindestens $\lceil r/C\rceil$ Lücken auf. | N05, N06, R02, S01, J02 → T06 | Der Zeilenverband enthält (1,1). | Die Rangzählerdifferenzen haben gemeinsam mit D den ggT $D/q$. |
| G-T07 · R · I/Ä | Die Nenner von $M-N$ und $M-2N$ haben kgV q und teilerfremde Kürzungsfaktoren relativ zu q. | 02, G03, R02 → T07 | Jeder Primzahlanteil bleibt mindestens einmal vollständig erhalten. | T03 und S05 schränken in Z denselben Abstand ein. |
| G-T08 · R bedingt · N/H | Bei $N\ge7$ und unvollständiger Erkennung durch Paarstarts gilt $k\le m(7+4\ln(M/N)/\lambda)$ mit m Exponenten ab 3 und $\lambda$ aus T08. | R02, R04, S04, G01 → T08 | Innere binäre Läufe haben fixe Längen pro Symbol. | Bei beschränkter Höhe und $m=o(k)$ schließlich vollständige Erkennung. |
| G-T09 · R bedingt · N/H | Unter T01 mit $k>J$ gilt $q\ge2(k/J)^{\alpha/\Psi}/(9X)$ mit $\Psi=H-1+2/J+E+1/t$. | T01, T07 für den Extremtest → T09 | Eine rechte Seite über eins schließt Z aus. | Die Extremabstände erkennen gemeinsam die erforderliche Nennergröße. |
