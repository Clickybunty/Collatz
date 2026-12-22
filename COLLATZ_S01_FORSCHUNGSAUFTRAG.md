# S01 – Wissenschaftlicher Sonderforschungsauftrag
# Die ganzzahlige Staubkorn-Hypothese
# Vollständige arithmetische Reduktion der Collatz-Zyklusexistenz
# Zyklische Restinvarianz und universelle Nichtteilbarkeit

Projektleitung: Stevan Menicanin
Wissenschaftliche Koordination: ChatGPT
Durchführung: AG Codex
Priorität: Eigenständiger mathematischer Hauptauftrag

Repository:
https://github.com/Clickybunty/Collatz

Git Remote:
https://github.com/Clickybunty/Collatz.git

Branch: main

Letzter bestätigter Revisionscommit:
2b73e2397d1fe81f960679a53f9861ed38c1d268

======================================================================
0. VERBINDLICHE FREIGABE
======================================================================

Hiermit wird der wissenschaftliche Sonderforschungsauftrag S01 ausdrücklich zur vollständigen Durchführung freigegeben.

S01 ist ein eigenständiger Forschungsauftrag.

Die wissenschaftliche Revision V01-B wird für die Dauer dieses Sonderauftrags zurückgestellt.

Der bisherige Fortsetzungspunkt T0051 und sämtliche bestehenden Prüfwarteschlangen, Zuordnungen, Statusdateien und Ergebnisse müssen vollständig erhalten bleiben.

V01-C, V01-D, M03 und Forschungsrunde 52 bleiben ebenfalls zurückgestellt.

Eine externe wissenschaftliche Einreichung ist nicht freigegeben.

Arbeite selbstständig, dynamisch, agil und ohne routinemäßige Rückfragen.

Du besitzt ausdrücklich die wissenschaftliche Freiheit, eigene Beweisstrategien, alternative Herleitungen, Gegenmodelle, Verallgemeinerungen und zusätzliche mathematische Verfahren zu entwickeln.

Du darfst die vorgeschlagene Forschungsstrategie verändern, erweitern oder verwerfen, wenn dies mathematisch begründet ist.

Das übergeordnete Ziel besteht darin, eigenständig einen allgemeinen Ausschluss zusätzlicher positiver Collatz-Zyklen anzustreben.

Die Prüfung der vorgeschlagenen Herleitung besitzt dabei höchste Priorität.

Weder die Projektleitung noch ChatGPT setzen voraus, dass die vorliegende Herleitung neu, vollständig oder fehlerfrei ist.

Alle Ergebnisse sind unabhängig zu rekonstruieren.

======================================================================
1. URSPRÜNGLICHE FORSCHUNGSINTUITION DER PROJEKTLEITUNG
======================================================================

Die Collatz-Forschung dieses Projekts begann mit der Beobachtung, dass die Zahl Eins eine besondere exakte Selbstreproduktion besitzt.

3·1+1 = 4

4/2 = 2

2/2 = 1

Für jedes N > 1 gilt dagegen:

4N-(3N+1)=N-1>0.

Die Projektleitung bezeichnet diese strikt positive Abweichung seit Beginn der Forschung als Staubkorn.

Der absolute Skalierungsdefekt lautet:

δ(N)=N-1.

Der relative Skalierungsdefekt gegenüber 4N lautet:

δ_rel(N)=(N-1)/(4N).

Der relative Einfluss des Plus-eins-Operators gegenüber 3N lautet:

ε(N)=1/(3N)>0.

Der relativ zu 3N fehlende Betrag zur vierfachen Reproduktion beträgt:

(N-1)/(3N)=1/3-1/(3N).

Die additive Eins bleibt konstant.

Ihr relatives Gewicht verringert sich mit wachsendem N.

Die lokale Abweichung gegenüber der vierfachen Reproduktion besitzt für jeden Zustand größer eins dieselbe Vorzeichenrichtung.

Die bisherigen Untersuchungen konnten diese lokale und normiert akkumulierte Asymmetrie mathematisch beschreiben.

Die globale Unmöglichkeit einer vollständigen Kompensation ist weiterhin offen.

Das langfristige Widerspruchsziel der Projektleitung lautet:

Unter der Annahme eines primitiven positiven Zusatzzyklus mit Minimum N > 1 soll mathematisch N ≤ 1 folgen.

Symbolisch:

1 ≥ N > 1.

Diese Darstellung bezeichnet das gewünschte Ergebnis eines Widerspruchsbeweises.

Sie darf niemals als bereits bewiesene Voraussetzung verwendet werden.

======================================================================
2. ERGEBNIS DES GEMEINSAMEN GEDANKENEXPERIMENTS
======================================================================

Projektleitung und ChatGPT haben ein mathematisches Gedankenexperiment durchgeführt.

Ausgangspunkt war die Frage:

Welche mathematischen Strukturen bleiben für die Existenz eines hypothetischen positiven Collatz-Zyklus unverzichtbar, wenn sämtliche entbehrlichen mathematischen Werkzeuge und redundanten Darstellungen entfernt werden?

Dabei wurden unter anderem folgende Bereiche unterschieden:

- Algebra.
- Zahlentheorie.
- Geometrie.
- Analysis.
- Integralrechnung.
- Differentialrechnung.
- Harmonische Reihen.
- Logarithmen.
- Exponentialfunktionen.
- Wahrscheinlichkeitsrechnung.
- Graphentheorie.
- Kombinatorik.
- Dynamische Systeme.
- Mengenlehre.
- Optimierungsverfahren.
- Transporttheorie.
- Primzahlstrukturen.
- Fibonacci-Folgen.
- Euler-Funktionen.
- Weitere mathematische Prinzipien.

Die Überlegung führte zu einer besonders kompakten arithmetischen Beschreibung der Existenzfrage.

Diese Beschreibung ist unabhängig zu überprüfen.

Das Ziel besteht darin, die Existenz eines hypothetischen positiven Zusatzzyklus möglichst vollständig auf eine ganzzahlige Teilbarkeitsfrage zurückzuführen.

======================================================================
3. VERBINDLICHE GRUNDDEFINITIONEN
======================================================================

Verwende zunächst die beschleunigte ungerade Collatz-Abbildung:

U(x)=(3x+1)/2^v₂(3x+1)

für positive ungerade ganze Zahlen x.

Definiere ein beliebiges nichtleeres endliches Operationswort

w=(a₀,a₁,...,aₖ₋₁)

mit

k ≥ 1

und

aᵢ ∈ ℕ, aᵢ ≥ 1.

Definiere:

S₀=0

Sᵢ=Σ_{j=0}^{i-1}aⱼ

A=Sₖ.

Definiere den vollständigen additiven Zähler:

B(w)=Σ_{i=0}^{k-1}3^{k-1-i}2^{Sᵢ}.

Definiere die Potenzdifferenz:

D(w)=2^A-3^k.

Wo keine Verwechslungsgefahr besteht, verwende die Abkürzungen A, B und D.

Bei der Implementierung in Lean ist auf die Unterscheidung zwischen natürlicher und ganzzahliger Subtraktion zu achten.

Eine negative Potenzdifferenz darf durch abgeschnittene natürliche Subtraktion nicht unbemerkt als mathematische Null behandelt werden.

Alle Aussagen über Restbildung und Teilbarkeit müssen ihren Definitionsbereich ausdrücklich enthalten.

======================================================================
4. HAUPTLEMMA S01-L1 – VOLLSTÄNDIGE ZYKLUSGLEICHUNG
======================================================================

Rekonstruiere unabhängig:

2^A xₖ = 3^k x₀+B.

Für eine Rückkehr xₖ=x₀ folgt:

(2^A-3^k)x₀=B.

Damit:

Dx₀=B.

Prüfe sämtliche historischen Varianten dieser Gleichung aus dem vorhandenen Forschungsbestand.

Insbesondere:

- Präfixsummen.
- Exponenten.
- Indexverschiebungen.
- Orientierung des Operationswortes.
- Definition der Halbierungstiefen.
- Vollständige und beschleunigte Collatz-Abbildung.
- Positive und negative Diophantische Lösungen.
- Rationale Vergleichsmodelle.

Bestimme, welche Bestandteile bereits mathematisch und formal nachgewiesen wurden.

Vermeide unnötige Neufassungen bestehender Lean-Beweise.

======================================================================
5. HAUPTLEMMA S01-L2 – ZYKLISCHE ZÄHLERIDENTITÄT
======================================================================

Definiere die zyklischen Verschiebungen:

wᵢ=(aᵢ,aᵢ₊₁,...,aₖ₋₁,a₀,...,aᵢ₋₁).

Definiere:

Bᵢ=B(wᵢ).

Die Größen A, k und D bleiben bei zyklischen Verschiebungen unverändert.

ChatGPT hat folgende Identität vorgeschlagen:

3Bᵢ+D=2^{aᵢ}Bᵢ₊₁.

Prüfe diese Identität zunächst unabhängig.

Indizes sind zyklisch modulo k zu verstehen.

Untersuche:

- Direkten algebraischen Beweis.
- Induktiven Beweis.
- Darstellung über affine Kompositionen.
- Darstellung über Matrizen.
- Zusammenhang mit bestehenden Projektlemmata.
- Exakte Voraussetzungen.
- Grenzfälle k=1 und k=2.

Formalisiere die Identität in Lean 4.

======================================================================
6. HAUPTLEMMA S01-L3 – AUTOMATISCHE GANZZAHLIGKEIT
======================================================================

Untersuche folgende zentrale Behauptung.

Unter den Voraussetzungen:

D>0

D | B₀

folgt für sämtliche zyklischen Verschiebungen:

D | Bᵢ.

Vorgeschlagener Beweisgang:

D=2^A-3^k ist ungerade.

Daher:

gcd(D,2)=1.

Aus

3Bᵢ+D=2^{aᵢ}Bᵢ₊₁

und

D | Bᵢ

folgt

D | 2^{aᵢ}Bᵢ₊₁.

Wegen der Teilerfremdheit folgt:

D | Bᵢ₊₁.

Somit sind alle Zahlen

xᵢ=Bᵢ/D

ganzzahlig.

Prüfe zusätzlich:

1. Sämtliche Bᵢ sind positiv.
2. Sämtliche Bᵢ sind ungerade.
3. Sämtliche xᵢ sind positiv.
4. Sämtliche xᵢ sind ungerade.
5. Für alle i gilt:

   3xᵢ+1=2^{aᵢ}xᵢ₊₁.

6. Die Halbierungstiefe ist automatisch exakt:

   v₂(3xᵢ+1)=aᵢ.

7. Nach k Schritten gilt:

   xₖ=x₀.

8. Es sind keine zusätzlichen Zwischenzustandsbedingungen erforderlich, sofern sämtliche Voraussetzungen der arithmetischen Konstruktion erfüllt sind.

Versuche ausdrücklich, Behauptung 8 zu widerlegen.

Suche nach:

- Nichtganzzahligen Zwischenzuständen.
- Geraden Zwischenzuständen.
- Falschen Halbierungstiefen.
- Nicht realisierbaren Operationswörtern.
- Negativen oder verschwindenden Zwischenzuständen.
- Verdeckten Zusatzannahmen.

Erstelle einen unabhängigen Papierbeweis und einen vollständigen Lean-Beweis.

======================================================================
7. HAUPTTHEOREM S01-T1 – NOTWENDIGKEIT UND HINLÄNGLICHKEIT
======================================================================

Untersuche folgende zentrale Äquivalenz:

Es existiert ein zusätzlicher positiver Collatz-Zyklus genau dann, wenn ein nichtleeres endliches Operationswort w mit positiven ganzzahligen Exponenten existiert, für das gleichzeitig gilt:

D(w)>0

D(w) | B(w)

B(w)>D(w).

Beweise beide Richtungen vollständig getrennt.

Richtung A:

Tatsächlicher zusätzlicher positiver Collatz-Zyklus

impliziert

Existenz eines entsprechenden Operationswortes.

Richtung B:

Existenz eines entsprechenden Operationswortes

impliziert

Existenz einer tatsächlichen positiven zusätzlichen Collatz-Periode.

Berücksichtige ausdrücklich:

- Ein Operationswort muss zunächst nicht primitiv sein.
- Der Ausgangszustand muss zunächst nicht das Minimum sein.
- Wiederholte Perioden sind zulässig.
- Eine primitive Periode muss extrahierbar sein.
- Die Periode muss zum kleinsten Zustand gedreht werden können.
- Kein Zustand darf innerhalb einer zusätzlichen geschlossenen Bahn zur bekannten Eins führen.
- Die Verbindung zur vollständigen Collatz-Abbildung muss bewiesen werden.

Formuliere die Äquivalenz anschließend mit den tatsächlichen vorhandenen Cycle-Definitionen des Projekts.

Das Haupttheorem darf nicht ausschließlich in einem neu geschaffenen abstrakten Ersatzmodell formalisiert werden.

======================================================================
8. HAUPTTHEOREM S01-T2 – DIE GANZZAHLIGE STAUBKORN-HYPOTHESE
======================================================================

Definiere für D>0:

σ(w)=B(w) mod D(w).

Damit gilt:

0 ≤ σ(w)<D(w).

Die zentrale Forschungshypothese lautet:

Für sämtliche nichtleeren endlichen Operationswörter mit positiven ganzzahligen Exponenten gilt:

D>0 ∧ B>D → B mod D>0.

Kurz:

σ(w)>0.

Untersuche die äquivalente Darstellung:

D>0 ∧ D | B → B=D.

Prüfe die vollständige logische Gleichwertigkeit mit dem allgemeinen Ausschluss zusätzlicher positiver Collatz-Zyklen.

Formalisiere diese Gleichwertigkeit in Lean.

Unterscheide ausdrücklich:

- Beweis der Äquivalenz.
- Beweis der universellen positiven Restbedingung.
- Beweis des allgemeinen Zyklusausschlusses.
- Beweis der vollständigen Collatz-Vermutung.

Die Gleichwertigkeit allein löst das Zyklusproblem noch nicht.

======================================================================
9. HAUPTLEMMA S01-L4 – GEMEINSAME RESTINVARIANZ
======================================================================

Definiere:

rᵢ=Bᵢ mod D.

Untersuche die von ChatGPT vorgeschlagene Beziehung:

3rᵢ ≡ 2^{aᵢ}rᵢ₊₁ mod D.

Prüfe:

gcd(D,2)=1

gcd(D,3)=1

und damit

gcd(D,6)=1.

Untersuche anschließend:

rᵢ=0 ⇔ rᵢ₊₁=0.

Hieraus würde folgen:

Entweder verschwinden sämtliche zyklischen Reste gemeinsam oder sämtliche zyklischen Reste sind strikt positiv.

Prüfe zusätzlich:

gcd(Bᵢ,D)=gcd(Bᵢ₊₁,D).

Definiere die gemeinsame Größe:

g(w)=gcd(B₀,D).

Untersuche, ob diese Größe für sämtliche zyklischen Verschiebungen identisch bleibt.

Formalisiere die korrekten Aussagen in Lean.

Untersuche insbesondere, ob diese Invarianz:

- eine eigenständige neue Ausschlussbedingung darstellt,
- eine unmittelbare Folgerung bekannter Zyklusgleichungen ist,
- lediglich die gemeinsame Ganzzahligkeit beschreibt,
- oder zusätzliche arithmetische Reduktionen ermöglicht.

Wichtig:

Eine gemeinsame Nullrestinvarianz beweist allein keine Nichtteilbarkeit.

Vermeide jeden entsprechenden Zirkelschluss.

======================================================================
10. EIGENER ZUSATZANSATZ – DER GEMEINSAME REDUZIERTE NENNER
======================================================================

Definiere:

g=gcd(B,D)

q=D/g

pᵢ=Bᵢ/g.

Untersuche folgende Behauptungen:

xᵢ=pᵢ/q

gcd(pᵢ,q)=1

3pᵢ+q=2^{aᵢ}pᵢ₊₁.

Sämtliche rationalen Zykluszustände besitzen damit möglicherweise denselben vollständig gekürzten Nenner q.

Prüfe die genaue Äquivalenz:

q=1 ⇔ D | B.

Untersuche anschließend die Interpretation als verallgemeinerte Collatz-Abbildung:

U_q(x)=(3x+q)/2^v₂(3x+q).

Prüfe, ob jedes rationale Vergleichsmodell mit D>0 eine primitive ganzzahlige Darstellung für einen passenden additiven Operator q besitzt.

Untersuche insbesondere die Verbindung zur ursprünglichen Idee der Projektleitung:

3N+N=4N.

Die Projektleitung stellte früh die Frage, ob zusätzliche Zyklen eine Veränderung des additiven Operators benötigen könnten, um eine vollständige Selbstreproduktion zu erreichen.

Prüfe diese Verbindung mathematisch exakt.

Untersuche die alternative universelle Forschungshypothese:

D>0 ∧ B>D → q>1.

Ermittle, ob sich diese Formulierung günstiger untersuchen lässt als der unmittelbare Rest σ.

Da q ein positiver Teiler von D ist und D teilerfremd zu 6 ist, prüfe zusätzlich:

q>1 → q≥5.

Unterscheide dabei den reduzierten Nenner q konsequent vom eigentlichen Rest σ.

Untersuche bestehende internationale Arbeiten über rationale Collatz-Zyklen und verallgemeinerte 3x+c-Abbildungen.

======================================================================
11. DIE BESONDERE ROLLE DER EINS
======================================================================

Prüfe die vollständige Charakterisierung des Gleichheitsfalls:

B=D.

Für das Operationswort

w=(2)

gilt:

A=2

D=2²-3=1

B=1

x₀=1.

Untersuche sämtliche Wiederholungen:

w=(2,2,...,2).

Beweise oder widerlege:

D>0 ∧ B=D

genau dann, wenn sämtliche Exponenten des Operationswortes gleich zwei sind.

Prüfe die ungerade Collatz-Abbildung an der Eins:

U(1)=1.

Untersuche, ob die Determiniertheit diese vollständige Charakterisierung unmittelbar liefert.

Versuche zusätzlich einen direkten algebraischen Beweis ohne Rückgriff auf die Iterationsdefinition.

Prüfe anschließend folgende stärkste Formulierung:

Für jedes endliche positive Operationswort gilt:

D>0 ∧ D | B → alle aᵢ=2.

Untersuche ihre Gleichwertigkeit mit dem allgemeinen Zyklusausschluss.

Achte darauf, diese stärkste Formulierung nicht versehentlich als bereits bewiesene Voraussetzung einzusetzen.

======================================================================
12. PRIMITIVE OPERATIONSWÖRTER UND WIEDERHOLUNGEN
======================================================================

Untersuche die Wirkung der Wiederholung eines vollständigen Operationswortes.

Sei w ein Wort mit Parametern k,A,B,D.

Sei w^m seine m-fache Wiederholung.

Prüfe:

D(w^m)=(2^A)^m-(3^k)^m.

Untersuche die gemeinsame Faktorisierung:

F_m=Σ_{j=0}^{m-1}(2^A)^{m-1-j}(3^k)^j.

Prüfe anschließend:

D(w^m)=D(w)F_m

B(w^m)=B(w)F_m.

Daraus könnten folgen:

B(w^m)/D(w^m)=B(w)/D(w)

gcd(B(w^m),D(w^m))=F_m gcd(B(w),D(w))

q(w^m)=q(w)

σ(w^m)=F_m σ(w).

Prüfe sämtliche Aussagen unabhängig.

Ermittle, welche Parameter durch bloße Wortwiederholung künstlich anwachsen und welche tatsächlich die primitive Zyklusstruktur beschreiben.

Untersuche insbesondere, ob der reduzierte Nenner q eine geeignetere primitive Invariante darstellt als der unnormierte Rest σ.

Reduziere weitere mathematische Untersuchungen möglichst auf primitive Operationswörter.

======================================================================
13. ÜBERTRAGUNG DER BISHERIGEN FORSCHUNGSERGEBNISSE
======================================================================

Nutze den vollständigen verfügbaren Forschungsbestand einschließlich:

- Runde 1 bis einschließlich Runde 51.
- M01.
- M02.
- V01.
- V01-B.

Berücksichtige die noch nicht abgeschlossene semantische Revision.

Übernimm ungeprüfte Aussagen ausschließlich als entsprechend gekennzeichnete Hypothesen.

Erstelle eine vollständige Zuordnung sämtlicher relevanter bisheriger Ausschlussbedingungen zur neuen arithmetischen Darstellung.

Klassifiziere jede Bedingung danach, ob sie:

A. Die Anzahl k einschränkt.
B. Die Gesamthalbierungssumme A einschränkt.
C. Die einzelnen Exponenten aᵢ einschränkt.
D. Die Präfixsummen Sᵢ einschränkt.
E. Den Zähler B einschränkt.
F. Die Potenzdifferenz D einschränkt.
G. Den größten gemeinsamen Teiler g einschränkt.
H. Den reduzierten Nenner q einschränkt.
I. Den Rest σ einschränkt.
J. Die gemeinsame Teilbarkeit direkt verhindert.
K. Nur eine äquivalente Umformulierung darstellt.
L. Keine zusätzliche Ausschlusskraft in diesem Modell besitzt.

Mehrfachzuordnungen sind zulässig.

Prüfe insbesondere:

- Dreierfreiheit.
- Minimum N.
- Maximum M.
- Rückkehrtiefen.
- Zwingende Rückkehr über 4N und 2N.
- Teilerfremdheit benachbarter Zustände.
- Binäre und ternäre Wortmasken.
- Gemeinsame Mindestabstände.
- Präfix- und Suffixbedingungen.
- Gewichtete Präfixverluste.
- Produktbedingungen.
- Summenbedingungen.
- Logarithmische Kompensationsschranken.
- Harmonische Kehrwertschranken.
- Mindeststreuung.
- Jensen-Verschärfungen.
- Integralbedingungen.
- Injektivität.
- Bildplatzbedingungen.
- Transportbedingungen.
- Euler-Reproduktionstest.
- Binärkodierung.
- Niedrigbandbedingungen.
- Hochlagen.
- E=c+r.
- 12er-, 17er- und 29er-Abstände.
- 53er-Potenzrelation.
- 665er-Phasenbedingungen.
- Diskrete Innenlücken.
- Zeitversetzte Belegungsdefizite.
- Periodische Punktkapazitäten.

Zentrale Frage:

Welche dieser Bedingungen liefern tatsächlich unabhängige Information über die Unmöglichkeit von q=1 beziehungsweise σ=0?

======================================================================
14. EIGENSTÄNDIGER BEWEISVERSUCH DER UNIVERSALEN POSITIVITÄT
======================================================================

Dies ist das mathematische Hauptziel des Sonderauftrags.

Versuche eigenständig einen vollständigen Beweis:

Für alle endlichen positiven Operationswörter w gilt:

D(w)>0 ∧ B(w)>D(w)

impliziert

B(w) mod D(w)>0.

Untersuche dabei mindestens folgende unabhängige Beweisrichtungen.

A. Direkte Teilbarkeitsargumente.
B. Zyklische Restinvarianz.
C. Gemeinsamer reduzierter Nenner.
D. Primfaktorzerlegungen von D.
E. Gleichzeitige Kongruenzen für sämtliche zyklischen Zähler.
F. Nichtnegative und gewichtete Präfixverluste.
G. Struktur primitiver Operationswörter.
H. Einschränkungen durch Minimum und Maximum.
I. Gemeinsame Vorwärts- und Rückwärtsbedingungen.
J. Kopplung der letzten beiden Rückkehrtiefen.
K. Diophantische Approximation der Potenzdifferenz.
L. Kombinatorische Extremalargumente.
M. Ausschluss vollständiger arithmetischer Belegungen.
N. Unendlicher Abstieg.
O. Wohlfundierte Ordnungen und Potentialfunktionen.
P. Gemeinsame Anwendung bisher getrennter Ausschlussbedingungen.
Q. Eigene alternative mathematische Ansätze.

Die Liste schränkt deine wissenschaftliche Freiheit nicht ein.

Falls ein Verfahren keine Fortschritte erzielt, untersuche die mathematische Ursache und wechsle begründet zu einer anderen Strategie.

Vermeide eine rein mechanische Erhöhung endlicher Suchgrenzen ohne zusätzlichen strukturellen Erkenntnisgewinn.

======================================================================
15. BESONDERE GEGENPRÜFUNG GEGEN ZIRKELSCHLÜSSE
======================================================================

Die vorgeschlagene Staubkorn-Hypothese ist möglicherweise exakt äquivalent zum allgemeinen Zyklusausschluss.

Daher besteht eine erhebliche Gefahr, das gewünschte Ergebnis lediglich in anderer Schreibweise vorauszusetzen.

Prüfe bei jedem Beweisversuch ausdrücklich:

- Wird σ>0 bereits indirekt vorausgesetzt?
- Wird q>1 bereits indirekt vorausgesetzt?
- Wird Nichtgeschlossenheit bereits vorausgesetzt?
- Wird ein zusätzlicher Zyklus durch eine unbewiesene Nebenbedingung ausgeschlossen?
- Wird eine nur für bekannte Bahnen bestätigte Eigenschaft auf sämtliche hypothetischen Bahnen übertragen?
- Wird eine statistische Verteilung als universelle deterministische Eigenschaft verwendet?
- Wird aus einer lokalen positiven Abweichung ohne weiteren Beweis eine globale positive Rückkehrabweichung gefolgert?
- Werden notwendige und hinreichende Bedingungen verwechselt?
- Werden Quantoren unzulässig vertauscht?
- Wird die Vollständigkeit einer endlichen Suche überschätzt?

Für jeden mathematischen Beweisversuch ist die erste offene Beweisverpflichtung zu identifizieren.

======================================================================
16. VERBINDLICHE KONTROLLBEISPIELE
======================================================================

Untersuche mindestens folgende Operationswörter unabhängig.

Kontrollfall 1:

w=(2)

Bekannter Fixpunkt.

Kontrollfall 2:

w=(2,2,2)

Nichtprimitive Wiederholung des bekannten Fixpunktes.

Kontrollfall 3:

w=(1,3)

A=4

D=16-9=7

B=3+2=5.

Kontrollfall 4:

w=(1,1,3)

A=5

D=32-27=5

B=9+6+4=19

σ=4

q=5

x₀=19/5.

Rekonstruiere sämtliche zyklischen Verschiebungen und alle zugehörigen rationalen Zwischenzustände.

Prüfe die gemeinsame Nennerinvarianz.

Untersuche anschließend:

- Sämtliche bisherigen rationalen Vergleichsmodelle des Projekts.
- Historische Gegenmodelle aus Runde 47 und 48.
- Die Gegenmodelle aus Runde 51.
- Geeignete selbst entwickelte Gegenmodelle.
- Fälle mit B<D.
- Fälle mit B=D.
- Fälle mit B>D.
- Fälle mit D≤0.
- Fälle mit nichttrivialem gemeinsamen Teiler.
- Fälle mit extrem kleinen positiven Resten.
- Fälle mit großen gemeinsamen Teilern.
- Fälle mit wiederholten Operationswörtern.

Suche insbesondere nach Beispielen, welche möglichst viele bisherige notwendige Bedingungen gleichzeitig erfüllen, aber an einer einzigen gemeinsamen Teilbarkeitsbedingung scheitern.

Verwende dabei exakte Ganzzahlarithmetik und rationale Arithmetik.

======================================================================
17. NUMERISCHE UND EXPERIMENTELLE FORSCHUNG
======================================================================

Entwickle reproduzierbare Prüfroutinen zur Untersuchung von Operationswörtern.

Erfasse mindestens:

- Wortlänge k.
- Halbierungssumme A.
- Operationswort.
- Primitive Grundperiode.
- Zähler B.
- Potenzdifferenz D.
- Rest σ.
- Gemeinsamer Teiler g.
- Reduzierter Nenner q.
- Sämtliche zyklischen Zähler.
- Sämtliche zyklischen Reste.
- Minimale und maximale rationale Zustände.
- Erfüllte und verletzte Ausschlussbedingungen.

Untersuche systematisch das Verhalten bei zunehmender Wortlänge.

Nutze zyklische Äquivalenz und primitive Wortreduktion zur Vermeidung redundanter Berechnungen.

Dokumentiere die tatsächlichen Suchgrenzen, Abdeckungsbeweise und Ausschlussfilter.

Beweisentscheidende Vergleiche müssen exakt durchgeführt werden.

Untersuche zusätzlich relative Größen wie:

σ/D

und

min(σ,D-σ)/D.

Unterscheide ausdrücklich zwischen einer positiven absoluten ganzzahligen Abweichung und einer beliebig kleinen relativen Abweichung.

Eine widerlegte universelle relative Abstandsschranke darf nicht erneut als Voraussetzung eingeführt werden.

======================================================================
18. INTERNATIONALE LITERATUR UND NEUHEITSPRÜFUNG
======================================================================

Führe eine gezielte internationale Literaturrecherche durch.

Untersuche insbesondere vorhandene Arbeiten zu:

- Collatz cycle equations.
- Syracuse cycles.
- Böhm-Sontacchi cycle formula.
- Böhm-Sontacchi parametrization.
- Rational Collatz cycles.
- Generalized 3x+c cycles.
- Primitive cycles.
- Parity vectors.
- Exponent vectors.
- Cyclic permutations of parity vectors.
- Rational periodic points.
- Common denominators of rational cycles.
- Divisibility conditions for Collatz cycles.
- Diophantine formulations of the 3x+1 problem.
- 2-adic periodic points.
- Formalized Collatz cycle characterizations.
- Lean 4 formalizations of Collatz cycle equations.

Erweitere die Recherche eigenständig anhand der Originalquellen und ihrer Literaturverzeichnisse.

Prüfe jede wesentliche mathematische Aussage darauf, ob sie:

- Bereits bekannt ist.
- Eine unmittelbare Folgerung bekannter Ergebnisse ist.
- Unabhängig wiederentdeckt wurde.
- Eine alternative Herleitung darstellt.
- Eine vorhandene Aussage erweitert.
- Eine eigenständige Formalisierung darstellt.
- Tatsächlich potenziell neu ist.
- Hinsichtlich ihrer Priorität ungeklärt bleibt.

Besonders die bekannte Zyklusgleichung darf ohne belastbare Literaturprüfung nicht als eigene Erstentdeckung dargestellt werden.

Dokumentiere Originalquelle, Autor, Jahr, Satznummer, Seitenzahl, Version und genaue mathematische Übereinstimmung.

Keine unbelegten Behauptungen über Fehler anderer Wissenschaftler.

Keine internationale Prioritätsbehauptung aufgrund fehlender Suchtreffer.

======================================================================
19. LEAN-4-FORMALISIERUNG
======================================================================

Die vollständige Formalisierung der folgenden Kernaussagen besitzt höchste Priorität:

S01-L1:
Exakte Operationsgleichung.

S01-L2:
Zyklische Zähleridentität.

S01-L3:
Automatische Ganzzahligkeit aller zyklischen Zwischenzustände.

S01-L4:
Gemeinsame Nullrestinvarianz.

S01-L5:
Invarianz des größten gemeinsamen Teilers.

S01-L6:
Gemeinsamer reduzierter Nenner.

S01-L7:
Charakterisierung des Gleichheitsfalls B=D.

S01-L8:
Verhalten unter Wortwiederholung.

S01-T1:
Notwendige und hinreichende arithmetische Charakterisierung zusätzlicher positiver Zyklen.

S01-T2:
Äquivalenz zwischen universeller Staubkorn-Hypothese und allgemeinem Zyklusausschluss.

S01-T3:
Allgemeiner Zyklusausschluss ausschließlich bei tatsächlich vollständig geschlossenem mathematischem Beweis.

Nutze vorhandene Lean-Definitionen und bestehende Beweise.

Stelle die vollständige Verbindung zur tatsächlichen Collatz-Abbildung des Projekts her.

Unterscheide natürliche Zahlen, ganze Zahlen und rationale Zahlen explizit.

Prüfe leere Worte, Exponenten null, Division durch null, abgeschnittene Subtraktion und Randfälle.

Keine Verwendung unbegründeter Axiome.

Keine Verwendung von sorry oder sorryAx.

Keine versteckte Einführung der Staubkorn-Hypothese als Axiom.

Verwende #print axioms.

Zugelassene Standardaxiome:

- propext
- Classical.choice
- Quot.sound

Führe einen sauberen vollständigen Neuaufbau durch.

Prüfe neue Wurzelsätze unabhängig mit Nanoda, soweit technisch möglich.

Führe aussagekräftige Negativkontrollen durch.

Dokumentiere exakt, welche Aussagen vollständig bewiesen wurden und welche nur unter zusätzlichen Annahmen gelten.

======================================================================
20. VERBINDLICHE WISSENSCHAFTLICHE ABSCHLUSSFRAGEN
======================================================================

Beantworte sämtliche folgenden Fragen einzeln.

01. Ist die von ChatGPT vorgeschlagene arithmetische Reduktion vollständig korrekt?
02. Sind D>0, D|B und B>D gemeinsam notwendig und hinreichend?
03. Ist die Ganzzahligkeit sämtlicher Zwischenzustände bereits durch eine einzige Teilbarkeitsentscheidung garantiert?
04. Sind sämtliche Halbierungstiefen automatisch exakt?
05. Ist die zyklische Zähleridentität korrekt?
06. Ist die gemeinsame Nullrestinvarianz korrekt?
07. Ist der größte gemeinsame Teiler sämtlicher zyklischer Zähler mit D invariant?
08. Besitzen sämtliche rationalen Zustände denselben vollständig gekürzten Nenner?
09. Ist q=1 exakt äquivalent zur ganzzahligen Realisierbarkeit?
10. Ist q>1 stets mit q≥5 verbunden?
11. Welche mathematische Bedeutung besitzt der Zusammenhang mit verallgemeinerten 3x+c-Abbildungen?
12. Ist B=D ausschließlich für Operationswörter aus Zweien möglich?
13. Welche Eigenschaften bleiben bei Wortwiederholungen invariant?
14. Welche Größen wachsen lediglich durch Wiederholung?
15. Ist die Staubkorn-Hypothese vollständig äquivalent zum allgemeinen positiven Zyklusausschluss?
16. Welche Bestandteile dieser Herleitung waren bereits bekannt?
17. Welche Bestandteile waren bereits im Projekt vorhanden?
18. Welche Bestandteile wurden unabhängig wiederentdeckt?
19. Welche Bestandteile sind potenziell eigenständige Beiträge?
20. Welche bisherigen Ausschlussbedingungen schränken B ein?
21. Welche bisherigen Ausschlussbedingungen schränken D ein?
22. Welche bisherigen Ausschlussbedingungen schränken g ein?
23. Welche bisherigen Ausschlussbedingungen schränken q ein?
24. Welche bisherigen Ausschlussbedingungen erzwingen unmittelbar positive Reste für bestimmte Wortklassen?
25. Welche Bedingungen sind in der neuen Darstellung redundant?
26. Welche gemeinsame Bedingungskombination besitzt den größten tatsächlichen zusätzlichen Ausschlussgewinn?
27. Kann eine vollständige unendliche Klasse primitiver Operationswörter zusätzlich ausgeschlossen werden?
28. Existieren Gegenmodelle gegen die bevorzugten Beweisstrategien?
29. Gibt es eine universelle positive absolute Restuntergrenze, die unabhängig vom vorausgesetzten Zyklusausschluss bewiesen werden kann?
30. Kann die relative Restabweichung beliebig klein werden?
31. Ist eine alternative Betrachtung über den reduzierten Nenner q mathematisch aussichtsreicher?
32. Kann die ursprüngliche Asymmetriehypothese formal mit der ganzzahligen Restgleichung verbunden werden?
33. Welche direkte Implikation zwischen lokalem Skalierungsdefekt und globaler Nichtteilbarkeit fehlt gegebenenfalls?
34. Welche neuen Aussagen wurden vollständig in Lean formalisiert?
35. Welche Aussagen wurden unabhängig durch Nanoda geprüft?
36. Wurde ein allgemeiner Ausschluss zusätzlicher positiver Collatz-Zyklen erreicht?
37. Falls nein, welche exakt formulierte mathematische Aussage fehlt noch?
38. Falls ja, welche unabhängigen Gegenprüfungen bestätigen den Beweis?
39. Welche zusätzliche Beweisverpflichtung verbleibt hinsichtlich unbeschränkter Bahnen?
40. Welche nächste Forschungsrichtung empfiehlst du nach dieser Sonderuntersuchung?

======================================================================
21. VERBINDLICHE ERGEBNISDOKUMENTATION
======================================================================

Erstelle mindestens folgende wissenschaftlich substanzielle Dokumente:

01. COLLATZ_S01_ABSCHLUSS.md
02. COLLATZ_S01_ARBEITSSTATUS.md
03. COLLATZ_S01_GRUNDDEFINITIONEN.md
04. COLLATZ_S01_ARITHMETISCHE_REDUKTION.md
05. COLLATZ_S01_ZYKLISCHE_ZAEHLER.md
06. COLLATZ_S01_GANZZAHLIGKEIT.md
07. COLLATZ_S01_AEQUIVALENZBEWEIS.md
08. COLLATZ_S01_STAUBKORN_HYPOTHESE.md
09. COLLATZ_S01_RESTINVARIANZ.md
10. COLLATZ_S01_GGT_INVARIANZ.md
11. COLLATZ_S01_REDUZIERTER_NENNER.md
12. COLLATZ_S01_VERALLGEMEINERTE_ZYKLEN.md
13. COLLATZ_S01_EINZIGARTIGKEIT_DER_EINS.md
14. COLLATZ_S01_WORTWIEDERHOLUNGEN.md
15. COLLATZ_S01_BEDINGUNGSTRANSFER.md
16. COLLATZ_S01_GEMEINSAME_UNVEREINBARKEIT.md
17. COLLATZ_S01_GEGENMODELLE.md
18. COLLATZ_S01_KONTROLLRECHNUNGEN.md
19. COLLATZ_S01_UNIVERSELLER_BEWEISVERSUCH.md
20. COLLATZ_S01_WIDERLEGUNGSPRUEFUNG.md
21. COLLATZ_S01_LITERATURVERGLEICH.md
22. COLLATZ_S01_EIGENSTAENDIGKEIT.md
23. COLLATZ_S01_LEAN_PRUEFUNG.md
24. COLLATZ_S01_NANODA_PRUEFUNG.md
25. COLLATZ_S01_FEHLENDES_LEMMA.md
26. COLLATZ_S01_ENTSCHEIDUNGSFRAGEN.md
27. COLLATZ_S01_ALLGEMEINVERSTAENDLICH.md
28. UEBERGABE_AN_CHATGPT_S01.md

Zusätzlich:

- Lean-Quellen.
- Reproduzierbare mathematische Prüfprogramme.
- Maschinenlesbare Ergebnisdatensätze.
- Transfermatrix bisheriger Ausschlussbedingungen.
- Abhängigkeitsgraph.
- Literaturverzeichnis im BibTeX-Format.
- Exakte Kontrollrechnungen.
- Verifikationsprotokolle.
- Dateimanifest.
- SHA-256-Prüfsummen.
- Vollständiges Forschungsarchiv als ZIP.

Erstelle zusätzlich ein kompaktes mathematisches Kernmanuskript in deutscher und englischer Sprache mit LaTeX-Quellen und PDF.

Die Manuskripte müssen den tatsächlichen wissenschaftlichen Ergebnisstand wiedergeben.

Eine bewiesene Äquivalenz darf nicht als vollständiger Collatz-Beweis bezeichnet werden.

======================================================================
22. GIT-SICHERUNG UND UNTERBRECHUNGSSCHUTZ
======================================================================

Verwende die bestehende lokale Git-Konfiguration.

Autorisiertes Repository:

https://github.com/Clickybunty/Collatz.git

Branch main.

Prüfe zunächst:

git remote -v
git branch --show-current
git status
git rev-parse HEAD
git ls-remote origin refs/heads/main

Verwende für projektbezogene Git-Operationen keinen zusätzlichen ChatGPT-GitHub-Connector, sofern die lokale Git-Konfiguration ausreicht.

Externe wissenschaftliche Repositorien dürfen ausschließlich lesend zur wissenschaftlichen Prüfung abgerufen werden.

Sichere den vollständigen Forschungsauftrag vor Beginn.

Erhalte sämtliche vorbestehenden fremden Änderungen, unversionierten Dateien und lokalen Löschungen.

Erhalte insbesondere den vollständigen Revisionsstand V01-B einschließlich Fortsetzungspunkt T0051.

Erstelle regelmäßig belastbare Zwischenstände.

Dokumentiere:

- Abgeschlossene Lemmata.
- Offene Lemmata.
- Bereits durchgeführte Gegenprüfungen.
- Laufende Berechnungen.
- Technische Hindernisse.
- Exakten Fortsetzungspunkt.

Commit und Push der eigenen Forschungsergebnisse sind verpflichtend.

Verifiziere abschließend:

- Lokalen HEAD.
- origin/main.
- Direkt abgefragten entfernten Git-Commit.
- Übereinstimmung sämtlicher Referenzen.
- ZIP-Integrität.
- SHA-256-Prüfsummen.
- Dateimanifest.
- Reproduzierbarkeit.
- Erhaltung fremder Änderungen.
- Erhaltung des V01-B-Arbeitsstands.

Keine destruktiven Git-Befehle.

Kein Force-Push.

Keine externe wissenschaftliche Einreichung.

Keine Kontaktaufnahme mit externen Wissenschaftlern.

======================================================================
23. ABSCHLIESSENDE WEISUNG DER PROJEKTLEITUNG
======================================================================

Diese Untersuchung besitzt für die Projektleitung eine besondere Bedeutung.

Die ursprüngliche Forschungsintuition bestand seit Beginn darin, dass die Eins innerhalb des bekannten Collatz-Zyklus eine exakte Selbstreproduktion besitzt und dass bei größeren Zuständen eine strikt positive Asymmetrie auftritt.

Nach mehr als 50 Forschungsrunden liegt nun eine mögliche rein ganzzahlige Formulierung der entscheidenden Forschungsfrage vor.

Gesucht wird ein unabhängiger mathematischer Nachweis, dass für jede mögliche zusätzliche geschlossene Operationsstruktur ein positiver ganzzahliger Rest unvermeidbar ist.

Das Staubkorn soll vollständig ohne numerische Näherungswerte, Rundungsfehler oder statistische Annahmen beschrieben werden.

Die zentrale Zielaussage lautet:

D>0 ∧ B>D → B mod D≥1.

Die alternative Zielaussage lautet:

D>0 ∧ B>D → D/gcd(B,D)>1.

Die gewünschte Konsequenz lautet:

D>0 ∧ D|B → B=D.

Damit würde die einzige positive ganzzahlige geschlossene Collatz-Struktur der bekannte Zyklus mit Minimum eins bleiben.

Ob diese Aussagen tatsächlich allgemein bewiesen werden können, ist vollständig ergebnisoffen.

Versuche den Beweis mit sämtlichen mathematisch geeigneten Verfahren eigenständig zu entwickeln.

Versuche gleichzeitig, jeden eigenen Beweis zu widerlegen.

Priorisiere echte mathematische Erkenntnisse gegenüber der bloßen Erweiterung numerischer Suchbereiche.

Wenn ein allgemeiner Beweis nicht gelingt, erwarte ich eine präzise Darstellung der stärksten erreichten Teilergebnisse und der ersten tatsächlich offenen Beweisverpflichtung.

Arbeite selbstständig, wissenschaftlich kritisch und ohne routinemäßige Rückfragen.

Beginne jetzt mit Sonderforschungsauftrag S01.

Ende des verbindlichen Forschungsauftrags.
