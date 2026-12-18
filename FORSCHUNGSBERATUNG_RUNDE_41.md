# Forschungsberatung zu Runde 41 · Determinismus und globale Verträglichkeit

Stevan Menicanin · wissenschaftliche Beratung · 18. Dezember 2026

Bezugsstand main, 69ef413c0afb59eb50d60b3572d0fa56f1e783b9

**Empfehlung zur Abstimmung.** Die gemeinsame Variable sollte eine ganze Zahl an einer bestimmten Stelle eines Weges sein. Zu ihr gehören ihr tatsächliches Bild, ihre Tiefe und alle ihre Reste. Die ungeordnete Menge ist ein geeigneter Rahmen für das Gesamtziel. Für den nächsten Beweisversuch würde ich zusätzlich die Reihenfolge bewahren und am ersten Präfix mit $2^{A_j}>3^j$ schneiden. Das liefert zwei mathematisch verschiedene Aufgaben mit einem klaren negativen Test.

Dies ist eine Beratung. Die nachfolgenden kurzen Ableitungen dienen der Beurteilung von Vorschlägen. Es wurden keine neuen Lean-Sätze, Suchläufe zu Hypothesen oder Änderungen am Forschungsbestand vorgenommen. [Strategie und Abnahmekriterien](COLLATZ_RUNDE41_STRATEGIEVORSCHLAG.md).

## A · Was der Perspektivwechsel leistet

Die Projektleitung hat recht, dass ein einziger Umlauf sämtliche Bedingungen gleichzeitig erfüllen müsste. Ich widerspreche der Folgerung, aus der Determiniertheit müsse ein Widerspruch zwischen den Projektionen entstehen. Jede Permutation eines endlichen Kreises ist deterministisch. Selbst die Vereinigung sehr vieler notwendiger Projektionen kann zusätzliche Lösungen behalten.

Sei $O=\{x\in\mathbb N:x>1,\ x\text{ ungerade}\}$ und $U(x)=(3x+1)/2^{v_2(3x+1)}$. Die drei folgenden Existenzbehauptungen sind äquivalent.

1. Es gibt eine positive Rückkehr unter U in O.
2. Es gibt eine endliche nichtleere Teilmenge X von O mit $U(X)=X$.
3. Es gibt eine solche Menge mit $U(X)\subseteq X$.

Ein periodischer Orbit liefert Gleichheit. In einer endlichen vorwärts abgeschlossenen Menge wiederholt sich ein Wert. Die Teilbahn zwischen zwei gleichen Werten ist geschlossen. Gleichheit macht U auf X surjektiv und damit bijektiv. Inklusion allein kann zusätzlich Vorläufer enthalten. Für ein gegebenes X darf man diese Eigenschaften also nicht vertauschen. Bei minimaler Kardinalität einer vorwärts abgeschlossenen Menge bleibt genau ein einfacher Umlauf. Auch jede kürzeste Zusatzperiode hat diese Form.

Der Anschluss an die klassische Abbildung mit allen positiven Startwerten und endlichen Perioden steht in [Bridge39](formal/lean/CollatzFormal/Bridge39.lean), insbesondere classicalIff und target. Eine gerade Rückkehr rotiert auf einen ungeraden Zustand. Der bekannte Umlauf bleibt zulässig. Keine der drei Formulierungen entscheidet über unbeschränkte Bahnen.

## B · Welche Ausschlusskraft tatsächlich hinzukommt

Die Zählung des [Katalogs](COLLATZ_BEDINGUNGSKATALOG.md) ergibt 332 Datensätze, historisch A 101, B 132, C 10, D 71, E 18. Der [Verwendungsgraph](research/round40/dependencies.json) umfasst 673 benannte Sätze. Wie im [Gesamtaudit](COLLATZ_RUNDE39_GESAMTAUDIT.md) sind Satzverwendung, logische Folgerung und Trennwirkung in einer Relaxation drei verschiedene Fragen. Die folgende Bewertung fasst den Bestand nach Beweisfunktion zusammen. Sie ist kein erneuter Einzelbeweis aller Katalogzeilen.

|Gemeinsame Ausgangsdaten|Was bereits folgt|Wo ein Test mehr leisten kann|
|---|---|---|
|Exaktes positives Tiefenwort, Start N|Affine Formel, Plus-eins-Gewichte, rationale Höhe|Parität, eindeutige Startklasse und nachgewiesene Ganzzahligkeit entscheiden über Realisierung|
|Echte ungerade Bahn|Rückkehr, 100 %, dyadisches Q und Nullphase sind äquivalent|Eine vorab ausgeschlossene Restklasse oder ein fehlender ganzzahliger Kandidat entscheidet vor der Bahnrechnung|
|Erste Periode|Injektivität, eindeutiger Vorgänger im Umlauf, Wortprimitivität|Reservierung und Hall-Defizite trennen freie Listen mit Wertkonkurrenz|
|Korrekte Tiefen und beliebige Wahl|Produktziel genau bei Gleichheit aller ungeraden Exponentensummen|Einzelne Potenzschichten und Resthäufigkeiten können verborgene Ausgleiche trennen|
|Geordnete Vergangenheit der Länge t an jeder Stelle|Bild- und Zielreste stimmen modulo $3^t$ überein|Bei kürzerer Historie ist eine zusätzliche Schicht, etwa modulo 81, prüfenswert|
|Längen- und Höhenhüllen|[logBarrier](formal/lean/CollatzFormal/Length39.lean), kurze Randvertreter, bedingte Gitterabstände|Sie schließen ganze Familien aus, obwohl die reine Produktklammer sie zulassen kann|
|Lokale Fehler und freie Zuordnungen|Nullsumme ist schwächer als jede Kante exakt|Gemeinsame Preise, Vorzeichen, Rang- und Primkonflikte können getrennt erfüllbare Bedingungen trennen|
|Eine H3-Ergänzung unter den V2-Höhen|Schon gemeinsame Bildrestabdeckung erzwingt einen Zusatzzyklus irgendwo|Zu zeigen bleibt die Unmöglichkeit dieser gemeinsamen Wahl|

**Kontrollbelege.** Die Fälle 29 und 46 in [Memory37](formal/lean/CollatzFormal/Memory37.lean) verhindern den Schluss von Hüllen auf einzelne erreichbare Produkte. [Pair38](formal/lean/CollatzFormal/Pair38.lean) prüft den Gewinn gemeinsamer Fixierungen gegenüber Einzelpreisen. [Square39](formal/lean/CollatzFormal/Square39.lean) trennt lokal die Alternativen mit 229 und 841. Die 33 Fälle mit [81er-Potential](COLLATZ_RUNDE39_PRIMFAKTORBILANZEN.md) scheitern auch an der [geordneten Dreierhistorie](COLLATZ_RUNDE39_RUECKKOPPLUNGEN.md). Daraus folgt kein zusätzlicher Gewinn gegenüber diesem Vergleichstest. Der [Trefferbefund aus 29](COLLATZ_RUNDE29_ABSCHLUSS.md) schließt ein Extremprofil aus, ohne den allgemeinen Zyklusausschluss vorauszusetzen.

Die sinnvolle Definition von Mehrwert lautet für festes Hintergrundmodell M und bisherige Tests T, dass es einen Zeugen für $M\land T\land\neg C$ gibt. Gegenseitige Unabhängigkeit zweier Filter verlangt beide Trennrichtungen. Ein solcher Beleg in freien Listen ist keine Trennung auf exakten Zyklen. Ein Beweis, dass alle Tests auf echten Zyklen gelten, liefert dort auch keine Rangordnung der Suchkosten.

## C · Gemeinsame Darstellung

Ich würde drei Ebenen parallel führen.

**Wertegraph.** Für eine vorgegebene endliche Obermenge V von O verwende ausschließlich Kanten $x\to U(x)$ mit beiden Enden in V. An jedem Knoten fordere, dass die Summe eingehender und ausgehender nichtnegativer rationaler Gewichte gleich ist. Normiere das Gesamtgewicht auf eins. Ein Umlauf liefert solche Gewichte. Umgekehrt kann man von einer positiven Kante immer positiv weitergehen, bis sich ein Knoten wiederholt. Dafür braucht man keine ganzzahlige Optimierung. Das ist eine exakte Existenzprüfung innerhalb V. Sie garantiert keine vorgegebene Mindeststelle oder Länge.

**Geordnete Schichten.** Für Listen $X_i$ und Tiefen $a_i$ lauten die Knoten $(i,x)$. Eine Kante führt nur nach $(i+1\bmod k,U(x))$, wenn $v_2(3x+1)=a_i$ und das Bild in der Folgeliste liegt. Ein Singleton $X_0=\{N\}$ erzwingt nach k Schritten die Rückkehr zu N. Bei festem Wort mit $2^A>3^k$ hat auch ohne Singleton eine Wiederholung über mehrere Runden nur den Fixpunkt der affinen Wortabbildung, denn ihre Steigung liegt zwischen null und eins. Die Erstperiode ist separat über Primitivität oder Injektivität zu sichern. Für ein festes Wort und N ist direktes Iterieren einfacher. Interessant wird die Darstellung erst bei gemeinsam behandelten Wortfamilien.

**Arithmetische Kompression.** Auf einer ganzen Familie dürfen mehrere Kanten in einer Klasse liegen. Jede Kompression muss erklären, ob sie nur eine notwendige Bedingung erhält oder jeden geschlossenen Weg wieder zu einer zusammenhängenden ganzzahligen Bahn anheben kann. Exakte Gleichungen über gemeinsame Zellgewichte sind der Bezugspunkt. Lokale Summen, Bewertungen und lineare Preise sind Tests dieser Gewichte. Die Gewichte modellieren eine Belegung oder deren Relaxation, keine Zufallsannahme über Collatz.

## D · Wo Information verloren geht

- Aus $\forall p\,\exists X_p$ folgt kein $\exists X\,\forall p$. Entsprechendes gilt für Fenster, Preisrichtungen und Produktseiten.
- Der Ersatz einer diskreten Produktmenge durch ihr Intervall schließt Lücken. Ein Ziel innerhalb der Hülle ist nur ein bestandener notwendiger Test.
- Aus $\sum e_i=0$ folgt keine Kantenidentität. Bei $e_i=2^{a_i}x_{i+1}-3x_i-1$ lautet der gerichtete Rest bei $x_k=N$ exakt $DN-B=\sum_{i<k}3^{k-1-i}2^{A_i}e_i$. Diese gewichtete Gleichung ist bei freier Wahl eine Identität. Ihre rechte Seite null zu setzen führt direkt zur ursprünglichen Rückkehrgleichung.
- Die Quotientenphase verliert die Anzahl voller Umläufe. Auf ungeraden positiven ganzen Zahlen ist die exakte Phase bei fester Referenz injektiv. Erst Intervallrundung oder Weglassen der arithmetischen Rückübersetzung verliert dort Zustandsinformation.
- Auf einer festgelegten Menge folgt aus Bildgleichheit eine Permutation. Die Reihenfolge eines vorgelegten Wortes und die Zusammenhängigkeit sind damit noch nicht bestätigt.

## E · Unzureichend genutzte Wechselwirkungen

**Erstens** ist die Kopplung der ersten und zweiten Momente an jeder geordneten Schnittstelle stärker als die bloße Wiederholung einer globalen Momentensumme. Der [Strategieentwurf](COLLATZ_RUNDE41_STRATEGIEVORSCHLAG.md) zeigt durch eine kurze Varianzrechnung, warum bei festem Wort schon zwei transportierte Momente genügen und wann das erste allein bereits ausreicht.

**Zweitens** verbindet die erste Kontraktion des reinen Koeffizienten die Größe der Plus-eins-Summe mit einer diskreten Lücke von mindestens zwei. Die frühere Frage nach S(N) kontrolliert eine andere Zeit. Die [559-Schritte-Widerlegung](formal/lean/CollatzFormal/Drop40.lean) macht eine direkte Übertragung unzulässig.

**Drittens** sollte nach jedem gestrichenen exakten Paar die Höhe der noch unbestimmten Werte neu ausgewertet werden. Der [Koeffiziententest der Runde 40](COLLATZ_RUNDE40_EIGENE_ANSATZE.md) hängt von den verbleibenden Faktoren ab. Trägerabdeckung erlaubt weniger Streichungen als volle Häufigkeitsgleichheit. Ein einziger Restzeuge kann bei Trägerabdeckung mehrere Anfragen bedienen.

## F · Was die feste Eins und die Ganzzahligkeit leisten

Setze $A_j=\sum_{i<j}a_i$, $B_0=0$, $B_{j+1}=3B_j+2^{A_j}$, $D_j=2^{A_j}-3^j$ als **ganze vorzeichenbehaftete** Zahl. Auf einem exakten Weg gilt

$$2^{A_j}(x_j-N)=B_j-D_jN=(4^j-2^{A_j})N-\sum_{i<j}4^{j-1-i}2^{A_i}(x_i-1).$$

Die letzte Summe ist die [gewichtete Asymmetrie](formal/lean/CollatzFormal/Phase40.lean). Beide Vergleichsgrößen können positiv sein. Das Plus eins fixiert den Offset B. Für $D_k>0$ gibt es genau einen rationalen Fixpunkt $B_k/D_k$. Sein gekürzter Nenner ist $q=D_k/\gcd(D_k,B_k)$. Dieser Nenner bleibt über alle Rotationen gleich. Denn $2^{a_i}B_{i+1}^{\rm rot}=3B_i^{\rm rot}+D_k$ und D ist zu sechs teilerfremd. Die Bezeichnung rot meint den Offset des vollständigen rotierten Wortes.

Beim Wort 113 sind $A=5$, $B=19$, $D=5$, $q=5$. Die Zustände $19/5,31/5,49/5$ schließen unter dem festen Zuschlag eins. Ihre ungeraden Zähler und Nenner erlauben die angegebenen Zweiertiefen. Nach Multiplikation mit fünf haben die ganzen Zähler den Zuschlag fünf. Für den ursprünglichen ganzzahligen Zuschlag muss $q=1$ sein. Die Primzahl fünf belegt hier $v_5(B)<v_5(D)$. Sie ist ein Teiler des **Wortnenners**, keine unausgeglichene Bewertung im teleskopierten Produkt der rationalen Bahn.

Für ein beliebiges primitives Wort der Länge größer eins mit positivem D wäre die Existenz irgendeines solchen Primzeugen bereits der Gesamtausschluss. [wordRealization](formal/lean/CollatzFormal/ModelCheck.lean) und [Runde 28](COLLATZ_RUNDE28_P3_TEILBARKEIT.md) markieren diese Grenze. Ein großer ungekürzter Nenner genügt nicht. Das nichtprimitive Wort 22 hat $D=B=7$ und fixiert 1.

Jeder ungleiche ungerade Endwert hat Abstand mindestens zwei zum Start. Der entsprechende skalierte Rest hat Betrag mindestens $2^{A_j+1}$. Die Alternative Rest null bleibt bestehen. [Beliebige Annäherung bei wechselnden Starts](COLLATZ_RUNDE40_WINKELABSTAND.md) entscheidet sie ebenso wenig wie ein Grenzwert.

## G · Einzigartigkeit der Eins

Aus $U(x)=x$ folgt $(2^a-3)x=1$. Daher $x=1,a=2$, wie [fixed](formal/lean/CollatzFormal/ModelCheck.lean) beweist. Dies schließt Schleifen der Länge eins aus, entfernt die bekannte Komponente und erlaubt die Beschränkung auf k>1. Für ein längeres Wort steht rechts B statt eins. Die Schlussfolgerung aus der Teilbarkeit von eins ist damit verbraucht. Die globale Eindeutigkeit des Fixpunktes impliziert keine Eindeutigkeit periodischer Orbits.

## H · Eigene Prioritäten und Kritik an Runde 40

Ich korrigiere die Gewichtung meines Vorschlags aus Runde 40. Sind u und v fest, sind $U(u)$ und $U(v)$ fest. Für verschiedene Ziele s,t können $U(u)=s$ und $U(u)=t$ nicht beide gelten. Sogar $U(u)=U(v)$ kann vorkommen, etwa $U(3)=U(13)=5$. Auf einer Permutationsmenge wäre das bereits ein Konflikt.

Nach Entfernung zweier Kanten eines einfachen vorgegebenen Kreises bleiben zwei gerichtete Wege, eventuell mit nur einem Knoten. Die gekreuzte Wiederverbindung schließt die Wege einzeln. Der Minimalitätsschluss gilt **nur wenn** die beiden neuen Kanten wirklich U-Kanten sind und alle Werte in O liegen. Dann existierten kürzere Zusatzperioden. Bei festen Quellen ist dies eine Fallunterscheidung über die tatsächliche Zuordnung. Man darf keine exakte Kante umbiegen. Bei wechselnden Quellen müssen alle betroffenen Nachbarkanten, Tiefen und Reservierungen neu geprüft werden. Schon bei drei offenen Kanten können verschiedene abstrakte Verkettungen jeweils einen einzigen Kreis bilden.

Deshalb würde ich die erzwungenen Paare als Vorverarbeitung behalten. Vorrang bekommen Schnittstellen mit kontrollierter arithmetischer Lücke und der Nachweis, welche gemeinsame Information über ganze Wortfamilien erhalten bleibt.

## I · Erstes fehlendes Lemma

Am Minimum N sei $\tau=\min\{j>0:2^{A_j}>3^j\}$. In einem hypothetischen Zyklus ist $\tau\le k$, weil $D_kN=B_k>0$. Für $\tau<k$ erzwingen Ganzzahligkeit und erste Periode

$$B_\tau-D_\tau N\ge2^{A_\tau+1}.$$

Ich würde zuerst an der direkt entgegengesetzten **strikten Obergrenze für unabhängig definierte Präfixfamilien** arbeiten. Der [Strategieentwurf](COLLATZ_RUNDE41_STRATEGIEVORSCHLAG.md) formuliert die Eingaben ohne angenommene Rückkehr. Selbst ein Erfolg für alle echten Präfixe lässt $\tau=k$ offen. In diesem Fall genügt die Obergrenze nicht, weil der Zielrest null ist. Das ist ein ausdrücklich getrennter Beweisauftrag.

## J · Obligatorische Gegenproben

|Modell oder Zeuge|Welche voreilige Folgerung er angreift|
|---|---|
|113 rational, 22 nichtprimitiv|Vorzeichen oder D>1 erzwingen einen Nennerrest|
|N=7279, k=306|Gleiche kurze Randvertreter schließen die Mitte|
|29, 46, die 17 Primkonflikte, die Liste 2267/3455/755|Getrennte Hüllen oder paarweise erfüllbare Resttests genügen|
|2123 aus [Runde 29](COLLATZ_RUNDE29_ABSCHLUSS.md)|Vorgegebene kontrahierende Stücke lassen sich stets gemeinsam ergänzen|
|[Sechs mögliche Fehlerkanten](COLLATZ_RUNDE39_EIGENE_ANSATZE.md)|Feste Primtests und Summen ohne Höhenkontrolle genügen|
|1008932249296231|Ein Abstieg müsste vor 501 ungeraden Schritten erfolgen|
|3 und 13 mit Bild 5|Determinismus garantiert globale Injektivität|

## K · Lean-Verifikation

Zuerst die Äquivalenz der endlichen Mengenform mit R39.OddGoal, dann echte erzwungene Paare mit Multimengenstreichung, die Präfixdichotomie und den Transport rationaler Momente. Erst anschließend die Übersetzung konkreter V2-Hüllen in R40.supportCycle. Dessen tatsächliche Prämissen sind Abstands-, Zweier- und Trefferbedingungen. Die gesamte H3-Listenübersetzung bleibt nach [Prüfbericht 40](COLLATZ_RUNDE40_LEAN_PRUEFUNG.md) mathematisch begründet und formal offen. Ein neues Ziel darf diese Übersetzung nicht schon als vorhandenes Lean-Theorem zitieren.

## L · Entscheidung der Forschungsleitung

Ich würde die allgemeine Mengenform als verbindlichen Maßstab übernehmen. Hauptversuch ist der erste Koeffizientenschnitt mit expliziter Trennung von Überschuss und Gleichheit. Der methodische Vergleich betrifft kohärente Blockmomente und die Rekonstruktion offener Bildpaare. Eine breite Suche nach frei veränderbaren Permutationen oder einer universellen Abstiegsschranke würde ich zurückstellen.

Die Beratung stützt sich auf die verknüpften Projektbeweise und eigene elementare Ableitungen. Eine externe Prioritätsbehauptung wird nicht erhoben. Der [Strategieentwurf](COLLATZ_RUNDE41_STRATEGIEVORSCHLAG.md) ist eine Vorlage zur gemeinsamen Entscheidung. Runde 41 ist damit nicht begonnen.
