# Das Paradoxon der Eins – Warum die Collatz-Vermutung an der Frage des Beweises scheitert

*Eine mathematisch-philosophische Untersuchung über Einzigartigkeit, Asymmetrie und die Grenzen struktureller Beweisführung*

**Stevan Menicanin** ist Autor und Urheber der hier untersuchten Argumentation.
Version 1.1 · Erste Revision · 13. Dezember 2026 · [Erstausgabe 1.0](https://github.com/Clickybunty/Collatz/tree/13e08af10156535be0ec1572f0071da0a1f2e32e)

**Zusammenfassung.** Könnte die Schwierigkeit der Collatz-Vermutung weniger in der einzigartigen Struktur des bekannten Zyklus liegen als in den Anforderungen an die Anerkennung eines Beweises? Wir verfolgen die Differenz $4n-(3n+1)=n-1$ über eine ganze Periode. Sie beweist die Einzigartigkeit des bekannten Zyklus unter allen positiven Zyklen mit durchschnittlich mindestens zwei Halbierungen je ungeradem Schritt. Ob jede positive ganzzahlige Periode diesen Mittelwert erreichen muss, ist eine zusätzliche arithmetische Frage. Die Geschichte einer widerlegten Abstandsschranke verdeutlicht, wie sich Erklärung, Beweis und wissenschaftliche Anerkennung zueinander verhalten. Ein vollständiger Beweis der Vermutung wird nicht beansprucht.

## 1. Einleitung: Ist das Problem die Vermutung oder unser Verständnis eines Beweises?

Wer die drei Zahlen 4, 2 und 1 in dieser Reihenfolge aufschreibt, sieht zunächst zwei Halbierungen. Die eigentliche Überraschung liegt im nächsten Schritt. Ausgerechnet die Zahl, die sich unter den positiven ganzen Zahlen nicht weiter verkleinern lässt, erzeugt durch Verdreifachung und Addition einer einzigen Einheit genau den Wert, von dem die beiden Halbierungen ausgegangen sind. Die Eins kommt dabei zweimal vor. Sie ist der Wert, auf den die Folge fällt, und die Konstante, die ihn wieder auf vier hebt.

Stevan Menicanin stellt diese Übereinstimmung in den Mittelpunkt seiner These.

> Das eigentliche Problem der Collatz-Vermutung ist nicht die fehlende Erklärung ihrer Dynamik, sondern die Frage, warum die strukturelle Einzigartigkeit des bekannten Zyklus nicht als vollständiger Beweis anerkannt wird.

In der Logik dieses Gedankens hat die kleinste Zahl eine ausgezeichnete Stellung. Das Produkt $3n$ wächst im gleichen Verhältnis wie die Eingabe. Die Addition behält unter jeder Vergrößerung ihren Wert. Bei der Eins ergänzt sie die dreifache Größe zur vierfachen. Bereits bei der nächstgrößeren ungeraden Zahl fehlen dazu zwei Einheiten. Je weiter man geht, desto größer wird der absolute Fehlbetrag. Warum sollte eine Folge durch erneute Anwendung derselben Vorschrift die Fähigkeit zur exakten Rückkehr zurückgewinnen, die ihr bei jeder größeren Eingabe in diesem Vergleich fehlt?

Zu dieser mathematischen Intuition tritt ein Einwand gegen eine bestimmte Art der Begründung. Wer die Einsicht mit dem Hinweis auf die unendlich vielen noch ungeprüften Zahlen zurückweist, müsste erklären, weshalb eine algebraische Eigenschaft dieser Zahlen durch ihre bloße Anzahl an Gültigkeit verlieren sollte. Ein allgemeines Gesetz gilt auch dort, wo niemand mehr rechnet. Falls die feste Einheit den einzigen möglichen Ausgleich bereits festlegt, wäre die Forderung nach einer zusätzlichen Untersuchung aller denkbaren Verläufe überflüssig.

Das ist die stärkste Lesart der Anerkennungsfrage. Sie verdient eine Prüfung, bei der die Form der Darstellung zunächst keine Rolle spielt. Wir werden deshalb den Gedanken des Autors wörtlich in eine Rechnung überführen. Was bei jedem Schritt bis zum Faktor vier fehlt, soll über einen ganzen geschlossenen Verlauf hinweg sichtbar bleiben. Dann lässt sich entscheiden, ob mit der Einzigartigkeit der Eins schon alles gesagt ist, was zur Rückkehr gesagt werden muss.

Der Titel formuliert die Streitfrage zugespitzt. Ob ein gültiger Beweis vorliegt, ob jemand ihn geprüft hat und wie die Prüfung ausgefallen ist, sind drei getrennte Fragen. Die folgende Untersuchung gilt vor allem der ersten.

## 2. Die mathematische Einzigartigkeit der Eins.

Auf den positiven ganzen Zahlen sei

$$
C(n)=
\begin{cases}
n/2,& n\ \text{gerade},\\
3n+1,& n\ \text{ungerade}.
\end{cases}
$$

Die Vermutung lautet, dass für jedes $n\ge1$ eine Zeit $t\ge0$ mit $C^t(n)=1$ existiert. Für die Betrachtung von Zyklen bietet es sich an, von einer ungeraden Zahl $x$ zur nächsten überzugehen. Wir schreiben

$$
U(x)=\frac{3x+1}{2^{a(x)}},\qquad a(x)=v_2(3x+1).
$$

Dabei ist $v_2(m)$ die größte ganze Zahl $a\ge0$, für die $2^a$ die Zahl $m$ teilt. Sie zählt genau die aufeinanderfolgenden Halbierungen. Eine Periode von $C$ muss eine ungerade Zahl enthalten, denn bloßes Halbieren verkleinert jeden positiven Wert. Eine Periode mit genau einer ungeraden Zahl entspricht somit einem Fixpunkt von $U$. Die Abbildung heißt bei [Tao, § 1.2, Gleichung (1.1)](https://arxiv.org/pdf/1909.03562#page=4) *Syracuse map*.

Am ungeraden Schritt misst $1/(3x+1)$ den Anteil der Einheit am Ergebnis. Die relative Erhöhung gegenüber dem Produkt ist $1/(3x)$. Beide Funktionen fallen streng, weil ihre positiven Nenner streng wachsen. Nur bei $x=1$ erreichen sie $1/4=25\,\%$ beziehungsweise $1/3=33\frac13\,\%$. Die Gleichheit der Faktoren lässt sich noch unmittelbarer ausdrücken.

$$
4x-(3x+1)=x-1.
$$

Für alle positiven ganzen $x$ ist die rechte Seite nichtnegativ. Sie verschwindet genau bei 1. Dies beweist die Einzigartigkeit der Rückkehr mit zwei Halbierungen. Könnte eine andere Zahl mit einer anderen Anzahl von Halbierungen auskommen?

$$
U(x)=x\quad\Longrightarrow\quad (2^a-3)x=1.
$$

Das Produkt zweier ganzer Zahlen mit positivem $x$ kann hier nur dann 1 ergeben, wenn beide Faktoren 1 sind. Also ist $x=1$ und $2^a=4$. Umgekehrt gilt $v_2(4)=2$. Damit ist der Zyklus $4\to2\to1\to4$ bis auf die Wahl seines Anfangs der einzige positive Zyklus mit genau einem ungeraden Wert.

An diesem Punkt ist die Erklärung des Autors selbst Teil eines vollständigen Beweises. Die Frage nach *allen* möglichen Halbierungszahlen ist durch eine einzige Gleichung erledigt. Weder die Unendlichkeit der positiven Zahlen noch die Kürze des Arguments schmälert diesen Schluss.

## 3. Das +1 als unveränderliche additive Konstante.

Die Eins bleibt eine Eins. Diese schlichte Feststellung hat zwei mathematisch verschiedene Folgen. Für die Größe von $3x+1$ fällt der Unterschied zu $3x$ relativ immer weniger ins Gewicht. Für die Teilbarkeit kann derselbe Unterschied mit wachsendem $x$ immer mehr bewirken.

Betrachte für $r\ge1$ die ungerade ganze Zahl

$$
x_r=1+4+\cdots+4^{r-1}=\frac{4^r-1}{3}.
$$

Ihr dreifacher Wert liegt genau eine Einheit unter $4^r$. Die Addition macht aus der ungeraden Zahl $3x_r$ eine Zahl mit genau $2r$ Zweierfaktoren. Es folgen $2r$ Halbierungen bis zur Eins. Während der Anteil $4^{-r}$ gegen null geht, wächst die Zahl der Halbierungen über jede feste Grenze hinaus.

Die Aussage, die Eins verschwinde nie, gewinnt dadurch einen präzisen Sinn. Wer in einer Größenschätzung $3x+1$ durch $3x$ ersetzt, kann den relativen Fehler angeben. Wer dieselbe Ersetzung vor der Bestimmung von $v_2$ vornimmt, erhält für ungerades $x$ stets null und verliert damit die gesamte anschließende Halbierungsfolge. Die Qualität der Näherung hängt davon ab, welche Frage man an den Ausdruck richtet.

Auch die Zeitrichtung verdient Beachtung. Die Abnahme des Anteils beim Vergleich größerer Eingaben sagt nichts über die Reihenfolge der Eingaben aus. Unter $U$ verläuft ein kurzes Stück der Bahn von 3 über 5 nach 1. Der Anteil am Ergebnis fällt von $1/10$ auf $1/16$ und steigt dann auf $1/4$. Die Ordnung der Zahlen und die Ordnung ihrer Besuche in einer Bahn sind verschieden.

## 4. Skalierung, Parität und verlorene Symmetrie.

Wenn man jeden Wert des bekannten Zyklus mit 25 multipliziert, erhält man die Kandidaten 100, 50 und 25. Die ersten beiden Übergänge gelingen. Der dritte führt nach 76. Wo genau ging die Symmetrie verloren?

Schreibt man $F(x)=3x+1$, so gilt für jeden positiven ganzzahligen Maßstab $c$

$$
F(cx)-cF(x)=1-c.
$$

Die linearen Teile heben sich auf. Um die vergrößerte Bahn zu reproduzieren, hätte man auch die addierte Einheit mit $c$ multiplizieren müssen. Bei $c=25$ fehlen 24. Für ungerades $c$ und ungerades $x$ sind beide Auswertungen von $F$ zulässige ungerade Schritte. Für gerades $c$ ändert sich bereits die Wahl des Zweigs, weil $cx$ gerade ist.

Selbst bei ungeradem Maßstab kann sich der weitere Ablauf sofort ändern. Aus $1$ entsteht $4$ mit zwei Halbierungen. Aus $3$ entsteht $10$ mit nur einer. Allgemein gilt für $a\ge1$

$$
a(x)=a\quad\Longleftrightarrow\quad
3x+1\equiv 2^a\pmod{2^{a+1}}.
$$

Für jeden Exponenten legt diese Bedingung genau eine Restklasse von $x$ fest, weil 3 modulo einer Zweierpotenz invertierbar ist. Eine Vergrößerung kann die Eingangsparität bewahren und dennoch diese feinere Bedingung verändern.

Hier liegt eine erste Reichweitengrenze der Symmetrieüberlegung. Sie zeigt, warum sich aus dem bekannten geschlossenen Verlauf durch Streckung kein weiterer gewinnen lässt. Um damit alle Verläufe zu erfassen, bräuchte man einen Grund, weshalb jeder geschlossene Verlauf eine solche Streckung sein müsste. Die möglichen Wechsel der Restklasse geben Anlass, gerade diese Voraussetzung zu prüfen.

## 5. Das Paradoxon: Ein einzigartiges Verhältnis und die Suche nach einem anderen.

> Wenn das bekannte Verhältnis einzigartig ist, warum genügt seine Einzigartigkeit nicht, um jedes andere Verhältnis als Grundlage einer geschlossenen Collatz-Struktur auszuschließen?

Die Frage enthält eine unausgesprochene Vorstellung von Gleichgewicht. Im Zyklus der Eins gleicht der ungerade Schritt die beiden Halbierungen vollständig aus. Betrachtet man diesen Vorgang als die elementare Form *jeder* Rückkehr, erscheint eine längere Periode als bloße Aneinanderreihung solcher Ausgleiche. Dann wäre der Fall entschieden. Die Eins wäre der einzige mögliche Baustein.

Ob die Dynamik eine solche Zerlegung verlangt, lässt sich an ihren eigenen Gleichungen prüfen. Sei $x_{i+1}=U(x_i)$ für $0\le i<k$, sei $a_i=a(x_i)$ und $A=\sum_{i=0}^{k-1}a_i$. Aus den einzelnen Quotienten folgt durch Kürzen

$$
\frac{x_k}{x_0}
=\prod_{i=0}^{k-1}\frac{3+1/x_i}{2^{a_i}}.
$$

Rückkehr verlangt, dass dieser Ausdruck 1 ist. Bei $x_i>1$ und $a_i=1$ ist der einzelne Quotient größer als 1, bei $a_i\ge2$ ist er kleiner als 1. Das zeigt sich schon an den ganzzahligen Übergängen $3\to5\to1$. Die Regel lässt beide Richtungen im selben Verlauf zu.

Nun gibt es eine Klasse, für die das Argument der Einzigartigkeit vollständig trägt. **Jeder positive ganzzahlige Zyklus mit durchschnittlich mindestens zwei Halbierungen pro ungeradem Schritt ist der bekannte Zyklus.** Denn für eine Rückkehr gilt

$$
2^A=\prod_{i=0}^{k-1}(3+1/x_i)\le4^k.
$$

Bei $A\ge2k$ muss Gleichheit herrschen. Ein einziger Faktor unter 4 würde das Produkt strikt verkleinern. Also ist jedes $x_i=1$. Hier erzwingt die Gesamtbedingung die Reproduktion des Einzelverhältnisses an jeder Stelle.

Für eine andere Periode müsste dagegen $3^k<2^A<4^k$ gelten. Die rechte Grenze im Vergleich mit $4^k$ ist dann zu hoch angesetzt. Die entscheidende Frage lautet nun, ob ein ganzzahliger Zyklus überhaupt mit weniger als zwei Halbierungen im Mittel auskommen kann.

### Ein geschlossener Verlauf, der die Grenze sichtbar macht

Die im Projekt untersuchte Folge lässt sich mit exakt derselben Vorschrift für die Halbierungen auf Brüche mit ungeradem Nenner ausdehnen. Die Parität liest man am gekürzten Zähler ab. Es ergibt sich

$$
\frac{19}{5}\ \xrightarrow{\,a=1\,}\ \frac{31}{5}\
\xrightarrow{\,a=1\,}\ \frac{49}{5}\
\xrightarrow{\,a=3\,}\ \frac{19}{5}.
$$

Die drei Werte unmittelbar nach Verdreifachung und Addition sind $62/5$, $98/5$ und $152/5$. Die angegebenen Halbierungen folgen aus deren Zählern. Alle Eingaben sind größer als 1, und es gilt

$$
\frac{62}{19}\cdot\frac{98}{31}\cdot\frac{152}{49}=32=2^5<4^3.
$$

Dieser Test isoliert die Rolle des Zahlenbereichs. Die feste Addition, die strikte Ungleichung gegenüber dem Faktor vier und die exakten Halbierungszahlen bleiben erhalten. Die Forderung nach ganzen Eingaben fällt weg. Genau dadurch wird ein anderer Ausgleich nachweisbar. Die rationale Variante und ihre affinen Gleichungen behandeln [Halbeisen und Hungerbühler, §§ 1–2, Lemmata 1–2](https://people.math.ethz.ch/~halorenz/publications/pdf/collatz.pdf).

Für die ursprüngliche Frage wäre ein schlichtes Nein ebenso voreilig wie ein Ja. **Ob jeder positive ganzzahlige Zyklus die Eins enthalten muss, ist gerade die zu beweisende Aussage über Zyklen.** Sobald er die Eins enthält, kann er sie unter $U$ nie mehr verlassen. Die Notwendigkeit des Einzelverhältnisses als Voraussetzung einzusetzen, würde somit das Ergebnis voraussetzen. Die rationale Kontrolle erklärt, weshalb sich die Notwendigkeit aus der Größenbetrachtung allein nicht gewinnen lässt.

## 6. Die natürliche Schranke und ihre Widerlegung.

### Die dokumentierte Folge der Untersuchungen

Die Projektgeschichte beginnt bereits mit der Eins. In der [Fassung vom 29. Januar 2025, Z. 63–91](https://github.com/Clickybunty/Collatz/blob/cdd8c425a842adf273bb06ae5950e4956ac91315/27JanuarCollatzSchrankeDe.TeX#L63-L91) nennt Menicanin die Asymmetrie, die abnehmende relative Größe des Summanden und seine bleibende Bedeutung für die Teilbarkeit. Zugleich schreibt er dieser Asymmetrie schon den Ausschluss neuer Zyklen zu. Die spätere Suche nach einer natürlichen Schranke gab dieser Überzeugung eine messbare Form.

Für den Startwert $n$ betrachtet man den geringsten Abstand der Bahn zu seinem Doppelten und dessen Normierung auf den Startwert,

$$
d(n)=\min_{t\ge0}|C^t(n)-2n|,\qquad g(n)=\frac{d(n)}{n}.
$$

Weshalb gerade das Doppelte? Der einzige mögliche Vorgänger eines ungeraden $n$ unter $C$ ist $2n$. Der andere Zweig liefert stets eine gerade Zahl. Umgekehrt führt der Besuch von $2n$ unmittelbar zu $n$. Die Wahl des Ziels erfasst daher für jeden ungeraden Start die exakte Periodizität.

$$
d(n)=0\quad\Longleftrightarrow\quad
\text{es gibt ein }t>0\text{ mit }C^t(n)=n
\qquad(n\ \text{ungerade}).
$$

Das Minimum existiert auch ohne vorherigen Beschränktheitsbeweis, denn die nichtleere Menge der absoluten Abstände besteht aus nichtnegativen ganzen Zahlen. In dieser präzisen Form ist die Distanzidee bis heute für die Zyklusfrage brauchbar.

In [Version 3.0 vom 11. Februar, Z. 85–129](https://github.com/Clickybunty/Collatz/blob/ab09225dc8529a09e8ad669812952dc0d28cef92/27JanuarCollatzSchrankeDe.TeX#L85-L129) steht noch eine Schranke mit dem Bezugswert $2n$. Die [Korrektur in Version 3.1, Z. 549–565](https://github.com/Clickybunty/Collatz/blob/6c470fda48f860fbd48ab7459feefb5e7aca7ad7/27JanuarCollatzSchrankeDe.TeX#L549-L565) bezieht den Wert $0{,}00418$ auf $n$. Die [Messwerttabelle, Z. 329–378](27JanuarCollatzSchrankeDe.TeX#L329-L378) führt sieben kleinere Werte ausdrücklich als Ausschlüsse auf. Die verbleibende Regelmäßigkeit wird vor allem für große Zahlen beansprucht.

Am 13. Februar verzeichnet die [erste Neubewertung](https://github.com/Clickybunty/Collatz/blob/2a927f86d65ef34af45621988844f0f09e5bfec9/README.md#L8-L14) mögliche Rundungs- und Methodenfehler. [Eine weitere Änderung desselben Tages](https://github.com/Clickybunty/Collatz/blob/29a6af241a3598972f9163a3098bf85fe3d7f8bf/README.md#L7-L12) erklärt die universelle Schranke für widerlegt. Der [Commit vom 14. Februar](https://github.com/Clickybunty/Collatz/blob/5ee6b6884f77d0a63987547cbe5da3fa9431df67/README.md#L112-L128) dokumentiert den großen Startwert $N$ und die Rate $g(N)\approx0{,}00204343364695592555$. Die frühe Notiz erwähnt 145 Stellen, der später abgedruckte Wert hat 146. Für die Rechnung ist die tatsächlich publizierte Zahl maßgeblich.

Gerade diese Bahn erklärt, weshalb der erste Befund überzeugen konnte. Nach 136 Schritten steht sie bei rund $2{,}004180628\,N$. Man erkennt die frühere Zahl wieder. Erst nach 790 Schritten liegt sie bei rund $1{,}997956566\,N$, also näher am Doppelten, diesmal von unten. Der folgende Schritt halbiert diesen Wert. Schließlich erreicht die Bahn nach 3.604 Schritten die Eins. **Ein und dieselbe Bahn zeigt das ursprüngliche Muster, unterbietet die vermutete Schranke und erfüllt die Collatz-Vermutung für ihren Startwert.**

Die [exakte Nachrechnung](PRUEFBERICHT_PLUS_EINS.md#L186-L234) erklärt die Häufung. Bei 29.788 der 29.806 gespeicherten Starts liegt der nächste Treffer nach 53 ungeraden Schritten und 83 Halbierungen. Der lineare Faktor $3^{53}/2^{83}$ beträgt ungefähr $2{,}004180628$. Die Beiträge der Additionen kommen hinzu. Die gefilterte Auswahl dokumentiert eine oft wiederkehrende Kombination von Schrittzahlen. Ihre Häufigkeit in der Datei gibt keine allgemeine Häufigkeit unter allen positiven Zahlen an. Die Rechnung ist mit [dem vorhandenen Prüfprogramm, Z. 44–108](pruefe_plus_eins.py#L44-L108) durch `python pruefe_plus_eins.py` reproduzierbar.

### Was sich mit der Widerlegung ändert

Ein einzelner Messwert erledigt den Anspruch einer Schranke am betreffenden Start. Er lässt offen, ob die Schranke ab einer noch größeren Schwelle gelten könnte. Der [Prüfbericht, § 6](PRUEFBERICHT_PLUS_EINS.md#L236-L304) geht darüber hinaus. Er konstruiert beliebig große ungerade Starts $n$, die durch 3 teilbar sind und für die $U^k(n)/n$ bei wechselndem $k$ von unten beliebig nahe an 1 kommt. Der Vorgänger von $U^k(n)$ ist sein Doppeltes. Entsprechend klein wird $g(n)$. Zugleich verlässt die Bahn nach dem ersten Schritt die Vielfachen von 3 für immer. Die exakte Rückkehr zu diesen Starts lässt sich also ausschließen.

Darin steckt die entscheidende Verschiebung der Fragestellung. Für den Zyklenausschluss genügt $g(n)>0$ für jedes ungerade $n>1$. Die postulierte Schranke verlangte, dass für alle hinreichend großen solchen $n$ **dieselbe** positive Zahl als Mindestabstand dient. Der untere Grenzwert null widerlegt diese stärkere Forderung. Wie nahe eine Bahn kommen kann und ob sie das Ziel trifft, folgen hier sogar im selben Beispiel aus verschiedenen Eigenschaften. Die Nähe ergibt sich aus der Größe zweier Potenzen, die Verfehlung aus einer Restklasse.

Diese Deutung des Forschungswegs ist eine rückblickende Interpretation. Historisch war die Asymmetrie von Anfang an vorhanden. Was sich verschiebt, ist die Aufgabe, die sie übernehmen soll. Von ihr erhofft man sich jetzt einen Grund für die Unmöglichkeit exakter Gleichheit, selbst wo der relative Abstand beliebig klein wird.

## 7. Unendlichkeit als mathematisches Konzept und philosophischer Einwand.

Menicanins Einwand gegen die Berufung auf das Unendliche hat einen berechtigten Kern. Aus der Tatsache, dass man eine Möglichkeit noch nicht ausgeschlossen hat, gewinnt man keinen einzigen Fall, in dem sie verwirklicht wäre. Wer die Existenz einer abweichenden Bahn behauptet, schuldet dafür einen Beweis. Welche Verpflichtung bleibt dann demjenigen, der die Vermutung beweisen möchte?

Es hilft, sechs Aussagen auseinanderzuhalten.

1. **Der Definitionsbereich ist unendlich.** Keine endliche Liste enthält alle positiven ganzen Zahlen.
2. **Es gibt beliebig große endliche Starts.** Zu jeder vorgegebenen Schranke $H$ gibt es etwa die Zahl $H+1$ für ganzzahliges $H\ge1$. Dies ist eine Aussage über die Wahl des Starts. Für Teilmengen der natürlichen Zahlen hängen Unendlichkeit und Unbeschränktheit eng zusammen, weil jedes beschränkte Anfangsstück endlich ist.
3. **Es gibt beliebig lange endliche Wachstumsabschnitte.** Für die ungeraden Folgenglieder lässt sich dies explizit beweisen. Unter $C$ selbst folgt auf jeden Anstieg sofort eine Halbierung.
4. **Eine einzelne Bahn ist unbeschränkt.** Das hieße, es gebe ein festes $n$, zu dem für jede Schranke $H$ eine Zeit $t$ mit $C^t(n)>H$ existiert. Ob es ein solches $n$ gibt, bleibt hier offen.
5. **Ein weiterer Zyklus existiert.** Schon eine endliche Liste seiner Werte würde genügen, um ihn durch Nachrechnen zu bestätigen. Jeder solche Zyklus ist beschränkt.
6. **Ein Satz ist in einem Axiomensystem unbeweisbar.** Das ist eine Behauptung über mögliche Ableitungen, etwa in der Peano-Arithmetik. Für Unabhängigkeit müsste man dort zusätzlich die Unbeweisbarkeit der Verneinung zeigen. Aus der Größe des Definitionsbereichs folgt weder das eine noch das andere.

Die dritte Aussage verdient einen Beweis, gerade weil sie der vierten so ähnlich klingt. Für eine beliebige Länge $L\ge1$ wähle $x_0=2^{L+1}-1$. Dann gilt

$$
x_j=U^j(x_0)=3^j2^{L+1-j}-1\qquad(0\le j\le L).
$$

Für $j<L$ ist $(3x_j+1)/2=3^{j+1}2^{L-j}-1$ ungerade und größer als $x_j$. Das beweist die Formel durch Induktion und gibt $L$ aufeinanderfolgende Anstiege. Ein einziger positiver Start kann dieses spezielle Muster mit ausschließlich einer Halbierung pro Schritt nicht ewig fortsetzen. Dann müsste $x_0+1$ für jede Länge $L$ durch $2^{L+1}$ teilbar sein, wie aus $x_L+1=3^L(x_0+1)/2^L$ und der Geradheit von $x_L+1$ folgt. Ein fester positiver Wert kann das nicht leisten. Für unbeschränktes Wachstum *mit wechselnden Abstiegen* bleibt die Frage bestehen.

An dieser Stelle lässt sich die Beweislast ohne Spekulation bestimmen. Eine beschränkte Bahn hat nur endlich viele mögliche Werte. Zwei davon müssen zu verschiedenen Zeiten gleich sein. Weil $C$ eindeutig ist, stimmen dann auch alle jeweiligen Nachfolger überein. Die Bahn wird periodisch. Umgekehrt hat jede schließlich periodische Bahn einen endlichen Anfang und einen endlichen Zyklus, ist also beschränkt. Folglich hätte eine Bahn, die 1 nie erreicht, genau zwei Möglichkeiten. Sie würde schließlich einen anderen Zyklus durchlaufen oder sie wäre unbeschränkt.

Diese Fallunterscheidung behauptet die Existenz keines der beiden Fälle. Sie legt offen, was die Verneinung des universellen Satzes bedeuten würde. Wer die Vermutung beweist, darf beide Möglichkeiten durch denselben Gedanken erledigen. Niemand muss dazu unendlich viele Fälle einzeln abarbeiten.

Selbst ein starkes Resultat für sehr viele Starts hat einen anderen logischen Umfang. [Tao, Theorem 1.3, S. 3](https://arxiv.org/pdf/1909.03562#page=3), zeigt für jede gegen unendlich wachsende Funktion $f$, dass das Bahnminimum für logarithmisch fast alle Starts $N$ unter $f(N)$ liegt. Der Satz lässt eine Ausnahmemenge logarithmischer Dichte null zu. Ob sie für eine bestimmte Wahl von $f$ einzelne relevante Ausnahmen enthält, entscheidet der Dichtebegriff allein nicht. Der Unterschied zwischen einer Aussage über fast alle und einer über alle liegt im Quantor.

## 8. Erklärung, Beweis und wissenschaftliche Anerkennung.

### Welchen Satz erklärt die Eins?

Die Frage, ob man die Collatz-Dynamik verstanden hat, klingt eindeutiger, als sie ist. Warum schließt sich der Weg von 4 über 2 und 1? Warum misslingt jede maßstäbliche Kopie? Warum sollte jeder Start irgendwann auf diesen Weg führen? Auf die ersten beiden Fragen gibt die feste Einheit eine gemeinsame Antwort. An der dritten Frage zeigt sich, wie leicht das Verständnis eines Mechanismus zur Überzeugung werden kann, man habe seinen gesamten Wirkungsbereich erfasst.

Die stärkste Kritik an einer engen Vorstellung von Beweis lautet daher, dass sich eine mathematische Einsicht in ihrer schriftlichen Darstellung verkürzen kann. Ein geübter Leser ergänzt häufig stillschweigend den Grund, aus dem eine geometrische Symmetrie, eine Invariante oder eine Ungleichung alle Fälle erfasst. Wollte man jede solche Ergänzung verbieten, würde man die Fähigkeit der Leser, einen Gedanken nachzuvollziehen, aus der Mathematik herausdefinieren. Auch ein sehr kurzer Beweis darf verlangen, dass sein Leser mitdenkt.

Wo liegt dann die Grenze zwischen einer zulässigen Auslassung und einer sachlichen Lücke? Man kann versuchen, den ausgelassenen Schritt selbst zu ergänzen. In Kapitel 5 gelingt dies für den Fall $A\ge2k$. Die Einsicht, dass ein Produkt sein Maximum nur erreichen kann, wenn jeder positive Faktor sein Maximum erreicht, macht die Erklärung vollständig. Für beliebiges $A$ müsste der Leser zusätzlich begründen, warum jeder geschlossene ganzzahlige Verlauf dieses Maximum erreichen muss. Wie Kapitel 9 zeigt, hätte er damit bereits die gesamte Frage nach weiteren Zyklen entschieden. Wer diese Ergänzung dem Leser überlässt, überträgt ihm die eigentliche Beweisarbeit.

### Drei Perspektiven auf die mathematische Praxis

Gila Hanna unterscheidet in [*Some Pedagogical Aspects of Proof* (1990), S. 6–7](https://doi.org/10.1007/BF01809605) zwischen Beweisen, die eine Aussage sichern, und solchen, die zusätzlich verständlich machen, warum sie gilt. Beide erfüllen den Anspruch der Gültigkeit. Auf Menicanins Argument angewandt, würdigt diese Unterscheidung gerade die besondere Qualität der Gleichung $4x-(3x+1)=x-1$. Sie gibt den Grund für die Einzigartigkeit des exakten Faktors vier an. Eine Erklärung kann mehr Verständnis vermitteln, als die bloße Feststellung eines Ergebnisses vermittelt. Jede weitere mathematische Folgerung braucht jedoch ihrerseits einen tragfähigen Grund.

Imre Lakatos führt in [*Proofs and Refutations (I)* (1963), § 3](https://doi.org/10.1093/bjps/XIV.53.1) eine Unterscheidung ein, die den Befund der großen Zahl genau trifft. Ein Gegenbeispiel kann ein Hilfslemma widerlegen, während die Hauptvermutung am selben Gegenstand erfüllt bleibt. Sein Ausdruck *lokales Gegenbeispiel* bezieht sich auf den Ort des Fehlers in einem Argument. Das Wort *lokal* bezeichnet dort also etwas anderes als unseren einzelnen Collatz-Schritt. Der Erkenntnisgewinn der Widerlegung liegt hier in der Entdeckung, wie viel stärker eine gemeinsame Abstandsschranke ist als das punktweise Verfehlen des Ziels.

William P. Thurston untersucht in [*On Proof and Progress in Mathematics* (1994), § 4, S. 8–9 der Manuskriptfassung](https://arxiv.org/pdf/math/9404236#page=8), wie mathematische Gemeinschaften die Zuverlässigkeit von Argumenten beurteilen. Verstehen, Weitergeben und kritisches Nachvollziehen gehören zu dieser Praxis. Thurston hält zugleich ausdrücklich am Anspruch sorgfältiger Prüfung fest. Daraus ergibt sich ein anspruchsvolles Recht des Autors auf eine sachliche Antwort. Eine Kritik sollte zeigen können, *welchen* Übergang sie beanstandet und *weshalb* dieser Übergang Inhalt hat. Der bloße Verweis auf den Ruf eines Problems oder die fehlende Zustimmung anderer leistet das nicht.

### Wahrheit, Überzeugung und Beweislast

Mathematische Wahrheit meint hier, dass eine Aussage in den gewöhnlichen positiven ganzen Zahlen zutrifft. Ein Beweis begründet sie aus angegebenen Voraussetzungen durch überprüfbare Schlüsse. Eine formale Ableitung macht diese Schritte in der Sprache und nach den Regeln eines bestimmten Systems explizit. Eine veröffentlichte mathematische Argumentation kann die nötigen Schlüsse in gewöhnlicher Sprache und Formeln mitteilen, ohne als vollständig ausgeschriebene formale Ableitung vorzuliegen.

Eine notwendige Bedingung muss in jedem Fall erfüllt sein, in dem die fragliche Aussage gilt. Eine hinreichende Bedingung garantiert die Aussage. Das Erreichen der Eins genügt für den Eintritt in den bekannten Zyklus. Dass ihr Besuch für *jeden* positiven Zyklus notwendig sei, ist die strittige Richtung. Philosophische Überzeugung kann gute Gründe dafür anführen, gerade nach dieser Notwendigkeit zu suchen. Wissenschaftliche Anerkennung wiederum ist ein Urteil von Menschen über ein vorgelegtes Argument. Sie kann sich verzögern, irren oder später ändern, ohne dass sich die untersuchten Zahlen ändern.

Ein Vorwurf an die Konventionen der Anerkennung hätte Gewicht, wenn eine vollständige, nachprüfbare Ableitung vorläge, der beanstandete Schluss daraus rekonstruiert wäre und die Zurückweisung dennoch etwa an der ungewohnten Darstellung festhielte. Dazu wären die vorgelegte Fassung und die tatsächlichen Gründe der Zurückweisung zu vergleichen. Die hier untersuchten Projektunterlagen dokumentieren eine Argumentation, ihre Revision und eine mathematische Gegenprüfung. Sie belegen keine solche Zurückweisung durch eine Fachgemeinschaft.

## 9. Die stärkste beweisbare Fassung der These.

### Die Differenz des Autors über eine ganze Periode

Man kann die Grundidee weiterführen, ohne auch nur einen der Fehlbeträge $x_i-1$ zu vernachlässigen. Sei $k\ge1$, $S_0=0$, $S_j=\sum_{i=0}^{j-1}a_i$ und $A=S_k$. Multipliziere jeden ungeraden Wert mit der bis dahin herausgeteilten Zweierpotenz und schreibe $Y_i=2^{S_i}x_i$. Die beiden Arten, denselben Schritt zu lesen, stehen dann nebeneinander.

$$
Y_{i+1}=3Y_i+2^{S_i}
       =4Y_i-2^{S_i}(x_i-1).
$$

Die zweite Darstellung verfolgt genau das, was bis zum Vierfachen fehlt. Bei jeder weiteren Anwendung erhält jeder frühere Fehlbetrag einen zusätzlichen Faktor vier. Nach $k$ Schritten und mit $x_k=x_0$ folgt

$$
\boxed{(4^k-2^A)x_0
=\sum_{i=0}^{k-1}4^{k-1-i}2^{S_i}(x_i-1).}
$$

**Bewiesen.** Jeder einzelne Fehlbetrag bleibt wirksam. Alle Gewichte sind positiv. Kein späterer Schritt kann einen früheren Fehlbetrag in dieser Summe aufheben. Das bestätigt einen wesentlichen Teil der Intuition des Autors auch für beliebig viele Schritte.

Warum genügt das noch nicht? Eine Rückkehr verlangt links nur dann null, wenn $A=2k$. Bei weniger Halbierungen steht links selbst eine positive Differenz. Der Ausgleich, den ein anderer Zyklus leisten müsste, bestünde also darin, dass der gesamte Fehlbetrag gegenüber $4^k$ genau dem geringeren Bedarf an Halbierungen entspricht. Die Vermutung des Autors gewinnt damit eine prüfbare Form.

**Offene Zusatzbehauptung.** Jeder positive ganzzahlige Zyklus hat im Mittel mindestens zwei Halbierungen pro ungeradem Schritt.

**Bedingte Folgerung.** Unter dieser Voraussetzung ist die linke Seite nichtpositiv, die rechte nichtnegativ. Beide verschwinden, und alle $x_i$ sind 1. Umgekehrt hätte die bekannte Bahn als einzige Bahn mit periodischer Rückkehr stets $A=2k$. Die Zusatzbehauptung ist damit äquivalent zum Ausschluss aller weiteren positiven Zyklen. Sie benennt den gesamten fehlenden Schritt. Sie als eigenständige Begründung zu verwenden, wäre zirkulär.

### Was die Ganzzahligkeit leisten müsste

Die erste Darstellung der Rekursion verfolgt die addierten Einheiten. Die bei Index $j$ hinzugekommene Größe $2^{S_j}$ wird noch $k-1-j$ Mal verdreifacht. Also gilt für jede Rückkehr

$$
D x_0=B,\qquad
D=2^A-3^k,\qquad
B=\sum_{j=0}^{k-1}3^{k-1-j}2^{S_j}.
$$

Die strikte Positivität von $B$ erzwingt $D>0$. Die fehlende Homogenität hat für jede fest gewählte Folge von Halbierungszahlen eine starke Konsequenz. Die affine Abbildung $x\mapsto(3^kx+B)/2^A$ besitzt höchstens einen Fixpunkt, weil $2^A\ne3^k$. Eine proportionale Familie von Lösungen desselben Musters ist ausgeschlossen. Damit haben wir Eindeutigkeit **für jedes vorgegebene Muster**. Über die Zahl der Muster mit einer ganzzahligen Lösung ist damit noch nicht entschieden.

Für $D>0$ ist $D\mid B$ sogar hinreichend. Sei $B_i$ die Summe für die bei $a_i$ beginnende zyklische Verschiebung der Exponentenfolge, mit $B_k=B_0=B$. Jedes $B_i$ ist ungerade, weil genau sein erster Summand ungerade ist. Verschieben der Summe ergibt

$$
3B_i+D=2^{a_i}B_{i+1}.
$$

Der Term $-3^k$ in $D$ beseitigt den ersten Summanden von $3B_i$. Der Term $2^A$ liefert nach dem Ausklammern von $2^{a_i}$ den neuen letzten Summanden. Weil $D$ ungerade ist, folgt aus $D\mid B_i$ auch $D\mid B_{i+1}$. Die Quotienten $B_i/D$ sind dann positive ungerade ganze Zahlen und erfüllen die Schrittgleichungen mit exakt den verlangten Halbierungszahlen. Die Notwendigkeit der Teilbarkeit folgt bereits aus $Dx_0=B$.

Damit lautet das offene Lemma für jede Länge $k\ge1$ und jede Folge positiver ganzer Exponenten mit $D>0$

$$
D\mid B\quad\Longrightarrow\quad a_0=a_1=\cdots=a_{k-1}=2.
$$

Wie fein die Teilbarkeitsfrage ist, zeigen drei Anordnungen derselben vier Einsen und zwei Dreien. Jedes Mal ist $k=6$, $A=10$ und $D=295=5\cdot59$.

| Halbierungen in ihrer Reihenfolge | $B$ | $\gcd(B,D)$ | Gekürzter Start $B/D$ |
|---|---:|---:|---:|
| $(1,1,1,1,3,3)$ | 761 | 1 | $761/295$ |
| $(1,1,1,3,1,3)$ | 905 | 5 | $181/59$ |
| $(1,1,3,1,1,3)$ | 1121 | 59 | $19/5$ |

Die zweite Anordnung lässt den Faktor 5 verschwinden, die dritte den Faktor 59. Die letzte Zeile wiederholt zweimal die rationale Periode aus Kapitel 5. Alle drei Kandidaten schließen rational, keiner ist ganzzahlig. Die unterschiedlichen Kürzungen zeigen, welche Information bei der Beschränkung auf Mittelwerte verlorengeht. In jeder Zeile sind die Additionen positiv und die Vorschrift ist dieselbe. Welche Teiler sie gemeinsam hervorbringen, hängt von der Reihenfolge ab.

Ein erster allgemeiner Erfolg ist im [Prüfbericht, § 6, Schritt 2](PRUEFBERICHT_PLUS_EINS.md#L256-L273) dokumentiert. Bei $k-1$ Einsen und dem letzten Exponenten $A-k+1$ ist $B=3^k-2^k$. Für $k\equiv3$ und $A\equiv1$ modulo 4 ist $D$ durch 5 teilbar, während $B$ den Rest 4 lässt. Das schließt diese ganze Familie aus. Eine entsprechende Begründung für alle anderen Anordnungen bleibt ausstehend.

### Ein einziger Beweis könnte beide globalen Fragen entscheiden

Die beiden offenen Verhaltensklassen verpflichten niemanden zu zwei getrennten Beweisen. Für jedes ungerade $x_0>1$ würde bereits ein endlicher Abschnitt mit

$$
\sum_{i=0}^{k-1}\left(a_i-\log_2(3+1/x_i)\right)>0
$$

genügen. Die Summe ist nach der Produktgleichung genau $\log_2(x_0/x_k)$. Ihre Positivität bedeutet also $x_k<x_0$. Jede gerade Zahl größer als 1 sinkt sofort. Starke Induktion über den Startwert würde dann jede Bahn zur Eins führen. Umgekehrt liefert jede Bahn zur Eins für ihren ungeraden Start größer als 1 einen solchen Abschnitt.

Hier wird die philosophische Forderung nach einer einheitlichen Erklärung mathematisch konkret. Gesucht wäre ein Grund dafür, dass die tatsächlichen Restklassen jeder Bahn irgendwann genügend Halbierungen erzwingen. Die Formel gibt das Ziel exakt an. Sie garantiert noch keinen Zeitpunkt, an dem es erreicht wird.

### Erster algebraischer Nicht-Null-Beweisversuch

Kann die Wahl des kleinsten Zykluswerts den fehlenden Ausschluss erzwingen? Das Minimum $N$ eines positiven Zyklus ist ungerade, da ein gerades Minimum im nächsten Schritt halbiert würde. Für die kleinste Periode $k$ unter $U$ wären $x_0=N$, alle $x_j>N$ für $0<j<k$ und $x_k=N$. Für jeden tatsächlich durchlaufenen Abschnitt gilt mit den Größen aus diesem Kapitel

$$
R_k(N)=U^k(N)-N,\qquad
\Delta_k(N)=2^A R_k(N)=B-(2^A-3^k)N.
$$

Ein positiver Rest verfehlt das Minimum zum betrachteten Zeitpunkt. Ein negativer Rest widerlegt die Annahme, dass $N$ Minimum der durchlaufenen Periode ist. Genau der Nullrest wäre die Rückkehr. Bei $7\to11\to17\to13\to5$ unter $U$ liefern die Exponenten $(1,1,2,3)$ zunächst $\Delta_1(7)=8$ und schließlich $\Delta_4(7)=-256$. Der lokale Fehlbetrag $7-1$ bleibt derselbe. Die drei echten Zwischenwerte liegen sogar alle über 7.

**Ein Teilergebnis.** Betrachte einen Block $w$ aus $\ell$ positiven Halbierungszahlen mit Summe $H$ und $P=2^H>Q=3^\ell$. Wiederhole ihn $m\ge3$ Mal. Ersetze genau eine Kopie durch eine andere Folge $v$ gleicher Länge und Summe. Für jedes so veränderte Muster ist ein Nullrest ausgeschlossen.

Im unveränderten Muster teilen sich $D=P^m-Q^m$ und die Summe $B(w^m)$ den Faktor

$$
T=\sum_{i=0}^{m-1}P^iQ^{m-1-i},\qquad B(w^m)=T B(w).
$$

Er ist teilerfremd zu 6. Der Austausch ändert $B$ um das Produkt einer Zweierpotenz, einer Dreierpotenz und der Differenz $B(v)-B(w)$. Diese ist ungleich null, denn bei der ersten abweichenden Präfixsumme tritt die kleinere Zweierpotenz mit ungeradem Koeffizienten genau einmal auf. Beide Blocksummen sind kleiner als $PQ<P^2<T$, wie das Abschätzen jedes $2^{S_j}$ durch $P$ und Summieren der Dreierpotenzen zeigt. Die Differenz ist folglich kein Vielfaches von $T$. Daher kann $D$ die veränderte Summe nicht teilen.

Die Wahl des Minimums hat eine weitere exakte Folge. In einer kleinsten anderen Periode sind die $k$ ungeraden Werte verschieden und keiner ist durch 3 teilbar. In der nach Größe sortierten Liste haben Nachbarn mindestens Abstand zwei. In jeder Gruppe von sechs aufeinanderfolgenden ganzen Zahlen stehen nur zwei Stellen zur Verfügung. Der Bericht nutzt diese Abstände in der Produktgleichung und beweist

$$
(N-2)\bigl(2^{9A}-3^{9k}\bigr)<3k\,3^{9k}.
$$

Bei vorgegebenem $k$ und $A$ begrenzt dies die Größe eines möglichen Minimums. Eine von der Periodenlänge unabhängige Unmöglichkeit folgt daraus bisher nicht.

Der [Forschungsbericht zum Nicht-Null-Beweisversuch](BEWEISVERSUCH_NICHT_NULL.md) verallgemeinert diesen Ausschluss. Für beliebige Muster bleibt offen, weshalb die positiven Reste aller echten Anfangsabschnitte einen abschließenden Nullrest verhindern sollten.

## 10. Schlussbetrachtung: Was erklärt die Eins, und was bleibt logisch zu zeigen?

### A. Mathematische Bewertung

Die Eins ist der einzige positive ganzzahlige Wert, bei dem der ungerade Schritt den Faktor vier erreicht. Sie liefert den einzigen Zyklus mit genau einem ungeraden Wert und den einzigen Zyklus mit durchschnittlich mindestens zwei Halbierungen pro ungeradem Schritt. Die Differenz $x-1$ lässt sich ohne Verlust über jede endliche Folge von Schritten verfolgen. Gerade diese vollständige Rechnung zeigt, welcher Term bei einer anderen Zahl von Halbierungen übrig bleibt.

Für einen allgemeinen Zyklenausschluss wäre zu beweisen, dass dieser Term bei einer positiven ganzzahligen Rückkehr stets verschwindet. Gleichwertig wäre der Nachweis, dass $D$ nur bei lauter Zweien die gewichtete Summe $B$ teilt, sofern $D>0$. Für die volle Vermutung bleibt zusätzlich der Fall unbeschränkter Bahnen zu erfassen. Der in Kapitel 9 formulierte Abstiegssatz würde beide Aufgaben lösen.

### B. Mathematisch-philosophische Bewertung

Die Frage des Autors trifft einen empfindlichen Punkt der mathematischen Verständigung. Wer eine Erklärung für unzureichend hält, sollte sagen können, wo ihre Kraft endet. Hier lässt sich dieser Ort angeben. Auf die Frage, warum sich der Weg über die Eins schließt, antwortet die Identität $3\cdot1+1=4$ vollständig. Auf die Frage, warum sich jeder geschlossene Weg über die Eins führen lassen müsste, antwortet erst ein Satz über sämtliche möglichen Halbierungsmuster.

Die Formulierung **„nicht anerkannter Beweis“** würde nahelegen, dass die Gültigkeit bereits feststeht und ihre Anerkennung ausbleibt. Nach dem vorliegenden Befund trifft **„als unvollständig beurteilter Beweisansatz“** die Sachlage genauer. Diese Bewertung lässt die philosophische Herausforderung bestehen. Sie verpflichtet die Kritik, einen inhaltlichen Grund für ihr Urteil zu liefern, und den Ansatz, die Reichweite seiner Erklärung zu bestimmen.

Die Eins erklärt, warum das größtmögliche Verhältnis den bekannten Kreis schließt. Das Paradoxon löst sich, sobald man fragt, weshalb ein Kreis überhaupt das größtmögliche Verhältnis benötigen sollte. Aus der Frage nach Anerkennung ist damit eine präzise Frage an die Arithmetik geworden.

## Literatur und Projektquellen

- Lorenz Halbeisen und Norbert Hungerbühler (1997). [Optimal bounds for the length of rational Collatz cycles](https://www.math.ch/norbert.hungerbuehler/publications/Optimal_bounds_for_the_length_of_rational_Collatz_cycles.pdf). *Acta Arithmetica* 78 (3), insbesondere S. 227–229, Lemmata 1–2. Der ungerade Zweig enthält dort eine Halbierung. Ein Block mit $a_i$ Halbierungen zählt dort als $a_i$ Schritte, hier als ein Schritt von $U$ oder $a_i+1$ Schritte von $C$.
- Gila Hanna (1990). [Some Pedagogical Aspects of Proof](https://doi.org/10.1007/BF01809605). *Interchange* 21 (1), S. 6–13.
- Imre Lakatos (1963). [Proofs and Refutations (I)](https://doi.org/10.1093/bjps/XIV.53.1). *The British Journal for the Philosophy of Science* 14 (53), S. 1–25, insbesondere § 3.
- Terence Tao (2019). [Almost all orbits of the Collatz map attain almost bounded values](https://arxiv.org/abs/1909.03562). arXiv:1909.03562, Theorem 1.3 und § 1.2.
- William P. Thurston (1994). [On Proof and Progress in Mathematics](https://arxiv.org/abs/math/9404236). arXiv:math/9404236, insbesondere § 4.
- Stevan Menicanin. [Collatz-Vermutung – Mathematische Struktur und universelle Konvergenz](27JanuarCollatzSchrankeDe.pdf). Historische Fassung 3.1, Februar 2025. Die frühere Beweisbehauptung wird in dieser Abhandlung überprüft. Die in Kapitel 6 verlinkten Revisionen dokumentieren die Entwicklung seit der [ersten Fassung](https://github.com/Clickybunty/Collatz/tree/cdd8c425a842adf273bb06ae5950e4956ac91315).
- Projektarchiv *Collatz*. [Was das +1 über positive Collatz-Zyklen verrät](PRUEFBERICHT_PLUS_EINS.md), [Prüfprogramm](pruefe_plus_eins.py) und [gefilterte Messdaten](filtered_collatz_results.csv), Stand [9813cf9](https://github.com/Clickybunty/Collatz/tree/9813cf9a62eb6166a0e23a2b1dec8c3ed9df8f43).
