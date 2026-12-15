# Runde 18 · Extremstellen, Rangordnung und Teilbarkeit

**Kernaussage.** Für eine zusätzliche ganzzahlige Periode im engen Bereich gilt
$$
4M<9N+5\quad\Longrightarrow\quad
\delta=M-2N\equiv4779\pmod{5184}.
$$
**FORMAL VERIFIZIERT** in [Return.lean](formal/lean/CollatzFormal/Return.lean). Dieser bedingte Ausschluss verwendet lokale Ordnungen und J06. Die relative Lücke T03 wirkt zusätzlich als untere Grenze auf derselben Restklasse. Insbesondere wäre es falsch, die Klasse allein aus der Größe von c zu folgern.

## 1. Zwei Richtungen an denselben Extremstellen

Aus $M\ge2N+3$ und der engen Annahme folgt $N>7$. Dann $3M+1<8N$ und B03 erlaubt nur 1 und 2. Der letzte Exponent ist 2. Nach A01 und A04 gilt $N\equiv7\bmod12$, also $N\ge19$. Wegen $N\equiv3\bmod4$ gilt $4M\le9N+1$, daher $27M+37<64N$. Diese letzte Bedingung allein erzwingt bereits ein binäres Wort und schließt drei aufeinanderfolgende Zweien aus, denn deren Start wäre mindestens $(64N-37)/27$.

**Rückwärts am Minimum.** Die letzten zwei Exponenten sind 2,2 nach dem [Vorgängertest](COLLATZ_RUECKKEHR_2N_RUNDE_18.md). Also enden die letzten drei Kanten mit 1,2,2. Der Start w dieser drei Kanten erfüllt $32N=27w+23$. Damit $N\equiv10\bmod27$ und $N\equiv91\bmod108$. Weil $2w<3N+1$, kann w nur durch eine 2 erreicht werden. Für den vierten Vorgänger l folgt
$$
 128N=81l+119.
$$

**Rückwärts am Maximum.** Sein Vorgänger $p=(2M-1)/3$ liegt wegen $4M<9N+5$ unter $(3N+1)/2$. Vor p steht daher $r=(8M-7)/9$ mit Exponent 2. Eine weitere 2 davor verlangte einen Wert $(32M-37)/27>M$, da $5M>37$. Also beginnt der Abschnitt 1,2,1 bei $s=(16M-23)/27$. Wieder gilt $2s<3N+1$ aus der engen Annahme. Der vierte Vorgänger d erfüllt
$$
 64M=81d+119.
$$
Subtrahieren liefert $64\delta=81(d-l)$ und damit $81\mid\delta$. Insbesondere sind die vierten Vorgänger verschieden. Der gemeinsame additive Term 119 fällt weg.

**Vorwärts.** Setze $u=U(N)=(3N+1)/2$, $v=U(M)=(3M+1)/4$. Es gilt $3u+1>2M$ wegen der engen Annahme und $3v+1>2M$ unmittelbar. Beide müssen daher absteigen. Für $i=u,v$ gilt $9i+7<16N$ aus $N\ge19$ bzw. $27M+37<64N$. Eine zweite 2 ist unmöglich. Daher sind $U(u),U(v)$ beide $3\bmod4$. Mit ganzen x und y folgt
$$
9N+5=32x+24,\qquad 9M+7=64y+48,\qquad 9\delta-3=64(y-x).
$$
Insbesondere $\delta\equiv43\bmod64$. Schreibe $\delta=81t$. Dann $25t\equiv3\bmod64$ und $t\equiv59\bmod64$, weil $25\cdot41\equiv1\bmod64$. Somit $\delta=4779+5184j$ für $j\ge0$. Alle Schritte betreffen dieselbe Periode. Es wird keine Disjunktheit der lokalen Fenster vorausgesetzt.

**Größenfolgen.** Aus $4\delta\le N+1$ folgt $N\ge19115$ in Lean. **FORMAL VERIFIZIERT** ist darüber hinaus $N\equiv1819\bmod2592$, denn $128N\equiv119\bmod81$ und $9N\equiv19\bmod32$ bestimmen diese Klasse eindeutig. Folglich $N\ge19963$. Für N und $\delta$ zusammen muss
$$
\max\left(0,1+\left\lfloor(cN-4779)/5184\right\rfloor\right)
\le j\le \left\lfloor(N+1-4\cdot4779)/(4\cdot5184)\right\rfloor .
$$
Ein leeres Intervall schließt die Rückkehr aus. Das Intervall hat für große N wachsende Länge, weil $c<1/4$ bereits aus $N_*\ge T_3>4$ folgt. Ein vorhandener Gitterpunkt ist kein Zykluszeuge. M04 und N01–N02 sind hier anwendbar, $v_3(\delta)\ge4$ und $v_2(3\delta-1)\ge6$. Die zweite Aussage folgt aus $9\delta-3\equiv0\bmod64$. Die erzwungenen Bewertungen können höher liegen.

## 2. Teilbarkeit am tatsächlichen Rückweg

**MATHEMATISCH BEWIESEN.** Betrachte zunächst eine primitive positive rationale Schleife mit $D=2^A-3^k>0$, zum Minimum rotiert. Sei $B=B^{(0)}$, $P=B^{(m)}$ der Rotationszähler am Maximum, $Y=B^{(k-1)}$. Mit $S_j=\sum_{i<j}a_i$ gilt $B=\sum_{j<k}3^{k-1-j}2^{S_j}$. Dann
$$
N=B/D,\quad M=P/D,\quad 3Y+D=2^aB,\quad \Delta=P-2B.
$$
Im ganzzahligen Fall sind gleichzeitig $\Delta>cB$, $D\mid B$, $D\mid\Delta$, $3Y\le3P$ nötig. Im engen Fall zusätzlich
$$
 \Delta\equiv4779D\pmod{5184D},\qquad B\equiv1819D\pmod{2592D}.
$$
Die Form mit D im Modul enthält bereits Teilbarkeit. Als vorgezogener notwendiger Test kann man die Moduln auf 5184 und 2592 reduzieren. Die Höhe aktiviert die Restklassen über die Exponentenwahl. Keine neue Primteilerbedingung an D allein folgt hieraus.

Setze $h=k-m$, $L=\sum_{i=m}^{k-1}a_i$, $Q=B_-$ für den affinen Suffixzähler und $F=2^L-2\cdot3^h$. Bei $\Delta>cB$ ist $F>0$. Es gilt
$$
 3^h\Delta=FB-DQ,\qquad
 \gcd(D,\Delta)=g\gcd(q,F),\quad g=\gcd(D,B),\quad q=D/g.
$$
Denn $3\nmid D$ und $B/g$ ist zu q teilerfremd. Der Nenner von $\delta$ ist also $q/\gcd(q,F)$. Die letzte Kante allein liefert dagegen $3(y-N)=(2^a-3)N-1$ und nach R02 den Nenner $q/\gcd(q,2^a-3)$. Bei $a=2$ erkennt schon $y-N$ den ganzen Nenner. Die Eingangsidentität $3(p-y)=2\delta$ gilt dann ebenso in R, mit $3\nmid q$.

Für $G=\gcd(D,F)$ gilt modulo G sowohl $2^A=3^k$ als auch $2^{L-1}=3^h$. Potenzieren und Kürzen liefert
$$
G\mid 2^{|k(L-1)-hA|}-1 .
$$
Bei Exponent null ist die Aussage leer. Bei Betrag eins ist $G=1$, also $D\mid\Delta\iff D\mid B$. Allgemeiner erkennt ein teilerfremder Faktor die ganze Nichtganzzahligkeit, ohne sie zu erzwingen. Für $X=M-N$ tritt an die Stelle von F der Faktor $2^L-3^h$. Der ggT beider Faktoren und q ist eins, weil ihre Differenz $3^h$ ist. Dies erklärt T07 direkt am Rückweg.

**Fehlender Satz.** Für jedes primitive positive Wort mit $k>1,D>0$, an seinem rationalen Minimum orientiert, das alle anwendbaren notwendigen Tests übersteht, müsste beispielsweise gezeigt werden
$$
 \gcd(D,P-B,\Delta)<D.
$$
Wegen $(P-B)-\Delta=B$ und der Rotationsregel ist dies äquivalent zu $q>1$. Eine stärkere hinreichende Strategie wäre, stets einen der beiden Abstände als nichtganzzahlig nachzuweisen, indem man einen in D ungekürzt verbleibenden Primzahlanteil findet. Auch im Sonderfall $D=1$ müsste schon das Überstehen der Tests ausgeschlossen werden. Die Suffixschranke kontrolliert das Vorzeichen und die Größe von $FB-DQ$, nicht dessen Nichtverschwinden modulo D. Dies ist die präzise Lücke der Strategie.

## 3. Gemeinsame Prüfung des Katalogs

Grundlage sind der [Katalog](COLLATZ_BEDINGUNGSKATALOG.md), die [Rollen aller 147 Vorgänger](COLLATZ_UNIVERSALITAET_RUNDE_16.md) und das [Register mit 156 Zeilen](COLLATZ_LEAN_STATUS_156.md). Die folgende Zuordnung deckt alle IDs ab. Sie übernimmt die jeweiligen Nebenbedingungen. Sie ist eine Anwendungsprüfung, keine neue formale Verifikation aller Zeilen. W bezeichnet Wörter, P als Modell offene Wege, R rationale Schleifen, Z zusätzliche ganzzahlige Perioden, F als Modell Familien.

| IDs | Anwendung und Geltungsgrenze |
|---|---|
| 00–04, A01–A07, B01–B07 | Echte Bewertungen, beide Enden, Präfixe, Suffixe und gewöhnlicher Lauf im [Rückkehrbericht](COLLATZ_RUECKKEHR_2N_RUNDE_18.md). B05 begrenzt den zweiten Eingang zu M auch außerhalb des engen Falls. A07 braucht die tatsächlichen Läufe. |
| C01–C08, D01–D07 | Dreierfreiheit, gleiche Fenster und zugehörige Abstände, Vorzeichen und Phasenzahlen. Ein eingehender Exponent gehört zum Vorgänger. |
| E01–E08, F01–F08 | Dasselbe primitive Wort, zyklische Fensterbilanz und affine Blöcke. F07 vergleicht geänderte Wörter und erhält die Startklasse im Allgemeinen nicht. |
| G01–G10, H01–H06, I01–I06 | Produkt, Schließung, Momente, Packung und Wachstum. G03 entscheidet ein Wort. Die endlichen H-Schranken sind zulässig, Grenzwerte benötigen Familien. |
| J01–J09, K01–K06, L01–L05 | J06 und K01–K02 koppeln die Extrema, K03 bindet die Wegzeiten. Schnittzahlen, Rangmomente und Phasenpackung gelten für dieselbe Permutation. |
| M01–M05, N01–N10 | Kontextklassen und Überlappungen, M04 allgemein $N\le4\delta\,3^{v_3(\delta)}$. N01 und N02 nur im angegebenen Nahbereich. N03 liefert die Längeninformation über Matveev. N05–N10 verwenden tatsächliche Ränge und Fenster. |
| O01–O04 | O01 und O02 sind im jeweiligen Vergleichsmodell widerlegt. O03 und O04 bleiben offen. Keine dieser Vermutungen wird vorausgesetzt. |
| P01–P10, Q01–Q10 | Getrennte Extremwege und ihre zeitlichen Überschneidungen nur mit den P-Hypothesen. P08 packt gekoppelte Phasen. P10 liefert bei 1 und 2 den Differenzen-ggT 2. Paarwiederholung und Schnittbedingungen greifen gemeinsam, Q08 nur im engen Fall. |
| R01–R09 | R01 erlaubt wechselnde offene Starts. R02–R05 testen Nenner, R03 und R05 mit $N\ge7$, R04 binär mit $k>4$. R06 mit q, R07 für Wachstum, R08–R09 für enge Talfolgen. |
| S01–S07 | S01 benötigt Rang zwei, S02 die passende Nachbarschaft, S03–S04 tatsächliche Testwege. S05–S06 verwenden Übergänge und lokale Mittel, S06 mindestens zwei Stellen. S07 setzt die enge Lage voraus. |
| T01–T09 | T01 mit beiden Breitenbedingungen, T02 für Familien, T03 für jedes Z. T04–T05 binden lokale Fenster an belegte Schnitte. T06–T07 prüfen Nenner. T08 setzt unvollständige Erkennung und seine Höhenannahmen voraus, T09 die T01-Lage und $k>J$. |

### Konkrete gemeinsame Folgen

Seien r und d die Zahlen der Anstiege und Abstiege, s die Anzahl der Phasen je Richtung, $e=\sum(a_i-2)_+$ und $b=\max a_i$. Dann $A=2k-r+e$, $d+e=A-k$, $d\ge\lceil(A-k)/(b-1)\rceil$. D05–D06 und Q05 liefern für die maximale Anzahl C gleichgerichteter Querungen eines Rangschnitts
$$
s\ge C\ge\max\left(1,\frac{r\ln(3/2)}{\ln((M+1)/(N+1))},
\frac{d\ln(4/3)+e\ln2}{\ln((M-1)/(N-1))}\right).
$$
Aufrunden ist zulässig. Die untere Schranke für M darf hier nicht als obere Schranke in die Nenner eingesetzt werden. Am Schnitt unmittelbar unter $2N$ gibt es nach J02 gleich viele Ein- und Austritte oberhalb. Bei $a=2$ muss der letzte Austritt schon vor der Kante $y\to N$ liegen, bei $a\ge3$ ist diese Kante selbst ein Austritt. Für die h kleinsten Ränge ist die Summe der Eingangsexponenten nach J03 strikt größer als $hA/k$ für $0<h<k$. Insbesondere ist der erste Summand a. L01–L04 und N05 koppeln diese Präfixe an die belegten Lücken. T05 verlangt an einem maximalen Schnitt mindestens $\lceil C/\lfloor\log_2((3M+1)/N)\rfloor\rceil$ Querungen mit gleichem Exponentenpaar. T06 verlangt für jeden Anstieg das kgV q über die durchlaufenen Ranglückennenner.

Im engen Fall gibt es keine zwei aufeinanderfolgenden Anstiege und keine drei Abstiege. Also $s=r=2k-A$. Die Anzahlen einfacher und doppelter Abstiegsphasen sind $5k-3A$ und $2A-3k$. Beide sind positiv, wie auch die oben nachgewiesenen Umgebungen von M und N zeigen. Die Rückkehr endet mit einer doppelten Phase. Die einfache vor dem letzten Anstieg zu M gehört zu einer anderen Phase. Hier sind somit mindestens zwei Phasen je Richtung nötig. R08, R09 und S07 begrenzen diese selben Talfolgen. Außerhalb des engen Falls gelten die universellen Weg- und Phasenschranken weiter. Bei $0<\delta<N/2$ greifen zusätzlich die Tiefenbedingungen, auch wenn die enge Annahme fehlt.

**OFFEN.** Das vollständige System enthält bereits die Äquivalenz G03. Ein Widerspruch aus sämtlichen Zyklusbedingungen wäre ein Ausschluss aller zusätzlichen Perioden. Die lokale Familie im Rückkehrbericht widerlegt nur den Schluss aus einer Teilmenge. Rationale oder offene Realisierungen entscheiden die gemeinsame Erfüllbarkeit in Z nicht.
