# Runde 12 – Falsifikationsprüfung der Konstruktion T3

[Originalstelle aus Runde 11](https://github.com/Clickybunty/Collatz/blob/ddaac1bebea693fa5082ebff21cd2731429ddfa6/COLLATZ_GEMEINSAME_ERFUELLBARKEIT_RUNDE_11.md) · [Extremwertsatz](FALSIFIKATION_EXTREMWERTSATZ_RUNDE_12.md) · [Quantoren](LOGISCHE_REICHWEITE_COLLATZ_RUNDE_12.md)

**Ergebnis.** T3 ist als Ordnungsmodell mit den ausdrücklich untersuchten Zusatzdaten konsistent. Die Behauptung, dieses Modell allein erzwinge $16M=27N+23$, ist **WIDERLEGT**. Die Gleichung ist **BEWIESEN** unter der zusätzlichen Forderung der drei affinen Kanten vom Minimum zum Maximum. Der vollständige affine Umlauf ist bereits unabhängig von J06 mit ganzzahligen Zuständen unvereinbar.

## 1. Welche Version wird geprüft?

| Bezeichnung | Gefordert | Noch nicht gefordert |
|---|---|---|
| $T_{\rm ord}$ | Sieben Positionen, Ränge, binäre Richtungsetiketten und die daraus folgenden Ordnungs- und Summenvergleiche | Numerische Kanten |
| $T_{\rm schw}$ | Zusätzlich die ganzzahligen Belegungen und isolierten Restklassen der Konstruktion in Runde 11 | Übereinstimmung der Etiketten mit den tatsächlichen Bewertungen und Kanten |
| $T_{\rm hin}$ | T3-Ränge und die ersten drei affinen Gleichungen mit $x_0=N,x_3=M$ | Die vier hinteren Gleichungen und Ganzzahligkeit |
| $T_{\rm aff}$ | T3-Ränge und alle sieben affinen Gleichungen über positiven rationalen Zuständen | Ganzzahligkeit |
| Echte Realisierung | Alle sieben Gleichungen auf positiven ungeraden ganzen Zuständen mit T3-Rängen | Nichts, die Bewertungen folgen dann automatisch |

Die speziellen Restklassen aus Runde 11 sind eine mögliche zusätzliche Belegung des schwachen Modells. Sie werden bei der rationalen Schließung nicht als ganzzahlige Kongruenzen vorausgesetzt. $T_{\rm hin}$ und $T_{\rm aff}$ sind daher keine Erweiterungen sämtlicher frei gewählter Restklassendaten.

## 2. Nachrechnung des schwachen Modells

In Zeitordnung gilt $k=7,d=3$, $N=x_0$ und $M=x_3$. Die Ränge gehen von 1 bis 7. Alle Indexe sind zyklisch.

| Zeit $i$ | Rang von $x_i$ | Rang des Ziels | Ausgang $a_i$ | Eingangsbezeichnung $a_{i-1}$ |
|---|---:|---:|---:|---:|
| 0 | 1 | 5 | 1 | 2 |
| 1 | 5 | 3 | 2 | 1 |
| 2 | 3 | 7 | 1 | 2 |
| 3 | 7 | 6 | 2 | 1 |
| 4 | 6 | 4 | 2 | 2 |
| 5 | 4 | 2 | 2 | 2 |
| 6 | 2 | 1 | 2 | 2 |

Die Ordnung ist $N<x_6<x_2<x_5<x_1<x_4<M$. In der abstrakten Permutation sind also Minimum und Maximum eindeutig. Der Zeitumlauf besucht jeden Rang einmal. Die Zuordnung von Rang zu Nachfolgerrang lautet $(5,1,7,2,3,4,6)$ in Bildlistenform. Auf den Anstiegsstarts 1 und 3 sind die Bilder 5 und 7 wachsend, auf den übrigen Starts sind sie $1,2,3,4,6$ wachsend. Das prüft C06 innerhalb der Gruppen. Es wurde keine größenabhängige Kreuzmultiplikation für beliebige Belegungen behauptet.

Die eingehenden Etiketten nach Zielrang sind $(2,2,2,2,1,2,1)$. Die ersten sechs Präfixsummen sind $2,4,6,8,9,11$. Nach Multiplikation mit 7 übersteigen sie jeweils $12l$ für die Länge $l=1,\ldots,6$. Die Etikettensumme ist $A=12$ und $2187=3^7<4096=2^{12}<4^7$. Das ist die grobe Budgetprüfung, keine Prüfung der gesamten Produktgleichung.

**Fenster.** Für $i=-2,-1,0,1,2$ sind die verglichenen Rangpaare $(4,5),(2,3),(1,7),(5,6),(3,4)$. Das erste Fenster enthält die Positionen $5,6,0,1,2$, das zweite $1,2,3,4,5$. Die gemeinsamen Positionen sind 1, 2 und 5. Die Ausgänge stimmen bei $i=-2,1$ mit denen bei $i+3$ überein. Bei $i=-1,0$ sind sie verschieden. Die nächsten Unterschiede liegen bei $i=-3,2$. Insbesondere zählt der Rückwärtsindex $j=2$ den **Eingang** bei $i=-2$, also den Ausgang bei $-3$. Die Vorwärtstiefe ist $h=2$.

Die Summen $S_1=1,S_2=3,m_1=2,m_2=4$ geben auf dem Hinweg $1+4-1=3+2-1=4$ und zurück $3+1+4=8$. Die Bodenfunktionen aus P02 liefern bei $w=5,j=2$ tatsächlich $h=2,m_j=4$, denn $9<40/3<27$ und $16<21<32$. Hier werden nur Zahlen und Etiketten verglichen. Die Zustandsabstände aus P03 sind damit nicht geprüft.

**Symbolischer Existenzbeleg für die zusätzliche freie Belegung.** Wähle eine positive ganze Zahl $\delta$ mit $\delta\equiv11\bmod64$ und $\delta\equiv18\bmod27$. Da die Moduln teilerfremd sind, existieren beliebig große Lösungen. Es gilt $3\delta-1\equiv32\bmod64$ und $\delta\equiv2\cdot9\bmod27$, also $v_2(3\delta-1)=5$ und $v_3(\delta)=2$. Aus $\delta\equiv3\bmod4$ und $\delta\equiv0\bmod9$ folgt $\delta\equiv27\bmod36$. Wähle $N\equiv19\bmod36$ mit $N>2\delta$ und $M=2N+\delta$. Dann $N\equiv7\bmod12$, $M\equiv29\bmod36$ und $0<\delta<N/2$.

Setze beispielsweise
$$
(x_0,x_1,x_2,x_3,x_4,x_5,x_6)
=(N,N+8,N+4,M,N+10,N+6,N+2).
$$
Die Werte sind positiv, ungerade und streng wie vorgeschrieben geordnet, da $M>N+10$. Diese Belegung beweist genau die behauptete Teilverträglichkeit. Sie ist keine Bahn. Schon $x_1=N+8$ könnte nur bei $N=15$ gleich $(3N+1)/2$ sein, was die Klasse von $N$ ausschließt. Die frei gesetzten Etiketten sind deshalb keine nachgewiesenen Bewertungen. Insbesondere erzwingt $T_{\rm schw}$ die Gleichung des Hinwegs nicht.

## 3. Der genaue Zusatz, der die Gleichung erzeugt

Der Hinweg dauert drei ungerade Blöcke mit Exponenten $(1,2,1)$. Für diese drei **tatsächlichen affinen Beziehungen** gilt
$$
2x_1=3N+1,\quad4x_2=3x_1+1,\quad2M=3x_2+1.
$$
Damit
$$
x_1=(3N+1)/2,\qquad
x_2=(9N+5)/8,\qquad
\boxed{M=(27N+23)/16}.
$$
Insbesondere ist der konstante Term $3^2+3\cdot2+2^3=23$. Es wird keine Zwischenhalbierung ausgelassen. In der gewöhnlichen Darstellung sind die drei Blöcke $N\to2x_1\to x_1$, $x_1\to4x_2\to2x_2\to x_2$ und $x_2\to2M\to M$.

Für die reine Gleichung genügen rationale Werte und die drei Kanten. Für einen echten offenen ganzzahligen Hinweg muss $27N+23\equiv16\bmod32$ gelten, also $N\equiv27\bmod32$, da $27\cdot19\equiv1\bmod32$. Umgekehrt gewährleistet diese Klasse ungerade ganze Quotienten auf allen drei Stufen, wie Einsetzen von $N=27+32t$ zeigt. Die Endpunktgleichung allein setzt die tatsächlichen inneren Werte einer vorgelegten Liste nicht fest, solange die Kanten nicht verlangt werden.

Allgemein zwingend sind der erste Anstieg, ein Anstieg zum Maximum und ein Abstieg danach. Weder die Distanz drei noch der mittlere Exponent 2 als gemeinsamer Wegtyp wurde für alle Perioden nachgewiesen. Für einen beliebigen Weg der Länge $d$ steht an seiner Stelle $2^{S_d}M=3^dN+B_d$.

## 4. Sämtliche Kanten in beiden Richtungen

Die Spalte rechts gibt die inverse Relation für den jeweils festgelegten Exponenten. Die Tabellenzeilen sind Forderungen des affinen Modells, keine Folgerungen aus bloßen Rängen.

| $i$ | Vorwärts | Rückwärts |
|---|---|---|
| 0 | $2x_1=3N+1$ | $N=(2x_1-1)/3$ |
| 1 | $4x_2=3x_1+1$ | $x_1=(4x_2-1)/3$ |
| 2 | $2M=3x_2+1$ | $x_2=(2M-1)/3$ |
| 3 | $4x_4=3M+1$ | $M=(4x_4-1)/3$ |
| 4 | $4x_5=3x_4+1$ | $x_4=(4x_5-1)/3$ |
| 5 | $4x_6=3x_5+1$ | $x_5=(4x_6-1)/3$ |
| 6 | $4N=3x_6+1$ | $x_6=(4N-1)/3$ |

Auf der Rückstrecke gilt $4(y-1)=3(x-1)$ je Block. Daher $x_{3+l}=1+(3/4)^l(M-1)$ für $1\le l\le4$ mit $x_7=N$. Insbesondere
$$
256(N-1)=81(M-1),\qquad 256N=81M+175.
$$

## 5. Unabhängige Falsifikation ohne J06

Durch Einsetzen des Hinwegs in die letzte Gleichung folgt
$$
4096N=81(27N+23)+2800=2187N+4663,\qquad
1909N=4663.
$$
Die eindeutige Lösung ist $N=4663/1909$, strikt zwischen 2 und 3. **Kein ganzzahliger Schluss ist möglich.** Dieser Beweis verwendet weder $M>2N$ noch $N\ge7$ noch die Rangtrennungen. Er benutzt die vollständige spezielle Kantenfolge. Der Test $D\nmid B$ mit $D=1909,B=4663$ wäre dieselbe Rechnung und kein dritter unabhängiger Konflikt.

**Kontrolle der rationalen Lösung.** Die einzige affine Lösung ergibt in Zeitordnung
$$
(x_0,\ldots,x_6)=\frac1{1909}(4663,7949,6439,10613,8437,6805,5581).
$$
Für die Zähler $z_i$ liefert die linke Seite $3z_i+1909$ in Zeitordnung
$$
(15898,25756,21226,33748,27220,22324,18652)
=(2z_1,4z_2,2z_3,4z_4,4z_5,4z_6,4z_0).
$$
Das ist eine exakte Einsetzprobe nach Multiplikation der ursprünglichen Gleichungen mit dem gemeinsamen Nenner. Alle sieben Rückwärtsrelationen folgen durch Subtraktion und Division durch drei. Wegen der ungeraden Zähler und des ungeraden Nenners stimmen sogar die rationalen Zweierbewertungen. Die Zähler sind in der Reihenfolge $0,6,2,5,1,4,3$ streng aufsteigend. Alle Zustände sind größer als 1, und die Ränge stimmen. Kein Zustand ist ganzzahlig, denn ein ganzzahliger Zustand der rational geschlossenen Lösung ergäbe durch die exakten Bewertungen nur ganzzahlige Folgezustände, im Widerspruch zum Wert von $N$. Das Wort und die Rangordnung sind mithin affin konsistent. Die ganzzahlige Ausführung scheitert.

## 6. Erster Konflikt je nach Modell

* In der freien numerischen Belegung fehlen schon die lokalen Kanten. Für die gesamte Klasse $T_{\rm schw}$ ist die zusätzliche Forderung des Hinwegs unvereinbar mit $N\ge7$ und $M>2N$, denn $16M=27N+23<32N$.
* Bei einem echten hypothetischen Zyklus ist $M>2N$ durch den gesonderten Extremwertbeweis gesichert. Deshalb reicht bereits der bezeichnete Hinweg zum Ausschluss dieser Zyklusklasse.
* Lässt man die Extremalungleichung vollständig weg, scheitert der ganze T3-Umlauf unabhängig davon an $1909N=4663$. Für die rationale Lösung gilt $N<7$, weshalb die ganzzahlige Untergrenze nicht eingesetzt werden darf.

**Reichweite.** Der in Runde 11 ausdrücklich mit der Überschrift „Unvereinbar mit dem affinen Hinweg“ markierte Konflikt ist korrekt. Die verkürzte Lesart, die Gleichung gelte schon für die Rangdaten, wäre falsch. Für die exakte Quantorenform siehe [Logikbericht](LOGISCHE_REICHWEITE_COLLATZ_RUNDE_12.md).
