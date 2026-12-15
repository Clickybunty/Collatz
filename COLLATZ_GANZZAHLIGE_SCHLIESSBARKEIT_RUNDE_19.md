# Runde 19 · Ein lokaler Test für einen globalen Nenner

## 1. Quantoren und Normalisierung

Sei w ein positives periodisch fortgesetztes Exponentenwort mit $k>1$, $S_j=\sum_{i<j}a_i$, $A=S_k$, $D=2^A-3^k>0$. Es bezeichne $B_i$ hier den **ganzen Rotationszähler** bei Stelle i, also
$$
B_i=\sum_{j=0}^{k-1}3^{k-1-j}2^{\sum_{b<j}a_{i+b}},\qquad B=B_0.
$$
Für primitive Wörter sind die rationalen Werte $x_i=B_i/D$ verschieden. Setze $g=\gcd(D,B)$, $q=D/g$, $z_i=B_i/g$. Wegen $2^{a_i}B_{i+1}=3B_i+D$ und $\gcd(D,6)=1$ sind g und q rotationsinvariant. Für die Formel aus Runde 18 muss $P=B_m$ am Maximum auf derselben Skala wie B stehen. Verwendet man stattdessen die gekürzten Zähler $z_i$, muss auch D durch q ersetzt werden.

Es gilt $\gcd(D,P-B,P-2B)=g$. Ein gemeinsamer Teiler teilt die Differenz B, und g teilt beide Zähler. Die strikte Ungleichung mit D ist also genau $q>1$. Die positive Größe von $P-2B$ bestimmt den ggT nicht.

## 2. Ein äquivalentes striktes Ungleichungskriterium

Definiere $b_i=\lfloor B_i/D\rfloor$, $r_i=B_i-Db_i$ und $f_i=3b_i+1-2^{a_i}b_{i+1}$. Die b sind abgerundete rationale Werte und müssen weder ungerade noch positiv sein. Es gilt
$$
2^{a_i}r_{i+1}-3r_i=D f_i.
$$
**FORMAL VERIFIZIERT** durch `Word.defect` und `Word.residueJump` ist für jedes solche Wort, sogar ohne Primitivität,
$$
q>1\iff\exists i<k:\ f_i>0
\iff\exists i<k:\ 2^{a_i}r_{i+1}\ge D+3r_i.
$$

**Beweis.** Bei $q=1$ verschwinden alle Reste und Fehler. Falls umgekehrt sämtliche $f_i\le0$ sind, erhält man durch Iteration $2^A b_0\ge3^k b_0+B$, also $Db_0\ge B$. Die Abrundung erzwingt Gleichheit. Für $q>1$ muss somit ein strikt positiver Fehler auftreten. Die Richtung der Ungleichung ist wesentlich. Ein bloßes Vorzeichenargument für die Summe ungewichteter Fehler wurde nicht verwendet.

**MATHEMATISCH BEWIESEN.** Multiplizieren der Fehler mit $W_i=3^{k-1-i}2^{S_i}$ und Teleskopieren gibt $\sum_i W_i f_i=B-Db_0=r_0$. Bei $q>1$ liegt diese Summe strikt zwischen 0 und D. Weil die $f_i$ negativ sein können, schließt eine große Einzelgewichtung kleine positive Summen nicht aus. An einem positiven Fehler gilt $r_{i+1}/D\ge2^{-a_i}$. Daher muss mindestens ein Nachfolger einen Bruchteil von mindestens $2^{-\max a_i}$ aufweisen. Bei binären Exponenten sind es mindestens $1/4$. Ist dagegen jeder Bruchteil kleiner, folgt bereits Ganzzahligkeit.

Für **alle** primitiven positiven Wörter mit $k>1$ und $D>0$ wäre also zu zeigen
$$
\max_{0\le i<k}(3b_i+1-2^{a_i}b_{i+1})>0. \tag{U}
$$
Durch G03 ist (U) mit diesem Allquantor notwendig und hinreichend für die Nichtexistenz zusätzlicher positiver Perioden. Die lokale Form erlaubt Abschätzungen an einzelnen Kanten. Für einen schon vorausgesetzten ganzzahligen Zyklus verschwinden aber alle Fehler. Eine Begründung von (U) muss die Existenz des Sprungs erzwingen, ohne $q>1$ einzusetzen.

## 3. Ausschluss durch ein benachbartes Wort

**BEDINGT BEWIESEN.** Übertrage eine Halbierung vom zweiten zum ersten von zwei benachbarten Exponenten, wobei der zweite vorher mindestens 2 ist. Rotiere beide Wörter so, dass diese beiden Stellen die letzten sind. Beide haben dasselbe D. Nur die letzte innere Präfixsumme wächst um eins, weshalb
$$
B'=B+2^{S_{k-1}} .
$$
Die zugehörigen gekürzten Nenner erfüllen
$$
 D\mid qq',\qquad q'<D\Longrightarrow q>1.
$$
Denn $D\mid qB$ und $D\mid q'B'$, also $D\mid qq'(B'-B)$. Die Zweierpotenz ist zu D teilerfremd. Genauer gilt sogar $\operatorname{kgV}(q,q')=D$, da der gemeinsame Multiplikator beider Zähler auch deren Differenz beseitigen muss und beide Nenner D teilen. Für jede Primzahlpotenz $p^e\Vert D$ muss daher mindestens einer der beiden Nenner den vollen Anteil tragen. Bei $q=1$ ist jeder solche Nachbar vollständig ungekürzt. Dies gilt auch bei umgekehrter Orientierung.

Für $k>1$ ist $D=1$ unmöglich. Sonst wäre $2^A=3^k+1$ mit $A\ge3$, während $3^k+1$ modulo 8 nur 2 oder 4 sein kann. Daher schließen nie beide Nachbarn ganzzahlig. Die Aussage beruht auf formalen Wortänderungen wie F07. Weder der Start noch die Extremstellen noch die Schließbarkeit des Nachbarn werden übertragen. In Lean sind die Zähleränderung unter den expliziten Präfixgleichungen, das Produktkriterium, der bedingte Ausschluss und $D>1$ verifiziert. Die kgV-Verschärfung ist hier mathematisch bewiesen.

## 4. Ein Test nach Primfaktoren

Für jedes $p^e\mid D$ ist $3$ invertierbar modulo $p^e$. Die Bedingung $p^e\mid B$ ist äquivalent zu
$$
\sum_{j<k}2^{S_j}3^{-j}\equiv0\pmod{p^e}.
$$
Die Gewichte sind Einheiten. Sie hängen von den Präfixen ab. Beispielsweise ist $5\mid D$ genau bei $A+k\equiv0\bmod4$, da $3^{-1}\equiv2\bmod5$. Zählt $n_r$ die Präfixe mit $S_j+j\equiv r\bmod4$, so muss $n_0-n_2+2(n_1-n_3)\equiv0\bmod5$ sein. Sonst $5\mid q$.

Bei binären Wörtern genügen dafür die Stellen mit Exponent 2. Für $v_j=2^{S_j+j}\bmod5$ ist $v_k=v_0$ und $v_{j+1}-v_j$ gleich $-2v_j$ bei 1 bzw. $2v_j$ bei 2. Also sind die beiden Teilsummen modulo 5 gleich und ihre Summe verschwindet genau dann, wenn die Teilsumme an den Abstiegen verschwindet. Dieser Ausschluss ist an $5\mid D$ gebunden. Auch ein verschwindender Rest modulo 5 gewährleistet keine Teilbarkeit durch D.

## 5. Methodischer Vergleich mit Robin

Robin bewies für die Teilersumme $\sigma$ und die Euler-Konstante $\gamma$ die Äquivalenz der Riemannschen Vermutung mit $\sigma(n)<e^\gamma n\ln\ln n$ für alle ganzen $n>5040$. Unter der Vermutung gilt die Schranke überall im angegebenen Bereich. Im Gegenfall gibt es sogar unendlich viele Überschreitungen. Die beiden Richtungen und die Rolle der endlichen Ausnahmen sind in [Robin 1984, S. 187–213, Scan](https://fr.scribd.com/document/812768752/Robin-1984-noBackground) und [Choie, Lichiardopol, Moree und Solé, S. 357–358](https://www.numdam.org/item/10.5802/jtnb.591.pdf#page=2) dokumentiert. Die genaue Schwelle und das strikte Zeichen gehören zur Aussage.

Übertragbar ist die logische Struktur. Bei (U) entscheidet eine strikte Ungleichung pro Objekt. Ein einziges zulässiges Wort mit Maximum null wäre ein Gegenbeispiel. Die Schwellen $k>1$ und $D>0$ sind durch das Periodenmodell begründet. Es gibt keinen analog gewählten numerischen Startwert. T03 und die neuen Restklassen sind dagegen nur notwendige Eigenschaften eines Zyklus. Sie liefern keine Umkehrung. Zwischen der Riemannschen Vermutung und der Collatz-Dynamik wird keine mathematische Abhängigkeit behauptet.

**OFFEN.** Weder ein teilerfremder Unterschied zu einem Nachbarwort noch ein positiver innerer Suffixabstand zeigt, welches Wort einen Rest behält. Es fehlt ein allgemeiner Beweis, dass jede noch mögliche Ordnung entweder einen Sprung aus (U) besitzt oder bereits durch einen unabhängigen Widerspruch ausscheidet.
