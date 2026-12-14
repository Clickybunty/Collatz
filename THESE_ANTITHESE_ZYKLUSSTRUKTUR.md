# Runde 7 – These und Antithese zur Zyklusstruktur

[Globale Abstandssätze](FORSCHUNG_GLOBALE_ZYKLUSDIFFERENZEN.md) · [Übergabe](UEBERGABE_AN_CHATGPT_GLOBALE_ZYKLUSSTRUKTUR.md)

## 1. Angriff A – Wiederholungen möglichst vermeiden

**These.** Das Halbierungsbudget lässt auch bei beliebig großen Längen primitive Wörter zu, deren längste doppelte Teilfolge nur logarithmisch lang ist. Ihre formale rationale Periode kann dabei ein beliebig großes Minimum haben.

**Antithese.** Vollständige Vermeidung ist unmöglich. Bereits die Gewichtsrechnung im Hauptbericht erzwingt Wiederholungen bei Länge $\lfloor\log_4 k\rfloor$. Ein abstraktes Wort mit vielen verschiedenen Mustern könnte außerdem an der strikten Minimumsbedingung scheitern.

**BEWIESEN – Gemeinsamer Konstruktionssatz.** Für jede ganze Schranke $J\ge1$ gibt es beliebig große $k$ und primitive Wörter mit folgenden Eigenschaften.

* Alle Exponenten gehören zu $\{1,2\}$. Es gilt $3^k<2^A<4^k$.
* Alle nichtleeren echten Präfixe erfüllen $3^i>2^{S_i}$. Die formale rationale Periode hat ihr striktes Minimum $N>J$ am Anfang. Echte ganzzahlige Abschnitte mit genau diesen Exponenten und allen inneren Zuständen über dem Start existieren.
* Kein zyklisches Teilwort der Länge $3L$ kommt doppelt vor, wobei $m=\lceil\log_2 k\rceil$ und $L=40m+4$.
* Die rationale Gesamtspanne übertrifft für große $k$ alle im Hauptbericht § 3 geforderten globalen Mindestbreiten für $q=1$. Dennoch erzwingt eine lokale Prüfung $q>1$.

Dies ist eine symbolische Familie. Die einzelnen Schritte werden durch allgemeine Ungleichungen kontrolliert. Es wird keine Kandidatenliste erzeugt.

### Wahl der Gesamtsumme

Wähle beliebig große $k>J$ und $A=\lceil k\log_2 3\rceil$ mit

$$
1+\frac1{6J}<R=\frac{2^A}{3^k}<1+\frac1{3J}.
$$

Zur Existenz genügt die Irrationalität von $\alpha=\log_2 3$, die aus eindeutiger Primfaktorzerlegung folgt. Die gewünschte Bedingung an $\lceil k\alpha\rceil-k\alpha$ ist ein nichtleeres offenes Teilintervall von $(0,1)$. Die Bruchteile von $k\alpha$ treffen jedes solche Intervall nach beliebig spätem Beginn. Denn zwei der $n+1$ Bruchteile zu $0,\ldots,n$ liegen im selben von $n$ gleich langen Teilintervallen. Die positive Indexdifferenz liefert einen Schritt $\pm\eta$ modulo 1 mit $0<\eta<1/n$. Von jedem Anfang aus haben die ersten $\lfloor1/\eta\rfloor+1$ Punkte in dieser Richtung Lücken höchstens $\eta$ auf dem Kreis. Das genügt für hinreichend großes $n$.

Bei einem Wort aus Einsen und Zweien ist die geforderte Zahl von Einsen $E=2k-A$. Für hinreichend großes $k$ gilt

$$
\frac25<E/k<\frac5{12},
$$

denn $19/12<\log_2 3<8/5$ folgt aus $2^{19}<3^{12}$ und $3^5<2^8$. Hier ist $E$ ausschließlich eine Anzahl von Exponenten 1.

### Aufbau und exaktes Budget

Setze $n=\lfloor k/L\rfloor$ und $p=\lfloor n/2\rfloor$. Das Wort besteht aus $n$ Abschnitten der Länge $L$ und einem Schlussstück aus $k-nL$ Zweien. Die Ziffern bezeichnen Halbierungsexponenten. Jeder Abschnitt lautet

$$
1112\ (12)^{8m}\ C_i\ (12)^{r_i-8m}\ (22)^{19m-r_i}.
$$

Dabei ist $C_i$ eine Folge von $m$ Paaren aus $12$ und $22$. Verwende die $m$ Binärstellen des Abschnittsindex $0\le i<n$, mit führenden Nullen, und ersetze 0 durch $12$, 1 durch $22$. Die Codes sind verschieden, da $n\le2^m$. Ihre Anzahl von Einsen sei $c_i$, also $0\le c_i\le m$. Die Abschnittslänge ist $4+2(19m+m)=L$ und die Einsenzahl $3+r_i+c_i$.

In den ersten $p$ Abschnitten gelte $r_i=19m$, in den übrigen $9m\le r_i\le15m$. Jeder ganzzahlige Gesamtwert der Einsenzahl zwischen den Extremen ist erreichbar, weil die freien $r_i$ je ein lückenloses ganzzahliges Intervall durchlaufen. Zur Kontrolle der Endpunkte verwende $p/n\to1/2$, $nL/k\to1$ und $m\to\infty$.

* Beim kleinsten Budget beträgt der obere Grenzwert des Einsenanteils höchstens $(20+10)/80=3/8$, selbst wenn alle $c_i=m$ gesetzt würden.
* Beim größten Budget beträgt der untere Grenzwert mindestens $(19+15)/80=17/40$, selbst wenn alle $c_i=0$ wären.

Da $3/8<2/5<5/12<17/40$, lässt sich die geforderte Zahl $E$ für alle hinreichend großen gewählten $k$ exakt einstellen. Die Grenzwerte folgen allein aus den ganzzahligen Rundungsfehlern von höchstens 1 und dem Reststück kürzer als $L$.

### Ausschluss langer Doppelungen

Das Muster $111$ tritt nur am Beginn eines Abschnitts auf. Jeder andere Teil besteht aus Paaren, die auf 2 enden, und auch der Übergang zum nächsten Abschnitt erzeugt kein zweites $111$. Der Abstand aufeinanderfolgender Anfänge ist kleiner als $2L$, auch über das Schlussstück hinweg. Jedes zyklische Fenster der Länge $3L$ enthält daher einen vollständig lesbaren Abschnitt ab dem ersten in ihm beginnenden $111$. Bei zwei gleichen Fenstern läge dieser Anfang am gleichen relativen Ort und der dortige Code wäre gleich. Der Code bestimmt den Abschnitt eindeutig und damit auch den Fensteranfang. Somit existiert kein doppeltes Fenster dieser Länge. Das Wort ist primitiv.

**Ergebnis.** Auf der Ebene formal zulässiger Wörter mit striktem rationalem Minimum ist die Größenordnung $\log k$ scharf. Zwei verschiedene Exponenten reichen für diese Vermeidung langer Wiederholungen. Ein einziger Typ ergäbe bei $k>1$ kein primitives Wort. Für vollständig verschiedene Fenster einer konkret vorgegebenen kurzen Länge bleiben die stärkeren Alphabetgrenzen aus § 2 des Hauptberichts maßgeblich.

## 2. Angriff B – Ist die erforderliche Spanne zu groß?

### Strenges Minimum und die Größe der beiden Teile

Nenne $3^i/2^{S_i}$ den homogenen Faktor eines Präfixes. Eine 1 trägt $3/2$, eine 2 trägt $3/4$ bei. Ein Paar $12$ hat Faktor $9/8$, ein Paar $22$ den Faktor $9/16$.

**Erster Teil.** Der Marker $1112$ hat Faktor $81/32>1$ und alle seine nichtleeren Präfixe wachsen gegenüber dem Anfang. Nach $(12)^{8m}$ ist selbst die ungünstigste Folge von $m$ Paaren $22$ unschädlich, denn $(9/8)^8(9/16)>1$. Jeder angefangene Code hat mindestens den Faktor $(9/16)^m$ relativ zum Codeanfang. Danach folgen nur weitere $12$. Jeder vollständige frühe Abschnitt hat insgesamt einen Faktor größer als $2^m$, da $(9/8)^{19}(9/16)>2$. Diese strikten Ungleichungen folgen bereits aus $(9/8)^6>2$.

**Zweiter Teil.** Betrachte rückwärts den Kehrwert des homogenen Faktors eines Suffixes. Der kleinste mögliche Wert an jeder festen Suffixposition entsteht durch Ersetzen aller Codepaare durch $12$ und Wahl von $r_i=15m$. Dadurch wird jede ersetzte Ziffer höchstens so groß wie zuvor. Der Vergleichsabschnitt ist $1112(12)^{16m}(22)^{4m}$. Sein voller Kehrwert ist

$$
\frac{2^{64m+5}}{3^{40m+4}}
=\frac{32}{81}\left(\frac{2^{64}}{3^{40}}\right)^m,
$$

der für hinreichend großes $m$ über $4/3$ liegt, da $2^8>3^5$. Jedes nichtleere Suffix dieses Abschnitts hat Kehrwert mindestens $4/3$. Im letzten Zweierlauf steigt der Kehrwert rückwärts mit jeder Ziffer. Beim Rückwärtslesen von $12$ steigt er zunächst um den Faktor $4/3$ und fällt nach dem vollständigen Paar auf das $8/9$-Fache seines Werts vor dem Paar. Das Minimum über diese Paargrenzen liegt daher nach allen Paaren. Der rückwärts gelesene Marker steigt erst und fällt dann auf das $32/81$-Fache. Es genügt folglich der Vergleich zwischen der letzten einzelnen 2 und dem vollen Abschnitt. Das Schlussstück aus Zweien schadet nicht.

Jeder nichtleere Suffix im zweiten Teil hat somit Kehrwert mindestens $4/3>R$. Der homogene Faktor des komplementären Präfixes ist dieser Kehrwert geteilt durch $R$ und deshalb größer als 1. Zusammen mit dem ersten Teil gilt $2^{S_i}<3^i$ für alle $0<i<k$.

### Vier Stufen der Realisierbarkeit

1. **Formales Wort.** Exponenten, Budget und Primitivität sind konstruiert.
2. **Rationale Schleife.** Der Anfang $N=B/D$ besitzt wegen der Präfixungleichungen das strikte globale Minimum. Alle Bewertungen stimmen nach der Rotationsformel. Aus $3^{k-1}\le B<k3^{k-1}$ folgt
   $$
   J<N,\qquad N<2Jk.
   $$
   Die erste Ungleichung benutzt $R-1<1/(3J)$, die zweite $R-1>1/(6J)$.
3. **Echter ganzzahliger Abschnitt.** Die Kongruenz $3^k n_0+B\equiv2^A\bmod 2^{A+1}$ liefert eine ungerade Startklasse. Für $Z_i=3^i n_0+B_i$ folgt aus $3Z_i=Z_{i+1}-2^{S_i}$ die Bewertung $v_2(Z_i)=S_i$ rückwärts vom Ende her. Damit realisieren beliebig große Starts dieses Wort unter der ursprünglichen Regel. Bei jedem solchen $n_0>N$ bleiben sämtliche inneren Werte größer als $n_0$, erst der Endwert ist wegen $2^A(x_k-n_0)=B-Dn_0<0$ kleiner. Eine solche Strecke ist dort beendet.
4. **Ganzzahlige Periode.** Sie verlangt $q=1$. Der lokale Angriff in § 3 widerlegt das für diese Familie.

### Warum die Tests an der Gesamtspanne versagen

Nach dem ersten Teil ist der Zustand größer als $2^{mp}N$. Also ist $M-N>(2^{mp}-1)N$. Wegen $mp/k\to1/80$ wächst diese Untergrenze mindestens exponentiell in $k$. Für die globalen Prüfungen darf man den notwendigen Wert $q=1$ testweise einsetzen, ohne Ganzzahligkeit zu unterstellen.

* Jeder wiederholte Abschnitt hat Länge unter $3L$ und Summe unter $6L$. Damit ist $2(c-1)\max(2^H,3^l)\le2k\,2^{6L}$.
* Bei jedem Paar gelten $e_{ij}\le6L+2$ und $u_{ij}<3L$, auch rückwärts, da jede gemeinsame Vergangenheit ein doppeltes vorwärts gelesenes Teilwort bildet. Somit ist $2^{e_{ij}}3^{u_{ij}}\le2^{6L+2}3^{3L}$.
* Für den Produkttest des Hauptberichts gilt $F_k\le k^K$ und $C_k\ge k^{-K}$. Also
  $$
  (L_k/C_k)^{1/K}\le k^2\,2^{6L+2}3^{3L}.
  $$

Alle drei rechten Seiten sind höchstens polynomial in $k$, weil $L=40\lceil\log_2 k\rceil+4$. Die tatsächlich verfügbare rationale Gesamtspanne übersteigt für große $k$ jede dieser Anforderungen. Das beweist keine Aussage darüber, ob die konkreten **einzelnen** Abstände oder ihr tatsächliches Produkt ganzzahlig sind. Die Abschätzung verwirft ausdrücklich nur den Schluss von der notwendigen Mindestbreite auf einen Widerspruch zur vollen Breite.

## 3. Angriff C – Lokaler Widerspruch in der wiederholungsarmen Konstruktion

**These.** Durch unterschiedliche Codes und eine sehr große Gesamtspanne könnten alle notwendigen Abstände passen.

**Antithese und Beweis.** Am Anfang steht $1112(12)^{8m}$. Aus den ersten vier Schritten folgt $x_4=(81N+65)/32$. Setze $r=8m$. Die Stellen 4 und 6 haben die folgenden $r-1$ Paare $12$ gemeinsam. Das erzwingt

$$
q|x_6-x_4|\ge2\cdot8^{r-1}.
$$

Die Verbindung selbst ist nur ein Paar $12$. Aus $x_6=(9x_4+5)/8$ ergibt sich

$$
x_6-x_4=\frac{x_4+5}{8}=\frac{81N+225}{256}.
$$

Mit $N<2Jk$ folgt

$$
\boxed{q>\frac{512\cdot8^{8m-1}}{162Jk+225}.}
$$

Da $2^m\ge k$, hat der Zähler mindestens die Größe $64k^{24}$. Wegen $k>J$ ist der Nenner kleiner als $162k^2+225$. Somit ist $q>1$ für hinreichend große $k$. Sogar der absolute Nenner wächst unbegrenzt. Der Widerspruch verwendet die am konkreten Ort verfügbare Breite. Er bleibt bestehen, obwohl alle untersuchten vollen Spannweitentests schweigen.

**WIDERLEGT.** Die ausreichende Größe der Gesamtspanne garantiert keine örtliche Passung. Umgekehrt ist es falsch, aus dem Budget allein eine Wiederholung von überlogarithmischer Länge zu folgern.

**OFFEN.** Andere Konstruktionen können gerade den gemeinsamen Anfang $(12)^{8m}$ vermeiden. Der Beweis macht ihn nicht für alle Wörter notwendig. Die Lücke ist ein allgemeiner Übergang von der Häufigkeit eines Musters zu hinreichend dicht beieinanderliegenden konkreten Zuständen. Eine lokal zu enge Auswahl würde genügen. Ein Beweis ihrer zwangsläufigen Existenz liegt nicht vor.
