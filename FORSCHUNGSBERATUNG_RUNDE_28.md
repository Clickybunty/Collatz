# Forschungsberatung vor Runde 28

**Entscheidungsvorlage für den Projektinhaber und ChatGPT · 16. Dezember 2026**

**Empfehlung.** Ich würde mit der Summe der affinen Offsets über eine Klasse von Tiefenwörtern beginnen. Die erste Zielaussage lautet, dass bei einer geeigneten Zerlegung einer primitiven ganzzahligen Periode bereits die Wiederholung **eines einzelnen Blocks** unmöglich ist. Der bisherige Satz C11 verbietet die Wiederholung eines geordneten Nachbarpaars. Der Unterschied liefert einen klaren Maßstab für den Erkenntnisgewinn.

Das ist eine Beratung vor Beginn der Runde. Die folgenden kurzen Rechnungen dienen der Machbarkeitsprüfung. Der neue Vorschlag wurde weder in Lean kompiliert noch als Literaturpriorität geprüft. Keine Simulation, kein Eingriff in bisherige Ergebnisse und kein universeller Zyklusausschluss.

## 1. Was Runde 27 trägt

Geprüfter Ausgangsstand ist [5fd3620](https://github.com/Clickybunty/Collatz/commit/5fd3620e91699fa36bd8c41b54c8cf374b5059b2). Maßgeblich sind [Abschluss](COLLATZ_ABSCHLUSS_RUNDE_27.md), [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_27.md), [Fensterbeweis](COLLATZ_FENSTER_RUNDE_27.md), [E08](COLLATZ_TEILBARKEIT_RUNDE_27.md), [Audit](COLLATZ_AUDIT_RUNDE_27.md) und [formaler Umfang](COLLATZ_LEAN_PRUEFUNG_RUNDE_27.md).

Für ein positives Tiefenwort der Länge k seien $A_i$ die Präfixsummen, $A=A_k$, $G=2^A-3^k>0$ und $B_i^\circ$ die Offsets der Rotationen. Bei primitiver Länge $k>1$ ist $G\mid B_0^\circ$ nach [Word.G03](formal/lean/CollatzFormal/IntegerClosure.lean) äquivalent zur Existenz des entsprechenden zusätzlichen ganzzahligen Zyklus. Die ungeraden Ziele sichern dann die tatsächlichen Tiefen. Bei einem bloßen Wort darf man diese Ganzzahligkeit nicht voraussetzen.

**Mein Urteil zum Vorschlag von ChatGPT.** Die Verbindung von Höhen und Arithmetik ist sinnvoll. Ich würde sie lokal an Blockanfängen herstellen. Die reine logarithmische Obergrenze gilt auch für rationale Umläufe und ist dort asymptotisch scharf. Bei festem Minimum N bleibt sogar die rechte Seite $F_{p,q}(N)$ des allgemeinen Fenstertests mindestens $c(2N)>0$ mit $c(x)=\log_2(1+1/(3x))$. Das zulässige Intervall für A wächst damit bei diesem Test allein linear mit k. Der diskrete Zusatz aus Runde 27 verdient eine eigene Prüfung, denn er berücksichtigt verschiedene ganze Zustände. Auch eine kleinere positive Grenzkonstante würde für sich noch keinen Rest von B modulo G bestimmen.

Die Stärke der Höhenmethode liegt im Vergleich mit einem konkreten arithmetischen Mindestabstand. Genau diesen Vergleich ermöglicht das folgende Ziel.

## 2. Erstes überprüfbares Ziel

### Ausgangspunkt aus dem Projekt

[Satz C11, Abschnitt 9](BEWEISVERSUCH_NULL_KONSTRUKTION.md) betrachtet m Blöcke mit gemeinsamer Länge und Summe. Bei r verschiedenen Blocktypen gilt $m\le r(r-1)$. Zwei gleiche Nachbarn und doppelte geordnete Nachbarpaare scheiden aus. [Versuch A, Abschnitt 7](BEWEISVERSUCH_NICHT_NULL.md) behandelt bereits den Austausch eines zusammenhängenden Abschnitts. Ein erneuter Einzeltausch wäre daher ein schwaches Ziel.

### Lemma A · Gesamtsumme der Offsets

Für $1\le l\le H$ sei $\mathcal W_{l,H}$ die Menge **aller** positiven Kompositionen von H in l Teile. Für $w=(a_0,\dots,a_{l-1})$ sei $S_j=\sum_{i<j}a_i$ und $B(w)=\sum_{j<l}3^{l-1-j}2^{S_j}$. Mein erstes Ziel ist
$$
\boxed{\quad \sum_{w\in\mathcal W_{l,H}}B(w)<4^H.\quad} \tag{A}
$$
Dieses Lemma hat weder eine Zyklus- noch eine Teilbarkeitsannahme. Es summiert jeden möglichen Block genau einmal. Eine obere Schranke für den größten Summanden mal Anzahl der Wörter verschenkt hier wesentliche Information.

**Symbolische Vorprüfung.** Schreibe $F=z/(1-z)$ und $D=z/(2-z)$. Für feste Länge l gilt als formale Potenzreihe
$$
\sum_{H\ge l}z^H\!\sum_{w\in\mathcal W_{l,H}}\frac{B(w)}{2^H}
=\sum_{t=1}^l 3^{t-1}F^{l-t}D^t
=\frac{1-z}{1-2z}\big((3D)^l-F^l\big).
$$
Denn im Summanden zum Index $j=l-t$ tragen die ersten $l-t$ Teile je F bei, die letzten t je D. Die letzte Gleichheit folgt durch Teleskopieren der geometrischen Summe. Der Vorfaktor hat Koeffizienten $1,1,2,4,\dots$, also höchstens $2^s$ an Stelle s. Streicht man den subtrahierten Term, ist der Koeffizient an Stelle H höchstens
$$
2^H\sum_{s=0}^H 2^{-s}[z^s]\bigl((3D)^l\bigr)
<2^H(3D(1/2))^l=2^H.
$$
Die strikte Ungleichung folgt aus dem positiven Rest für $s>H$. Multiplikation mit $2^H$ liefert A. Kleinkontrolle für $l=2,H=3$ mit den Wörtern 12 und 21 ergibt $5+7=12<64$.

### Ziel B · Keine Wiederholung an ausgewählten Blockgrenzen

Eine zusätzliche ganzzahlige U-Periode in kleinster Länge k werde zyklisch in $m>1$ nichtleere zusammenhängende Blöcke zerlegt. Alle haben dieselbe Tiefensumme H. Es kommen **höchstens zwei verschiedene Blocklängen** l vor, und für jede davon gilt $3^l<2^H$. Dann sollen alle m Blockwörter verschieden sein, also
$$
\boxed{m=r\le\sum_{l\ \mathrm{verwendet}}\binom{H-1}{l-1}.} \tag{B}
$$
Bei nur einer Länge folgt die strikte Potenzbedingung bereits aus $G>0$. Bei zwei Längen muss sie für beide einzeln geprüft werden. Zwei Längen bedeuten nicht zwei Blocktypen.

**Warum das funktionieren sollte.** Setze $P=2^H$. Für die verschiedenen positiven ungeraden Blockanfänge $X_i$ und die Blöcke $w_i$ gilt exakt
$$
P X_{i+1}=3^{l_i}X_i+B(w_i),\qquad X_{i+1}-X_i<B(w_i)/P.
$$
Gleiche Blöcke erzwingen $2P\mid X_i-X_j$ durch Subtraktion, da die beiden Zielwerte ungerade sind und $3^{l_i}$ ungerade ist. Verschiedene Starts desselben Blocks liegen daher mindestens $2P$ auseinander.

Beginne am kleinsten Blockanfang L. Falls die Folge irgendwann $L+2P$ erreicht oder überschreitet, betrachte den ersten solchen Index t innerhalb des Umlaufs. Alle Starts davor liegen in $[L,L+2P)$ und sind verschieden. Daher sind bereits **vor** der ersten Überschreitung ihre Blöcke verschieden. Summation liefert mit A
$$
2P\le X_t-L<\frac1P\sum_{i<t}B(w_i)<2P.
$$
Damit bleiben alle Blockanfänge in diesem Intervall und kein Block wiederholt sich. Der erste Überschreitungszeitpunkt vermeidet den Zirkelschluss, die zu beweisende Verschiedenheit von Anfang an einzusetzen. Bei nur einer Länge ergibt dieselbe Rechnung sogar eine Spannweite kleiner als P.

**Reichweite und Gegenprobe.** Die zyklische Typfolge $u,v,u,w$ für drei verschiedene gleich lange Blöcke gleicher Summe hat vier verschiedene gerichtete Nachbarpaare und keine gleichen Nachbarn. Sie passiert diese beiden C11-Tests, verletzt aber B. Ein konkretes primitives Tiefenwort erhält man mit $u=113,v=122,w=131$. Die Länge ist 12, die Summe 20 und $32>27$. Die zweimal vorkommende 3 im Block u und die weitere 3 im Block w ergeben insgesamt drei Dreien. Eine echte Potenz müsste daher eine dritte Potenz sein, doch die Dreien stehen nicht im Abstand vier. Dies illustriert den Unterschied zu C11. Diese kurze Länge wird schon von anderen Ergebnissen erfasst. Ich beanspruche keinen erstmaligen Ausschluss gegenüber dem Gesamtbestand.

**Status.** A und B haben damit einen konkreten analytischen Beweisweg auf Beratungsniveau. Die unabhängige Prüfung und formale Absicherung wären Aufgabe der eigentlichen Runde. Der interessante Zuwachs gegenüber C11 ist die Beschränkung der Anzahl der *Längen* bei freier Wahl vieler Blocktypen.

### Lean 4 und erster Arbeitsschritt

Zuerst A als endliche Aussage über positive Kompositionen formulieren. Die Koeffizientenrechnung kann über bis H abgeschnittene Faltungen erfolgen. Für den letzten Schritt genügt die endliche geometrische Summe $\sum_{a=1}^H3/4^a=1-4^{-H}$. Damit lässt sich der analytische Grenzübergang vermeiden. Grundlage sind [B, weighted und openPath](formal/lean/CollatzFormal/Words.lean). Aufwand für A mittel, vor allem die bijektive Zerlegung der Wörter.

Danach B zunächst als endliches Lemma über verschiedene ungerade Randwerte, Schrittgleichungen und eine Gesamtschranke für die zugelassenen Offsets prüfen. [patternClass](formal/lean/CollatzFormal/Distribution.lean) liefert bereits die Zweierklasse, alternativ genügt die direkte Subtraktion. Erst zuletzt die zyklische Indizierung eines Cycle anbinden. Dieser Teil ist voraussichtlich gut formalisierbar. Der erste Akzeptanztest ist A mit konstantem Faktor 1, da ein Faktor 2 die Fassung von B für zwei Längen nicht mehr unmittelbar trägt.

## 3. Warum das die Teilbarkeitsfrage berührt

Setze $g=\gcd(G,B_0^\circ)$, $q=G/g$ und $z_i=B_i^\circ/g$. Die Rotationsgleichung
$$
2^{a_i} B_{i+1}^\circ=3 B_i^\circ+G
$$
transportiert den Rest modulo G durch Multiplikation mit der Einheit $3\cdot2^{-a_i}$. Daher bleibt g konstant. Alle Zustände sind vollständig gekürzt $z_i/q$, mit $z_i$ und q teilerfremd zu 6 und $\gcd(z_i,q)=1$. Für jede Primzahlpotenz $p^e\Vert G$ ist die abgeschnittene Bewertung $\min(e,v_p(B_i^\circ))$ rotationsinvariant. Ein fehlender Faktor bleibt in jeder Rotation sichtbar, und keine Rotation erzeugt einen unabhängigen zweiten Teilbarkeitstest. Primzahlen in q kommen in keinem gekürzten Zähler vor. Primfaktoren einzelner Zähler außerhalb G müssen nicht konstant sein.

Diese Aussagen sind Ausgangswissen. Siehe [Katalog G03, I02, P10, R02, S01 und T07](COLLATZ_BEDINGUNGSKATALOG.md), [Runde 22](COLLATZ_GANZZAHLIGE_REALISIERBARKEIT_RUNDE_22.md) und [Runde 25](COLLATZ_ZYKLEN_100_PROZENT_RUNDE_25.md). Das Ziel „zeige stets $g<G$“ ist bereits die Zyklusfrage. Ebenso muss ein Verfahren, das einen fehlenden Primfaktor sucht, dessen Existenz erst begründen.

**Konkrete arithmetische Variante von B.** Für einen primitiven rationalen Umlauf mit wiederholtem Block, gemeinsamer Summe H und $3^{l_i}<P=2^H$ sei $\mathcal D$ die Menge der tatsächlich verschiedenen verwendeten Blockwörter. Dann ist das folgende Ziel sogar ohne Einschränkung der Anzahl der Längen sinnvoll.
$$
\boxed{\quad q>\frac{2P^2}{\sum_{w\in\mathcal D} B(w)}.\quad} \tag{C}
$$
Zur Vorprüfung ersetze die Randwerte durch ihre ungeraden Zähler Z. Es gilt $P Z_{i+1}=3^{l_i}Z_i+qB(w_i)$. Gleiche Blöcke erzwingen weiterhin den Abstand $2P$ zwischen verschiedenen Zählern. Die Zähler sind verschieden, denn bei festem ungeradem q bestimmt Z die nächste Tiefe eindeutig als $v_2(3Z+q)$. Eine Wiederholung innerhalb der Periode widerspräche der Primitivität. Wegen des wiederholten Blocks muss die Spannweite mindestens $2P$ betragen. Beim ersten Überschreiten liefert dieselbe Summation $2P<q\sum_{\mathcal D}B(w)/P$. Das ergibt C und macht die Abhängigkeit vom gemeinsamen Nenner explizit.

Damit liegt ein Worttest vor, der kein Faktorisieren von G benötigt. Schon $\sum_{\mathcal D}B(w)\le2P^2$ erzwingt $q>1$. A garantiert das für höchstens zwei Längen. Diese Variante ist für mich das wichtigste Anwendungsziel. Sie vergleicht eine unabhängig berechenbare Größe mit dem arithmetischen Mindestabstand. Als reine Umformung von G03 wäre eine solche Aussage wesentlich weniger nützlich.

## 4. Was ich aus E08 zusätzlich gewinnen würde

Schreibe u,v für die Lagen von Minimum N und Maximum M, $d_j=S_v(j)-S_u(j)$, $J=\{j<k:d_j\ge2\}$, $h=|J|$, $\rho=2^A/3^k$ und $f(x)=1+1/(3x)$. Nach J06 gilt $M\ge2N+3$. Der Beweis von [E08 in Runde 27](COLLATZ_TEILBARKEIT_RUNDE_27.md) verwirft zwei positive Beiträge. Der Term bei $j=0$ kostet exakt $3^{k-1}$. Auf J beträgt der verwendbare Anteil des Maximumsterms nur $1-2^{1-d_j}$. Mit $d_*=\max_{j\in J}d_j$ und $\beta=1-2^{1-d_*}$ folgt als **zu prüfende Verschärfung** für $h>0$
$$
(1-2N/M)(\rho-1)+\frac1{3M}
\ \le\ \beta\rho
\left(1-\prod_{s=0}^{h-1} f(N+2s)^{-1}\right).
$$
Dazu in der Differenz $B_v^\circ-2B_u^\circ$ den Nullindex behalten, die übrigen nichtpositiven Terme verwerfen und auf J mit $\beta$ abschätzen. Division durch $3^k M$ und die rückwärtige Produktsumme aus Runde 27 geben die Formel. Der Fall $h=0$ ist bereits ausgeschlossen. Wenn alle Vorsprünge höchstens 2 sind, halbiert sich die alte rechte Seite und die linke wächst. Das ist eine Verbesserung für jede Länge, aber keine Garantie für eine größere gerundete Mindestzahl bei jedem Parameterwert.

**Verbindung mit der Fenstergrenze.** Für die ganze primitive Periode die Fensterlänge k und einen zu k teilerfremden Zähler p wählen. Mit R aus [Runde 27](COLLATZ_FENSTER_RUNDE_27.md) und der ab 0 gezählten Folge $u_s$ der ungeraden Nichtvielfachen von 3 ab N kann man im Produkt $N+2s$ durch
$$
L_s=\max\{u_s,N\,2^{\max(0,s/k-R)}\}
$$
ersetzen. Die s-te kleinste Höhe jeder Auswahl von h verschiedenen Positionen liegt mindestens so hoch wie der s-te Rang der Gesamtperiode. Das rechtfertigt den Einsatz auch für J. Ist R groß, verschwindet der logarithmische Zusatz. Bei einer kürzeren Fensterlänge darf man J nicht ungeprüft wie ein zusammenhängendes Fenster behandeln.

**Bewertung.** E08 liefert eine direktere Einschränkung der Reihenfolge als ein reines Produkt. Die Verteilung der Vorsprünge ist wichtig, nicht nur deren Anzahl. Eine parameterfreie Untergrenze $h\ge2$ folgt aus der vorstehenden Abschätzung bisher nicht. Ein erstmalig durch die Kombination ausgeschlossenes primitives Wort gegenüber sämtlichen früheren Filtern ist nicht belegt. Ein belastbarer Vergleich müsste vorab festlegen, welche notwendigen Filter als Vergleich dienen. Nimmt man G03 selbst hinzu, kann kein korrekter notwendiger Filter einen weiteren ganzzahligen Treffer entfernen. Als erstes Gegenprüfziel würde ich den Fall $h=1,d_*=2$ mit dem exakten Gewicht des einzigen Index untersuchen. Ohne einen Mechanismus, der viele solche Indizes erzwingt, erwarte ich hier keinen allgemeinen Widerspruch.

## 5. Priorisierung und größte Lücke

| Rang | Richtung | Realistischer Gewinn | Lean 4 | Risiko |
|---|---|---|---|---|
| 1 | Eigene Alternative mit Blockanfängen und Summe der Offsets | A, dann C und B als echte Verschärfung von C11 | Endliche Summen und Kongruenzen, mittlerer Aufwand | Zerlegung und Wiederholung müssen vorhanden sein |
| 2 | Quantitatives E08 mit Vorzeichen und Höhenrängen | Stärkerer Test für wenige kleine Vorsprünge | Ganzzahlige Differenz gut, geordnete Produkte aufwendiger | Die Auswahl J kann sehr klein sein |
| 3 | Rationale Schließung und Primfaktoren als eigenständige Suche | Fehlender Primzahlanteil für strukturierte Wortklassen | Gute Vorarbeiten in IntegerClosure | Ohne unabhängige Größeninformation droht die bloße Wiederholung von G03 |
| 4 | Allgemeine logarithmische Höhenverteilung plus Ganzzahligkeit | Bessere Ausschlussintervalle für A und diskrete Ranggrenzen | Logarithmen, Sortierung und Grenzübergänge vergleichsweise aufwendig | Die reelle Schranke ist im rationalen Modell scharf |

Die Rangfolge bewertet den nächsten konkreten Forschungsgewinn. Die Nennerrechnung aus Richtung 3 ist für Rang 1 wesentlich. Für einen universellen Durchbruch gibt es bei keiner Richtung eine belastbare Erfolgsprognose.

**Größte Lücke.** Bei gleicher Länge l und gleicher Summe H gilt $k=ml$ und $A=mH$. Schon $\gcd(k,A)=1$ verhindert diese Zerlegung für $m>1$. Zwei verschiedene Längen umgehen dieses spezielle Hindernis teilweise. Weiterhin muss $m\mid A$ gelten und jeder Schnitt muss exakt auf einer tatsächlichen ungeraden Position landen. Selbst dann können alle Blöcke verschieden sein. Außerdem gestattet eine global positive Potenzdifferenz einzelne expandierende Blöcke. Der Schritt von einer bedingten Blockaussage zu beliebigen primitiven Wörtern ist deshalb substanziell. Ich würde keinen universellen Schluss in das erste Arbeitsziel aufnehmen.

**Zur ursprünglichen Symmetrie.** Die Marke $4n$ erklärt besonders gut den Fixpunkt 1. Nach Verkettung ist der Überschuss exakt $B_k-GN$. Der Umlauf $19/5\to31/5\to49/5\to19/5$ hat positive lokale Verluste und dennoch Überschuss null. Die Symmetrie bleibt eine brauchbare Motivation. Als eigenständige Quelle weiterer arithmetischer Information halte ich sie in der bisherigen Form für ausgeschöpft. Die zusätzliche Information in C kommt aus diskreten Abständen und der Summe über verschiedene Wörter.

**Entscheidung für den Start.** Zuerst A durch eine unabhängige endliche Faltungsrechnung prüfen, danach C mit expliziter Primitivitätsannahme und B als Korollar. Erst bei erfolgreicher Gegenprüfung lohnt die Frage, welche anderen Zerlegungen dieselbe Summenschranke erfüllen. Dieser Auftrag endet vor der Umsetzung dieser Schritte.

## Git-Nachweis

Der [Beratungscommit 290d78d64f730c31199f7c42f57aece09e2619c8](https://github.com/Clickybunty/Collatz/commit/290d78d64f730c31199f7c42f57aece09e2619c8) enthält ausschließlich diesen Bericht. Der Push von main an origin (Clickybunty/Collatz) auf main war erfolgreich. Der lokale Stand und die direkte Abfrage von refs/heads/main ergaben übereinstimmend diese SHA. Ein Folgecommit ergänzt allein diesen Nachweis. Die drei bereits unversionierten Dateien blieben unangetastet.
