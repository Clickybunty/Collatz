# Runde 20 · Vom Operationswort zur ganzzahligen Rückkehr

## 1. Ein kürzerer äquivalenter Test

Für eine positive Exponentenfolge der Periode $k>1$ mit $D=2^A-3^k>0$ seien $B_i$ die ungekürzten Rotationszähler, $b_i=\lfloor B_i/D\rfloor$, $r_i=B_i\bmod D$ und $q=D/\gcd(D,B_0)$. Der Fehler aus [Runde 19](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_19.md) erfüllt
$$
D f_i=D(3b_i+1-2^{a_i}b_{i+1})=2^{a_i}r_{i+1}-3r_i .
$$
**FORMAL VERIFIZIERT** durch [LocalJump](formal/lean/CollatzFormal/LocalJump.lean). Fehlt ein positiver Fehler bis vor n, folgt durch Multiplikation der einzelnen Ungleichungen bzw. Induktion
$$
2^{S_n}r_n\le3^n r_0 .
$$
Sind $n\le k$, $2^{S_n}>3^n$ und $r_n\ge r_0$, gilt daher
$$
\boxed{q>1\iff\exists i<n:\ 3b_i+1>2^{a_i}b_{i+1}.}
$$
Denn bei $q>1$ ist $r_0>0$. Umgekehrt verschwindet bei $q=1$ jeder Fehler. Für $n=k$ erhält man den alten Test. Die neuen Voraussetzungen betreffen nur die Enden des Abschnitts und sein Budget.

**NEUE MATHEMATISCHE FOLGERUNG.** Rotiere zu einer Stelle mit kleinstem Rest und verwende das erste $n\ge1$ mit $2^{S_n}>3^n$. Diese Stelle existiert spätestens bei k. Die Restordnung ist damit garantiert. Wenn mehrere Stellen das Minimum annehmen, wähle unter ihnen eine mit kürzester solcher Strecke. Dann lautet das universelle Ausschlussziel
$$
\forall w\ \text{primitiv mit }k>1,D>0:\quad
\max_{0\le i<n(w)}f_i>0 .
$$
Die Äquivalenz beruht auf dem bewiesenen lokalen Satz und der Rotationsinvarianz von q. Sobald die erste Überschreitung vor k eintritt, genügt eine echte Teilstrecke für die Fehlerprüfung. Die Suche nach dem kleinsten Rest kann weiterhin alle Rotationen benötigen. Eine allein von k unabhängige maximale Streckenlänge wird nicht behauptet. Das Restminimum ist im Allgemeinen nicht das Zustandsminimum. Insbesondere darf man dort A01 nicht ohne Beweis verwenden.

Für $q>1$ sind alle $r_i$ positive Vielfache von $g=D/q$ bis höchstens $(q-1)g$. Folglich erzwingt **jeder** Abschnitt der Länge l mit Summe L und $2^L>(q-1)3^l$ einen positiven Fehler. Sonst wäre $2^Lg\le3^l(q-1)g$. Bei m paarweise kantendisjunkten solchen Abschnitten gibt es mindestens m positive Fehler. Durch Ersetzen von q durch D entsteht ein rein wortabhängiger hinreichender Schwellenwert unter $q>1$. Die Untergrenze $r_i\ge g$ versagt genau bei Ganzzahligkeit. Damit kann dieser Schluss nicht als Beweis von $q>1$ verwendet werden.

## 2. Die fehlende Bewertung

Mit P als vollem Rotationszähler am Maximum ist $\gcd(D,P-B_0,P-2B_0)=\gcd(D,B_0)$. Das folgt durch Differenzbildung und die Rotationsgleichung. Die tatsächliche Nullstelle in [Hit](formal/lean/CollatzFormal/Hit.lean) verlangt eine zulässige vollständige Maske. Für sie ist die Zielgleichung $DN=B_0$. Zweier- und Dreierbedingungen bestimmen tiefe Hebungen beider Extremstellen. Jeder Primteiler von D liegt dagegen außerhalb von 2 und 3.

Wenn für eine Primzahlpotenz $p^e\Vert D$ die Summe $\sum_{j<k}2^{S_j}3^{-j}$ modulo $p^e$ nicht verschwindet, folgt $q>1$. Damit genügt eine einzige fehlende Bewertung. Auch ein nach `Word.neighborObstruction` aus Runde 19 teilweise gekürzter Nachbar mit Zählerdifferenz einer Zweierpotenz reicht. Für den Nachbarn dürfen die Extrema des Ausgangswortes nicht übernommen werden.

Die [Startklassenschranke](COLLATZ_OPERATIONSSTRUKTUR_RUNDE_20.md) verbindet beide Richtungen. Unter $q>1$ liegt jeder tatsächliche Start der Maske mindestens $2^{A+1}/D$ vom rationalen Fixpunkt entfernt. Ein passender Start näher am Fixpunkt würde umgekehrt die Schließung erzwingen. Es fehlt ein Beweis, dass die zugehörige Zweierklasse den Fixpunkt bei jedem primitiven Wort verfehlt. Diese Aussage betrifft konkrete arithmetische Hebungen und ist stärker motiviert als ein Vergleich der Größen von M und $2N$.

## 3. Gemeinsame Aktivierung des Forschungsbestands

Die 156 IDs werden nach der Rolle im [Katalog](COLLATZ_BEDINGUNGSKATALOG.md), im [Einzelregister](COLLATZ_LEAN_STATUS_156.md) und in den [Anwendungsgrenzen 18](COLLATZ_SYNERGIEN_RUNDE_18.md) und [19](COLLATZ_SYNERGIEN_RUNDE_19.md) verwendet. Aussagen über Familien, Vergleichswörter und rationale Schleifen behalten ihre ursprünglichen Voraussetzungen. Die Zuordnung ist keine neue vollständige Einzelverifikation.

| IDs | Funktion im selben Zeugen |
|---|---|
| 00–04, A01–A07, B01–B07 | Affine Präfixe und Suffixe, echte Bewertungen, Minimum, Maximum und letzte Kante. Die Uhr $\tau_i$ setzt dieselben Summen in gewöhnliche Zeit um. |
| C01–C08, D01–D07 | Dreierfreiheit, Fensterabstände, Richtungswechsel und Phasenzahlen. Ein gewöhnliches negatives Abstandsereignis ist immer ein einzelner ungerader Zeitpunkt. |
| E01–E08, F01–F08 | Fensterbilanz, Primitivität und Komposition der Matrizen. F05 lässt Null am Abschluss zu. F07 ändert die Maske und dient nur dem Nachbarvergleich. |
| G01–G10, H01–H06, I01–I06 | Produkt, G03, Moment- und Packungsbedingungen. G01 misst exakt die Drift für die Fourierrechnung. Wachstumsfolgen erhalten die stärkere asymptotische Schranke mit Rhin. |
| J01–J09, K01–K06, L01–L05 | J06 setzt $\delta>0$ durch. J02 zählt ungerade Querungen. Die gewöhnlichen Vorzeichenwechsel und der Fejér-Test beschränken die belegten Ränge auf unterschiedliche Weise. |
| M01–M05, N01–N10 | Kontextklassen und gemeinsame Bewertungstiefen. Im inneren Bereich gelten jetzt $v_2(3\delta-1)\ge19$ und $v_3(\delta)\ge5$. N01–N02 sind dort wegen $\delta<N/2$ verfügbar. N03 wird durch spezifische Logarithmenabschätzungen ergänzt. |
| O01–O04 | Widerlegungen in Vergleichsmodellen bleiben auf diese beschränkt. Der volle Ausschluss und die Existenz einer Familie mit Höhenflucht bleiben offen. |
| P01–P10, Q01–Q10 | Zeitliche Überlappungen, Exponentenpaare, Differenzen-ggT und Rangquerungen. Die elf Schritte verwenden dieselben überlappenden Stellen. Q08 gilt nur eng. |
| R01–R09 | R01 wird durch den Startabstand ergänzt. R02–R05 testen Nenner an Teilwegen. R06 und R07 kontrollieren Breite und Drift. R08–R09 bleiben bedingte Talzählungen. |
| S01–S07, T01–T09 | Minoren-, Paar- und Gruppenbedingungen nur bei ihren jeweiligen Voraussetzungen. T01 liefert die beiden neuen Längentests. T02 bleibt ein Familiensatz. T03, T04–T09 bleiben zusätzliche Höhen-, Kontext- und Nennerfilter. |

**Runde 18.** `viaDouble` wird auf alle geraden Stellen erweitert. `sourceGap` und `suffixGap` gelten für die tatsächlichen Quellen und Suffixe. Die Binärreduktion, terminale Klasse, vierten Vorgänger und engen Klassen sind in der Kette zu `innerGrid` enthalten. Die rationalen ggT-Aussagen und die lokale Gegenfamilie aus [Runde 18](COLLATZ_RUECKKEHR_2N_RUNDE_18.md) entscheiden keine volle Periode.

**Runde 19.** `adjacentBarrier` und `suffixResidual` betreffen innere ungerade Abweichungen. `extendedClasses` und `innerClass` liefern die Ausgangsgitter für die neuen Schritte. Die [relative Verschärfung und der Zählsatz mit Ausnahmen](COLLATZ_KONSTANTENSTRUKTUR_RUNDE_19.md) begrenzen Höhe und Häufigkeit, ohne die Nullstelle zu eliminieren. `defect` und `residueJump` sind jetzt auf Teilintervalle lokalisierbar. Der Satz $D>1$, die Übertragung eines Exponenten und die gegenseitige Nennerdeckung bleiben eigenständige arithmetische Tests.

## 4. Ergebnis der gemeinsamen Prüfung

**AUSGESCHLOSSEN** sind falsche Trefferzeiten, unzulässige Masken, zu kleine positive gerade Abstände, falsche innere Klassen und unter dem externen Satz die analytisch zu großen inneren Minima. Im engen Bereich bleibt höchstens eine endliche Zahl primitiver Perioden. Das äußere Gebiet $4M\ge9N+5$ wird dadurch nicht erledigt.

**Keine leere Projektion aus den neuen Kongruenzen allein.** Wählt man $N=40786939+63700992t$ und $\delta=101362347+127401984j$, dann gilt die angegebene M-Klasse automatisch. Für beliebig große t kann man die neue Differenzklasse im offenen Intervall $(336555cN,(26N-557)/243)$ treffen, weil $336555c<1/64<26/243$ und die Länge wächst. Das ist nur eine Prüfung der Kongruenzen und der zwei Höhenungleichungen. Die externe obere N-Grenze zeigt gerade, dass eine solche unendliche Hebung nicht zugleich alle Längenbedingungen erfüllen kann.

**OFFEN** ist eine universelle Verbindung vom realisierbaren Wort zum nichtverschwindenden Rest an einer Primzahl ab 5. Der lokale Fehlertest gibt dafür eine genaue Zielungleichung. Ein Ansatz mit der besten direkten Verbindung zur Rückkehr ist, die modulare Restfolge auf den durch die Phasen festgelegten Abschnitten gemeinsam mit den Primzahlbewertungen zu prüfen. Dies ist eine begründete Forschungspriorität und kein bewiesener Erfolg.
