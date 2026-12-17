# Strategieentwurf für Runde 33 · Gemeinsame Schnittzustände und partielle Schließung

Zur Diskussion mit Stevan Menicanin und ChatGPT. Ergänzt die [Forschungsberatung](FORSCHUNGSBERATUNG_RUNDE_33.md). Die folgenden Ableitungen sind Vorprüfungen für die Auswahl der Forschungsfragen. Keine neue Lean-Verifikation, keine Suchläufe und keine Freigabe der nächsten Runde. „Neu“ bezeichnet hier einen Vorschlag gegenüber den genannten Projekttexten. Eine wissenschaftliche Priorität ist ungeprüft.

## 1. Welcher Satz soll eigentlich stärker werden?

Für ein primitives Wort positiver Tiefen $a_0,\ldots,a_{k-1}$ mit $k>1$ sei $S_j=\sum_{i<j}a_i$, $G=2^{S_k}-3^k>0$. Für das Zyklusziel am Minimum rotieren. Die folgenden linearen Identitäten gelten an jedem Schnitt. Setze

$$E_i=2^{a_i}x_{i+1}-3x_i-1,\qquad w_i=3^{k-1-i}2^{S_i},\qquad P=\sum_i w_i.$$

Die Transportkanten gleicher Tiefe identifizieren Fehler zu $E_C$ mit $W_C=\sum_{i\in C}w_i$. Bei $x_k=x_0=N$ gilt

$$R(N)=GN-P=\sum_{C\in F}W_C E_C,$$

falls außerhalb F alle Fehler null sind. Das ist die [Ausgangsrechnung](COLLATZ_RUNDE32_P8_MATRIXVERKETTUNG.md). Für $F\ne\varnothing$ und positive nachgewiesene Teiler $d_C\mid E_C$ liefert sie $M=\gcd_{C\in F}(d_C W_C)\mid R(N)$.

**Drei logische Ebenen.** Bei einem exakt realisierten Wort sind alle Fehler definitionsgemäß null. Bei einer Relaxation müssen sie dies nicht sein. Bei einer bloßen Suche über Anker ist jeder Rest $GN\equiv P\bmod M$ bereits eine direkte Folge der exakten Schließung G02. G03 entscheidet bei positivem G die Ganzzahligkeit des rationalen Fixpunkts durch $G\mid P$. Eine schwächere Folgerung daraus ist zulässig und kann billig sein. Ihre Herleitung über Fehlergewichte allein schafft noch keine unabhängige Information über echte Wörter.

Die [uniforme Hypothese](COLLATZ_RUNDE32_FEHLENDES_LEMMA.md) würde einen Zusatzzyklus ausschließen, da sein Minimum jeden notwendigen Test erfüllt. Sie ist als universelles Nahziel wenig aussichtsreich. Ohne Wortstruktur gibt es weder eine Garantie für einen geeigneten Teiler noch für eine kurze lokale Festlegung. Eine Grenze von vier Kontextschritten ist experimentell motiviert. Auch zwei Tiefen, isolierte Komponenten und beliebig große Lücken sind zulässig, solange ihr Ausschluss nicht bewiesen ist.

### Auswahl einer freien Menge

Vor der Auswertung von R für jede Komponente belegen, ob eine Festlegung auf null möglich ist, welche Gitterweite gilt und welche Kosten dafür anfallen. Für einen vorgegebenen Modul m dürfen nur Spalten mit $m\mid d_CW_C$ frei bleiben. Alle anderen müssen nachweislich festgelegt werden. Unter unabhängigen Festlegungen lässt man für diesen Modul sämtliche kompatiblen Spalten offen. Bei gemeinsamen Voraussetzungen die Kosten und Zulässigkeit der Kombination erneut prüfen. Eine Pflichtspalte ohne Nullbeweis, die den Modultest verfehlt, beendet diesen Versuch. Ein nachträglich aus R konstruierter Modul ist keine strukturgeleitete Auswahl.

Für $g=\gcd(G,m)$ liefert $g\nmid P$ sofort Unmöglichkeit. Das ist ein direkter Teilertest auf G03. Sonst bleibt genau eine Klasse modulo $m/g$ nach Division durch g und Inversion, bei Schritt eins alle Anker. Diese Klasse mit D03 und den Endklassen per CRT schneiden, dann das kleinste Element oberhalb der Untergrenze bestimmen. Eine Schrittweite größer als die Ankerbreite erlaubt noch einen Treffer. Beim 200er-Wort ist die invertierbare Klasse 223093 modulo 242789 weit außerhalb des Intervalls bis 9266. Auf den exakten Zahlen 200, 45, 20, 23 und 242789 beruht kein allgemeiner Satz.

**Strukturell** sind die Verteilung gleicher Tiefen, der Gleichheitstransport, wenige belegbare Nullstellen, die Lage der freien Gewichte relativ zum Modul und der Schnitt mit einer unabhängig begrenzten Ankerliste. Der Radius beeinflusst zugleich die Möglichkeit einer Festlegung und die Gruppierung der Gewichte. Vereinigung kann eine Spaltensumme erstmals durch m teilbar machen. Sie kann auch den letzten freien Fehler mit einer festgelegten Stelle identifizieren. Die Zahl der Komponenten allein ist kein Qualitätsmaß.

**Schwächere Zielstufen.** Zuerst eine feste Familie mit einem kurzen Modulnachweis, danach eine Familie mit nichtleerem Endresttest und erfolgreicher Mehrzeilenprüfung, danach eine beweisbare Abdeckung einer Klasse durch wenige Alternativen. Erst zuletzt nach einer unbeschränkten Auswahlregel fragen. Kosten getrennt nach Wortlänge, Bitlänge, Zahl geprüfter Anker, Kontextlänge und Zertifikatsgröße erfassen.

## 2. P5 · Wie weit trägt die additive Idee?

Für das fehlerfreie rationale System mit $N>0$ sei $A_i=3^iN/2^{S_i}$ und $B_i$ der affine Vergleichszustand mit Start N. Dann

$$\frac{B_i-A_i}{A_i}=\sum_{j<i}\frac{2^{S_j}}{3^{j+1}N}.$$

Der Zuwachs an Stelle j ist exakt $w_j/(3^kN)$ für jeden gemeinsamen späteren Horizont k. Die Summanden einer Komponente liefern daher am Ende $W_C/(3^kN)$. Im Fehlermodell wird derselbe Beitrag mit $1+E_C$ multipliziert. Das erklärt den Zusammenhang vollständig auf der Ebene des Endwerts. Bei negativem Fehler ist die strikte Monotonie der ursprünglichen Bahn **nicht** automatisch eine Eigenschaft der Relaxation.

[relativeStrict und partialPath](formal/lean/CollatzFormal/Recovery.lean) decken die Ausgangsidentität in ihren jeweiligen Typen ab. Die Komponentenaufteilung ist eine Umgruppierung. Positive Zahlen können sich modulo m aufheben. Kennt man schon alle Präfixwerte exakt, ist jede zusätzliche Monotonieprüfung redundant. Wird nur die homogene Transportgleichung behalten, verschwindet die gemeinsame additive Konstante beim Subtrahieren. Pro Komponente bleibt ein unbekanntes Niveau der affinen rechten Seite. Auch $3x+q$ passt dazu. Die Normierung allein fixiert q nicht.

**Noch zu prüfen** ist die gemeinsame Verträglichkeit mehrerer Zwischensummen bei ungenauen Zuständen. Für einen echten Teilweg von u nach v ohne Umlauf mit $\ell=v-u>0$, $s=S_v-S_u$ und $D=2^s$ gilt

$$D x_v=3^\ell x_u+P_{uv}+\sum_C W_{uv,C} E_C,\qquad
W_{uv,C}=\sum_{u\le j<v,\ j\in C}3^{v-1-j}2^{S_j-S_u},\qquad P_{uv}=\sum_C W_{uv,C}.$$

Mit $L_i\le x_i\le U_i$ liegt die Fehlersumme zwischen $DL_v-3^\ell U_u-P_{uv}$ und $DU_v-3^\ell L_u-P_{uv}$. Gerichtete Endpunktreste modulo einer Primzahlpotenz liefern dazu eine Gitterklasse. Bei einem Startteiler muss am inneren Schnitt der Term $3^uN$ korrekt behandelt werden. Für beliebige Moduln darf er nicht pauschal entfallen. Bei einer ggT-Angabe alle zulässigen Einheiten statt eines erfundenen gerichteten Restes behalten. Lokale Endpunktklassen sind mit einem jeweils unabhängigen Präfix nachzurechnen. Ein solches Präfix kann die zu testende Teilwegbedingung schon enthalten.

Das Potenzial liegt im gemeinsamen Schnitt dieser Streifen mit einem Gitter. Vollständiges Ausrollen aller Präfixe bis zum Ende oder Einsetzen des exakten rationalen Ankers macht die Frage nach einer partiellen Methode gegenstandslos.

## 3. Vier präzise Lemma-Kandidaten

### K1 · Grenze einer reinen Fehlerprojektion

**Elementar ableitbar, neue Kontrollfrage im Projekt.** Sei $J\ne\varnothing$ endlich. Für festes Wort und festen Anker seien $T_j\subseteq X_j\times\mathbb Z^f$ die lokalen Belegungen. Die Variablenblöcke $X_j$ seien paarweise disjunkt, die einzigen gemeinsamen Variablen der Fehlervektor e. Wenn für jedes j ein $x_j$ mit $(x_j,0)\in T_j$ existiert, ist die gemeinsame Belegung erfüllbar.

**Beweisweg.** Die endlich vielen Zeugen mit demselben Nullvektor zusammensetzen. Bei gemeinsamen Zuständen scheitert die Folgerung etwa an $y=1$ und $y=3$ bei identischem e. Bei getrennt gewählten Ankern gilt sie ebenfalls nicht. Anschluss an die Einzelbelegungen aus [Potentials](formal/lean/CollatzFormal/Potentials.lean) und die Fehlerübertragung in [Recovery](formal/lean/CollatzFormal/Recovery.lean). Kein eigener Zyklusausschluss. Das Lemma verhindert, dass ein reiner Fehlerkonflikt als Gewinn gegenüber sämtlichen einzeln exakten Teilwegen ausgegeben wird.

### K2 · Gemeinsamer innerer Schnitt als vorrangiger Versuch

**Neue Projektschablone, elementare Elimination.** Seien $0\le u<v<w<k$, $y=x_v$ und $x_u,y,x_w$ ganzzahlig. Auf beiden Wegen seien alle Fehler außer einer gemeinsamen Komponente null. Diese trete auf beiden Wegen mit positiven Gewichten b und c auf. Schreibe
$$D_1 y=A_1 x_u+p_1+b e,\qquad D_2 x_w=A_2 y+p_2+c e,$$
wobei $D_i,A_i,p_i$ die obigen Zweierpotenzen, Dreierpotenzen und Offsets sind. Gelten $x_u\equiv r,\ x_w\equiv t\bmod m$ für $m\ge2$ und $L\le y\le U$, $y\equiv h\bmod n$, $n\ge1$, so ist notwendig

$$(cD_1+bA_2)y\equiv c(A_1r+p_1)+b(D_2t-p_2)\pmod m.$$

Bleibt nach ggT-Reduktion, CRT mit h und Intervallschnitt kein y, sind die zwei Wege gemeinsam unmöglich, selbst für beliebiges reelles e. Für ganzzahliges e zusätzlich die Teilbarkeit des ersten Zählers durch b fordern, bei $d\mid e$ durch bd, mit den tatsächlichen Endpunkten oder korrekt projizierten Resten.

**Beweisweg.** Erste Zeile mit c, zweite mit b multiplizieren und e beseitigen. Bei nichtinvertierbarem Koeffizienten vor jeder Division den rechten Rest auf Teilbarkeit prüfen. Bei $m\mid cD_1+bA_2$ und verschwindender rechter Seite liefert die Kongruenz nichts. Getrennte Fehler würden die Elimination ungültig machen. Bausteine sind partialPath, transfer, uniqueLift und chordTest. Zu ergänzen wären Abschnittsgewichte und exakte Schnittprojektion.

**Eigentliche offene Trennfrage.** Gibt es ein primitives Wort mit $G>0$, bestandenem M02, einem zugelassenen Anker über 900 und solchen Wegen, bei dem beide lokalen exakten Projektionen einzeln Zeugen haben, die alte gemeinsame Relaxation ohne die Gleichsetzung der beiden Fehler erfüllbar ist und K2 sie ausschließt? Dabei denselben y-Bereich verwenden und beide getrennten Fehlergitter beibehalten. Auch die gemeinsame exakte Schnittprüfung als stärkeren Vergleich melden. Sind die beiden exakten y-Mengen bereits gemeinsam erfüllbar, ist K2 erfolglos nach K1 mit festem y. Der Nutzen wäre eine kurze, für Klassen einheitliche Trennung ohne Zustandsaufzählung. Das ist mein erster Suchauftrag nach Freigabe.

### K3 · Mehrere freie Komponenten trotz ggT eins

**Bekannte Gitteralgebra, neue Anwendung zu prüfen.** Für endlich viele echte Teilwegzeilen sei $A z=B t+p$ mit ganzzahligen Matrizen, Zustandsvektor z, freien Fehlern $E_C=d_Ct_C$, $t_C\in\mathbb Z$, $B_{jC}=W_{j,C}d_C$. Seien $z=r+Hq$ mit ganzzahligem q alle zugelassenen Zustände im Sinne einer äußeren Gitterhülle. Gibt es $m>1$ und einen ganzzahligen Zeilenvektor $\lambda$ mit

$$\lambda B\equiv0,\quad\lambda AH\equiv0,\quad\lambda(Ar-p)\not\equiv0\pmod m,$$

so ist die Belegung unmöglich. Die Anzahl freier Spalten darf positiv und beliebig sein.

**Beweisweg.** Multiplizieren und reduzieren. Die Smith-Normalform von $[B,-AH]$ oder direkte Elimination liefert Kandidaten. Zwei Gleichungen $t=0$ und $t=1$ zeigen, warum jede einzelne Zeile ggT eins haben kann und die Differenz modulo 2 genügt. Dies ist ein algebraisches Beispiel, kein Collatz-Wort. Bei vollem Zeilenrang modulo einer Primzahl gibt es dort keinen nichttrivialen linken Nullvektor. Bei breitem Zustandsgitter kann jede Kombination verschwinden. Vorbild sind partial200 und die Komponenten von Runde 31. Für Lean genügt zunächst die Prüfung einer vorgelegten ganzzahligen Kombination, ohne Formalisierung des Suchalgorithmus. Ein echter Fortschritt wäre eine Familie mit zwei oder mehr offenen Spalten, für die keine Einzelzeile trennt.

### K4 · Explizite Testfamilie mit wachsend vielen freien Komponenten

**Neuer Familienvorschlag im Projekt, modulare Vorrechnung.** Setze $L=112$, $H=113$. Betrachte zyklische Verkettungen
$$V=L^4H^{h_1}L^4H^{h_2}\cdots L^4H^{h_n},\qquad n\ge2,\ h_j\ge2,\quad h=\sum_j h_j.$$
Bei Radius 3 verbinden sich die vier Zweierstellen jeder L-Gruppe durch Abstände 3. Zwischen den Gruppen bleiben sie getrennt. Auch die Dreierstellen bilden je H-Gruppe eine Komponente. Alle Einsen sind verbunden. Lasse pro L-Gruppe einen eigenen gemeinsamen Fehler $e_j$ nur an deren Zweierstellen frei. Die übrigen Fehler seien null. Für $5\nmid h$ ist keine ganzzahlige Rückkehr in dieser Relaxation möglich.

**Vorrechnung.** Aus drei Schritten ergeben sich $16y=27x+19+4e_j$ auf L und $32y=27x+19$ auf H. Modulo 5 wirkt L durch $x\mapsto2x+4+4e_j$, H durch $x\mapsto x+2$. Viermal L mit demselben Fehler wirkt identisch, da $2^4\equiv1$ und $1+2+4+8\equiv0$. Somit erzwingt Rückkehr $2h\equiv0\bmod5$. Alle freien Gruppengewichte verschwinden modulo 5. Man kann an einem Gruppenanfang schneiden, da der behauptete Umlauf geschlossen ist. Eine Rotation zum Minimum muss für die unabhängigen Höhenprüfungen separat erfolgen.

**Parameterwahl.** Setze $\beta=4\log(27/16)/\log(32/27)$, also $12<\beta<13$. Für große n wähle $h=\lceil\beta n\rceil$, bei Teilbarkeit durch 5 erhöhe um eins. Setze $h_1=14$, verteile $h-14$ möglichst gleichmäßig auf die übrigen $n-1$ Plätze mit Werten 12 und 13. Dies geht für alle hinreichend großen n wegen der strikten Grenzen für $\beta$. Der einmalige längste H-Lauf erzwingt Primitivität, denn die Stellen mit Tiefe 2 oder 3 legen die Dreierblockphase fest. Es gibt $4n+h$ lokale Minima der ungeraden Folge im hypothetischen Zusatzzyklus, da auf jede Tiefe mindestens 2 genau zwei Einsen folgen. Hier sind $k=3(4n+h)$ und $S_k=16n+5h$. Das Verhältnis $2^{S_k}/3^k=(16/27)^{4n}(32/27)^h$ liegt strikt über eins und unter $(32/27)^2$. Gleichheit am unteren Ende ist durch eindeutige Primfaktorzerlegung ausgeschlossen.

**Warum diese Familie zugleich eine Warnung ist.** Schon die Steigung des ganzen Umlaufs ist eins modulo 5, also $5\mid G$ und $5\nmid P$. Damit entdeckt ein einfacher G03-Teilertest jedes Wort. Weder ein neuer Gesamtfilter noch das Bestehen von M02, hohen Mindestwerten oder der lokalen Festlegung aller H-Komponenten wird behauptet. Lange identische Teilwörter sind gerade für die Packung gefährlich. Die Rechnung isoliert den Effekt vieler freier Fehler, ohne den Nullnachweis der anderen Fehler aus der Relaxation herzuleiten. Zum Gegenversuch $5\mid h$ wählen oder innerhalb einer Vierergruppe getrennte Fehler zulassen. Dann entfällt der vorgelegte Beweis. Als nächstes L-Blöcke anders verteilen und einen Modul mit invertierbarem G verlangen, bei dem der Ankerrest noch Treffer hat. Das zwingt zur Benutzung echter innerer Schnitte. Anschluss an partialPath, partial200 und die Lückenformel. Ein formaler Blockbeweis wäre erst Teil des freizugebenden Auftrags.

## 4. Kontrollen, Abbruchregeln und Rückkopplung

| Kontrolle | Erwartete Aussage |
|---|---|
| $N=1$, Tiefe 2 | Exakte Rückkehr muss außerhalb der Zusatzannahmen erhalten bleiben. |
| 113 mit $19/5,31/5,49/5$ | Rationales Modell und skaliertes $3x+5$ müssen bestehen. Eine modulare Division durch 5 ist hier unzulässig. |
| 31 und 671 | Kein implizites Verbot eines Vielfachen vor erster Unterschreitung. |
| Zwei Tiefen 1 und b | $G+P=(2^b-2)W_b$ bei Gruppierung aller b. Auf bekannte Klassen von $N+1$ prüfen. |
| [E3-Familie und 1111212232](COLLATZ_RUNDE31_P5_FAMILIEN.md) | Trennung der benannten Relaxation und bereits vorhandene Ausschlüsse getrennt protokollieren. |
| 200er-Wort | 100/8/3/0 nur für 4991. Die vier alten Anker scheitern schon im exakten Präfix. Automatische freie Auswahl bei kleinem Radius gegen gezielte Auswahl vergleichen. |
| K4 und Variante mit $5\mid h$ | Mechanismus reproduzieren und einen leeren Modulgewinn erkennen. |

**Vergleich vor der Suche einfrieren.** Stufe 0 umfasst Wort, Rotation, Minimalität, Primitivität, Ankerintervalle und identische Variablendomänen. Stufe 1 umfasst D03, M02, segmentWidth, cycleThree, cycleBlocks, bisherige Anstiegs-, Teilweg-, Struktur- und Höhenfilter samt ihren Geltungsbereichen. Stufe 2 ergänzt die gemeinsame bisherige Potentialprüfung und die jeweiligen lokalen Primfaktortests. Stufe 3 ergänzt K2 oder K3. Separat auf allen Stufen die tatsächliche Anfangsfolge (03), den direkten Endrest desselben Moduls und G03 als vollständige Kontrolle ausweisen. Keine Auswahl nach bekanntem G03-Ergebnis. Nicht implementierte Altprüfungen als ungeprüft melden. Eine Stufenbezeichnung allein ersetzt keine Liste der verwendeten Sätze und Parameter.

Für jede gefundene Trennung das Modell um je eine Annahme verkleinern, positive Gegenzeugen speichern, danach den Altvergleich wiederholen. Wenn ein einziger exakter Schnitt, eine alte Breite oder derselbe Endrest bereits genügt, den Erfolg zurückstufen. Wenn das Modell alle Schritte durch überlappende Fenster wieder festlegt, als vollständige Rekonstruktion kennzeichnen. Für den ersten Versuch mindestens einen ganzen Schritt außerhalb der verwendeten Wege und ihrer Herleitungen belassen. Auch die benutzten Höhen auf verdeckte Fixpunktinformation prüfen. Den Versuch mit rein äußeren Höhen wiederholen.

## 5. Prioritätenmatrix und Entscheidung

H, M und N bedeuten hoch, mittel und niedrig. Bei Risiken und Aufwand ist niedrig günstig. Die Werte sind fachliche Urteile, keine Erfolgswahrscheinlichkeiten. Nähe bezeichnet die Relevanz eines **erfolgreichen** Satzes zum Hauptziel.

| Gegenstand | Tragweite | Eigengewinn | Nähe | Lean | Redundanzrisiko | Zirkelschlussrisiko | Rechnen | Theorie | Synergie |
|---|---|---|---|---|---|---|---|---|---|
| P1 eingeschränkt, K2/K3 | H | H | H | H | M | M | M | H | P2, P3, P5 |
| P1 universal sofort | H | H | H | N | H | H | H | H | P2, P3 |
| P2 Familien | H | M | M | H | H | M | M | H | P1, P5 |
| P3 gezielte Synergien | H | H | M | H | M | M | M | M | alle Prüfungen |
| P4 Vollkatalog | M | N | N | M | H | N | N | H | P3, P6 |
| P5 Endsumme allein | N | N | N | H | H | H | N | N | P1 |
| P5 innere Gitter | H | M | M | H | M | M | M | M | P1, P3 |
| P6 Paper | M | M | N | M | M | N | N | H | P4, Audit |

**Reihenfolge.** Zuerst P4 im Kleinformat und P3 als Versuchsordnung, weil ohne Vergleich keine Aussage über zusätzlichen Gewinn möglich ist. Dann K1 und K2 mit den inneren P5-Gittern. K3 folgt, sobald eine einzelne Restzeile zu schwach ist. P2 erhält mit K4 einen einfachen Kontrollfall, danach die schwierigere Familie mit überlebendem Endrest. Die vollständige Katalogisierung und P6 bleiben nachgeordnet. Den universellen Satz erst wieder vorziehen, wenn es einen konkreten Überdeckungsmechanismus für die bisher entkommenen Wörter gibt.

Ich würde die Suche nach einem generellen Teilbarkeitsverlust, Dezimalperioden als Hindernis, ungerichteten Großsuchen über alle Markierungen und neuen bloßen Endwertumschreibungen einstellen. Die Leitfrage für die nächste Entscheidung lautet, ob gemeinsame **innere** Zustände ein kurzes Widerspruchszertifikat ermöglichen, wenn jeder Weg allein und die bisherige Relaxation noch Zeugen besitzen.
