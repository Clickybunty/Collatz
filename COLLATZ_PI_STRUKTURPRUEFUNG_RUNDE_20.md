# Runde 20 · Woher 3.145.517 kommt

**Ergebnis.** Die Ziffernähnlichkeit zu $\pi$ fällt in Kategorie A. Die Zahl ist eine aufgerundete Schranke im inneren Höhenbereich. Eine Beziehung zur Kreiszahl ist durch die Herleitung nicht begründet. Dieselbe Annahme liefert jetzt eine wesentlich stärkere, in Lean geprüfte Untergrenze.

## Die ursprüngliche Rechnung

Seien N und M die ungeraden Extrema einer zusätzlichen ersten Periode und $\delta=M-2N$. Nur unter
$$
243M+557<512N\qquad\text{oder gleichwertig}\qquad243\delta+557<26N \tag{I}
$$
gilt die hier benutzte [innere Klasse aus Runde 19](COLLATZ_RESTKLASSEN_RUNDE_19.md). Die vier Vorwärtsschritte ab M ergaben $v_4=(81M+143)/128$. Die Forderung $3v_4+1<4N$ ist genau (I), mit $557=3\cdot143+128$. Die Zahl 26 ist $512-2\cdot243$.

Fünf Vorgängerschritte und sechs Vorwärtsschritte erzwingen $243\mid\delta$ und $2048\mid3\delta-1$. Damit
$$
\delta\equiv336555\pmod{497664},\qquad 497664=3^5\,2^{11}.
$$
Wegen J06 ist $\delta>0$. Der kleinste positive Vertreter ist 336555. Einsetzen liefert
$$
N>\frac{243\cdot336555+557}{26}
=\frac{81783422}{26}
=3145516+\frac6{26}.
$$
Somit ist 3145517 die kleinste ganze Zahl, die **diese isolierte strikte Ungleichung** zulässt. Sie ist keine Mindestlösung des gemeinsamen Restklassensystems. Sie ist sogar $1\bmod4$, während A01 $3\bmod4$ verlangt. Schon die in Runde 19 mathematisch abgeleitete Klasse $N\equiv227323\bmod248832$ führt auf 3213307.

## Elf Schritte statt sechs

**BEDINGT BEWIESEN und FORMAL VERIFIZIERT** in [InnerMask.lean](formal/lean/CollatzFormal/InnerMask.lean). Es kommt keine engere Höhenannahme hinzu. Aus (I) folgen die enge Bedingung, das binäre Alphabet und die beiden Gleichungen
$$
512u_6=729N+1085,\qquad 1024v_6=729M+1927
$$
für $u_j=U^j(N)$ und $v_j=U^j(M)$. Beide sechsten Zustände x erfüllen $2M<3x+1$ und $20x\le31N$ durch Einsetzen von (I) und $N\ge19963$. Die Zahl $31/20$ ist eine gemeinsame rationale Hilfsschranke.

Ab x folgen die Exponenten $2,1,2,1,2$. Tatsächlich erzwingt $3x+1>2M$ die 2. Die nächsten Werte sind $(3x+1)/4,(9x+7)/8,(27x+29)/32,(81x+119)/64$. Am ersten und dritten dieser Werte liegt das Dreifache plus eins unter $4N$ wegen $20x\le31N$ und $N\ge19963$. Am zweiten und vierten liegt es über $2M$ wegen $3x+1>2M$. Der fünfte Wert ist $(243x+421)/256$. Daher
$$
131072u_{11}=177147N+479207,\qquad
262144v_{11}=177147M+899365.
$$
Subtrahieren liefert $2^{18}(v_{11}-u_{11})=3^{10}(3\delta-1)$. Die Differenz zweier ungerader Werte ist gerade. Somit $2^{19}\mid3\delta-1$. Der alte Dreieranteil bleibt erhalten.
$$
\boxed{\delta\equiv101362347\pmod{127401984}},\qquad127401984=2^{19}3^5 .
$$
Für N selbst gelten $256N\equiv319\bmod243$ aus der fünften Vorgängerstelle und $177147N+348135\equiv0\bmod262144$ aus der Ungeradheit von $u_{11}$. Einsetzen und Teilerfremdheit ergeben
$$
\boxed{N\equiv40786939\pmod{63700992}},\qquad63700992=2^{18}3^5 .
$$
(I) liefert jetzt $N\ge947348111$. Die erste zulässige Hebung dieser N-Klasse darüber ist
$$
\boxed{40786939+15\cdot63700992=996301819}.
$$
Der vorherige Vertreter 932600827 liegt darunter. Das sind notwendige Untergrenzen, keine Behauptung über einen tatsächlich erreichbaren Zyklus. M hat entsprechend die Klasse $55534241\bmod127401984$.

## Eine Formel für die vier Gitter

Bei $3^s\mid\delta$ und $2^h\mid3\delta-1$ schreibe $\delta=3^s t$. Das Inverse von $3^{s+1}$ modulo $2^h$ existiert. Daher ist der kleinste positive Vertreter genau $3^s((3^{s+1})^{-1}\bmod 2^h)$. Jede zusätzliche Zweierstelle wählt eindeutig zwischen dem alten Vertreter und diesem plus dem alten Modul.

| Voraussetzung | s | h | Modul | Vertreter |
|---|---:|---:|---:|---:|
| eng, Runde 18 | 4 | 6 | 5184 | 4779 |
| eng, Runde 19 | 4 | 8 | 20736 | 4779 |
| (I), Runde 19 | 5 | 11 | 497664 | 336555 |
| (I), Runde 20 | 5 | 19 | 127401984 | 101362347 |

Hier bedeutet eng $4M<9N+5$. Jede Zeile projiziert auf die vorherige. Die Hebung von Zeile zwei zu drei benötigt die zusätzliche Dynamik von (I).

## Normalisierung und Kreisbezug

Die Rechnungen funktionieren in jeder Basis. Eine Division durch $10^6$ ist durch keinen Übergang ausgezeichnet. Eine strukturell bestimmte Normalisierung ist dagegen die asymptotische Steigung $26/243$ der Schranke für $\delta/N$ in (I). Sie ist rational und stammt aus Zweier- und Dreierpotenzen. Bei fester innerer Annahme macht die [Längenprüfung](COLLATZ_BEKANNTE_THEOREME_RUNDE_20.md) eine Folge mit $N\to\infty$ sogar unmöglich, sofern man Rhins publizierten Satz verwendet. Die Steigung ist deshalb kein behaupteter Grenzwert einer solchen Folge.

**WIDERLEGT** ist die Deutung von 3145517 als kleinstem gemeinsam zulässigem N. **NUMERISCHE ÄHNLICHKEIT** bleibt der dezimale Vergleich mit $\pi$. **STRUKTURELLE ÄHNLICHKEIT** besteht zur Kreisrotation der logarithmischen Phasen. Der Faktor $2\pi$ dort wandelt volle Umdrehungen in Radiant um. Er erklärt weder den Bruch oben noch eine einzelne Ziffer. Es wird keine Aussage über alle denkbaren künstlichen Identitäten mit $\pi$ gemacht.
