# Runde 30 · Vom konstanten Lauf zum gemeinsamen Gleichungssystem

## Voraussetzungen

Es gelten die [Zyklusdefinitionen](formal/lean/CollatzFormal/Definitions.lean). Die Folge der k verschiedenen ungeraden ganzen Zahlen $x_i>1$ ist periodisch und $2^{a_i}x_{i+1}=3x_i+1$ mit $a_i>0$. Die Ungeradheit bestimmt die Bewertung. Setze $N=x_u=\min x$, $M=x_v=\max x$, $W=M-N$, $S_i(j)=\sum_{b<j}a_{i+b}$, $A=S_i(k)$, $G=2^A-3^k>0$. Zunächst ist s eine beliebige Verschiebung zwischen 1 und $k-1$. Nur für $s=t=(v-u)\bmod k$ ist die Stelle 0 das Extrempaar.

Schreibe $d_j^{(s)}=S_{u+s}(j)-S_u(j)$, $\Delta_j=x_{u+j+s}-x_{u+j}$. Die Summen über k sind gleich, also sind beide Folgen k-periodisch. Wegen der Verschiedenheit der Zustände ist keine Differenz null. Eine konstant bleibende volle Differenzfolge der Präfixsummen wäre identisch null. Dann wären beide Tiefenwörter gleich. Die beiden Startwerte müssten durch die identische affine Gleichung mit positivem G übereinstimmen. Somit existieren echte Grenzen der konstanten Läufe.

## 1 · Lokale Faktorisierung

**LEAN-VERIFIZIERT** in [cycleRun](formal/lean/CollatzFormal/ShiftRuns.lean) für einen gemeinsamen Anfang mit nachgewiesen verschiedenen Endtiefen. Die folgende Auswahl der Läufe aus dem Profil ist **MATHEMATISCH BEWIESEN**. Da
$$d_{j+1}^{(s)}-d_j^{(s)}=a_{u+j+s}-a_{u+j},$$
liefert ein maximaler Lauf R ab b mit $L+1$ Stellen genau L gleiche Schritte und zwei verschiedene Tiefen an $b+L$. Mit $S_i=S_{u+b}(i)$, $S=S_L$ und $m=\min(a_{u+b+L},a_{u+b+L+s})$ gilt
$$
2^{S_i}\Delta_{b+i}=3^i\Delta_b,\qquad v_2(|\Delta_{b+L}|)=m .
$$
Die zweite Gleichung folgt aus der Differenz der Rohwerte. Nach Herausziehen von $2^m$ bleibt eine Differenz aus einer ungeraden und einer geraden Zahl. Der Faktor 3 ändert die Zweierbewertung nicht. Also ist $n_R=\Delta_b/2^{S+m}$ eine eindeutig bestimmte ungerade ganze Zahl und
$$
\boxed{\Delta_{b+i}=C_{R,i}n_R,\qquad C_{R,i}=2^{m+S-S_i}3^i.}
$$
Damit $1\le |n_R|\le U_R=\lfloor W/\max_i C_{R,i}\rfloor$. Das Vorzeichen gilt für den ganzen Lauf. Bei L=0 ist der einzige Koeffizient $2^m$. Der Anfang muss für das lokale Lemma nicht linksmaximal sein. Rechts ist die Verschiedenheit unverzichtbar. Bei gleichen nächsten Tiefen ist nach dem Ausklammern die Differenz gerade. Über den Nullindex hinweg liest man die periodische Fortsetzung und benutzt für Lean den ungekürzten Start $u+b$. Jeder Index zählt genau einmal. Diese Rechnung gilt für jeden konstanten Wert des Profils.

## 2 · Kopplung, Rang und Teilbarkeit

**MATHEMATISCH BEWIESEN.** Setze $g=\gcd(k,s)$. Weil $s/g$ zu $k/g$ teilerfremd ist, sind die Bahnen der Addition von s die g Restklassen modulo g mit je $k/g$ Stellen. Jede Bahn erfüllt
$$
0=\sum_{j\in O}\Delta_j=\sum_R A_{O,R}n_R,\qquad
A_{O,R}=\sum_{i:\,0\le i\le L,\ b+i\bmod k\in O}C_{R,i}.
$$
Die erste Summe teleskopiert in Bahnreihenfolge. Die zweite gruppiert dieselben Summanden in zeitlicher Reihenfolge nach Läufen. [orbitZero und coupled](formal/lean/CollatzFormal/ShiftRuns.lean) verifizieren das Teleskopieren und die Umgruppierung für eine geschlossene Aufzählung mit gegebener Zerlegung. Bei $s=t$ kommt $C_{R,i}n_R=W$ für die Stelle 0 hinzu, auch wenn sie im Innern eines Laufs liegt.

Unabhängig von der affinen Schließung genügt für die Nullsumme jede periodische Werteliste. Die Bewertung braucht nur lokale Schritte. Die gemeinsame Belegung ist ein notwendiger Test. In den folgenden Gegenproben genügt sogar eine obere Breite, ohne exakte Ankerung. Damit hängt das Scheitern nicht davon ab, dass eine vorab ausgerechnete rationale Breite keine ganze Zahl ist.

Bei r Läufen hat der rationale Kern Dimension $r-\mathrm{rang}(A)$. Für ein positives rational geschlossenes primitives Wort liegt darin ein Vektor mit ausschließlich ungeraden ganzzahligen Einträgen, nämlich derjenige der gekürzten **Zähler** ([P4](COLLATZ_RUNDE30_P4_TEILBARKEIT.md)). Daher ist der Rang höchstens $r-1$. Ohne Betragsgrenzen und ohne Anker kann weder eine homogene Kongruenz noch die Forderung nach ungeraden Variablen allein einen Widerspruch liefern. Auch eine Zeile mit nur gleichgerichteten Vorzeichen kann bei tatsächlichen rationalen Differenzen nicht vorkommen.

Für einen festgelegten Teil der Faktoren verschiebe deren Beiträge auf die rechte Seite b und nenne die Restmatrix H. Mit $n=\mathbf1+2z$ ist $Hz=(b-H\mathbf1)/2$ nötig. Die rechte Seite muss ganzzahlig sein. Bei Smithform $PHQ=D$ mit unimodularen P,Q müssen die positiven Diagonalelemente die entsprechenden Komponenten der transformierten rechten Seite teilen, Nullzeilen verlangen null. Das ist ohne Boxgrenzen hinreichend durch Rücktransformation. Die Boxgrenzen sind im transformierten Gitter gemeinsam zu prüfen. Bei eindimensionalem Kern kann man den durch die maximalen Minoren von $r-1$ unabhängigen Zeilen gegebenen vorzeichenwechselnden Kofaktorvektor durch den ggT seiner Einträge kürzen. Laplace-Entwicklung liefert den Kernvektor, Bézout erzwingt ganzzahlige Multiplikatoren für jeden ganzzahligen Vektor auf dieser Geraden. Dann genügt ohne Anker der kleinste zulässige Betrag eins des Multiplikators, sofern die Vorzeichen passen und der primitive Vektor nur ungerade Einträge hat.

## 3 · Zwei einzeln lösbare Gleichungen ohne gemeinsame Belegung

**MATHEMATISCH BEWIESEN** für das Wort $1111212232$ (Index ab 0). Der isolierte ganzzahlige Mindestbreitensatz **widthTen ist LEAN-VERIFIZIERT**. Die zehn Rotationszähler über $G=6487$ sind
$$
(87049,133817,203969,309197,467039,351901,531095,399943,301579,113903).
$$
Nachprüfbar durch $2^{a_i}B_{i+1}=3B_i+6487$. Die Werte sind verschieden, daher ist das Wort primitiv. Das Extremprofil für $t=6$ ist $(0,1,2,4,5,4,4,3,2,1)$, also $h=7$. Die rationale Breite ist $444046/6487$ zwischen 68 und 69. Für einen ganzzahligen Kandidaten genügt deshalb die Obergrenze 68.

Die **Prüfverschiebung ist s=2**. Die beiden Bahnen sind die geraden und ungeraden Stellen. Für eine Zweischrittverbindung steigt der Wert sicher bei Summe höchstens 3, denn $3^2>2^3$. Bei Summe mindestens 4 fällt er für $N\ge7$, denn $(3+1/7)^2<16$. Diese Voraussetzung gilt schon für die angezeigten rationalen Höhen. Damit sind die Vorzeichen unabhängig von einer Teilbarkeitsprüfung bestimmt.

| Start b | Koeffizienten in zeitlicher Reihenfolge | Faktor mit Vorzeichen | größte erlaubte positive ungerade Größe bei 68 |
|---:|---|---|---:|
| 0 | 8, 12, 18 | a | 3 |
| 3 | 16, 24, 18 | b' | 1 |
| 6 | 4 | −c | 17 |
| 7 | 8, 6 | −d | 7 |
| 9 | 2 | e | 33 |

Mit positiven ungeraden Beträgen lauten die beiden Zeilen
$$26a+24b'=4c+6d,\qquad 12a+34b'+2e=8d.$$
Die erste allein erlaubt $(a,b',c,d)=(1,1,11,1)$, die zweite allein $(a,b',d,e)=(1,1,7,5)$. Beide Belegungen respektieren die lokalen Grenzen. Der Rang ist zwei, der ggT der Einträge zwei. Alle Zweierminoren sind durch vier teilbar und unter ihnen sind Beträge 8 und 12 (Spalten c,e und d,e). Somit sind die Smithfaktoren 2 und 2. Der rationale Kern hat Dimension drei.

**Scharfe Mindestbreite des reduzierten Systems.** Wäre $W<88$, so $a\le3$, $b'\le3$, $d\le9$. Die zweite Zeile erzwingt $b'=1$ und $d\ge7$. Die erste ergibt modulo 8 wegen ungeradem c die Bedingung $a+d\equiv2\bmod4$, also $a\equiv d\bmod4$. Für $a=1$ folgt $d=9$, damit $4c=50-54<0$. Für $a=3$ folgt $d=7$, doch $8d<36+34+2$. Der Vektor $(3,1,9,11,9)$ erreicht genau 88. Schon das reduzierte System schließt damit jede Breite unter 88 aus. Für die rationale Belegung der beiden Zeilen in Werteinheiten gibt es diesen Widerspruch nicht. Bei 68 könnte man sogar die erste Variable a=1 und $b'=1,d=7,e=5,c=2$ wählen, wenn man die Ungeradheit von c fallen ließe.

**Vergleich mit lokalen Tests.** Die größten Einzelkoeffizienten aller Verschiebungen 1 bis 9 sind $54,24,8,6,18,6,8,24,54$. Auch der maximale Bedarf aus [M02](COLLATZ_BEDINGUNGSKATALOG.md) beträgt 54. Für jede gemeinsame Wortlänge l und Häufigkeit c wird dafür der größte Wert von $2\cdot3^i2^{S-S_i}(3\lfloor(c-1)/2\rfloor+((c-1)\bmod2))$ über alle Schnitte genommen. Das umfasst auch die einfachere Abstandsschranke von Runde 29 für angenommene Ganzzahligkeit. [Die exakte Gegenrechnung](pruefe_runde30.py) prüft sämtliche Rotationen, Verschiebungen, diese Kontextgrenzen und beide Zeilen. [P5](COLLATZ_RUNDE30_P5_SCHNITTGRAPH.md) zeigt zudem, warum die kontrahierende Blocküberdeckung versagt. Andere Kriterien, schon das kleine Minimum oder G03, verwerfen das konkrete Wort ebenfalls. Der Fortschritt betrifft die angegebenen Tests, keine neue allgemeine Mindestperiode.

## 4 · Extremverschiebung als separater Test

**MATHEMATISCH BEWIESEN.** Beim Wort $11132122$ mit $G=1631$ sind die Zähler $(12881,20137,31021,47347,17959,13877,21631,16631)$. Hier $t=s=3$, $h=6$, $W=34466/1631<22$. Die Läufe ab 0,1,2,4,7 haben Koeffizienten $(2),(2),(8,12),(16,12,18),(2)$. Die Vorzeichen sind $+,-,-,-,+$, direkt aus der Liste oder den Dreischrittsummen (bei $N\ge7$ ist $(3+1/7)^3<32$). Die einzige Bahn verlangt mindestens $2+20+46=68$ negative Einheiten, denen höchstens $2W$ gegenüberstehen. **LEAN-VERIFIZIERT** ist der Zeilenschluss $W\ge34$ in widthEight. Hier bestehen alle paarweisen Laufgrenzen, doch bereits M02 verlangt 24. Das ist der Grund für die stärkere zweite Gegenprobe mit zehn Stellen.

Der [Familienbeweis](COLLATZ_RUNDE30_FAMILIE.md) entfernt die Schranke an h. Ein universeller Ausschluss durch mindestens eine Verschiebung bleibt **OFFEN**.
