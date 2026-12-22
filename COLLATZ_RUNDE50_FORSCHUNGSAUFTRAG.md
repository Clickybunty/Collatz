WISSENSCHAFTLICHER FORSCHUNGSAUFTRAG
COLLATZ – JUBILÄUMSRUNDE 50

Projektleitung: Stevan Menicanin
Wissenschaftliche Zusammenarbeit: ChatGPT und AG Codex
Repository: Clickybunty/Collatz

ARBEITSTITEL

Die Unmöglichkeit der vollständigen Kompensation –
Deterministische Collatz-Dynamik, exponentielle
Wachstums- und Zerfallsprozesse, arithmetische
Rückkehrabweichungen und die Einzigartigkeit der Eins.

============================================================
0. AUSDRÜCKLICHE FREIGABE
============================================================

Hiermit wird Forschungsrunde 50 vollständig freigegeben.

Es handelt sich um einen ausführenden Forschungsauftrag.

Arbeite selbstständig, wissenschaftlich, kritisch,
dynamisch und ergebnisoffen.

Keine weiteren Rückfragen zur Durchführung.

Du erhältst ausdrücklich die Möglichkeit, eigene mathematische
Ideen zu entwickeln, zusätzliche Forschungsrichtungen zu
eröffnen, Hypothesen zu widerlegen, Prioritäten aufgrund neuer
Erkenntnisse anzupassen und selbstständig vollständige
Beweisversuche durchzuführen.

Das übergeordnete Ziel bleibt die Lösung der
Collatz-Vermutung.

Die höchste Priorität besitzt weiterhin der allgemeine
Ausschluss zusätzlicher positiver Collatz-Zyklen.

Die zweithöchste Priorität besitzt der Ausschluss
unbeschränkter positiver Collatz-Bahnen.

Sollten sich während der Untersuchung einer nachgeordneten
Forschungsrichtung Erkenntnisse ergeben, die für eine
höher priorisierte Forschungsrichtung relevant sind,
ist automatisch zu dieser zurückzukehren.

Diese Rückkopplung ist ausdrücklich erwünscht.

Eine erfolgreiche Widerlegung einer unserer Hypothesen
ist ein wissenschaftlich wertvolles Ergebnis.

Es besteht keinerlei Verpflichtung, die Vorstellungen
der Projektleitung oder von ChatGPT zu bestätigen.

============================================================
1. VERBINDLICHE FORSCHUNGSGRUNDLAGE
============================================================

Lies vor Beginn insbesondere vollständig:

- FORSCHUNGSBERATUNG_RUNDE_50.md
- COLLATZ_RUNDE50_STRATEGIEVORSCHLAG.md
- COLLATZ_RUNDE50_MATHEMATISCHE_ANLAGE.md
- COLLATZ_RUNDE50_FLIPPER_HYPOTHESE.md
- COLLATZ_RUNDE50_ENERGIEBILANZ.md
- COLLATZ_RUNDE50_PUBLIKATIONSSTRATEGIE.md

Berücksichtige zusätzlich die mathematisch relevanten
Ergebnisse der Runden 41 bis 49 sowie den historischen
Bedingungskatalog, die Gegenmodelle, Abhängigkeitsgraphen,
Lean-Module und dokumentierten Methodengrenzen.

Rekonstruiere insbesondere die bisherigen Erkenntnisse zu:

- Ganzzahliger Schließbarkeit
- Struktureller Asymmetrie
- Akkumulation des Plus-eins-Operators
- Gewichteten Präfixverlusten
- Gemeinsamer Kompensationskapazität
- Virtuellen und tatsächlichen Höhen
- 665er-Phasenstruktur
- Niedrigbandabständen 12, 17 und 29
- Belegungsdefiziten und Injektivität
- Binären und ternären Operationsmasken
- Rationalen Gegenmodellen
- Erzwungenen Erweiterungen
- Adaptiven Einmündungssperren
- Grenzen lokaler Potentialfunktionen
- Unbeschränkten Bahnen und kritischen Frequenzen

Gehe dabei nicht ungeprüft davon aus, dass sämtliche
früheren Aussagen korrekt oder voneinander unabhängig sind.

Sichere diesen vollständigen Forschungsauftrag vor Beginn
der eigentlichen Forschungsarbeiten im Repository.

============================================================
2. URSPRÜNGLICHE FORSCHUNGSINTUITION DER PROJEKTLEITUNG
============================================================

Die gesamte bisherige Forschung begann mit einer
grundlegenden Beobachtung.

Der bekannte Collatz-Zyklus

1 → 4 → 2 → 1

besitzt eine exakte Selbstreproduktion.

Es gilt:

(3·1+1)/4 = 1.

Für jedes n > 1 gilt dagegen:

(3n+1)/4 < n.

Die exakte Differenz lautet:

4n-(3n+1) = n-1 > 0.

Würde der additive Operator anstelle der konstanten Eins
den jeweiligen Ausgangswert n verwenden, ergäbe sich:

3n+n = 4n.

Damit wäre für jeden positiven Ausgangswert eine unmittelbare
Selbstreproduktion nach zwei Halbierungen möglich.

Die tatsächliche Collatz-Regel verwendet jedoch konstant +1.

Diese Eigenschaft erzeugt eine lokale, gleichgerichtete,
zustandsabhängige Asymmetrie.

Untersuche diese Beobachtung ausdrücklich unter der Frage,
ob sie unter sämtlichen tatsächlichen arithmetischen
Bindungen eines hypothetischen Zyklus jemals vollständig
kompensiert werden kann.

Die symbolische Vorstellung der Projektleitung lautet:

1 ≥ N > 1.

Diese Schreibweise ist als angestrebter Widerspruch
zu verstehen.

Gesucht wird eine mathematische Herleitung, durch die
aus der Existenz eines hypothetischen Zusatzzyklus mit
Minimum N > 1 zwingend N ≤ 1 folgen würde.

Die Einzigartigkeit des positiven Fixpunktes allein
beweist keinen Ausschluss längerer Perioden.

Genau diese Lücke ist Gegenstand der Forschung.

============================================================
3. EINHEITLICHE MATHEMATISCHE NOTATION
============================================================

Verwende mindestens folgende ausdrücklich voneinander
getrennte Abbildungen.

Klassische Collatz-Abbildung C:

C(n) = n/2 für gerade n,
C(n) = 3n+1 für ungerade n.

Verkürzte Collatz-Abbildung T:

T(n) = n/2 für gerade n,
T(n) = (3n+1)/2 für ungerade n.

Ungerade Collatz-Abbildung U:

U(n) = (3n+1)/2^a,

wobei

a = v₂(3n+1).

Für einen hypothetischen primitiven positiven Zusatzzyklus:

x₀ = N,
xₖ = N,
xᵢ ≥ N > 1.

Die ungeraden Zustände vor der ersten Rückkehr sind
paarweise verschieden.

Definiere:

aᵢ = v₂(3xᵢ+1),

S₀ = 0,

Sⱼ = Summe der aᵢ für i < j,

A = Sₖ.

Dokumentiere sämtliche weiteren Variablen eindeutig.

Verhindere Verwechslungen zwischen:

- Anzahl klassischer Collatz-Schritte
- Anzahl verkürzter T-Schritte
- Anzahl ungerader U-Schritte
- Gesamtzahl der Halbierungen
- Zusätzlichen Halbierungen nach dem ersten Teilen
- Präfixen, Restwegen und vollständigen Perioden

============================================================
4. P1 – DIE UNIVERSELLE POSITIVE RÜCKKEHRABWEICHUNG
============================================================

Dies ist das zentrale mathematische Forschungsziel.

Untersuche die exakte algebraische Darstellung:

2^Sⱼ xⱼ = 3^j N + Bⱼ.

Dabei:

B₀ = 0,

Bⱼ₊₁ = 3Bⱼ + 2^Sⱼ.

Für eine vollständige Rückkehr folgt:

(2^A-3^k)N = Bₖ.

Definiere:

G = 2^A-3^k.

Untersuche die Rückkehrabweichung:

Δ = Bₖ-GN.

Es gilt exakt:

Δ = 2^A(xₖ-N).

Gesucht wird ein unabhängiger allgemeiner Nachweis:

|Δ| > 0

für sämtliche zulässigen Kandidaten einer zusätzlichen
positiven primitiven Periode mit Minimum N > 1.

Beachte dabei ausdrücklich die Gefahr einer zirkulären
Argumentation.

Die Feststellung, dass eine Nichtrückkehr eine positive
absolute Abweichung erzeugt, ist kein Beweis der
Unmöglichkeit einer Rückkehr.

Gesucht werden unabhängig hergeleitete Bedingungen,
die Δ = 0 ausschließen.

------------------------------------------------------------
4.1 Die Staubkorn-Hypothese
------------------------------------------------------------

Die Projektleitung bezeichnet die kleinste verbleibende
positive Abweichung als Staubkorn.

Untersuche dazu für einen tatsächlichen Präfixzustand x,
ein angestrebtes Minimum N, verbleibende ungerade Schritte t
und verbleibende Halbierungen s:

R = 2^s N - 3^t x.

R beschreibt den exakt erforderlichen additiven
Kompensationswert.

Für ein zulässiges Restwort mit Präfixsummen dᵢ gilt:

B = Summe über i von 0 bis t-1:

3^(t-1-i) · 2^dᵢ.

Definiere eine unabhängig konstruierte Menge zulässiger
Korrekturwerte:

B_zul(N,x,t,s).

Untersuche anschließend:

δ(N,x,t,s) = min |R-B|

über alle B aus B_zul.

Eine leere zulässige Menge bedeutet unmittelbaren Ausschluss.

Für nichtleere Mengen gilt aufgrund der Ganzzahligkeit:

δ > 0 impliziert δ ≥ 1.

Prüfe, ob stärkere Mindestabweichungen durch gemeinsame
Restklassen, Parität, Gitterweiten, Mindestabstände,
Höhenbedingungen und Präfixbindungen erzwungen werden.

Untersuche insbesondere:

- Wann ist δ = 0 überhaupt möglich?
- Wann erzwingt die Ganzzahligkeit δ ≥ 1?
- Wann ergeben sich größere universelle Untergrenzen?
- Können mehrere lokal erreichbare Nullabweichungen
  global unvereinbar sein?
- Können notwendige Korrekturwerte zwischen zwei
  tatsächlich erreichbaren Gitterwerten liegen?
- Kann eine positive Abweichung entlang eines Restweges
  erhalten oder erneuert werden?
- Welche Informationen gehen bei einer reinen
  Intervallabschätzung verloren?
- Lässt sich eine geeignete normierte Abweichung finden,
  ohne die entscheidende Ganzzahligkeit zu verlieren?

Die zulässige Menge darf die gesuchte Nichtrückkehr
weder direkt noch indirekt voraussetzen.

============================================================
5. P2 – GEMEINSAME BINÄRE UND TERNÄRE RESTEXTREMA
============================================================

Übernimm den Lemmakandidaten L1 aus der Beratung vollständig.

Rekonstruiere unabhängig das Kontrollbeispiel:

N = 7,
x = 113,
t = 5,
s = 12.

Erforderliche Kompensation:

R = 1213.

Kontrolliere die Ergebnisse:

180 zulässige gelockerte Operationswörter.

50 Kandidaten unter der binären Bedingung.

20 Kandidaten unter der ternären Bedingung.

Sechs Kandidaten unter beiden Bedingungen gemeinsam:

421, 493, 565, 709, 781, 925.

Daraus folgt innerhalb dieses Modells:

δ = 1213-925 = 288.

Untersuche, ob sich das zugrunde liegende
Ausschlussprinzip verallgemeinern lässt.

Arbeite mit gemeinsamen Moduli:

M = 2^b · 3^p.

Bestimme erreichbare Minima und Maxima der Offsetwerte
innerhalb derselben gemeinsamen Restklasse.

Vergleiche bei identischen Eingangsinformationen:

A. Unbeschränkte Offsetintervalle.

B. Ausschließlich binäre Filter.

C. Ausschließlich ternäre Filter.

D. Getrennte binäre und ternäre Extrema.

E. Gemeinsame binäre und ternäre Extrema.

F. Gemeinsame Restextrema mit Höhen-, Injektivitäts-
   und Kompensationsbedingungen.

G. Vollständige diskrete Erreichbarkeitsmengen,
   soweit rechnerisch und mathematisch sinnvoll.

Vergleiche die Ergebnisse ausdrücklich mit Runde 49.

Ein größerer Modulus oder eine versteckte vollständige
Simulation zählt allein nicht als mathematischer Fortschritt.

Gesucht werden zusätzliche Ausschlüsse unter vergleichbaren
Informationsbedingungen.

Prüfe insbesondere, ob sich ganze unendliche
Parameterfamilien erfassen lassen.

============================================================
6. P3 – AKKUMULIERTE MULTIPLIKATIVE ASYMMETRIE
============================================================

Rekonstruiere die lokale relative Abweichung:

d(n) = 1-(3n+1)/(4n)

     = (n-1)/(4n).

Für n > 1 gilt:

0 < d(n) < 1/4.

Außerdem gilt:

lim d(n) = 1/4 für n → ∞.

Relativ zum Zwischenwert 3n beträgt die zur idealen
Selbstreproduktion fehlende Ergänzung:

(n-1)/(3n)

= 1/3-1/(3n).

Dies ist die mathematisch präzisierte Form der von der
Projektleitung beschriebenen Vorstellung des
„Drittels minus Eins“.

Untersuche die kumulierte Größe:

Pₖ = Produkt über i von 0 bis k-1:

(3xᵢ+1)/(4xᵢ).

Für sämtliche xᵢ > 1 gilt:

0 < Pₖ < 1.

Für einen tatsächlichen geschlossenen Zyklus gilt gleichzeitig:

Pₖ = 2^(A-2k).

Untersuche diese Gleichheit unter sämtlichen verfügbaren
arithmetischen Nebenbedingungen.

Insbesondere:

Kann das Produkt der ausschließlich streng unter eins
liegenden lokalen Faktoren exakt die erforderliche
Zweierpotenz erreichen?

Untersuche dabei die Zähler, Nenner, gemeinsamen Teiler,
Bewertungen, zyklischen Verschiebungen und tatsächlichen
Zustandsabhängigkeiten.

Prüfe ausdrücklich, ob mögliche Kürzungen bereits durch
die Collatz-Kantengleichungen vollständig erklärt werden.

Verwende keine zusätzliche Beweiskraft aus bloß
äquivalenten Umformungen.

Untersuche außerdem die bisherige normierte Größe:

zᵢ = 2^Sᵢ xᵢ / 4^i.

Es gilt:

zᵢ-zᵢ₊₁ = 2^Sᵢ(xᵢ-1)/4^(i+1) > 0.

Gesucht wird eine Möglichkeit, die strenge Abnahme
dieser Größe mit einer unabhängig notwendigen
Rückkehrbedingung zu verbinden.

Prüfe die Möglichkeit eines periodischen oder
zustandsabhängigen Normierungsfaktors, dessen Rückkehr
bei einem hypothetischen Zyklus tatsächlich zwingend wäre.

============================================================
7. P4 – DIE EULERSCHE EXPONENTIALFUNKTION
============================================================

Dieser Forschungsbereich wird durch die Projektleitung
zusätzlich verbindlich aufgenommen.

Untersuche die Eulersche Wachstumskurve und ihren
exponentiellen Zerfall als mögliche mathematische
Beschreibung der Collatz-Dynamik.

Ausgangspunkt:

xᵢ₊₁ = xᵢ · exp(

ln 3 - aᵢ ln 2

+ ln(1+1/(3xᵢ))

).

Nach k ungeraden Operationen gilt exakt:

xₖ = N · exp(Fₖ),

mit

Fₖ = k ln 3 - A ln 2

+ Summe über i:

ln(1+1/(3xᵢ)).

Dabei gilt:

Fₖ > 0  bedeutet xₖ > N.

Fₖ = 0  bedeutet xₖ = N.

Fₖ < 0  bedeutet xₖ < N.

Der additive Korrekturterm erfüllt für jeden
endlichen positiven Zustand:

ln(1+1/(3xᵢ)) > 0.

Untersuche folgende Fragen:

1. Existiert eine streng positive Untergrenze der
   absoluten logarithmischen Rückkehrabweichung unter
   unabhängig notwendigen Nebenbedingungen?

2. Kann die Summe der positiven Korrekturterme exakt

   A ln 2-k ln 3

   erreichen?

3. Können diskrete arithmetische Bedingungen einen
   exakten Ausgleich verhindern?

4. Lassen sich Erkenntnisse über lineare Formen in
   Logarithmen mit den tatsächlichen Korrekturtermen
   und Höhenbedingungen verbinden?

5. Können exponentielle obere oder untere Schranken
   für geeignete Teilfolgen hergeleitet werden?

6. Existiert eine mathematisch begründete,
   zustandsabhängige Zerfallsrate?

7. Welche Rolle spielen Konvexität, Konkavität,
   logarithmische Ungleichungen und diskrete
   Differenzen?

8. Welche dieser Untersuchungen liefern gegenüber
   den bereits bekannten logarithmischen Bilanzen
   tatsächlich zusätzliche Information?

------------------------------------------------------------
7.1 Exponentielle Annäherung an die Eins
------------------------------------------------------------

Untersuche die Modellfunktion:

f(t) = 1+(N-1)e^(-λt),

mit λ > 0.

Diese Funktion besitzt:

f(0) = N,

f(t) > 1 für N > 1 und endliches t,

lim f(t) = 1.

Untersuche, ob für tatsächliche Collatz-Bahnen
geeignete Zeitpunkte τⱼ, Zustandsklassen,
Rückkehrpunkte, Blockenden oder andere mathematisch
begründete Teilfolgen existieren, für die eine
obere Schranke der Form

x(τⱼ) ≤ 1+(N-1)e^(-Dⱼ)

mit nachweislich wachsendem Dⱼ gilt.

Prüfe auch wesentlich allgemeinere Varianten:

- Variable Zerfallsraten
- Subexponentieller Zerfall
- Multiplikative Blockkontraktionen
- Adaptive Zeittransformationen
- Zustandsabhängige Potentialfunktionen
- Nichtmonotone Zwischenentwicklungen
- Kontrollierte Wachstumsüberschüsse
- Deterministische Mehrschrittabschätzungen

Die Teilfolgen müssen unabhängig von der bereits
angenommenen Rückkehr zur Eins definiert werden.

Eine vollständige Begründung ihrer Existenz ist notwendig.

------------------------------------------------------------
7.2 Ganzzahligkeit als abschließender Mechanismus
------------------------------------------------------------

Untersuche besonders die Verbindung zwischen
kontinuierlicher exponentieller Abschätzung und
diskreter Ganzzahligkeit.

Für positive ganzzahlige Zustände gilt:

1 ≤ x < 2  impliziert x = 1.

Für positive ungerade Zustände gilt sogar:

1 ≤ x < 3  impliziert x = 1.

Daraus ergibt sich die Forschungsfrage:

Kann eine analytische Schranke den tatsächlichen
ganzzahligen Zustand in einen Bereich zwingen,
in dem ausschließlich die Eins zulässig ist?

Untersuche ebenfalls das schwächere und möglicherweise
leichter erreichbare Ziel:

x(τ) < N

für jedes N > 1 und einen geeigneten endlichen
Zeitpunkt τ.

In Verbindung mit vollständiger Induktion wäre
ein solcher allgemeiner Satz bereits hinreichend
für die Collatz-Vermutung.

Kennzeichne ausdrücklich, wenn eine vorgeschlagene
Schranke bereits zur ursprünglichen Vermutung
äquivalent oder sogar stärker ist.

============================================================
8. P5 – FLIPPER-HYPOTHESE UND ERHALTUNGSSÄTZE
============================================================

Die Projektleitung beschreibt die Collatz-Dynamik
durch das Bild eines geneigten Flipperautomaten.

Lokale Operationen können eine Kugel wiederholt
nach oben beschleunigen.

Eine übergeordnete Neigung könnte dennoch einen
langfristigen Abstieg erzwingen, sofern die
zugeführte Energie ausreichend begrenzt ist.

Übersetze diese Vorstellung in eine exakte
mathematische Fragestellung.

Übernimm die Ergebnisse der bisherigen Beratung.

Verwende insbesondere:

V(n) = log₂(n+1).

Für einen ungeraden T-Schritt gilt:

V(T(n))-V(n) = log₂(3/2).

Definiere:

α = log₂(3/2).

Für einen geraden Zustand y gilt der Verlust:

L(y) = 1-log₂(1+1/(y+1)).

Untersuche:

D(y) = L(y)-α.

Berücksichtige die Sonderstellung von y = 2.

Bei k ungeraden und h geraden T-Schritten gilt:

ΔV = (k-h)α - Summe D(y).

Rekonstruiere diese Gleichung vollständig.

Untersuche anschließend:

- Existiert eine streng negative deterministische
  Gesamtbilanz auf geeigneten Abschnitten?

- Kann eine begrenzte Wachstumsreserve mathematisch
  definiert werden?

- Wie wird diese Reserve während der Bahn verbraucht?

- Kann sie vollständig erneuert werden?

- Welche arithmetischen Kosten entstehen bei ihrer
  Wiederherstellung?

- Können verbrauchte Ressourcen mehrfach verwendet
  werden oder verhindert die Injektivität dies?

- Existiert eine geeignete Lyapunov-Funktion?

- Existiert ein Erhaltungssatz mit zusätzlichem
  streng positiven Dissipationsterm?

- Können Wachstum und Zerfall über gemeinsame
  ganzzahlige Ressourcen gegeneinander abgeschätzt
  werden?

Das physikalische Modell ist eine Forschungsintuition.

Eine geneigte Grundfläche allein garantiert bei
fortwährender Energiezufuhr keinen Abstieg.

Der entscheidende mathematische Nachweis muss die
Begrenzung der möglichen Energiezufuhr selbst liefern.

============================================================
9. P6 – SÄMTLICHE SECHS LEMMAKANDIDATEN DER BERATUNG
============================================================

Alle sechs von Codex vorgeschlagenen Lemmakandidaten
werden ausdrücklich in den Forschungsauftrag übernommen.

L1 – Gemeinsame Restextrema

Vollständig untersuchen, unabhängig kontrollieren und
nach Möglichkeit in Lean formalisieren.

L2 – Grenzen merkmalsbeschränkter Besuchsränge

Rekonstruiere den vorgeschlagenen Satz über endlich
viele Restklassenmerkmale, ganzzahlige Polynome,
Zweierbewertungen und Dreierbewertungen.

Prüfe sämtliche Quantoren.

Untersuche steigende Wiederbesuche in der Klasse:

S = 20 modulo 27.

Prüfe, ob eine ganze Klasse bisheriger
Potentialfunktionsansätze ausgeschlossen werden kann.

Untersuche zusätzlich, welche Erweiterung der
Informationsmenge die bewiesene Methodengrenze
überwinden könnte.

L3 – Dünne kritische Präfixe

Untersuche die Summierbarkeit geeigneter
Kehrwertreihen auf injektiven positiven Bahnen.

Prüfe W23 bis W25 und W34 unabhängig.

Verknüpfe die Ergebnisse mit exponentieller Dynamik,
kritischer Wachstumsfrequenz und stabilisierten
natürlichen Maskenvertretern.

Behandle ausdrücklich auch:

- Subexponentielle Flucht
- Kritische Frequenzen
- Fehlende Frequenzgrenzwerte
- Stark schwankende Wachstumsraten
- Beliebig lange vorübergehende Wachstumsphasen

L4 – Wiederholungsreserve und ihre Erneuerung

Rekonstruiere für die in der Anlage definierten
Operationsblöcke die Funktion:

P_r(n) = (3^r-2^(r+2))n + 3^r-2^r.

Prüfe die vorgeschlagenen Bewertungsformeln,
Wiederholungsgrenzen und Rangfunktionen.

Untersuche insbesondere den Wechsel zwischen
verschiedenen Blocktypen.

Entwickle nach Möglichkeit eine allgemeine
Ressourcenbilanz für die Wiederherstellung
verbrauchter hoher Zweierbewertungen.

Berücksichtige alternierende und nichtperiodische
Operationsfolgen.

L5 – Gleichzeitige Reservierung gerader Ketten

Untersuche die gemeinsame Belegbarkeit der
Halbierungsketten, ihrer ungeraden Ziele,
Höhenintervalle und Operationsmasken.

Vergleiche die damit gewonnenen Schranken bei
identischen Ausgangsdaten mit Runde 49.

Verhindere eine mehrfache Belastung derselben
mathematischen Ressource.

L6 – Randterm und rationaler Korridor

Rekonstruiere die vollständige Randtermformel.

Untersuche den vorgeschlagenen rationalen Korridor
für hypothetische Zusatzzyklen.

Prüfe die Mediantentests, Farey-Argumente und
entsprechenden ganzzahligen Zertifikate.

Untersuche mögliche Verbindungen zur exponentiellen
Rückkehrabweichung.

============================================================
10. P7 – VORWÄRTS- UND RÜCKWÄRTSDYNAMIK
============================================================

Untersuche die vollständige Verknüpfung der bisherigen
Vorwärts- und Rückwärtsansätze.

Für ein festes Ziel n sind mögliche ungerade
Vorgänger gegeben durch:

m = (2^a n-1)/3.

Voraussetzung ist die entsprechende Ganzzahligkeit.

Untersuche gleichzeitig:

- Deterministisch erzwungene Vorwärtszustände
- Sämtliche zulässigen Rückwärtszustände
- Gemeinsame Restklassen
- Gemeinsame Höhenintervalle
- Injektivität
- Verbleibende Energie- und Offsetbudgets
- Mindestabstände
- Erreichbare Schnittzustände
- Präfix- und Suffixbindungen

Prüfe insbesondere, ob ein vollständiger Zyklus
durch eine unvermeidbare Lücke zwischen vorwärts
und rückwärts erreichbaren Zuständen ausgeschlossen
werden kann.

Überprüfe für Restwege zusätzlich die Rekursion:

Cᵢ = 2^(A-Sᵢ)N - 3^(k-i)xᵢ.

Untersuche unabhängig die Beziehung:

2^aᵢ Cᵢ₊₁ = Cᵢ - 3^(k-i-1).

Kann diese Rekursion eine neue arithmetische
Ausschlussbedingung liefern?

Prüfe, ob sie lediglich eine Umformung der
bekannten Kantengleichungen darstellt oder durch
zusätzliche unabhängige Bedingungen stärker wird.

============================================================
11. P8 – DER ALLGEMEINE ZYKLUSAUSSCHLUSS
============================================================

Führe sämtliche mathematisch unabhängigen Ergebnisse
der Runde zusammen.

Untersuche mindestens folgende äquivalente oder
hinreichende Forschungsziele:

A. Jede positive periodische Collatz-Bahn enthält
   die Eins.

B. Jeder positive periodische Punkt der ungeraden
   Abbildung U ist gleich eins.

C. Für jede nichtleere endliche Menge X positiver
   ungerader Zahlen größer eins existiert ein x aus X
   mit U(x) außerhalb von X.

D. Jede hypothetische primitive Zusatzperiode
   besitzt eine unvermeidbare positive absolute
   Rückkehrabweichung.

E. Die vollständige Kompensation des gewichteten
   Plus-eins-Operators ist unter den tatsächlichen
   arithmetischen Bedingungen unmöglich.

F. Aus sämtlichen notwendigen Bedingungen eines
   hypothetischen Zusatzzyklus mit Minimum N folgt:

   N ≤ 1.

Untersuche die exakten logischen Beziehungen dieser
Aussagen.

Entwickle mindestens einen vollständigen direkten
Beweisversuch und mindestens einen vollständigen
Widerspruchsbeweisversuch.

Falls kein vollständiger Beweis gelingt, lokalisiere
die jeweils erste mathematisch unbegründete Stelle.

============================================================
12. P9 – AUSSCHLUSS UNBESCHRÄNKTER BAHNEN
============================================================

Bearbeite diese Forschungsrichtung ausdrücklich
getrennt vom Zyklusausschluss.

Untersuche, ob sich die neuen exponentiellen und
arithmetischen Erkenntnisse auf injektive
unbeschränkte Bahnen übertragen lassen.

Beachte:

Eine hinreichend hohe durchschnittliche
Halbierungshäufigkeit in einer statistischen
Gesamtmenge beweist keine entsprechende Häufigkeit
auf jeder einzelnen deterministischen Bahn.

Untersuche daher:

- Erzwungene Halbierungstiefen
- Maximale Wachstumsserien
- Wiederaufbau hoher Zweierbewertungen
- Kritische Operationsfrequenzen
- Langfristige Kompensationskosten
- Verschachtelte Restklassen
- Natürliche Realisierbarkeit unendlicher Wörter
- Notwendige Mindestgeschwindigkeiten einer Flucht
- Extrem langsame unbeschränkte Bahnen
- Fehlende asymptotische Frequenzen

Untersuche insbesondere, ob sich eine Ausnahmebahn
zwar für jede endliche Länge konstruieren lässt,
aber kein einziger positiver natürlicher Startwert
sämtliche unendlich vielen Bedingungen gleichzeitig
erfüllen kann.

Achte hierbei auf die genaue Reihenfolge der Quantoren.

============================================================
13. GEOMETRISCHE INTERPRETATION
============================================================

Die Projektleitung beobachtet in Darstellungen der
Collatz-Bahnen wiederkehrende organische,
blumenartige, spiralförmige und wellenartige Strukturen.

Untersuche, ob sich diese Beobachtungen durch
algebraisch definierte Größen darstellen lassen.

Insbesondere:

- Logarithmische Phasen
- Exponentielle Skalierungen
- Wiederkehrende Operationswörter
- Verschiebungen durch den Plus-eins-Operator
- Höhenstufen
- Restklassenverzweigungen
- Annäherung und Überschreitung der 100-Prozent-Marke

Erstelle geeignete mathematische Schaubilder,
wenn diese einen tatsächlichen Erkenntnisgewinn liefern.

Unterscheide strikt zwischen Eigenschaften der
gewählten Visualisierung und Eigenschaften der
Collatz-Abbildung selbst.

============================================================
14. VERBINDLICHE GEGENPRÜFUNGEN
============================================================

Führe für sämtliche zentralen neuen Aussagen gezielte
Widerlegungsversuche durch.

Verwende insbesondere:

- Den bekannten Zyklus 1 → 4 → 2 → 1
- Wiederholungen des bekannten Zyklus
- Die bisherigen rationalen Gegenmodelle
- Die Gegenfamilien aus Runde 48
- Endliche extrem lange Wachstumsphasen
- Alternierende Operationswörter
- Extrem ungleichmäßige Halbierungstiefen
- Gelockerte Zustandsmodelle
- Die verallgemeinerte Abbildung 3n+c
- Das Vergleichsmodell 3n+n
- Modelle ohne additiven Operator
- Modelle mit veränderter Skalierung
- Unzulässige, aber algebraisch schließbare Wörter

Prüfe insbesondere:

Welche Eigenschaft unterscheidet die tatsächliche
ganzzahlige Collatz-Dynamik von den rationalen
Gegenmodellen, die eine vollständige Kompensation
ermöglichen?

Versuche stärkere Gegenmodelle zu entwickeln, wenn
bisherige Gegenmodelle an neuen Bedingungen scheitern.

Dokumentiere auch negative Ergebnisse vollständig.

============================================================
15. MATHEMATISCHE QUALITÄTSSICHERUNG
============================================================

Verbindliche Regeln:

1. Keine unbegründeten Lösungsbehauptungen.

2. Keine Gleichsetzung empirischer Bestätigung mit
   einem universellen mathematischen Beweis.

3. Keine Gleichsetzung lokaler positiver Abweichungen
   mit globaler Unkompensierbarkeit.

4. Keine doppelte Verwertung äquivalenter Gleichungen.

5. Keine unzulässigen Quantorenwechsel.

6. Keine stillschweigende Voraussetzung der
   Collatz-Vermutung.

7. Keine statistische Unabhängigkeit ohne Beweis.

8. Keine allgemeine Aussage über alle Bahnen aus
   einer reinen Dichteaussage.

9. Keine Verwendung periodischer Dezimaldarstellungen
   als Beweis einer positiven Restabweichung.

10. Beachte ausdrücklich:

    0,999... = 1

    in den reellen Zahlen.

    Ein endlicher positiver Rest und der Grenzwert
    einer unendlichen Folge sind zu unterscheiden.

11. Verwende Ganzzahlen und rationale Arithmetik,
    soweit möglich.

12. Verwende bei irrationalen Größen rigorose
    Intervallschranken, wenn das Ergebnis von
    einer strikten Ungleichung abhängt.

13. Kennzeichne für jeden Hauptsatz sämtliche
    Voraussetzungen und Abhängigkeiten.

14. Unterscheide exakte Zustandsmengen, notwendige
    Obermengen und bloße Modellannahmen.

15. Halte die Frage der internationalen Priorität
    von der mathematischen Korrektheit getrennt.

============================================================
16. LEAN 4 UND UNABHÄNGIGE VERIFIKATION
============================================================

Formalisiere sämtliche tatsächlich erreichten
zentralen und sinnvoll formalisierbaren Ergebnisse.

Besondere Priorität besitzen:

- Rückkehrabweichungsformeln
- Gemeinsame Restextrema
- Mindestabweichungen
- Neue allgemeine Methodenbegrenzungen
- Wiederholungsreserven
- Energie- und Potentialgleichungen
- Neue exponentielle Abschätzungen
- Neue allgemeine Ausschlusssätze
- Verbindungen zur tatsächlichen Cycle-Definition
- Verbindungen zur vollständigen Collatz-Aussage

Verbindlich:

- Keine Verwendung von sorry.
- Keine Verwendung von admit.
- Keine unbegründeten zusätzlichen Axiome.
- Keine versteckten Annahmen des Forschungsziels.
- Vollständige transitive Axiomprüfung.
- Sauberer Neuaufbau des gesamten eigenen Lean-Projekts.
- Unabhängige Nanoda-Prüfung der neuen Hauptsätze,
  soweit technisch verfügbar.
- Geeignete negative Axiomkontrollen.

Die üblichen Standardaxiome dürfen verwendet werden,
soweit erforderlich:

propext
Classical.choice
Quot.sound

Dokumentiere die tatsächlich verwendeten Axiome.

Führe die historischen offenen Formalisierungspflichten
zu E ≥ 141, k ≥ 79.335 und E ≥ 358 weiterhin transparent
auf.

Versuche diese zu schließen, sofern sich durch die
neuen Beweiswege eine geeignete Gelegenheit ergibt.

Ein Lean-Beweis eines bedingten Satzes darf nicht als
unbedingter Beweis ausgewiesen werden.

============================================================
17. INTERNATIONALE LITERATUR UND NEUHEITSPRÜFUNG
============================================================

Recherchiere gezielt nach internationalen Vorarbeiten
zu den tatsächlich erzielten Ergebnissen.

Berücksichtige insbesondere:

- Collatz-Zyklusgleichungen
- Lineare Formen in Logarithmen
- Deterministische Driftschranken
- Lyapunov-Funktionen
- Exponentielle Wachstums- und Zerfallsmodelle
- Paritätsvektoren
- Zweier- und Dreierbewertungen
- Inverse Collatz-Bäume
- Ganzzahlige Schließbarkeit
- Gemeinsame Operationsmasken
- Formale Collatz-Verifikationen
- Grenzen lokaler Abstiegsverfahren

Prüfe nach Möglichkeit die Originalquellen.

Bewerte jedes wissenschaftlich relevante neue
Ergebnis getrennt hinsichtlich:

- Bereits bekannter Aussage
- Eigenständiger Herleitung
- Quantitativer Verbesserung
- Eigenständiger formaler Verifikation
- Möglicher mathematischer Erweiterung
- International ungeklärter Priorität

Erfinde keine Quellen und keine Prioritätsbehauptungen.

============================================================
18. JUBILÄUMSRUNDE – WISSENSCHAFTLICHE GESAMTSYNTHESE
============================================================

Nach Abschluss der eigentlichen Forschungsarbeiten
soll eine Gesamtsynthese der bisherigen 50 Runden
erstellt werden.

Beantworte insbesondere:

1. Welche mathematischen Hauptaussagen wurden
   tatsächlich bewiesen?

2. Welche ursprünglichen Ideen der Projektleitung
   konnten mathematisch bestätigt werden?

3. Welche wurden widerlegt?

4. Welche sind weiterhin offen?

5. Welche Ergebnisse sind voneinander unabhängig?

6. Welche Ergebnisse sind lediglich unterschiedliche
   Darstellungen derselben mathematischen Tatsache?

7. Welche Ergebnisse besitzen das größte
   wissenschaftliche Veröffentlichungspotenzial?

8. Welche Erkenntnisse zur Einzigartigkeit der Eins
   sind universell bewiesen?

9. Was unterscheidet die lokale Asymmetrie von der
   globalen Rückkehrabweichung?

10. Welche Rolle spielt die Ganzzahligkeit?

11. Welche Rolle spielt der konstante Plus-eins-Operator?

12. Welche Rolle spielt die exponentielle Darstellung?

13. Welche Rolle spielt die Flipper-Hypothese?

14. Gibt es eine allgemeine positive Untergrenze
    der absoluten Rückkehrabweichung?

15. Welche Bedingungen verhindern eine vollständige
    Kompensation nachweislich?

16. Welche verbleibenden Kandidaten überstehen die
    stärksten gemeinsamen Ausschlussverfahren?

17. Welche Eigenschaften müssen sämtliche
    verbleibenden Kandidaten gleichzeitig besitzen?

18. Gibt es mittlerweile ein einzelnes hinreichendes
    fehlendes Lemma?

19. Ist dieses Lemma tatsächlich einfacher als die
    ursprüngliche Vermutung?

20. Welche bisher ungenutzten mathematischen
    Forschungsrichtungen empfiehlst du selbst?

21. Was wäre dein eigener bevorzugter Beweisansatz,
    wenn sämtliche bisherigen Strategien verworfen
    werden müssten?

22. Ist der allgemeine Zyklusausschluss gelungen?

23. Ist der Ausschluss unbeschränkter Bahnen gelungen?

24. Ist damit die vollständige Collatz-Vermutung
    bewiesen?

25. Welche dieser Aussagen sind vollständig durch
    Lean und einen unabhängigen Kernel abgesichert?

============================================================
19. VERBINDLICHE DOKUMENTATION
============================================================

Erstelle mindestens folgende Dateien:

COLLATZ_RUNDE50_FORSCHUNGSAUFTRAG.md

COLLATZ_RUNDE50_ARBEITSSTATUS.md

COLLATZ_RUNDE50_ASYMMETRIE.md

COLLATZ_RUNDE50_STAUBKORN.md

COLLATZ_RUNDE50_RUECKKEHRABWEICHUNG.md

COLLATZ_RUNDE50_RESTEXTREMA.md

COLLATZ_RUNDE50_EXPONENTIALFUNKTION.md

COLLATZ_RUNDE50_EXPONENTIELLER_ZERFALL.md

COLLATZ_RUNDE50_GANZZAHLIGKEIT.md

COLLATZ_RUNDE50_FLIPPER_BEWEISVERSUCH.md

COLLATZ_RUNDE50_ERHALTUNGSSATZ.md

COLLATZ_RUNDE50_POTENTIALFUNKTIONEN.md

COLLATZ_RUNDE50_WIEDERHOLUNGSRESERVE.md

COLLATZ_RUNDE50_KOMPENSATION.md

COLLATZ_RUNDE50_VORWAERTS_RUECKWAERTS.md

COLLATZ_RUNDE50_GEOMETRIE.md

COLLATZ_RUNDE50_LEMMA_L1_BIS_L6.md

COLLATZ_RUNDE50_ZYKLUSAUSSCHLUSS.md

COLLATZ_RUNDE50_UNBESCHRAENKTE_BAHNEN.md

COLLATZ_RUNDE50_GEGENMODELLE.md

COLLATZ_RUNDE50_WIDERLEGUNGSPRUEFUNG.md

COLLATZ_RUNDE50_SYNERGIEN.md

COLLATZ_RUNDE50_METHODENGRENZEN.md

COLLATZ_RUNDE50_LEAN_PRUEFUNG.md

COLLATZ_RUNDE50_LITERATURVERGLEICH.md

COLLATZ_RUNDE50_NEUHEITSPRUEFUNG.md

COLLATZ_RUNDE50_FEHLENDES_LEMMA.md

COLLATZ_RUNDE50_ZENTRALE_FORMEL.md

COLLATZ_RUNDE50_GESAMTSYNTHESE.md

COLLATZ_RUNDE50_ALLGEMEINVERSTAENDLICH.md

COLLATZ_RUNDE50_ABSCHLUSS.md

UEBERGABE_AN_CHATGPT_RUNDE_50.md

Erstelle zusätzlich:

- Sämtliche verwendeten Prüfroutinen
- Reproduzierbare mathematische Zertifikate
- Maschinenlesbare Ergebnisdaten
- Aktualisierten Bedingungskatalog beziehungsweise
  einen nachvollziehbaren Nachtrag
- Aktualisierten Abhängigkeitsgraphen beziehungsweise
  einen nachvollziehbaren Nachtrag
- Wissenschaftlich geeignete Schaubilder
- Vollständige Lean-Quellen
- Prüfprotokolle
- Literaturverzeichnis mit überprüfbaren Quellen

Für die Jubiläumsrunde zusätzlich:

Ein konsolidiertes wissenschaftliches Kernmanuskript
auf Deutsch und Englisch einschließlich LaTeX-Quellen
und kompilierter PDF-Dateien.

Eine eigenständige allgemeinverständliche Darstellung
der ursprünglichen Forschungsintuition, ihrer
mathematischen Übersetzung und der tatsächlichen
Forschungsergebnisse.

Die Projektleitung Stevan Menicanin sowie die
KI-gestützte wissenschaftliche Zusammenarbeit sind
transparent und sachlich zu dokumentieren.

============================================================
20. ARBEITSWEISE UND SELBSTSTÄNDIGKEIT
============================================================

Arbeite die Forschungsrunde vollständig und ohne
unnötige Unterbrechungen ab.

Nutze bei Bedarf eigenständige interne Arbeitspakete,
unabhängige Gegenprüfungen und alternative Herleitungen.

Priorisiere mathematischen Erkenntnisgewinn gegenüber
dem bloßen Umfang der Dokumentation.

Verwende die vorhandenen Rechenressourcen sinnvoll.

Keine unkontrollierten Simulationen ohne konkrete
mathematische Fragestellung.

Wenn ein Ansatz scheitert, analysiere den Grund und
entwickle eigenständig einen alternativen Ansatz.

Wenn eine neue Erkenntnis einen früheren Ansatz
wieder aussichtsreich macht, kehre zu diesem zurück.

Wenn eine allgemeine Aussage nicht erreichbar ist,
suche nach der stärksten tatsächlich beweisbaren
unendlichen Teilfamilie oder Methodengrenze.

Dokumentiere auch selbstständig entwickelte Ideen,
die über diesen Forschungsauftrag hinausgehen.

Bei einer technischen oder tokenbedingten Unterbrechung
muss der Arbeitsstatus eine eindeutige und verlustfreie
Fortsetzung ermöglichen.

Eine unterbrochene Forschungsrunde darf nicht
versehentlich als abgeschlossen markiert werden.

============================================================
21. GIT, GITHUB UND ARCHIVIERUNG
============================================================

Verbindlich:

- Bestehenden Git-Status vor Beginn erfassen.
- Fremde Änderungen und bestehende Löschungen erhalten.
- Forschungsauftrag vor Beginn versionieren.
- Sinnvolle Zwischencommits erstellen.
- Zwischenstände auf GitHub sichern.
- Ausschließlich eigene zugehörige Änderungen aufnehmen.
- Kein destruktiver Reset.
- Kein Force-Push.
- Abschließenden Commit durchführen.
- Abschließenden Push durchführen.
- Lokalen HEAD überprüfen.
- origin/main überprüfen.
- Entfernten Commit direkt überprüfen.
- Übereinstimmung der Hashes dokumentieren.

Erstelle vollständige Archive:

COLLATZ_RUNDE50_DOKUMENTATION.zip

COLLATZ_RUNDE50_MANUSKRIPTE.zip

COLLATZ_RUNDE50_LEAN_VERIFIKATION.zip

Jeweils mit:

- Inhaltsverzeichnis
- Dateimanifest
- SHA-256-Prüfsumme
- Integritätskontrolle
- Kontrolle der Vollständigkeit
- Reproduktionsanleitung

Sichere die vollständigen Arbeitsergebnisse auf GitHub.

Melde sämtliche technischen Einschränkungen,
Commit- oder Pushfehler transparent.

Keine externe wissenschaftliche Einreichung und
keine Veröffentlichung außerhalb des bestehenden
GitHub-Repositories.

============================================================
22. ABSCHLIESSENDE ZENTRALE FORSCHUNGSFRAGE
============================================================

Die ursprüngliche Forschungsintuition lautet:

Die Eins besitzt innerhalb der Collatz-Dynamik eine
einzigartige exakte Selbstreproduktion.

Jeder größere ungerade Zustand erzeugt gegenüber
seiner eigenen idealen Vierfachreproduktion eine
streng positive Abweichung.

Diese lokale Abweichung ist exakt beschreibbar.

Was bislang fehlt, ist die allgemeine mathematische
Verbindung zwischen dieser lokalen Asymmetrie und
der Unmöglichkeit ihrer vollständigen globalen
Kompensation.

Untersuche daher abschließend und mit höchster Priorität:

Kann der konstante Plus-eins-Operator unter sämtlichen
deterministischen, ganzzahligen, geometrischen,
logarithmischen und exponentiellen Bedingungen jemals
eine vollständige Rückkehr zu einem hypothetischen
Minimum N > 1 ermöglichen?

Oder bleibt zwangsläufig eine positive absolute
Rückkehrabweichung erhalten?

Gesucht wird diejenige mathematische Aussage,
welche den Unterschied zwischen

δ = 0

und

δ > 0

für sämtliche zulässigen Operationsfolgen entscheidet.

Sollte diese Aussage nicht bewiesen werden können,
benenne exakt die mathematische Ursache.

Formuliere die kleinste noch fehlende Beweisbrücke,
ihre Voraussetzungen und ihre logische Reichweite.

Untersuche sie anschließend selbstständig erneut mit
den stärksten verfügbaren Methoden dieser Runde.

Die Jubiläumsrunde soll nach Möglichkeit die
mathematische Essenz der gesamten bisherigen Forschung
in einer zentralen algebraischen Aussage zusammenführen.

Wissenschaftliche Korrektheit besitzt uneingeschränkten
Vorrang vor jeder gewünschten Schlussfolgerung.

Runde 50 ist hiermit ausdrücklich zur vollständigen,
eigenständigen Durchführung freigegeben.

Beginne jetzt.