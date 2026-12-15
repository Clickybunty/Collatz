# Runde 16 · Universalität und gemeinsame Erfüllbarkeit

Ausgangspunkt ist [efbc8ef](https://github.com/Clickybunty/Collatz/tree/efbc8ef24b87cf5b3d31345da66f53508e368cf0) auf main. Alle 147 alten IDs wurden nach ihrer Rolle in der gemeinsamen Prüfung eingeordnet. Dies ist keine erneute Vollbeweisführung für alle Altzeilen. Beweisgrundlagen sind [Audit 12](COLLATZ_KATALOG_AUDIT_RUNDE_12.md), [Einzelregister 13](COLLATZ_REANALYSE_121_BEDINGUNGEN_RUNDE_13.md), [Gesamtmodell 13](COLLATZ_GESAMTVERTRAEGLICHKEIT_RUNDE_13.md), [Schließung 14](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md), [Synergien 14](COLLATZ_SYNERGIEN_RUNDE_14.md), [Gegenprüfung 15](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md), [Synergien 15](COLLATZ_SYNERGIEN_RUNDE_15.md), [Nenner 15](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_15.md) und die [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_15.md).

## Gemeinsamer Zeuge

In P sind die einzelnen ungeraden Werte positive ganze Zahlen. Jeder Exponent muss exakt der Zweierbewertung entsprechen. 03 und R01 lassen für beliebige endliche Wiederholungszahlen passende Starts zu. Der Start darf dabei wechseln. Fehlt die Rückkehr, fehlt auch die zyklische Permutation. Keine Zählung über alle Rotationen folgt aus einem einzelnen offenen Abschnitt.

In R ist das Wort positiver Exponenten primitiv, $k>1$ und $D=2^A-3^k>0$. Jede Rotation i hat nach 00 und 02 den eindeutigen Fixpunkt
$$
 x_i=B^{(i)}/D=z_i/q,\qquad
 B^{(i)}=\sum_{j=0}^{k-1}3^{k-1-j}2^{\sum_{b=0}^{j-1}a_{i+b}}.
$$
Alle Indizes laufen zyklisch. $2^{a_i}B^{(i+1)}=3B^{(i)}+D$ und $\gcd(D,6)=1$ liefern $g=\gcd(D,B^{(i)})$ unabhängig von i, $q=D/g$, $z_i=B^{(i)}/g$. Die z sind ungerade und zu q teilerfremd. Bei gleichen Zuständen wären durch die exakte Zweierbewertung dieselben Folgeexponenten erzwungen, im Widerspruch zur Primitivität. Die Injektivität innerhalb der Schleife unterscheidet also R und Z nicht. Sie gilt nicht auf der ganzen Menge der positiven Startwerte.

In Z ist $q=1$. Dann erfüllen sämtliche Rotationen die ursprüngliche Regel und alle Zustände sind positive ungerade ganze Zahlen. Die Eins würde wegen F02 nie verlassen. Umgekehrt folgt aus einer echten primitiven Periode ein primitives Wort, denn eine kürzere Wortsymmetrie ergäbe gleiche Rotationszähler. Die Existenzfrage ist somit G03 mit Existenzquantor. Alle Rang- und Phasenaussagen betreffen diese eine Belegung. Das Minimum N wird zum Zeitindex 0 rotiert, M ist das größte ungerade Element, $X=M-N$, $y_j$ sind die sortierten Werte. Alle gerichteten Wege verwenden dieselben zeitlichen Exponentensummen. Die Katalogzeilen zu Eingängen und Ausgängen dürfen an einem Rang nicht ausgetauscht werden.

## Hauptrollen der 147 alten Einträge

Die Buchstaben dieser Tabelle folgen dem Auftrag der Runde 16. C und D haben gegenüber dem Audit von Runde 12 die Plätze getauscht. Pro ID wird eine Hauptrolle gezählt. Gemischte Aussagen behalten ihre Teilvoraussetzungen. Der Bestand gilt auch unterhalb von $2^{73}$ ohne empirische Prämisse.

| Rolle | Anzahl | IDs |
|---|---:|---|
| A · universell notwendiger Kern in Z | 70 | 04, A01, A02, A03, A04, A06, B01, B02, B03, B04, B05, B07, C01, C02, C03, C05, C07, D02, D05, D06, D07, E01, E02, E03, E05, E08, G01, G08, G09, H06, I03, I04, J02, J03, J04, J06, J08, K01, K02, K03, K04, K05, K06, L01, L02, L03, L04, M03, M04, N03, N05, N07, N08, N10, P08, P09, Q01, Q02, Q03, Q04, Q05, Q06, Q07, Q09, Q10, R03, R06, S03, S05, S06 |
| B · bedingte Aussagen, Tests und Familien | 36 | A07, D04, E07, F06, H01, H02, H03, H04, H05, I01, I02, I05, J07, L05, M02, M05, N01, N02, N04, N09, P01, P02, P03, P04, P05, P10, Q08, R04, R05, R07, R08, R09, S01, S02, S04, S07 |
| C · Identitäten, Definitionen und Äquivalenzen | 36 | 00, 01, 02, 03, A05, B06, C04, C06, C08, D01, D03, E04, E06, F01, F02, F03, F04, F05, F08, G02, G03, G04, G05, G06, G07, G10, I06, J01, J05, J09, M01, N06, P06, P07, R01, R02 |
| D · Vergleich einer speziellen Konstruktion | 1 | F07 |
| E · offen oder widerlegt | 4 | O01, O02, O03, O04 |

**Begrenzungen.** In A gelten die jeweiligen Ungleichungen, Alternativen oder quantifizierten Aussagen als Ganzes. Q04 erzwingt keine bestimmte Alternative, Q06 enthält zusätzlich eine Familienäquivalenz. R03 ist in Z wegen A02 anwendbar, S06 quantifiziert über Gruppen mit mindestens zwei Stellen. In B sind beispielsweise die endlichen Teile von H01 und H02 schon für Z verfügbar. S01 als Minorenabschätzung verlangt Rang zwei. S04 hat nur bei geeigneten Kantenzügen eine nichttriviale Wirkung. C enthält auch die vollständigen Kriterien mit ihren Modellvoraussetzungen. F07 vergleicht formal geänderte Exponenten. O01 und O02 sind im jeweiligen Vergleichsmodell widerlegt, O03 und O04 offen. Die [Aktivierungsmatrix 13](COLLATZ_SYNERGIEN_ABHAENGIGKEITEN_RUNDE_13.md) gilt weiter mit der unten genannten Einschränkung für Grenzlagen. N03 wird nur über die in T02 und T03 erneut spezifizierte externe Abschätzung verwendet.

## Gleichzeitig aktivierte Verbindungen

| Gemeinsame Eingänge | Konsequenz für denselben Zeugen | Grenze |
|---|---|---|
| A01, A02, D01, G01, R03 | Mindestens ein Weg zwischen Anstiegsstarts mit Faktor $\lvert 2^H-3^l\rvert=1$ | Weder ein gemischter S02-Wechsel noch ein fester Paartyp ist damit garantiert. |
| C06, C07, J02, N05, N06, R02, S01 | T06 an jedem Anstiegsintervall, einschließlich des ersten ab N | Kein fest vorgeschriebener Einzelrang muss alle Primfaktoren tragen. |
| Q01, Q02, Q05, Q10, R05, S03, S06 | T04 und T05 an jedem maximalen Schnitt. Eine echte gemeinsame Paargruppe ist bei $C>B_*$ garantiert. | Für kleinere C kann die zweite Exponentenwahl verschieden bleiben. |
| D02, D05, E04, G01, P10, R06, S05 | Die globale Spanne und die tatsächlich belegten Fenster müssen gleichzeitig passen. | Der wortabhängige Übergangsterm ersetzt keine konstante Grenze für alle Alphabete. |
| R06, G01, H01, H02, R07, N03, J06 | T01–T03 liefern einen festen Abstand von der doppelten Höhe. | Die explizite Konstante ist sehr klein. Kein Schluss auf $M/N\ge9/4$. |
| M05, Q08, R08, R09, S07 | Im engen Zweig bleiben die Talphasen und beide Zählgrenzen aktiv. | Nur die Grenzlage $M/N\to2$ entfällt, nicht der gesamte enge Zweig. |
| E03, R04, S04, tatsächliche Laufgrenzen | T08 schließt eine verdeckte Nennerkomponente bei zu wenigen großen Exponenten aus. | Sichtbarkeit ist noch keine Nichtganzzahligkeit. |

## Fallunterscheidung

**BEWIESEN UNVEREINBAR** sind Z und $M/N\le2+c$ mit c aus [T03](COLLATZ_SYNERGIEN_RUNDE_16.md). Für wachsende Familien scheidet zusätzlich jeder Limes inferior unter $2\cdot3^{1/K}$ aus. Der zweite Wert darf nicht als endliche Untergrenze verwendet werden. Dies schränkt den Anwendungsfall von M05, N02 und N04 für Familien mit $M/N\to2$ bis zur Leere ein. Ihre bedingten Beweise bleiben gültig.

**OFFEN** bleibt jede Existenzentscheidung für die restlichen Gebiete als Ganzes. Im Bereich $2+c<M/N$ und $4M<9N+5$ sind alle Exponenten binär, R04 und die enge Form von R05 greifen wegen Q01. Bei $4M\ge9N+5$ ist die Talreduktion nicht vorausgesetzt. Beschränkte Höhe entlang einer wachsenden Familie aktiviert in beiden Bereichen R07, T04 und die lineare Wiederholung T05. Bei Höhenflucht gilt die endliche Alternative T05 selbst ohne konstante Höhengrenze. Eine Familie mit schwankenden Höhen ist entlang ihrer beschränkten Teilfolgen oder Teilfolgen mit Höhenflucht zu prüfen. Für den Limes inferior genügt die im Beweis T02 ausgewählte Teilfolge.

**WIDERLEGT** ist eine pauschale Übertragung von J06 und T03 auf R durch $(1,2,2)$ mit den rationalen Zuständen $23/5,37/5,29/5$ aus Runde 12. **ÄQUIVALENT ZUM URSPRUNGSPROBLEM** bleibt die Existenz eines gemeinsamen vollständigen Zeugen einschließlich G03. Die offene [Beweislücke](COLLATZ_FEHLENDER_BAUSTEIN_RUNDE_16.md) liegt nach den Teilausschlüssen weiterhin bei der Existenz solcher Wörter.
