# Runde 21 · Quellen- und Anwendungsprüfung der Rhin-Abschätzung

**Status der Endlichkeitsaussage aus Runde 20: BEDINGT BEWIESEN.** Die Folgerung hängt von der angegebenen externen Abschätzung ab. Die Normierung wurde erneut geprüft. Die ursprüngliche Herleitung konnte nicht vollständig eingesehen werden.

## Quellen

- [G. Rhin, Approximants de Padé et mesures effectives d’irrationalité, S. 155–164, Séminaire de Théorie des Nombres, Paris 1985–86, Progress in Mathematics 71](https://link.springer.com/chapter/10.1007/978-1-4757-4267-1_11). Verlagsseite und Zusammenfassung waren zugänglich. Der vollständige Kapiteltext erfordert Zugang. Weder der Wortlaut von Ungleichung (8) noch alle numerischen Hilfsrechnungen sind hier direkt am Original bestätigt.
- [M. Waldschmidt, Linear Independence of Logarithms of Algebraic Numbers, PDF-Seite 106](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/LIL.pdf#page=106) gibt ausdrücklich die beiden Exponenten und den Bereich der Koeffizientenhöhe an.
- [J. Siefken, Proposition 31, PDF-Seite 27](https://www.math.toronto.edu/siefkenj/homepage/papers/kc-minimality.pdf#page=27) gibt dieselbe Fassung an. Zwei Wiedergaben sind keine unabhängigen Beweise des Originals.

Für ganze $b_0,b_1,b_2$ und $H=\max(|b_1|,|b_2|)\ge2$ ist die in den Sekundärquellen wiedergegebene Fassung
$$
|b_0+b_1\ln2+b_2\ln3|\ge H^{-13.3}.
$$
Für hinreichend großes H wird 13.3 durch 7.616 ersetzt. Die Logarithmen sind natürlich. H enthält keine Potenz $2^A$, und das Ergebnis ist eine Schranke für eine Linearform. Bei Division durch einen Approximationsnenner kommt eine weitere Potenz hinzu. Ein expliziter Beginn der asymptotischen Fassung wird nicht angenommen.

## Einsetzen und Gegenprüfung

Für eine zusätzliche Periode gilt mit $k>1$ und $A=S_k$
$$
0<\Lambda=A\ln2-k\ln3=\sum_{i<k}\ln(1+1/(3x_i))<k/(3N),\qquad k<A<2k .
$$
Das folgt direkt aus der Zyklusbilanz. Somit $(b_0,b_1,b_2)=(0,A,-k)$ und $H=A\ge2$. Es gilt $E=\Lambda/\ln2>\Lambda$ für `excess` des Projekts. Daher gilt allgemein unter der ersten Fassung $N<k(2k)^{13.3}/3$. Unter der asymptotischen Fassung ist schließlich
$$
(2k)^8\Lambda>(2k)^{8-7.616}>1 .
$$
Auch jeder feste positive Vorfaktor genügt schließlich. Die Differenz 0.384 wird nur bei wachsendem k benutzt. Für die innere Einzelschranke aus Runde 20 braucht man die allgemeine Fassung mit ihrem konkreten Faktor, da dort $(2k)^{14}E<1$ eingesetzt wurde.

**FORMAL VERIFIZIERT mit sichtbarer Hypothese.** [`Cycle.narrowBarrier`](formal/lean/CollatzFormal/OrbitDrift.lean) setzt die Ungleichung $(2k)^8\Lambda\ge1$ explizit voraus. Mit $4M<9N+5$ und den globalen Extremstellen liefert der Satz
$$
N<C_{4096}\quad\text{oder}\quad\ln N<36000 .
$$
Dabei ist $C_j=$ `cut j` aus der [Herleitung von Runde 20](COLLATZ_BEKANNTE_THEOREME_RUNDE_20.md). Die formale Rechnung benutzt `narrowResonance`, $E>0$ und $\ln2\le1$. Kein Rhin-Axiom wurde eingeführt.

## Warum daraus Endlichkeit folgt

Angenommen, es gäbe unendlich viele verschiedene primitive enge Perioden bis auf Rotation. Ihre Minima sind verschieden, da jeder Start seine Zukunft eindeutig festlegt. Für jedes feste k gibt es nur endlich viele positive Wörter mit $A<2k$, und je Wort höchstens einen Fixpunkt, da $D>0$. Also kann man eine Folge mit gleichzeitig $k,N\to\infty$ auswählen. Dieser Schritt benötigt die allgemeine Fassung mit Exponent 13.3 gar nicht. Auf der Folge gilt schließlich die untere Schranke mit 7.616 und damit die Hypothese von `narrowBarrier`. Dessen rechte Seite scheitert schließlich in beiden Alternativen. Widerspruch.

Das schließt eine unendliche Familie im engen Gebiet unter dem externen Satz aus. Es bleibt eine möglicherweise nichtleere endliche Menge und das gesamte äußere Gebiet. Eine effektive Zahl zu prüfender Ausnahmen wird aus der asymptotischen Angabe nicht gewonnen. Die Behauptung über alle positiven Bahnen und die Verteilungssätze dieser Runde verwenden Rhin nicht.
