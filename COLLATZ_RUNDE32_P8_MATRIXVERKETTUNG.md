# Runde 32 · Zwei Primfaktoren erzwingen gemeinsam einen Widerspruch

**Ergebnis.** Es gibt ein primitives Wort mit 200 ungeraden Schritten, rationalem Minimum über 5300 und bestandener M02-Packung, an dem die projizierte Dreieckskette für den ganzzahligen Anker 4991 zunächst 100 Belegungen besitzt. Die ggT-Prüfung zu 7 lässt acht, die zu 23 drei übrig. Gemeinsam bleibt keine. Dies ist ein strikter Gewinn gegenüber der bezeichneten lokalen Relaxation. **Kein neuer Ausschluss gegenüber allen Altverfahren.** Schon die exakte Anfangsfolge des Ankers weicht ab. Die Zählung betrifft weder volle Einzelmatrizen noch 100 mögliche Zyklen.

## Projektion auf Startteiler

Für $m\mid N$ setze $b_i=2^{-S_i}P_i\bmod m$. Dann
$$\gcd(|d_i^s|,m)=\gcd(|b_{i+s}-b_i|,m).$$
Denn $x_i\equiv b_i$. Gleichwertig ersetzt man die rechte Differenz durch $2^{S_i}P_j-2^{S_j}P_i$, $j=i+s$. Das ist die Basis von [chordTest](formal/lean/CollatzFormal/Recovery.lean). Für negative Differenzen darf man beide Enden vertauschen. Bei einem Umlauf über null werden die Zustände zuerst in den Periodenbereich zurückgeführt.

Die Prüfung benutzt nur die lägeweise Gleichheit der Bewertungen, keine gerichteten Reste modulo m. Sind zwei Enden bereits im selben Rest modulo $p^e$, muss $p^e\mid C n$. Für $p\ge5$ sind alle Laufkoeffizienten Einheiten. Folglich ist der Faktor n selbst teilbar. Bei verschiedenen Resten verlangt man die richtige kleinere Bewertung. Enthält ein Intervall für eine gerichtete Restklasse der Schrittweite h weniger als h Breite, ist der Wert eindeutig (uniqueLift). Bei reiner ggT-Vorgabe kann eine Vereinigung mehrerer Klassen übrigbleiben. Die Hülle aus [Runde 31](COLLATZ_RUNDE31_P2_EXTERNE_METHODEN.md) gibt bei festem N
$$l_i=N\max(1,T_i),\quad u_i=\min(N+W,N\rho T_i),\quad
\lceil l_j-u_i\rceil\le d_i^s\le\lfloor u_j-l_i\rfloor.$$
W ist nur die verfügbare Breite der rationalen Schließung. Der feste Anker wird nicht bereits mit deren exaktem Start gleichgesetzt. Sonst wäre der Vergleich eine vollständige Schließungsprüfung.

## Allgemeines lokales Lemma

Betrachte den Anfang $1^r\,2\,11\,2\,11\,c$ mit $r\ge3,c\ge2$ und $N+1=2^{r+1}n$, n ungerade. D03 bestimmt $u=d_{r-1}^1=2\cdot3^{r-1}n$. Die sieben ersten Differenzen ab r−1 seien
$$(u,d,4b,6b,f,4h,6h).$$
Die Zweiersehnen an den Stellen r−1,r und r+2,r+3 seien $(4a,6a)$ bzw. $(4g,6g)$. Die Tiefen am Ende der jeweiligen Läufe sind 2 gegen 1. Also sind a,b,g,h ungerade. Die zwei Dreieckspaare erzwingen
$$4b=u+2a,\qquad4h=6b+2g.$$
Insbesondere falls die nach Bewertungen, Intervallen und Primfaktoren übrigen Mengen für a,g für jedes Paar entweder $u+2a\not\equiv4\bmod8$ oder $6((u+2a)/4)+2g\not\equiv4\bmod8$ liefern, ist der Anker ausgeschlossen. Im zweiten Test wird nur bei ganzzahligem b fortgesetzt. Das ist eine hinreichende lokale Bedingung, unabhängig von einer Auswertung des vollständigen G03-Rests. Räumlich verbindet die zweite Verschiebung die drei Einsergruppen über zwei einzelne Abstiege. Die Defektgleichheit aus Lemma A überträgt damit zwei Festlegungen zwischen den vormals getrennten Komponenten. Weitere gemeinsame Breitenbedingungen können das Ergebnis nicht aufheben.

## Zertifikat

[Reproduktion mit Standardbibliothek](matrix32.py), Funktion example. Das Wort lautet

~~~text
11111121121162111311112141121211411132111121112413121121312113112111113211413111211412111231212211221211222111131113231112121231211131111133221211114111213211211131312111213131113211111411321112212213
~~~

$k=200,A=317$, Maximum bei 12, 199 Extremtreffer, 56 ungerade Minima, 76 T-Minima. Die 200 Rotationszähler sind verschieden. Der rationale Start liegt zwischen 5339 und 5340, W zwischen 167881 und 167882. Lokales Koeffizientenmaximum und M02-Bedarf sind je 39366. Die Anfangs-, End-, HH- und Breitenfilter in anchors lassen 1919, 2687, 4223 und 4991 zu. Diese Auswahl ist bewusst eine notwendige Teilprüfung.

Für $N=4991=7\cdot23\cdot31$ gilt r=6, n=39 und u=18954. An den Stellen 5,7,8,10 ergeben sich modulo 161 die Präfixreste 72,142,133,110. Die erste Zweiersehne ist daher durch 7 teilbar, die zweite durch 23. Beide haben Rest 2 modulo 3 wegen Eingängen der Tiefen 1 und 2. Die exakten Hüllen ergeben

| Sehne | Intervall | zwingende Teilbarkeit | nach Rest 2 modulo 3 und Bewertung 2 |
|---|---|---|---|
| $4a$ | [4541,4959] | 7 | 4676 oder 4844 |
| $4g$ | [7662,8369] | 23 | 7820 |

Mit 4844 würde $4b=21376$ durch 8 teilbar. Bei 4676 bleibt $4b=21292$, also $6b=31938$. Dann ist $4h=31938+3910=35848$ durch 8 teilbar. Widerspruch. Schon zwei Nullreste reichen aus. Das Argument benötigt keinen dritten Faktor 31.

**NUMERISCH BESTÄTIGT.** Im endlichen Vergleich werden alle sieben ersten Differenzen und sechs benachbarten Zweiersehnen mit genau denselben Intervallen, Endbewertungen, Dreierresten und den vier genannten Lauftransporten geprüft. Die Ankerdifferenz u bleibt fest. Jede Wahl von $4b,4h$ bestimmt d und f eindeutig durch die beiden Paare. Das Programm zählt genau diese lokalen Lösungen. Es fordert keine weiteren externen Sehnen oder vollständigen Bahnnullsummen.

| m für den ggT-Test | 1 | 7 | 23 | 31 | 161 | 217 | 713 | 4991 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Lösungen |100|8|3|89|0|7|3|0|

Die übrigen Anker behalten beim vollen ggT-Test 15,27,60 lokale Lösungen. Im Vergleich mit dem Gesamtbestand bestehen min900, die offenen Anstiegshöhen, D06, K03, cycleThree, segmentWidth in der Kontextfassung, M02 und die lokale Laufbreite. Wegen der Primzahl 317 kann eine einheitliche Budgettour mit Budget kleiner 317 nicht alle 317 nötigen Schnitte unter 200 Stellen finden. Bei größerem oder gleichem Budget enthält jeder Block eine volle Rotation. Damit kein cycleBlocks-Verbot. Die konkrete Anfangsfolge scheitert jedoch bei nullbasierten Indizes 6,8,7,6 für die vier Anker (Katalog 03). Insbesondere ist $x_6=56861$ beim letzten Anker und $3x_6+1=170584$ hat Bewertung 3 statt 2. Auch G03 scheitert separat. Weitere Einzelverbote müssen für einen Erfolg alle bestanden sein, diese Behauptung wird hier ausdrücklich verworfen.

**Reichweite.** Ein voller Test mit beliebig langen exakten Anfangspräfixen und allen endlichen Startmöglichkeiten entscheidet bereits jedes feste Wort. Der Wert kurzer lokaler Zertifikate liegt in ihrem Einsatz für ganze Ankerklassen. Eine unbeschränkte Familie mit Gewinn gegenüber dem gesamten früheren Testbestand ist **OFFEN**.

## Rückkopplung · Ein Resttest je Komponente

**MATHEMATISCH BEWIESEN.** Man kann die grobe ggT-Stufe durch gerichtete Reste an ausgewählten Stellen verstärken. Für eine ganzzahlige Potentialbelegung $x_i=N+z_i$ bezeichne $E_i=2^{a_i}x_{i+1}-3x_i-1$ den zunächst unbekannten Schrittfehler. Auf jeder Komponente des Gleichheitsgraphen aus Runde 31 ist E konstant. Dies folgt durch Subtraktion der beiden Defekte auf einer Kante und die Transportgleichung. Insbesondere genügt ein einziger Nullnachweis je Komponente.

Setze $c=2^{a_i}$, $T=NT_i$, $U=NT_{i+1}$, am letzten Schritt mit $T_k=1/\rho$ und $x_k=N$. Es gilt $cU=3T$. Fordere $T\le x_i\le\rho T$, $U\le x_{i+1}\le\rho U$. Dann ist
$$|E_i|\le c(\rho-1)U+1.$$
Bei ungeradem Nachfolger und exakter lokaler Bewertung von $3x_i+1$ ist $2c\mid E_i$. Die Eingangsrestklasse $x_{i+1}\equiv(-1)^{a_i}\pmod3$ liefert $3\mid E_i$. Für $m\mid N$ teilerfremd zu 6 reichen an einer inneren Stelle die beiden gerichteten Präfixreste modulo m für $m\mid E_i$. Es folgt die hinreichende Festlegung
$$ (\rho-1)U+1/c<6m\quad\Longrightarrow\quad E_i=0.$$
Die strikte Grenze ist wichtig. Die [Lean-Sätze](formal/lean/CollatzFormal/Recovery.lean) defectPin und transfer prüfen den Intervallschluss mit expliziter Gitterhypothese und die Weitergabe. Die ggT-Daten allein würden die gerichtete Hypothese nicht rechtfertigen. Ebenso ersetzt eine genaue Bewertung der Differenz nicht die verlangte Bewertung des Zustands.

Am letzten Schritt würde ein aus dem Präfix hergeleiteter Modultest $m\mid P_k$ verlangen. Darum wird dieser Schritt bei der Auswahl der Festlegungsstellen vollständig ausgelassen. Er darf durch Transport von einer anderen Stelle derselben Komponente festgelegt werden. Die folgende Tabelle zählt Komponenten mit mindestens einer geeigneten inneren Stelle am obigen Anker, unter Annahme der genannten lokalen Bedingungen. Die Komponenten wurden sowohl durch Vereinigung als auch durch die Lückenformel bestimmt.

| Verschiebungen 1 bis r | Komponenten | m=7 | m=23 | m=31 | m=161 |
|---:|---:|---:|---:|---:|---:|
|1|124|38|112|117|123|
|2|74|35|68|70|73|
|6|33|26|32|32|32|
|10|15|12|14|14|14|
|20|8|7|8|8|8|
|50|5|5|5|5|5|

**BEDINGT BEWIESEN.** Bei r=20 reichen somit acht geeignete lokale Festlegungen mit m=23, bei r=50 fünf mit m=7, jeweils zusammen mit dem vorausgesetzten Sehnensystem und den Höhen. Es ist keine Existenz einer solchen Belegung unterstellt. Bei vollständiger Abdeckung erzwingt sie die ganze affine Rekursion und damit G02. Umgekehrt erfüllt jede echte Rückkehr die notwendigen Tests. Die vollständige Rekonstruktion ist also ein Äquivalenzresultat für diesen Parameterbereich. Der unabhängige Nutzen liegt in partiellen Festlegungen und in der Frage, ob sie eine Teilmatrix vor vollständiger Rekonstruktion widersprüchlich machen. Die Zahlen in dieser Tabelle zählen keine ausgeschlossenen Wörter.

## Rückkopplung · Die letzte Komponente absichtlich offenlassen

**MATHEMATISCH BEWIESEN.** Sei F die Menge noch nicht festgelegter Komponenten und $w_i=3^{k-1-i}2^{S_i}$. Aus der Rekursion mit Fehlern und $x_k=x_0=N$ folgt
$$GN=P_k+\sum_{C\in F}W_C E_C,\qquad W_C=\sum_{i\in C}w_i.$$
Induktion multipliziert jeden älteren Beitrag mit 3 und fügt $2^{S_i}(1+E_i)$ hinzu. Bei nur einer offenen Tiefe b prüft partialPath genau diese Rekursion. Ist $d_C\mid E_C$, so muss $\gcd_{C\in F}(d_C W_C)$ die Differenz $GN-P_k$ teilen. Für leeres F ist die Gleichung G02. Für nichtleeres F entsteht nur eine Projektion. Das Modul darf man durch einen kleineren Teiler ersetzen. Zweier- und Dreieranteile können bloß Anfangs- und Endklassen wiederholen.

**Negative Kontrolle.** Bei N=4991, m=7 und Radien 2,6,10,20 bleiben 39,7,3,1 Komponenten offen. Der ggT der mit $6\cdot2^{a_i}$ gewichteten Spalten hat jeweils keinen teilerfremden Anteil zu 6 größer als 1. Diese konkrete Auswahl bringt keinen neuen gemischten Rest.

**Gezielte Auswahl mit Beweis.** Setze jetzt $1\le N\le9266$ (HH-Obergrenze abgerundet), Radius 20. Lasse die gesamte Tiefe 2 frei. Für jede der anderen sieben Komponenten genügt ein innerer Schritt mit $E_i\equiv0\bmod23$ zusätzlich zur lokalen Zweier- und Dreierbedingung. Hier wird ausdrücklich **nicht** $23\mid N$ vorausgesetzt. Für gerichtete Reste ist bei beliebigem N der Term $3^iN$ mitzuführen. Alternativ prüft man direkt die lokale Kongruenz. Die Hüllenrechnung bei N=9266 garantiert die strikte Grenze auch für alle kleineren N. Als Prüfstellen reichen die nullbasierten Indizes 0, 12, 17, 24, 74, 148, 185. Damit bleiben genau die 45 Zweierpositionen in einer Komponente mit einem einzigen unbekannten Fehler e.

Es geht sogar ohne gerichtete Startreste. An einer geeigneten Stelle genügt die korrekte lokale Vier-Schritt-Vergangenheit von $x_{i+1}$ modulo 81 und die zugehörige Drei-Schritt-Vergangenheit von $x_i$ modulo 27. Denn durch Rückwärtsauflösung wird jeder Zustand modulo $3^\ell$ aus den letzten $\ell$ Tiefen bestimmt. Bei überlappendem Kontext ist $3^4\mid E_i$. Mit $2c\mid E_i$ ergibt das $162c\mid E_i$, stärker als die hier benötigte Hüllenschwelle $138c$. Diese Alternative nutzt dieselben gewählten Stellen und den Betragsschluss mit Gitterweite 162c, keine Teilbarkeit durch 23.

Für $W_2=\sum_{a_i=2}w_i$ liefern die beiden getrennten Berechnungen in partial_balance modulo 242789
$$W_2\equiv0,\qquad G\equiv9739,\qquad P_k\equiv226755.$$
Also $N\equiv223093$, denn 154663 ist das Inverse von 9739. Kein positiver zugelassener Start bleibt. Der unbekannte Fehler e wurde nie null gesetzt. [partial200](formal/lean/CollatzFormal/Recovery.lean) prüft den Restwiderspruch. Das Modul wurde als kleiner Teiler des nach Entfernung der Zweier- und Dreierpotenzen verbleibenden Spaltengewichts gesucht. Seine Primalität ist unerheblich.

**Grenze des Fortschritts.** Das Zertifikat gilt für das ganze Wort und sogar für die beschriebene fehlerbehaftete Relaxation. Bei echten Zyklen ist die Endkongruenz auch direkt eine notwendige Folge von G02. Es wurde somit eine größere Klasse möglicher Matrixbelegungen verworfen, kein zuvor unerkanntes echtes Zykluswort. Die offene Frage ist die uniforme Existenz großer, nutzbarer gemeinsamer Teiler bei wenigen übrig gebliebenen Komponenten.
