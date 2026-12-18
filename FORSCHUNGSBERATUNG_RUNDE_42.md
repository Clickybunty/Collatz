# Wissenschaftliche Forschungsberatung · Runde 42

**Stevan Menicanin · Beratungsstand 18. Dezember 2026.** Grundlage ist main bei 8ccaaba81f5e7f4923c06b0b441244e96ecb67aa. [Strategie und Abnahmekriterien](COLLATZ_RUNDE42_STRATEGIEVORSCHLAG.md). Die Freigabe zur Durchführung steht aus. Die folgenden kurzen Herleitungen dienen der Auswahl von Forschungsfragen. Sie wurden in dieser Beratung weder in Lean implementiert noch durch eine neue Suchkampagne geprüft.

## Urteil

Ich empfehle zwei getrennte Beweisziele. Für die vollständige Vermutung ist die entscheidende Frage, ob ein kleinerer Start in dieselbe Bahn einmünden muss. Für den Zyklusausschluss ist die aussichtsreichste Kopplung die Beschränkung, wie viele kleine Zustände **gleichzeitig verschiedene spätere Bilder** haben können. Sie kann die Kompensation aus Runde 41 unabhängig von der Länge begrenzen.

Eine Grundannahme der vorgeschlagenen Suche würde ich verwerfen. Ein fehlender Rest in der Komponente der Eins kann die Trennung nicht erklären. Nach dem Satz von Monks trifft **jede** Komponente **jede** nichtkonstante positive arithmetische Progression. Auch eine hypothetische zweite Komponente müsste alle diese Tests bestehen. Die Höhe, der Zeitpunkt und die Identität eines Treffers sind entscheidend.

## 1 · Drei Abbildungen und zwei Ziele

T bezeichnet hier die klassische Funktion aus dem Auftrag, im Repository C. Für Literaturvergleiche sei S der Kurzschritt mit $S(x)=(3x+1)/2$ auf ungeraden und $x/2$ auf geraden Zahlen. U geht zwischen ungeraden Zuständen. Eine U-Kante der Tiefe a dauert $a+1$ T-Schritte oder a S-Schritte. Die gestrichene Zwischenzahl $3x+1$ ist gerade. Jeder T-Schritt verbindet auch im ungerichteten S-Graphen zwei zusammenhängende Punkte, weil $3x+1$ und x nach einem S-Schritt zusammenfallen, falls x ungerade ist. Umgekehrt ist jeder S-Schritt ein T-Weg. Die Komponenten stimmen überein. Nach Entfernung gerader Vorläufe erhält man den U-Graphen auf den ungeraden Punkten. Einzelne Bahnlängen und direkte Vorfahrenmengen muss man umrechnen.

**Elementare Äquivalenz.** Induktion über j gibt $R_j=\{n>0:\exists i\le j,\ T^i(n)=1\}$. Im Induktionsschritt sind die beiden angegebenen Vorgängertypen vollständig. Also ist $R=\mathbb N_{>0}$ genau die volle Collatz-Vermutung. Auch $n\in R\iff T(n)\in R$, einschließlich n=1 wegen $1\to4\to2\to1$. Dasselbe gilt für F. Zwei Vorwärtsbahnen schneiden sich genau dann, wenn die Punkte in derselben schwachen Komponente liegen. Bahnschnitt ist transitiv, da zwei Treffpunkte auf der mittleren Bahn zeitlich geordnet sind. Er enthält jede Kante, und ein gemeinsamer Nachfolger liefert einen ungerichteten Weg.

Jede beschränkte positive Bahn wiederholt einen Wert. Eine Komponente mit Zyklus hat genau einen Zyklus. Ohne Zyklus sind alle Bahnen injektiv und verlassen jedes endliche Anfangsintervall endgültig. Vorläufer und rückwärts angehängte Bäume können in beiden Betrachtungen beliebig groß sein. Rückwärtsentfaltung kann einen Zyklusknoten mehrfach zeigen. Die Ebene der Pfade und die Menge verschiedener Werte sind getrennt zu zählen.

[Bridge39](formal/lean/CollatzFormal/Bridge39.lean) und [Cut41](formal/lean/CollatzFormal/Cut41.lean) behandeln zusätzliche endliche Perioden. Das Fehlen einer endlichen abgeschlossenen Menge oberhalb der Eins schließt unbeschränkte Komponenten nicht aus. [Lifts.emptyExceptional](formal/lean/CollatzFormal/Lifts.lean) erfasst das volle Ziel durch das Fehlen ungerader Starts über eins mit $3^j2^{A_j}\le10^j$ für alle j. Diese engere Präfixmenge E aus [Runde 22](COLLATZ_AUSNAHMEMENGE_RUNDE_22.md) ist von F zu unterscheiden. F ist unter allen Vorgängern abgeschlossen, E verlangt zusätzlich jedes Präfixbudget.

## 2 · Vollständige lokale Rückwärtsrechnung

Bei T ist $2y$ immer Vorgänger, $(y-1)/3$ genau für $y\equiv4\bmod6$. Damit hat jede positive Zahl Ausgangsgrad eins und Eingangsgrad eins oder zwei. Bei U sei y positiv ungerade. Setze $P_a(y)=(2^ay-1)/3$.

|y modulo 3|erlaubte a|Zahl der U-Vorgänger|
|---|---|---|
|0|keine|0|
|1|2,4,6,…|unendlich|
|2|1,3,5,…|unendlich|

Die Kongruenz $2^ay\equiv1\bmod3$ genügt. Der Quotient ist positiv ungerade und die Bewertung von $3P_a(y)+1$ ist exakt a. Soll der Vorgänger selbst einen U-Vorgänger haben, muss $2^ay\not\equiv1\bmod9$ gelten. Für r≥1 gilt genauer $3^r\mid P_a(y)\iff2^ay\equiv1\bmod3^{r+1}$. Die zulässigen Tiefen sind keine frei wählbare Verteilung im tatsächlichen Zyklus.

Mit kleinster Tiefe $a_0$ gilt
$$p_j=P_{a_0+2j}(y)=4^jp_0+(4^j-1)/3,\qquad p_{j+1}-p_j=3p_j+1=2^{a_0+2j}y.$$
Die affine Verschiebung $3p_j+1$ wächst exakt um Faktor vier. Für y=7 sind dies 9,37,149,597,2389 als p-Werte. Die Werte 9 und 597 beenden den ungeraden Rückwärtsast. Klassische Verdopplungen bleiben möglich. Bis X gibt es genau so viele Vorgänger wie Indizes $j\ge0$ mit $4^j2^{a_0}y\le3X+1$. Für unterschiedliche y sind unmittelbare U-Fasern disjunkt. Allgemeiner gilt bei $b\ge a$ für einen Punkt mit $U^a x=y$ und $U^b x=z$ zwingend $U^{b-a}y=z$. Gilt diese Gleichung, ist die ganze erste Faser in der zweiten enthalten. Gleiche Ziele und ungleiche Längen benötigen eine Periode am Ziel für eine nichtleere Überlappung.

**Restklassen einer Faser.** Modulo $3^r$ durchläuft p jede Klasse genau einmal pro $3^r$ Schritten. Denn $p_{j+h}-p_j=2^{a_0+2j}y(4^h-1)/3$ und $v_3(4^h-1)=1+v_3(h)$. Letzteres folgt durch Kubieren eines Werts $1+3u$ und Abspalten des dreierfreien Exponenten über die geometrische Summe. Modulo $2^r$ stabilisiert sich p ab $a_0+2j\ge r$ auf $-3^{-1}$. Für Primzahlen $p\ge5$ hat die Folge modulo $p^r$ die Periode $\operatorname{ord}_{p^{\max(0,r-v_p(y))}}4$ mit Periode eins bei Modul eins. Dies folgt direkt aus der Differenzformel. Für zusammengesetzte Moduln müssen alle Teilbedingungen durch **denselben** Index j erfüllt sein. Nach der binären Anfangsphase sind die Indexbedingungen per verallgemeinertem chinesischem Restsatz verträglich genau bei Übereinstimmung modulo der jeweiligen Perioden-ggT. So kann eine einzelne Faser viele Klassen auslassen, obwohl die Komponente alle trifft.

**Wiederholte Umkehr.** Schreibe w in Vorwärtsreihenfolge, Länge b, Summe A und Offset $B_0=0,\ B_{i+1}=3B_i+2^{A_i}$. Dann ist
$$z=(2^Ay-B_w)/3^b.$$
Für positive Tiefen, ungerades y und positiven ganzzahligen z erzwingt [maskIff](formal/lean/CollatzFormal/Mask.lean) den ganzen Weg samt Tiefen. Die ternäre Endklasse ist eindeutig. Eine fortsetzbare Wurzel verlangt zusätzlich $3^{b+1}\nmid2^Ay-B_w$. Mit $z\le X$ ist bei festem b der Raum endlich, etwa weil $U^i(z)\le2^iX$ und jede Tiefe durch den jeweiligen Rohwert begrenzt ist. Im unbeschränkten Baum besteht kein fester Abschneidepunkt.

## 3 · Welche Minima welche Eigenschaften besitzen

|Objekt|Zwingend|Unzulässige Übertragung|
|---|---|---|
|$N=\min F$ bei nichtleerem F|Alle kleineren Zahlen erreichen 1. Jeder Punkt in seiner Komponente ist mindestens N.|N muss weder periodisch noch als ungerader Wert dreierfrei vorausgesetzt werden.|
|M Minimum einer fremden Komponente|Jeder Vorfahr jedes Bahnpunktes ist mindestens M.|Kleinere Punkte anderer Komponenten müssen nicht nach 1 gelangen.|
|Z Minimum eines zusätzlichen U-Zyklus|Dreierfrei als U-Bild, primitive Umlaufwerte verschieden, exakte Rückkehr.|Ein seitlicher Vorgänger kann kleiner als Z sein.|
|Vorläufer oder einzelne unbeschränkte Bahn|Ab einer Wiederholung folgt Periodizität. Bei unbeschränkter Bahn sind alle Glieder verschieden.|Ränder eines geschlossenen Worts und Produktgleichheit stehen nicht zur Verfügung.|

Für N und M gilt Ungeradheit durch Halbierung und Rest 3 modulo 4 wegen des sofortigen U-Abstiegs bei Tiefe mindestens zwei. Außerdem entfällt Rest 2 modulo 3, denn $(2M-1)/3$ wäre ein kleinerer Vorgänger. Bei $M\equiv4\bmod9$ liefern rückwärts die Tiefen zwei und eins den kleineren Wert $(8M-5)/9$. Beispiel $27\to41\to31$ unter U. Damit entfallen weitere Starts schon vor der Vorwärtsrechnung. Bei $3\mid M$ kann die Untersuchung an $U(M)$ fortgesetzt werden. Aus Dreierfreiheit von $U(M)$ folgt keine Dreierfreiheit von M. Ein ungerades Vielfaches von drei kann Vorläufer sein. Für ein bloßes Zyklusminimum sind die zwei neuen Ausschlüsse durch kleinere seitliche Vorgänger unzulässig.

Bei einer unbeschränkten Ausnahmekomponente ist das Minimum der Komponente ein Vorwärtsstart, dessen Bahn niemals darunter fällt. Dasselbe gilt für das globale Minimum von F auch dann, wenn seine Bahn später einen Zyklus erreicht. Die stärkere Aussage, jedes Element von F besitze diese Eigenschaft relativ zu sich selbst, scheitert schon an seinen Verdopplungen.

## 4 · Ausbreitung, Dichte und Überdeckung

Jede Ausnahme erzwingt alle ihre Verdopplungen. Zu jeder Skala $X\ge N$ liegt eine davon in $[X,2X)$. Jeder Ausnahmestart führt nach endlichem geraden Vorlauf und spätestens einer U-Kante zu einem ungeraden dreierfreien y in F. Von y aus kann man in jedem Schritt die ersten drei zulässigen Tiefen ab zwei nehmen. Genau zwei Vorgänger sind dreierfrei, beide größer als das Ziel und kleiner als $128y/3$ (bei Rest 2 sind die Tiefen 3,5,7). Auf einer festen Ebene b liefern zwei verschiedene Entscheidungen verschiedene Werte, da der Endpunkt seinen gesamten Vorwärtsweg bestimmt. Damit mindestens $2^b$ Werte bis $(128/3)^b y$. Striktes Wachstum auf den gewählten Ästen verhindert dort auch Wiederholung der Wurzel. Die Schranke ist elementar und viel schwächer als die Literatur.

[Krasikov und Lagarias](https://arxiv.org/pdf/math/0205002) geben für festes positives $3\nmid y$ mindestens $X^{0.84}$ verschiedene Starts bis X für hinreichend großes X, deren Kurzbahn y erreicht. Jeder solche Start liegt bei $y\in F$ in F. Die Schwelle ist hier nicht als gleichmäßig in y anzusetzen. Die gleiche Aussage für y=1 ist mit zwei disjunkten Mengen verträglich. Eine hinreichende Gegenrichtung wäre $\#(F\cap[1,X])=o(X^{0.84})$ oder auch eine Folge beliebig großer X mit Anzahl strikt unter $X^{0.84}$. Ohne eigenständigen Beweis ist das bereits eine Umformung des Gesamtziels.

[Monks](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf) beweist, dass jede nichtkonstante arithmetische Progression positiver Zahlen jede Komponente trifft. Durch Verschieben des Anfangs folgen beliebig große Treffer. Das gilt auch für R und für jede hypothetische fremde Komponente. Vollständige Überdeckung **einer ganzen** positiven Progression durch R würde deshalb genügen. Ein Vertreter in jeder Klasse, selbst für jeden Modul, genügt nicht. Beispielsweise treffen die Mengen mit geradem bzw. ungeradem $\lfloor\log_2 n\rfloor$ beide jede Progression unendlich oft, weil sie beliebig lange Intervalle enthalten. Diese künstlichen Mengen demonstrieren nur die Quantorenlücke, sie sind nicht T-abgeschlossen. Auch Dichte eins erlaubt eine unendliche Ergänzung, etwa die Quadrate.

**Induktion.** Ein kleinerer Start $z<n$ mit $T^a z=T^b n$ für jedes $n>1$ genügt durch starke Induktion. Umgekehrt erlaubt universelle Rückkehr z=1. Bitlängenabstieg genügt ebenso, ist aber für einzelne Schritte strenger. Eine endliche Restklassenzerlegung muss echte Zeugen mit kleinerem Rang je Vertreter liefern. Die Klasse $n=2^m-1$ wächst für die ersten $m-1$ U-Schritte, weil $U^i(n)+1=3^i2^{m-i}$ für $i<m$. Damit scheitert ein festes Vorwärtsfenster für direkten Abstieg. Dieser Einwand allein widerlegt keine Strategie mit seitlicher Einmündung.

## 5 · Asymmetrie und tatsächliche Zusatzinformation

Für eine zulässige Tiefe gilt $P_a(y)-y=((2^a-3)y-1)/3$. Bei a=1 ist die Differenz negativ, bei a=2 gleich $(y-1)/3$ und nur für y=1 null, bei a≥3 positiv. Für y=1 sind allein gerade Tiefen erlaubt. Bei einem festen Paar $x=P_a(y)$ ist $P_a(y)-y=x-y$ genau die Negation der Vorwärtsdifferenz. Der Vergleich mit idealem $4x$ benutzt einen anderen Bezugspunkt. Die relative Rückwärtsabweichung bei a=2 ist $(y-1)/(3y)$, also die bekannte Drittelgröße am **Ziel** y.

Mit den Bezeichnungen von [Runde 40](COLLATZ_RUNDE40_FEHLERFORTPFLANZUNG.md) und [Runde 41](COLLATZ_RUNDE41_STAUBKORN.md) gilt
$$2^{A_j}(x_j-N)=(4^j-2^{A_j})N-L_j=B_j-(2^{A_j}-3^j)N,\quad
1-N/x_j=(x_j-N)/x_j.$$
Die gewichtete Fehlersumme $L_j$ bleibt positiv bei Quellen über eins. Die Umkehr derselben Kanten bringt keine zweite frei addierbare Abweichung. Für ein geschlossenes Wort ist $1+c/N=2^A/3^k$ exakt. Ein eigenständiger Gewinn entsteht durch konkurrierende Vorgänger bei Komponentenminimalität oder durch die Unmöglichkeit mehrfach belegter Bilder auf einem Zyklus. Beides wird im [Strategieentwurf](COLLATZ_RUNDE42_STRATEGIEVORSCHLAG.md) getrennt entwickelt.

## 6 · Literaturprüfung und Übertragbarkeit

Die genannten Arbeiten verwenden teils S, teils andere Konventionen. Es handelt sich um Quellenprüfung, ohne externen Lean-Neuaufbau. Kein Prioritätsanspruch.

|Quelle|Übertragbarer Inhalt|Grenze|
|---|---|---|
|[Applegate und Lagarias, On the Distribution of 3x+1 Trees](https://websites.umich.edu/lagarias/doc/3x%2B1trees.pdf)|Inverse Bäume und Entfernung der Dreieräste, Extremdaten bis Tiefe 30.|Blätter bei fester Tiefe sind keine Höhenüberdeckung. Verzweigungsmodelle liefern keine deterministische Bahn.|
|[Krasikov und Lagarias, Bounds for the 3x+1 Problem using Difference Inequalities](https://arxiv.org/abs/math/0205002)|Computergestützte untere Zählschranke für den inversen Orbit eines festen dreierfreien Ziels.|Kein oberer Ausnahmesatz und keine positive Dichte daraus.|
|[Kenneth G. Monks, The sufficiency of arithmetic progressions](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf)|Jede Progression ist hinreichend über Bahnschnitt.|Treffer in einer Komponente sind keine Treffer auf jedem ausgewählten Vorwärtsast.|
|[K. Monks et al., Strongly sufficient sets](https://arxiv.org/pdf/1204.3904), §§3–6|Satz 4.1 begrenzt für dreierfreie Wurzeln die Zahl inverser ungerader Kurzschritte zu vorgegebenen Progressionen. Satz 6.4 erzwingt 20 modulo 27 auf divergenten Kurzbahnen und nichttrivialen Zyklen.|Keine entsprechende kleine Wertgrenze. Ein gerader S-Treffer kann zwischen U-Zuständen liegen. Für U gegebenenfalls $2^r x\equiv20\bmod27$ mit der tatsächlichen Resttiefe verwenden.|
|[Terras, 1976](https://doi.org/10.4064/aa-30-3-241-252) und [Bernstein–Lagarias, 1996](https://doi.org/10.4153/CJM-1996-060-x)|Binäre Paritätskodierung zur Zählung von Kurzschrittwörtern.|Ein unendlicher zweieradischer Code ist nicht automatisch ein positiver natürlicher Start.|
|[Garcia und Tal, 1999](https://matwbn.icm.edu.pl/ksiazki/aa/aa90/aa9033.pdf) und [Diskussion zur Kehrwertsummierbarkeit](https://mathoverflow.net/questions/513539/is-it-known-that-a-divergent-collatz-trajectory-must-have-summable-reciprocals)|Dünnheit einzelner Orbits, Diskussion von Paritätszählung und Endpunktgrenzen. Direkte methodische Überschneidung mit dem Hauptvorschlag.|Die Forumsdiskussion dient als Hinweis. Keinen dort genannten numerischen Kehrwertgrenzwert übernehmen. Der Strategieentwurf begründet seine eigene schwächere explizite Schranke.|
|[Tao, Almost all orbits](https://arxiv.org/abs/1909.03562)|Für jede gegen unendlich wachsende Funktion f fällt das Minimum für logarithmisch fast alle Starts unter bzw. auf f.|f ist keine feste verifizierte Grenze. Die Ausnahmemenge dieses Satzes ist nicht F.|
|[Automaticity of saturated sets, Theorem 1](https://rstation.ai/problems/collatz/papers/64)|Online-Manuskript über die Trivialität 2- oder 3-automatischer gesättigter Mengen. Hinweis zur Methodenwahl.|Kein hier geprüfter formaler Beweis. Automatizität von R oder F ist nicht gegeben. Keine Abhängigkeit der Vorschläge davon.|
|[Eliahou in Lean](https://github.com/tangentproofs/eliahou-collatz-bounds), [Hercher in Lean](https://github.com/azadveersingh/hercher-lean)|Anschauungsmaterial für injektive Kurzzyklen, Längen und explizite externe Hypothesen. Das erste Projekt nennt Minimum über $2^{40}$ und Mathlib v4.28.0, das zweite führt Verifikationsgrenzen und Simons–de Weger als Voraussetzungen.|Projektspezifische Definitionen und Versionen gegen v4.36.0 abgleichen. Keine Übernahme eines Satzes über die volle Vermutung.|

**Prüfgrenze.** Der direkte Volltextabruf des Garcia–Tal-PDF für die Suche nach Korollar 1 schlug fehl. Zur Einordnung wurden der indexierte Originaltext, die [annotierte Bibliographie von Lagarias, Eintrag 71](https://citeseerx.ist.psu.edu/document?doi=6d7b59f2ab6bdd8de7bcc78fe5ec180852bafcc0&repid=rep1&type=pdf) und die verlinkte Fachdiskussion herangezogen. Aus dem Korollar wird hier keine konkrete Konstante übernommen. Die Rubrik über arithmetische Überdeckungen behandelt hinreichende Mengen und die Zerlegung in Restklassen. Eine bereits verifizierte vollständige Überdeckung aller Starts durch Abstiegszertifikate wurde in den geprüften Quellen nicht gefunden.

## 7 · Antworten A bis N

|Frage|Einschätzung|
|---|---|
|A · Wechsel|Sinnvoll bei gleichzeitiger Bindung von Höhe, Bild und Zeitpunkt. Bloße Kantensymmetrie ist erschöpft.|
|B · Bestand|[21](COLLATZ_RUECKKEHRSTRUKTUR_RUNDE_21.md) behandelt R, [22](COLLATZ_RUECKWAERTSSTRUKTUR_RUNDE_22.md) trennt E von F, [24](COLLATZ_GEOMETRISCHE_STRUKTUREN_RUNDE_24.md) enthält die Vorgängerrekursion. Runden 39–41 decken Wortabschluss, Höhen, Restträger und Fehlerbilanzen ab.|
|C · Ausschlusskraft|Mehrfachbilder plus Paritätszahl, kleinere Seiteneinmündung plus Komponentenminimum, gemeinsame binäre und ternäre Klassen plus enges Wertintervall.|
|D · Angreifbare Eigenschaft|Jeder Vorfahr jedes Bahnpunkts eines Komponentenminimums muss über oder auf derselben Mindesthöhe liegen.|
|E · Kompensation|Die Injektivität späterer Bilder begrenzt die Kehrwertmasse. Für Untergrenzen müssen tatsächlich notwendige Besuche in kleinen Höhen bewiesen werden.|
|F · Ausbreitung|Sie erzwingt viele Ausnahmezahlen, auch in allen Progressionen. Die seitlichen Äste sind nicht Teil des Zyklusprodukts.|
|G · Dichte|Ein Widerspruch braucht eine obere Schranke für genau dieselbe Menge. Die dünne einzelne Bahn und der breite Vorfahrenbaum sind vereinbar.|
|H · Kritik|Ein fehlender Rest in R ist ausgeschlossen. Verdoppelte Fehlerbilanzen sind redundant. Komponentenminimum und Zyklusminimum gleichzusetzen ist unbegründet.|
|I · Gegenproben|1, 7, 27→41→31, 113 rational, das ganzzahlige 3x+5-Modell, 7279, 559 Schritte und freie Restzeugen.|
|J · Eigene Ergänzung|Höhenabhängige Belegung verschiedener Bildfasern und die daraus folgende längenunabhängige Kompensationshülle.|
|K · Erstes Lemma|Die endliche Schalenabschätzung im Strategieentwurf, danach die preiswerte Erkennung eines kleineren seitlichen Starts.|
|L · Leitung|Zuerst die wirkliche Orbitmasse begrenzen, dann bidirektionale Fenster und getrennt das Komponentenminimum behandeln.|
|M · Lean|Stufeninduktion, F-Sättigung, Vorgängerformeln, Faserstreichung, Paritätsinjektion, Schalenrechnung und endliche Produktschranken sind konkrete Ziele.|
|N · Begrenzung|Zwei tragende Beweisketten und ein begrenzter Vergleich mit Runde 41. Abbruch- und Abnahmekriterien im [Entwurf](COLLATZ_RUNDE42_STRATEGIEVORSCHLAG.md).|

**Entscheidungsvorlage.** Ich empfehle die Freigabe eines begrenzten Programms mit zwei verschiedenen Zielaussagen. Die vollständige Verbindung zur Eins bleibt offen. Der nachweisbare Erkenntnisgewinn kann bereits in einem längenunabhängigen Kompensationssatz oder dem Ausschluss einer Klasse von Trennverfahren liegen.
