# Runde 15 · Gegenprüfung R06 bis R09

[Original bei 807920e](https://github.com/Clickybunty/Collatz/blob/807920e9d3f4a70df02aee0a823eb2e9d1f744cd/COLLATZ_SYNERGIEN_RUNDE_14.md) · [Definitionen der Runde 14](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_14.md)

**Ergebnis.** Alle vier Aussagen sind in ihren ursprünglichen Geltungsbereichen **BESTÄTIGT**. Die engere Beweiskette für R08 und die Trennung von R09 und den Einzelgittern stehen unten. Keine numerische Überprüfungsschranke geht ein.

## Gemeinsame Grundlage

Ein primitives Wort positiver ganzer Exponenten hat Länge $k>1$ und keine kürzere zyklische Periode. In R sei $D=2^A-3^k>0$. Iteration ab Stelle i ergibt $2^Ax_{i+k}=3^kx_i+B^{(i)}$ mit dem Zähler aus 00. Daher ist die einzige affine Schleife $x_i=B^{(i)}/D$. Die Zähler sind positiv und ungerade, denn nur der Summand mit Präfixsumme null ist ungerade. Durch Verschieben der Summe erhält man $2^{a_i}B^{(i+1)}=3B^{(i)}+D$. Wegen $\gcd(D,6)=1$ ist $g=\gcd(D,B^{(i)})$ unabhängig von i. Damit sind $q=D/g$ und $z_i=B^{(i)}/g$ ungerade, $\gcd(z_i,q)=1$ und $x_i=z_i/q$. In den Gleichungen nach Nennerbeseitigung ist der Zweierexponent eindeutig, da der Folgezähler ungerade ist. Gleiche rationale Zustände erzwängen dieselben Exponenten und dieselbe Zukunft, im Widerspruch zur Primitivität. Die Unterschiede der z sind daher gerade und ungleich null. In Z gilt zusätzlich $q=1$. Ein Zustand 1 hätte dann ausschließlich die Zukunft 1 und scheidet aus. Die benutzten Zähler sind keine Bahn eines abgewandelten Operators.

## R06 · BESTÄTIGT für R

**Original.** Für $X=M-N$, $\rho=A/k$, $F(\rho)=\rho^\rho/(\rho-1)^{\rho-1}$ und $\theta=\ln F/\ln3$ gilt
$$
 k\le F(\rho)^{1+\lfloor\log_3(qX/2)\rfloor},
 \qquad qX\ge(2/3)k^{1/\theta}.
$$

**Rekonstruktion.**

1. Nach der gemeinsamen Grundlage ist $qX\ge2$. Sei $l=1+\lfloor\log_3(qX/2)\rfloor$. Dann $2\cdot3^{l-1}\le qX<2\cdot3^l$. Gerade bei Gleichheit links ist das zusätzliche Eins in l wichtig.
2. Vergleiche die l Exponenten unmittelbar vor zwei verschiedenen Endstellen in gleicher zeitlicher Leserichtung. Stimmen sie überein, verschwindet beim Subtrahieren der gemeinsame affine Anteil. Mit H als Fenstersumme folgt $2^H(z_i-z_j)=3^l(z_{i-l}-z_{j-l})$. Die rechte Seite ist durch $2\cdot3^l$ teilbar. Am Ende bleiben der Faktor $3^l$ wegen Teilerfremdheit und die 2 wegen der Parität beider Endzähler. Dies widerspricht der strikten oberen Grenze von Schritt 1. Somit sind die k Fenster verschieden. Auch für $l>k$ bleibt die Verschiebung der Startindizes eine Bijektion.
3. Für $0<t<1$ ist das Gewicht eines Fensters mit Summe H gleich $(1-t)^lt^{H-l}$. Alle Gewichte sind positiv. Ihre Summe über verschiedene Wörter ist höchstens 1, weil die geometrische Reihe $\sum_{a\ge1}(1-t)t^{a-1}=1$ gilt. Alternativ beschränke jeden Buchstaben auf die tatsächliche endliche Maximalbewertung b. Die Gesamtsumme über dieses Alphabet ist $(1-t^b)^l<1$. Es ist keine einheitliche Grenze für b nötig.
4. Über alle k Fenster ist die Summe der H genau $lA$, da jede der l relativen Positionen einmal die gesamte Periode liest. AM–GM auf den k positiven Gewichten ergibt $k[(1-t)t^{\rho-1}]^l\le1$. Überlappungen verändern weder die Summe noch die Mittelung.
5. Positives D liefert $\rho>\log_2 3>1$. Die logarithmische Ableitung der Basis ist $(\rho-1)/t-1/(1-t)$, streng fallend mit Nullstelle $(\rho-1)/\rho$. Das Maximum der Basis ist $(\rho-1)^{\rho-1}/\rho^\rho=1/F$. Damit $F>1$, $\theta>0$ und $k^{1/\theta}\le3^l\le3qX/2$. Dies prüft auch den Vorfaktor.

**Falsifikationsversuche.** Gleiche Summen statt gleicher Wörter würden die Subtraktion nicht rechtfertigen. Im Beweis wird volle Gleichheit benutzt. Die 2 am Ende folgt nicht aus einer Kürzung durch $2^H$. Der Faktor q darf in R nicht entfernt werden. Verzicht auf Primitivität wäre unzulässig, denn Wiederholungen eines festen Wortes können k vergrößern, ohne die Zustandsmenge zu ändern. Keine Bedingung $N\ge7$ oder $\rho<2$ wird für R06 benötigt.

## R07 · BESTÄTIGT für die angegebenen Familien von Z

**Original.** Für $k\to\infty$ oder $N\to\infty$ gilt $X/k\to\infty$ und $\liminf\ln X/\ln k\ge1/\theta(\log_2 3)$. Bei festem $M/N\le L_0$ gilt zusätzlich $k/N\to0$, $2^A/3^k\to1$ und schließlich $A=\lceil k\log_2 3\rceil$.

**Rekonstruktion.** Beschränkte Minima lassen wegen der deterministischen Zukunft nur endlich viele primitive Periodenlängen zu. Bei beschränkter Länge ist $A<2k$ aus dem Produkt unten, also gibt es nur endlich viele Wörter und je Wort höchstens einen Fixpunkt. Dies auf jede beschränkte Teilfolge angewandt zeigt die Äquivalenz beider Divergenzen. Eine bloß unbeschränkte Folge von Längen genügt nur nach Teilfolgenwahl.

Setze $\alpha=\log_2 3$. Durch Multiplikation der Übergänge und Kürzen der zyklisch identischen Zustandsprodukte gilt
$$
 0<(A-k\alpha)\ln2=\sum_i\ln(1+1/(3x_i))< k/(3N).
$$
Auch $2^A=\prod_i(3+1/x_i)<4^k$. Somit $\rho\to\alpha$. Es gilt $(\ln F)'=\ln(\rho/(\rho-1))>0$. Wegen $3^5=243<256=2^8$ ist $\alpha<8/5$. Weiter gilt
$$
 F(8/5)^5=8^8/(5^5 3^3)<3^5,
 \qquad 8^8=16777216<20503125=5^5 3^8.
$$
Also ist $\theta_0=\theta(8/5)<1$ eine absolute positive Konstante. Schließlich gilt $\theta(\rho)<\theta_0$. R06 mit $q=1$ ergibt $X/k\ge(2/3)k^{1/\theta_0-1}\to\infty$. Logarithmieren der ursprünglichen Schranke und Stetigkeit ergeben den Limes inferior einschließlich des verschwindenden Terms $\ln(2/3)/\ln k$.

Nur unter der festen Höhengrenze folgt $k\le[3(L_0-1)N/2]^{\theta_0}$. Die Konstante hängt von $L_0$ ab, der Exponent nicht. Damit $k/N\to0$. Die positive Logarithmusdifferenz oben geht gegen null, also schließlich $0<A-k\alpha<1$. Das ganze A ist folglich die Aufrundung. Ohne feste Höhe gilt auf jeder Teilfolge mit $k/N\ge c>0$ schon $X/N=(X/k)(k/N)\to\infty$.

**Falsifikationsversuche.** Eine Grenze $L_0$ je einzelnem Zyklus wäre inhaltsleer. Aus $\rho\to\alpha$ allein folgt keine Aufrundung, weil der Fehler noch mit k multipliziert wird. In R kann q wachsen. Keine dieser fehlenden Hypothesen wurde in R07 stillschweigend ergänzt. Die Aussagen über H04, Q05 und Q06 im Original bleiben mit deren Geltungsbereichen bestehen.

## R08 · BESTÄTIGT für Z mit $4M<9N+5$

**Original.** Mit $L=(2M-1)/3$, $u=2A-3k$, $v=5k-3A$ gelten
$$
 N+384(v-1)\le(8L-5)/9,\qquad
 (32N-23)/27+1536(u-1)\le L.
$$

**Unabhängige Kontrolle der Reduktion aus Q08.**

1. Bei $x>1$ steigt nur Exponent 1. Am Minimum muss er auftreten, also $N\equiv3\bmod4$. Kein Bild ist durch 3 teilbar. Somit $N\ge7$. Jetzt ist $3M+1<(27N+19)/4<8N$, also gibt es nur 1 und 2. Zwei Anstiege ab $x\ge N$ erreichten mindestens $(9N+5)/4$. Alle Anstiege sind daher isoliert und jeder Anstiegsstart ist ein Tal.
2. Der Vorgänger eines Tals x ist $(4x-1)/3$, also $x\equiv1\bmod3$. Die ersten beiden Schritte ab x ergeben $(9x+5)/8$ ungerade, also $9x\equiv3\bmod16$, $x\equiv11\bmod16$. Zusammen $x\equiv43\bmod48$. Insbesondere $N\ge43$, weil N selbst Tal ist.
3. Es gilt $M-1<(9N+1)/4<(64/27)(N-1)$, denn $13N>283$. Drei Abstiege hintereinander ergäben $x'-1=(3/4)^3(x-1)<N-1$. Damit sind genau die Phasentypen mit einem oder zwei Abstiegen möglich. Dieser Weg ersetzt die frühere Berufung auf K02 für diese Anwendung. Er setzt die spätere Gitterpackung nicht voraus.
4. Zählt man die Phasen mit einem bzw. zwei Abstiegen als v bzw. u, so sind $k=2v+3u$, $A=3v+5u$. Auflösen liefert die Originalwerte. Beide sind positiv, da $3^2>2^3$ und $(3+1/7)^3<2^5$ zusammen mit der Produktformel $3/2<\rho<5/3$ geben. Die größten Anstiegsziele werden am größten Tal erreicht, daher ist L tatsächlich der größte Talstart. Die Folge der Täler ist eine einzige zyklische Liste verschiedener Zustände.
5. Für die Abbildung von Tal x zum nächsten Tal y gilt unmittelbar $8y=9x+5$ oder $32y=27x+23$. Also ist bei der ersten Art $x\le(8L-5)/9$, bei der zweiten $x\ge(32N-23)/27$. Die Umkehrformeln $(8y-5)/9$ und $(32y-23)/27$ gelten jeweils nur mit dem richtigen Phasentyp.

**Zweite Gitterherleitung über Einzelklassen.** Schreibe $x=43+48t$. Dann ist bei der ersten Art $y=49+54t$. Die Forderung $y\equiv43\bmod48$ ergibt $9t\equiv-1\bmod8$, also $t\equiv7\bmod8$. Das Startgitter ist $x\equiv379\bmod384$. Bei der zweiten Art ist $2y=74+81t$. Die Bedingung $2y\equiv86\bmod96$ ergibt $27t\equiv4\bmod32$, also $t\equiv12\bmod32$ und $x\equiv619\bmod1536$. Einsetzen liefert für die Vertreter der beiden Klassen die Folgetäler 427 bzw. 523, beide 43 modulo 48. Dies sind Kongruenzkontrollen der zwei affinen Abbildungen, keine Zykluskandidaten.

**Gegenprobe über Differenzen.** $9\Delta x=8\Delta y$ gibt aus $48\mid\Delta y$ den Faktor 128. $27\Delta x=32\Delta y$ gibt den Faktor 512. Mit $3\mid\Delta x$ erhält man unabhängig 384 und 1536. Die Startklasse modulo 3 ist hierfür wesentlich. Verschiedene Starts brauchen jeweils mindestens die Gitterweite, also liefern die getrennten Intervalle die beiden Behauptungen. Ihre Längen werden nicht addiert. Die Gitter sind notwendige Klassen, keine Realisierungszusagen. Rationale Zustände erlauben diese ganzzahlige Intervallpackung nicht ohne Normalisierung.

## R09 · BESTÄTIGT im selben engen ganzzahligen Bereich

**Original.** Für $9^{-\sigma}+27^{-\sigma}=1$ gilt $0<\sigma<1/3$ und
$$
 s=2k-A\le[27(L-N)/48]^\sigma,\qquad k<3s=O(N^\sigma).
$$

**Rekonstruktion.** R08 liefert $s=u+v\ge2$. Alle Täler liegen in derselben Klasse modulo 48, also $Y=(L-N)/48\ge1$. Für jedes Tal liest man rückwärts jeweils eine vollständige vorherige Phase bis zum vorigen Tal. Ihr Faktor ist 9 oder 27. In der zeitlich vorwärts eingesetzten Gleichung zweier gleicher Vorgeschichten von Produkt P gilt durch Subtraktion $2^H\Delta_{\rm Ende}=P\Delta_{\rm Anfang}$. Die beiden Anfangstäler sind verschieden, da man gleich viele Phasen in einer zyklischen Permutation zurückgeht. Aus $48\mid\Delta_{\rm Anfang}$ folgt $3P\mid\Delta_{\rm Ende}$. Der Faktor 16 stammt separat aus der Endklasse. Also $48P\mid\Delta_{\rm Ende}$.

Stoppe bei der ersten strikten Überschreitung $P>Y$. Jeder Faktor ist mindestens 9. Die Tiefe ist daher endlich, höchstens $1+\lfloor\log_9 Y\rfloor$, auch wenn mehrfach um die Periode gelesen wird. Es gilt $P\le27Y$. Zwei identische Stoppwörter wären wegen $48P>L-N$ unmöglich. Ein echtes Präfix ist ausgeschlossen, da schon das kürzere Wort dieselbe Stoppentscheidung auslösen würde. Die Orientierung muss bei allen Wörtern dieselbe sein.

Die Funktion $9^{-t}+27^{-t}$ fällt stetig von 2 gegen 0 und ist bei $1/3$ kleiner als $1/2+1/3<1$. Die eindeutige Lösung liegt also im behaupteten Bereich. Die Kindergewichte eines Knotens mit Gewicht $P^{-\sigma}$ summieren sich zu seinem Gewicht. Ergänze alle gestoppten Wörter bis zur größten Tiefe. Ihre Nachkommen sind disjunkt und die gesamte Gewichtssumme dieser Ebene ist 1. Deshalb $s(27Y)^{-\sigma}\le1$. Schließlich $k=2v+3u<3s$ und $L-N<(3N+3)/6=(N+1)/2$. Dies ergibt die behauptete Ordnung mit absoluter Konstante.

**Falsifikationsversuche.** Ohne strikte Stoppregel könnte ein Abstand gleich der Spanne sein. Das Produkt P allein legt das affine Wort nicht fest. Ein Vertauschen der Phasen ist unzulässig. Das Überschreiten der Periodenlänge identifiziert keine verschiedenen Endtäler. Die schärferen Einzelgitter 384 und 1536 sind für R09 entbehrlich.

## Folgen für die Beweisstruktur

R06 trägt R07 erst zusammen mit Ganzzahligkeit, Familienwachstum und Produktformel. R08 und R09 verwenden die gemeinsame Talstruktur. Die Einzelintervalle von R08 sind keine notwendigen Beweisschritte von R09. Der Rückgriff auf J06, K02 oder Q08 als fertigen Satz entfällt im obigen zweiten Beweis. Keine der vier Originalformeln benötigt eine Korrektur. Alle Zweige gelten ohne empirische Untergrenze auch unterhalb von $2^{73}$.
