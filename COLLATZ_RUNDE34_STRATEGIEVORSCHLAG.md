# Strategie vor Runde 34 · Wie viel Positivität lässt sich lokal erzwingen?

Mathematische Anlage zur [Entscheidungsvorlage](FORSCHUNGSBERATUNG_RUNDE_34.md). Bezugsstand ist [712ffe1](https://github.com/Clickybunty/Collatz/tree/712ffe107f956e2a0b2ba7d76d7f293a3b800bc4). Beschränkte Vorprüfung der vorgeschlagenen Fragestellungen. Keine neue Wortsuche, keine Änderung der bisherigen Beweise oder Lean-Module. Bewiesene Vorrechnungen, Vorschläge für neue Projektsätze und offene Suchziele sind getrennt. Es wird keine externe Neuheit beansprucht.

## 1. Was Schnitt 77 tatsächlich benötigt

Für $D_i=2^{a_i}$ sei $e_i=D_ix_{i+1}-3x_i-1$. Exakte Schritte haben $e_i=0$. Der Zuwachs des relativen Überschusses aus [Runde 33](COLLATZ_RUNDE33_PLUS_EINS_GITTER.md) ist positiv genau für $1+e_i>0$. Für ganzzahlige Zustände ist der Fehler ohnehin ganzzahlig. Das Vorzeichen wird dann zu $e_i\ge0$. Für reelle Fehler ist $e_i>-1$ schwächer. Vergleiche mit dem geschlossenen positiven Orthanten benutzen deshalb ausdrücklich das ganzzahlige Modell oder dessen bereits ganzzahlig verschärfte Relaxation.

### Eine kürzere Herleitung als in der vollständigen Tabelle

Bei den zwei Tiefen 1 gilt für einen gemeinsamen Fehler

$$2y=3x+1+e,\quad 2z=3y+1+e,\quad 5y=3x+2z,\quad 5e=4z-9x-5.$$

**Mathematische Vorprüfung.** Behalte nur die untere Grenze $x\ge5139$, die obere Grenze $z\le11623$, die beiden Endklassen $x,z\equiv11\bmod12$ und die Ganzzahligkeit von y. Dann ist $x\ge5147,\ z\le11615$. Aus der mittleren Gleichung folgt $5\mid z-x$. Wegen der Endklassen ist $12\mid z-x$, zusammen also $60\mid z-x$. Somit

$$z-x\le60\left\lfloor\frac{11615-5147}{60}\right\rfloor=6420,\qquad
1+e=\frac45(z-x)-x\le5136-5147=-11.$$

Die Schranke ist scharf. Das Tripel $(5147,7715,11567)$ erreicht sie. Es wird nur ein Maximum benötigt. Die vollständige Aufzählung der zwei Fehler aus Runde 33 beantwortet die stärkere Frage nach allen Belegungen.

Entfallen können die Obergrenze von x, die Untergrenze von z, sämtliche eigenen Schranken und Restvorgaben an y sowie gesonderte Ordnungs- und Extremtests, sobald die zwei verwendeten Außengrenzen feststehen. Auch $y\equiv11\bmod12$ folgt dann aus $5y=3x+2z$, da 5 modulo 12 invertierbar ist. Eine separate Ganzzahligkeitsforderung an e ist überflüssig. Die Rolle der Dreier- und Zweierinformationen sitzt in der Schrittweite der Endpunkte.

### Minimalität mit festem Hintergrund

Fixiere positive ungerade ganze $x<y<z$, die beiden Gleichungen mit demselben e und $1+e>0$. In der folgenden Zerlegung sind die sechs übrigen Domänenbedingungen **inklusionsminimal**. Jede Zeile gibt nach Entfernung genau der bezeichneten Bedingung einen Gegenzeugen an. Prüfung durch Einsetzen in die beiden Gleichungen. Die verworfenen y-Domänen gehören nicht zum Hintergrund.

| entfernte Bedingung | x | y | z | e |
|---|---:|---:|---:|---:|
| $x\ge5139$ |5111|7703|11591|72|
| $x\equiv3\bmod4$ |5141|7721|11591|18|
| $x\equiv2\bmod3$ |5139|7715|11579|12|
| $z\le11623$ |5147|7739|11627|36|
| $z\equiv3\bmod4$ |5147|7727|11597|12|
| $z\equiv2\bmod3$ |5147|7723|11587|4|

Mit zwei Fehlern als Hintergrundvariablen kann man $e_1=e_2$ und die gemeinsame Forderung $e_1,e_2\ge0$ als zwei weitere Gruppen aufnehmen. Ohne Gleichheit genügt $(5147,7727,11591)$ mit $(12,0)$. Ohne Vorzeichen genügt das scharfe Tripel mit $(-12,-12)$. Diese acht Gruppen sind relativ zu den beiden Schrittdefinitionen und dem genannten Zustandsbereich minimal. Trennt man auch die Vorzeichen in zwei Atome, ist bei gleicher Fehlerkomponente eines redundant. Das ist keine minimale Kardinalität über alle denkbaren mathematischen Formulierungen.

**Was Ganzzahligkeit bedeutet.** Hält man die beiden Endgitter, lässt aber y und e rational frei, funktionieren $x=5147,z=11615,y=38671/5,e=132/5$. Die strikte Positivität ist erfüllt. Bei ganzzahligem e und ganzzahligen Enden wären $2y$ und $3y$ ganzzahlig, folglich auch y. Daher muss man beide Freigaben zusammen betrachten. Ersetzt man sämtliche Restklassen durch kontinuierliche Intervalle, ist schon $(5147,7721,11582)$ mit Fehler null möglich. Die Behauptung „reelle Fehler allein lösen das Problem“ wäre falsch.

**Verallgemeinerung und Grenze.** Die Verschiebung $N=4991+2^{126}t$ aus Runde 33 liefert bei gleichen lokalen Tiefen und Budgets beliebig große Anker. Die drei Zustände verschieben sich um $3^j2^{126-S_j}t$ für j=77,78,79. Dann sind die Endklassen und die Fehler invariant. Der alte Präfixfehler bei Index 6 bleibt dabei erhalten, wenn das ursprüngliche Präfix übernommen wird. Dies ist eine unendliche Familie lokaler Daten und kein Nachweis einer Familie mit bestandenem Anfang. Die konkreten Zahlen 12 und 24 sind Folge des Gitters und der Intervalllage. Die robuste Aussage ist das negative obere Ende der **erreichbaren** Fehler.

## 2. Die Gitter- und Dualitätsfrage

Für ein festes Wort, eine Rotation, einen Anker und eine feste Wahl aller Restzweige bezeichne $S\subset\mathbb Z^f$ die endliche Menge gemeinsam realisierbarer Fehlervektoren vor der Vorzeichenprüfung. Sämtliche inneren Zustände werden dabei gemeinsam existenziell quantifiziert. Für einen belegten Positivitätsgewinn muss $S\ne\varnothing$ gelten. Ein echter Zyklus liefert $0\in S$, sofern alle verwendeten Bedingungen notwendig sind.

### Eindimensional

Aus $e=r+dm$, $d>0$, $m\in\mathbb Z$, $L\le e\le U$ folgt als kleinster nichtnegativer Kandidat

$$e_* = r+d\left\lceil(\max(0,L)-r)/d\right\rceil.$$

Ist $e_*>U$, ist der Zweig ausgeschlossen. Bei $d=0$ direkt den Einzelwert prüfen. Eine Projektion auf ein Intervall und eine Klasse kann Lücken verdecken. Eine Zusage der Existenz braucht entweder eine exakte Projektion oder einen Lift auf sämtliche gemeinsamen Zustände. Am Schnitt 77 liefert $12\mid e$ allein noch keinen Widerspruch. Erst die Schrittweite 60 für die **Differenz** entfernt den entscheidenden Randbereich.

### Mehrdimensional

Schreibe alle Gleichungen einschließlich modularer Hilfsvariablen als $Mu=b$ mit u ganzzahlig. Bei erfolgreicher Smith-Prüfung parametrisiere alle Lösungen als $u=u_0+Kt$ durch eine ganzzahlige Kernbasis. Die Fehler haben die Darstellung $e=e_0+Bt$. Die Hermiteform gestattet eine günstigere Basis des Bildgitters. Sie ersetzt nicht die Bedingungen $L\le C(u_0+Kt)\le U$ an den übrigen Koordinaten. Mit $e\ge0$ entsteht ein ganzzahliges Polyeder. Mehrere Restzweige ergeben eine Vereinigung solcher Systeme. Getrennte Projektionen dürfen nur als äußere Hüllen benutzt werden.

Bei bekannter lokaler Zweierklasse $v_2(3x_i+1)=a_i$, ungeradem Nachfolger und korrektem Dreier-Eingang gilt $6D_i\mid e_i$. Eine gerichtete Kongruenz modulo m für beide Endpunkte, die den Schritt modulo m erfüllt, liefert zusätzlich $m\mid e_i$. Die kombinierte Weite ist das kgV. Bei gleicher Komponente gilt wieder das kgV der nachgewiesenen Weiten. Die Bedingungen allein sind homogen in e und erlauben immer null. Verschobene Klassen entstehen erst durch konkrete Zustandsreste oder Elimination mit Offsets. Eine bloße ggT-Angabe ist keine gerichtete Klasse.

### Ein gemeinsames Gewicht hat eine exakte Grenze

Für endliches nichtleeres S gilt

$$\exists\lambda\in\mathbb Q_{\ge0}^f:\ \max_{e\in S}\lambda^\top e<0
\quad\Longleftrightarrow\quad
\operatorname{conv}(S)\cap\mathbb R_{\ge0}^f=\varnothing.$$

Die Hinrichtung folgt durch Linearität. Rückwärts lassen sich die kompakte konvexe Hülle und der abgeschlossene Orthant bei leerem Schnitt strikt trennen. Der trennende Normalenvektor muss nach Orientierung nichtnegativ sein, sonst wäre das Infimum auf dem Orthanten unbeschränkt nach unten. Dort ist das Infimum null. Wegen des strikten Abstands und der Endlichkeit genügt rationale Approximation mit nichtnegativen Koordinaten. Alternativ direkt die Ungleichungen $\lambda^\top e\le-1$ für alle e lösen. Siehe [Boyd und Vandenberghe, Convex Optimization, Abschnitt 2.5](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf).

**Gegenbeispiel zur Vollständigkeit des Vorschlags.** Sei $u\in\{0,1\}$ und $e=12(2u-1,1-2u)$. Die beiden Möglichkeiten sind $(-12,12)$ und $(12,-12)$. Jede besitzt eine negative Komponente. Ihr Mittel ist null. Kein einzelnes Gewicht kann auf beiden strikt negativ sein. Das Beispiel ist ein ganzzahliges affines System mit Box, kein behauptetes Collatz-Wort. Ein Gegenstück mit $(-24,12),(12,-24)$ lässt beide Einzelprojektionen einen positiven Wert annehmen, aber $(1,1)$ trennt gemeinsam. Beide Beispiele sollten zuerst als Kontrollen dienen.

Bei **reeller** Unvereinbarkeit eines rationalen linearen Systems mit $e\ge0$ genügt eine rationale Linearkombination nach dem [Farkas-Lemma](https://people.math.carleton.ca/~kcheung/math/notes/MATH5801/02/2_2_farkas_lemma.html). Bei nichtleerem Grundsystem ergeben die Multiplikatoren der Vorzeichenzeilen das gesuchte Gewicht. Für strikte reelle Bedingungen $e_i>-1$ muss die offene Grenze gesondert behandelt werden, etwa durch eine gemeinsame positive Schlupfvariable. Eine Relaxation mit $e\ge0$ ist für ganzzahlige Belegungen gültig, aber stärker als die exakte reelle Vorzeichenforderung.

Bei **ganzzahliger** Unvereinbarkeit kann bereits ein auf Restklassen aufgerundeter Rand genügen. Für $Au\le b,\ u$ ganz, $v\ge0$ und $v^\top A$ ganzzahlig ist $v^\top Au\le\lfloor v^\top b\rfloor$ gültig. So entstehen [Chvátal-Gomory-Schnitte](https://dabeenl.github.io/IE631_lecture15_note.pdf). Stelle man die Vorzeichen von Anfang an mit ein, können solche Schnitte die ganzzahlige Unzulässigkeit beweisen, ohne ein einziges Gewicht auf dem ursprünglichen S zu liefern. Bei gemischten reellen und ganzzahligen Variablen darf man nur tatsächlich ganzzahlige linke Seiten abrunden.

Daraus folgt mein Vorschlag für die Zertifikate: **zuerst gemeinsame modulare Verfeinerung, dann je Restzweig eine kurze gewichtete Ungleichung, nötigenfalls ein weiterer belegter Fallschnitt.** Ein gefundener Dualvektor braucht keine Vertrauensannahme über den Solver. Man prüft seine Vorzeichen, die Linearkombination und jede Rundung exakt. Die vollständige Liste der zulässigen Zweige ist Teil des Beweises.

## 3. Fünf Lemma-Kandidaten für die Freigabe

### L1 · Differenzgrenze bei gleicher Tiefe

**Aussage.** Seien $D=2^a,\ a\ge1$, x,y,z ganzzahlig mit $Dy=3x+1+e,\ Dz=3y+1+e$. Gelte $x\ge l,\ z\le u$, beide Enden in derselben Klasse modulo $h\ge1$. Runde l nach oben und u nach unten auf diese Klasse zu L,U. Setze $q=\operatorname{kgV}(h,D+3)$. Dann

$$1+e\le (D-3)L+\frac{D^2}{D+3}\,q\left\lfloor\frac{U-L}{q}\right\rfloor\qquad\text{für }D<3.$$

Für $D>3$ verwende rechts im ersten Summanden die obere Grenze von x, sofern bekannt. Ohne zusätzliche Grenze kann man stattdessen für alle D direkt die Endpunktform $1+e=(D^2z-9x)/(D+3)$ nutzen und nach den zulässigen Restpaaren maximieren.

**Herleitung und Motivation.** $(D+3)y=3x+Dz$ erzwingt $(D+3)\mid z-x$. Einsetzen liefert $(D-3)x+D^2(z-x)/(D+3)$. Die lange Differenzprojektion gibt am Schnitt 77 die scharfe Grenze. Für verschiedene Endklassen ist die Differenzklasse per CRT zu ersetzen. Ohne gemeinsame Fehler oder bei falscher Vorzeichenwahl für $D-3$ ist der Schluss unzulässig. Das ist ein neuer Projektvorschlag mit elementarer Herleitung aus R33.same und elimCut. Kein Endrest und kein Gleichsetzen beider Fehler mit null. Reichweite zunächst homogene Paare als Referenz für gemischte Verallgemeinerungen.

### L2 · Exakte Untergrenze bei getrennten nichtnegativen Fehlern

**Aussage.** Gegeben seien nichtleere endliche geordnete Zustandsmengen $X_0,\dots,X_s$ ganzer Zahlen, positive $D_i$ und ausschließlich die Übergänge $D_ix_{i+1}\ge3x_i+1$. Beginne mit $g_0=\min X_0$ und wähle jeweils das kleinste Element von $X_{i+1}$ oberhalb oder gleich $(3g_i+1)/D_i$. Der Weg existiert genau dann, wenn die Wahl bis s gelingt. Jeder zulässige Weg dominiert g koordinatenweise.

**Beweisweg.** Induktion über die Monotonie der unteren Schwelle. Rückwärts liefert das größte zulässige Vorgängerelement analog eine obere Hülle. Bei Schnitt 77 entstehen vorwärts 5147,7727,11591. Die Methode gibt einen positiven Vergleichszeugen ohne Fehlersuche. Sie trägt auch vollständig gemischte Wege.

**Grenze.** Geteilte Fehler, zusätzliche Sehnen, Injektivität oder ein fallabhängiger erlaubter Rest des nächsten Zustands können die Wahl ungültig machen. Bei $X_0=\{1,3\},X_1=\{5\},D=2$ versagt die Wahl des kleinsten Starts für die Zusatzforderung Fehler null, obwohl Start 3 funktioniert. Bei innerhalb einer Hälfte bereits identifizierten Fehlern ist die Regel nur eine äußere Prüfung. Anschluss an R32.uniqueLift und R33.positiveWitness. Elementare Monotonie, als Vergleichsverfahren im Projekt neu vorgeschlagen. Kein Rückkehrwissen.

### L3 · Positive Fehler kosten mindestens eine volle Gitterweite

**Aussage.** Auf einem echten Abschnitt $[u,v)$ gelte $D z=A x+p+\sum_C W_C e_C$ mit $D,A>0$, $W_C>0$, $x\ge L,\ z\le U$, alle $e_C\in d_C\mathbb Z_{\ge0}$ mit $d_C\ge1$. Dann folgt für $B=DU-AL-p$ und jede Teilmenge J von Komponenten, von denen mindestens eine **nachweislich** von null verschieden sein muss,
$$B\ge\min_{C\in J}W_Cd_C.$$
Allgemeiner müssen die tatsächlich positiven Komponenten jede solche Menge J treffen. Das Minimum der Summe $W_Cd_C$ über alle Treffermengen ist eine gemeinsame Untergrenze. Mehrere Abschnitte mit geteilten Komponenten dürfen mit nichtnegativen Faktoren kombiniert werden. Dabei müssen die positiven Komponenten auf den relevanten Abschnitten auch wirklich gewichtet werden.

**Beweisweg und Motivation.** Positive Gitterwerte kosten mindestens $d_C$. Nutze kurze Resttests, um Gruppen gleichzeitiger Nullsetzungen auszuschließen. Bei disjunkten Gruppen addieren sich die Einzelminima. Bei überlappenden Gruppen wäre diese Addition falsch. Etwa J₁={1,2}, J₂={2,3} kann durch dieselbe 2 getroffen werden. Ein prüfbares unteres Zertifikat sind Gewichte $\alpha_J\ge0$ mit $\sum_{J\ni C}\alpha_J\le W_Cd_C$, denn jede Treffermenge kostet mindestens $\sum_J\alpha_J$.

**Zirkelschlusskontrolle.** Der Nachweis, dass eine Komponentengruppe nicht vollständig null sein kann, schließt bei notwendigen Prämissen bereits echte Schritte aus. Er darf nicht als unabhängige Begründung eines neuen Zyklusverbots ausgegeben werden. Für die Zielfrage ist die sichere Variante die Umkehrung: $B<W_Cd_C$ erzwingt $e_C=0$ ohne vorherige Nichtnullannahme. Später einen separat geprüften lokalen Konflikt herleiten. Den erzwungenen Nullsatz mit einem von Anfang an exakten Teilweg vergleichen. Aufbau auf R32.defectPin, partialPath und R33.dual. Die gewichtete Abdeckung ist ein Vorschlag zur Kompression der Relaxationsprüfung. Kein G03-Einsatz.

### L4 · Ein gemischter Schnitt mit echter gemeinsamer Vorzeichentrennung

**Offenes Existenzziel, persönlich erste Priorität.** Gesucht ist ein primitives Wort mit positiver Bilanz $2^{S_k}>3^k$, festem Minimumskandidaten N>900 und zwei aneinander anschließenden inneren Wegen mit je zwei bis sechs Schritten und mindestens zwei verschiedenen Tiefen je Weg. Nutze das in der Beratung fixierte Grundprofil B mit einstelliger Vergangenheit und gleicher Tiefe bis Abstand drei. Mindestens zwei Komponenten sollen auf beiden Seiten des Schnitts vertreten sein. Für die endliche Menge S gemeinsamer ganzzahliger Fehlertupel fordere gleichzeitig:

1. Beide Einzelwege sind separat bei Fehler null möglich. Nach Trennung allein der über den Schnitt führenden Transportkanten ist mit gemeinsamem y eine nichtnegative Belegung möglich.
2. S enthält mindestens zwei verschiedene Tupel. Für jede Komponente j existiert ein Tupel mit $e_j\ge0$. Kein Tupel erfüllt alle Vorzeichen.
3. Im ersten Suchzweig existiert ein rationales $\lambda\ge0$, das mindestens zwei positive Koeffizienten hat, und $\max_S\lambda^\top e<0$. Im zweiten Suchzweig trifft die konvexe Hülle den Orthanten. Dort ist die Trennung durch eine vollständig begründete Restaufteilung zu belegen.

Beide Zweige sind Alternativen. Die Bedingungen aus 1 und 2 sind die eigentliche Verschärfung gegenüber 77. Im ersten Zweig ist ein einziges Gewicht hinreichend. Im zweiten ist es beweisbar unmöglich. Die Existenz auch nur eines passenden Collatz-Fensters ist offen. Die zwei abstrakten Fehlerpaare aus Abschnitt 2 testen die Trennlogik. Ein gemeinsamer Nullzeuge oder eine überall negative Einzelkomponente entwertet den jeweiligen Versuch. Den direkten gemeinsamen Nulltest als Vergleich protokollieren. Er darf nicht als Eingabe zur Erzeugung von S dienen. Vorbilder sind R33.glue, dual, positiveJoin und positiveGrid. Erstes Ziel ist eine Trennung lokaler Modelle, kein universeller Satz.

### L5 · Lokaler Transfer durch exakte Ankerprogressionen

**Aussage.** Fixiere ein endliches Fenster mit festem Präfixbudget $S_i$ an jedem verwendeten Index i und $T_i=3^i/2^{S_i}$. Benutze die ungerundeten Grenzen $NT_i$ und $T_iN(1+1/(3N))^i$, feste Zustandsklassen modulo $m_i$ sowie lokale Schritt- und Fehlergleichheiten. Für $N=N_0+tQ,\ t\ge0$, sei $Q>0$ ein Vielfaches aller $2^{S_i}m_i$. Gelte an jedem i
$$\left\lfloor T_i(N_0+i/3)\right\rfloor=
\left\lfloor T_iN_0(1+1/(3N_0))^i\right\rfloor.$$
Dann transportiert $x_i\mapsto x_i+tQT_i$ die lokale Belegungsmenge bijektiv, mit unverändertem Fehlervektor.

**Beweisweg.** Nach Abzug von $NT_i$ ist die obere Korrektur nach Binomialentwicklung fallend oder konstant mit Grenzwert $iT_i/3$. Die untere Schranke verschiebt sich ganzzahlig, die Schrittfehler bleiben wegen $D_iT_{i+1}=3T_i$ erhalten. Zusätzliche Minimumsgrenzen $N+2$, Extremordnungen, voneinander abhängige Resttests, variable Primteiler oder Rückkehrhöhen müssen separat mittransportiert werden. Bei $T_i<1$ kann eine zusätzliche Mindesthöhe die Familie abschneiden. Bei festem i kann man die Bodenstabilität spätestens ab einem ausreichend großen Anker pro Progression untersuchen.

Dies verallgemeinert die Argumente bei 40 und 77, ist keine unabhängige neue Schließungsbedingung. Anschluss an R33.forward und translateConflict. Für korrekte erste zwölf Tiefen kann Q zusätzlich ein Vielfaches von $2^{S_{12}+1}$ sein. Ein **festes** Wort mit $\rho>1$ gestattet keine unbegrenzte Folge echter Minimumskandidaten unter $\rho\le(1+1/(3N))^k$. Die Verlängerung zu veränderlichen Wörtern bleibt der schwierige Teil. Eine bloße Verschiebung eines bereits gescheiterten Präfixes erhält oft genau dessen Fehlschlag.

## 4. Die präzise Version der 100-Prozent-Frage

Ich würde die Hypothese als **lokale Verträglichkeit einer wachsenden Folge mit verschobenen Gittern** formulieren. Setze $s_i=2^{S_i}x_i/3^i$. Dann $s_0=N$ und bei exakten Schritten
$$s_{i+1}-s_i=2^{S_i}/3^{i+1}.$$
Die 100-Prozent-Marke $x_i=N$ entspricht in dieser Koordinate dem beweglichen Wert $N/T_i$. Bei festem Zustandsrest $x_i\equiv r_i\bmod m_i$ liegt $s_i$ im Gitter $(r_i+m_i\mathbb Z)/T_i$. In einer positiven ganzzahligen Relaxation ist der Schritt mindestens $2^{S_i}/3^{i+1}$ und bei Fehlerweite $d_i$ entweder genau dieser Wert oder mindestens sein $(1+d_i)$-Faches. Das ist der Übergang zu L2 und L3.

Für einen letzten ungeraden Vorgänger y muss $3y+1=2^aN$ mit $a\ge2$ gelten. Denn bei $y>N$ ist $3y+1>3N$. Für ungerades N gilt $2^aN\equiv1\bmod3$ und bei einem Zyklus $2^aN\not\equiv1\bmod9$, sonst wäre der Vorgänger durch 3 teilbar. Das umfasst gerade a bei $N\equiv1\bmod3$ und ungerade a bei $N\equiv2\bmod3$. Ein Höhenlimit M gibt $2^aN\le3M+1$. Diese Enddaten können eine separate rückwärtige äußere Gitterhülle liefern. Ein unbestimmter Abschnitt muss zwischen den verglichenen Herleitungen bleiben.

Die monotone Größe allein liefert keine absolute Barriere. Bei $19/5,31/5,49/5$ wächst sie und die rationale Bahn schließt. Bei N=1 schließt sie sogar ganzzahlig. Setzt man alle exakten Zuwächse bis k ein und fordert $s_k=N/T_k$, erhält man wieder G02 und nach Existenzquantifizierung G03. Die offene Forschungsfrage ist, ob **kurze** Gittervergleiche und nachweislich gemeinsame Komponenten bereits vor dieser Endrechnung eine ganze bislang überlebende Klasse trennen.
