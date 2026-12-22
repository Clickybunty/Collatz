# G · Welche Treppen lassen sich wirklich belegen?

**Unabhängig hergeleitet.** Für $x>0$ sei $f(x)=\ln(1+1/(3x))$. Es gilt
$$f'(x)=-1/[x(3x+1)],\quad f''(x)=(6x+1)/[x^2(3x+1)^2]>0.$$
Die angegebene Stammfunktion $F(x)=(x+1/3)\ln(3x+1)-x\ln(3x)$ stimmt. Beim Ableiten heben sich die konstanten Beiträge +1 und −1 auf. Für $h>0$ ist $f(x+h)-f(x)=\ln(1-h/((x+h)(3x+1)))<0$. Die zweite Vorwärtsdifferenz ist positiv, da sie das Doppelintegral von $f''(x+r+s)$ über das Quadrat der Seitenlänge h ist.

Sortiere k verschiedene ungerade Quellen mit Minimum N. Der Rang j ab null ist mindestens N+2j. Jede rechte Rechtecksumme unterschätzt das Integral der fallenden Funktion. Mit $b=N+2(k-1)$ gilt daher
$$\sum f(x_i)\le\sum_{j<k}f(N+2j)\le f(N)+[F(b)-F(N)]/2.$$
Die zweite Schranke ist strikt bei k>1. Die exakte Rangsumme ist stärker. Bei Dreierfreiheit benutze die ersten k ungeraden Nichtvielfachen von drei ab N, also wechselnde Schritte zwei und vier. Eine pauschale Schrittweite drei wäre falsch.

## G1–G3 · Reale Treppe und unabhängige Hüllen

Setze $w(t)=1/[t(3t+1)]$ und $C(t)=\sum_i1_{x_i\le t}$. Aus $f(x)=\int_x^\infty w(t)dt$ folgt per endlicher Summation
$$\boxed{\sum_i f(x_i)=\int_N^\infty C(t)w(t)\,dt.}$$
Der Sprung bei N ist enthalten. Bei Abbruch am Maximum M muss $kf(M)$ ergänzt werden. Äquivalent ist das Stieltjes-Integral gegen das Zählmaß ab dem linken Grenzwert $C(N^-)=0$. Erst bei Rückkehr ist das Ergebnis K.

Für $t\ge N$ gelten folgende Schranken gleichzeitig.

* $1\le C(t)\le\min(k,D(t))$, wobei $D(t)$ die Zahl der ganzen Werte in $[N,t]$ mit Rest 1 oder 5 modulo sechs ist. Explizit summiere für r=1,5 die Differenzen $\lfloor(t-r)/6\rfloor-\lfloor(N-1-r)/6\rfloor$. Für $t\ge M$ gilt C=k. Eine gesicherte obere Höhe B ergibt $C(t)\ge k-\#((t,B]\cap\{1,5\bmod6\})$ bei $t\le B$. Etwa $B+1=(3/2)^{k-1}(N+1)$ aus dem Wachstum ab N.
* Jede fest reservierte Position unter t erhöht die Untergrenze der Anzahl. Jede über t verkleinert die Obergrenze. Bei H hohen Stellen ist $C(t)\le k-H$ für $t<2N$ und $C(2N)=k-H$. Mit dem R47-Niedrigband ist $C(21N/20)=v-r$. Die Grenzen $46k\le665v\le47k$ liefern nur zusammen mit Informationen über r eine entsprechende untere Schranke für echte Treffer. Aus $665r\ge\sum d_s$ folgt eine obere. Die Positivität der Defizite ist keine Voraussetzung.
* Für disjunkte Wortgruppen mit m Mitgliedern im Gitter $a+D\mathbb Z$ darf jede höchstens das Minimum von m und der Gitterzahl in $[N,t]$ beitragen. Verwende etwa $D=2^{S_f+1}3^p$ für gemeinsame Vergangenheits- und Zukunftsmasken. Wo bloß Abstand D bekannt ist, genügen $1+\lfloor(t-N)/D\rfloor$. Bei Überschneidungen sind gemeinsame Listen und Injektivität nötig.
* R49 gibt bei N≥4000000 für j+1 reduzierte Werte in einem zyklischen 665er-Fenster mit extremem Verhältnis R die Schranke $2^{j/665}\le(10001/10000)R$. Für $N\le t<2N$ folgt mit $q=665,\ w_0=10001/10000$
$$C(t)\le\left\lfloor(k/q)\min(q,1+\lfloor q\log_2(w_0t/N)\rfloor)\right\rfloor.$$
Denn die gezählten tatsächlichen Werte sind reduziert und jedes Zeitglied erscheint q-mal. Für $t\in[2^hN,2^{h+1}N)$ gilt dieselbe Obergrenze für den Zuwachs $C(t)-C((2^hN)^-)$ mit $t/2^h$ statt t. Strenger ist es, alle Schalen, deren reduzierte Werte im selben Intervall liegen, **gemeinsam** zu deckeln. Die Rangungleichung benutzt nur das Verhältnis. Potenzvergleiche erlauben exakte Rundung. Das Raster darf nicht unbesehen auf die kleinen Kontrollfälle übertragen werden.

## G4–G8 · Was die Integration entscheidet

[Das Beispiel mit 17 Quellen](COLLATZ_RUNDE51_MATHEMATISCHE_ANLAGE.md) erreicht K exakt als ganzzahlige Treppe trotz fehlender Geschlossenheit. Eine tatsächlich periodisch belegbare Zusatztreppe ist weiterhin unbekannt. Für jede unabhängig gültige obere Hülle B gilt $\int Bw<K$ als Ausschluss. Bei einer gesicherten Lücke $B-C\ge d$ auf $[a,b)$ fehlen mindestens $d(f(a)-f(b))$. Die Beiträge addieren sich über disjunkte Intervalle. An einem überlappenden Stück darf man mehrere Nachweise desselben fehlenden Platzes nur einmal buchen.

Für $m$ gleiche Teilintervalle der Breite h und Endpunkt $b=N+mh$ beträgt der Fehler der rechten Summe auf jedem $[a,a+h]$ exakt $\int_a^{a+h}(s-a)w(s)ds$, also zwischen $h^2w(a+h)/2$ und $h^2w(a)/2$. Diese Fehler haben gleiche Richtung. Die Trapezsumme überschätzt das Integral um $\tfrac12\int_a^{a+h}(s-a)(a+h-s)f''(s)ds$ je Teilintervall. Mit $f''$ fallend liegt dies zwischen $h^3f''(a+h)/12$ und $h^3f''(a)/12$. Die Monotonie folgt aus $f''=1/x^2-1/(x+1/3)^2$. Das ergibt kontrollierte Korrekturen auch bei variablen Maschen. Euler–Maclaurin ist für lange reguläre Listen sinnvoll mit zertifiziertem Rest. Für endliche Sprünge ist die exakte partielle Summation vorzuziehen.

Der Rechteckfehler verbessert eine grobe Integralobergrenze zurück zur diskreten Rangsumme. Er erzeugt keine positive Differenz gegenüber K aus eigener Kraft. Ein Loch in einer Gitterliste kostet nur dann sicher etwas, wenn ein Ersatzwert nicht denselben oder höheren Beitrag an anderer Stelle zurückgewinnen kann.

## G9–G11 · Gemeinsame Extremalverteilung

**Eigener Schwerpunkt.** Bei endlichen zulässigen Listen je Position sei $r(t)$ die maximale Zahl verschiedener Werte bis t, die auf verschiedene kompatible Positionen verteilt werden können. Im reinen Listenmodell ohne weitere Kopplung gilt bei voller Belegbarkeit
$$\max_{\rm Belegung}\sum f(x_i)=\int_N^\infty r(t)w(t)dt.$$
Beweis. Durchlaufe alle Werte in aufsteigender Reihenfolge. Nimm einen Wert hinzu, wenn die ausgewählten Werte weiterhin injektiv auf Positionen verteilt werden können. Erlaubt ist Umverteilung über alternierende Pfade. Jede Präfixauswahl ist maximal. Wäre eine größere Auswahl möglich, gäbe es im Vergleich beider Matchings einen augmentierenden Pfad von einem noch nicht ausgewählten Wert zu einer freien Position. Ein zuvor abgewiesener Wert kann beim Hinzufügen weiterer Verpflichtungen nicht zulässig werden. Folglich ist die Auswahl in jedem Präfix sogar größtmöglich. Sie erreicht am Ende k und trifft alle Ränge gleichzeitig. Das ist der klassische Satz über Transversalmatroide, siehe [Nottingham, Satz 3.9](https://www.maths.nottingham.ac.uk/plp/pmadw/PG/matroid.ch3.pdf#page=7). Der Zusatznutzen liegt im Vergleich zur bloßen Summe individueller Ranggrenzen.

Beispiel mit Listen {7,11}, {7,11}, {7,11,17}. Getrennt scheint dreimal 7 möglich. Das gemeinsame Maximum ist genau $f(7)+f(11)+f(17)$. Bei weiteren Pfadbedingungen kann die simultane Schärfe scheitern. Erlaubt seien nur die Zweiermengen {7,23} und {11,13}. Die punktweise größte Treppe gehört zu {7,13}, einer unzulässigen Mischung. Daher muss ein zusätzlicher Gewinn gegenüber der exakten Listenlösung aus gekoppelten Restriktionen kommen.

Aus derselben Treppe folgen $\sum u_i=\int C(t)t^{-2}dt$ und $\sum u_i^2=2\int C(t)t^{-3}dt$ mit denselben Grenzen. Somit ist V zweites Moment minus Quadrat des ersten geteilt durch k. Das Maximum der f-Summe und die Jensen-Schranke sind alternative Obergrenzen. Nur die in der [Streuungsprüfung](COLLATZ_RUNDE51_STREUUNG_VORPRUEFUNG.md) begründete gemeinsame Budgetrechnung ist additiv zulässig.

## G12–G15 · Funktionales Zertifikat

Eine injektive Fluchtbahn besitzt eine lokal endliche Besuchstreppe. Für unendliche Summen gilt die Integralformel durch monotone Konvergenz, auch bei unendlichem Wert. Unter der [W23-Hülle aus R50](https://github.com/Clickybunty/Collatz/blob/12f21f90cc069221c01b687344c747db24db4d26/COLLATZ_RUNDE50_UNBESCHRAENKTE_BAHNEN.md) mit Exponent $\theta<1$ ist der Integralrest ab T von Ordnung höchstens $T^{\theta-1}/(1+\ln T)^{3/2}$. Das kontrolliert Besuche oberhalb einer Höhe, keine feste Wartezeit bis zur letzten Rückkehr unter diese Höhe.

Für jede lockernde gemeinsame Menge $\mathcal P$ aus Pfadlisten, Schalen, Phasen, Kapazitätsgrenzen und zeitrichtigen Masken, ohne Zielgleichheit, teste
$$\sup_{P\in\mathcal P}\int_N^\infty C_P(t)w(t)dt<K.$$
Leere Menge oder Infimum über K genügen ebenfalls. Innere Lücken verlangen Verzweigung oder exakte Produkte. Bei endlichen Werten kann man Zuordnungsvariablen und Transport zwischen Nachbarlisten verwenden. Für lineare Nebenbedingungen $Az\le b,Ez=d,z\ge0$ und Beitragsvektor f genügt ein Zertifikat $\lambda\ge0,\ A^T\lambda+E^T\nu\ge f,\ b^T\lambda+d^T\nu<K$. Der Beweis ist Multiplikation und Summation. Für Logarithmen sichere rationale obere Hüllen und eine untere für K verwenden. Bei rationalen Gewichten kann man Nenner beseitigen und Produkte vergleichen. Ein zulässiger gebrochener Fluss belegt keinen ganzzahligen Zyklus.

Ich priorisiere die gemeinsame Treppe direkt hinter der Endpaarzerlegung. Die Variationsrechnung ohne ganzzahlige Sprünge würde die zentrale Information verlieren. Besonders lohnend erscheint der Vergleich der Treppen von Quellen und Bildern an wenigen erzwungenen Schwellen.
