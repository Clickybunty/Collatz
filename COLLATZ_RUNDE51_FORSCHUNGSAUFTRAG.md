WISSENSCHAFTLICHER FORSCHUNGSAUFTRAG
COLLATZ – FORSCHUNGSRUNDE 51

Projektleitung: Stevan Menicanin
Wissenschaftliche Zusammenarbeit: ChatGPT und AG Codex
Repository: Clickybunty/Collatz

ARBEITSTITEL

Die Unmöglichkeit vollständiger Zustandsreproduktion –
Ganzzahlige Transportdefizite, deterministische
Rückkehrbedingungen und die universelle positive
Abweichung hypothetischer Collatz-Zyklen.

============================================================
0. AUSDRÜCKLICHE FREIGABE
============================================================

Hiermit wird Forschungsrunde 51 vollständig zur
wissenschaftlichen Durchführung freigegeben.

Die vorausgegangene Forschungsberatung zur Runde 51
und der fachübergreifende Methodenscan M01 sind
abgeschlossen.

Es handelt sich um einen ausführenden Forschungsauftrag.

Arbeite selbstständig, wissenschaftlich, kritisch,
dynamisch, konstruktiv und ergebnisoffen.

Keine weiteren Rückfragen zur Durchführung.

Du erhältst ausdrücklich die Freiheit:

- Eigene mathematische Ideen zu entwickeln.
- Bestehende Forschungsansätze zu hinterfragen.
- Neue Beweisstrategien zu eröffnen.
- Vorgeschlagene Hypothesen zu widerlegen.
- Prioritäten aufgrund neuer Erkenntnisse anzupassen.
- Zusätzliche wissenschaftliche Literatur einzubeziehen.
- Eigenständige mathematische Verallgemeinerungen
  zu entwickeln.
- Vollständige Beweisversuche durchzuführen.
- Erfolgreiche Teilergebnisse möglichst unmittelbar
  in Lean 4 zu formalisieren.

Sollte sich während einer nachgeordneten Untersuchung
eine Erkenntnis ergeben, die für eine höher priorisierte
Forschungsrichtung relevant ist, kehre automatisch zu
dieser zurück.

Diese wissenschaftliche Rückkopplung ist ausdrücklich
erwünscht.

Wissenschaftliche Korrektheit besitzt uneingeschränkten
Vorrang vor jedem gewünschten Ergebnis.

============================================================
1. VERBINDLICHE FORSCHUNGSGRUNDLAGE
============================================================

Lies vor Beginn vollständig:

FORSCHUNGSBERATUNG_RUNDE_51.md

COLLATZ_RUNDE51_STRATEGIEVORSCHLAG.md

COLLATZ_RUNDE51_MATHEMATISCHE_ANLAGE.md

COLLATZ_RUNDE51_STREUUNG_VORPRUEFUNG.md

COLLATZ_RUNDE51_INTEGRALRECHNUNG_VORPRUEFUNG.md

COLLATZ_RUNDE51_EIGENE_FORSCHUNGSIDEEN.md

Zusätzlich insbesondere:

COLLATZ_M01_ABSCHLUSS.md

COLLATZ_M01_EMPFEHLUNG_RUNDE51.md

COLLATZ_M01_METHODENKATALOG.md

COLLATZ_M01_WASSERSTEIN.md

COLLATZ_M01_OPTIMALTRANSPORT.md

COLLATZ_M01_INTEGRALRECHNUNG.md

COLLATZ_M01_GRAPHENTHEORIE.md

COLLATZ_M01_POLYNOME_UND_MOMENTE.md

COLLATZ_M01_GEGENMODELL_17.md

COLLATZ_M01_SYNERGIEMATRIX.md

COLLATZ_M01_VERTIEFTE_VORUNTERSUCHUNGEN.md

COLLATZ_M01_LEMMAKANDIDATEN.md

COLLATZ_M01_METHODENGRENZEN.md

COLLATZ_M01_NUMERISCHES_INTEGRITAETSAUDIT.md

COLLATZ_M01_EXAKTE_NULL_UND_POSITIVITAET.md

UEBERGABE_AN_CHATGPT_M01.md

Berücksichtige sämtliche mathematisch relevanten
Ergebnisse der Forschungsrunden 41 bis 50 sowie
frühere einschlägige Ergebnisse des Gesamtprojekts.

Berücksichtige alle sieben Lemmakandidaten der
Forschungsberatung zur Runde 51 und sämtliche
vertieften Voruntersuchungen M1 bis M5 des
Methodenscans.

Überprüfe ihre Voraussetzungen und ihre logischen
Abhängigkeiten vor der Weiterverwendung.

Bewahre die Ergebnisse der Forschungsberatung
unverändert als historische Ausgangsgrundlage.

Sichere diesen vollständigen Forschungsauftrag vor
Beginn der eigentlichen Forschungsarbeiten im Repository.

============================================================
2. ÜBERGEORDNETE WISSENSCHAFTLICHE ZIELE
============================================================

Höchste Priorität:

Allgemeiner mathematischer Ausschluss sämtlicher
zusätzlicher positiver Collatz-Zyklen.

Zweithöchste Priorität:

Ausschluss unbeschränkter positiver Collatz-Bahnen.

Übergeordnetes Gesamtziel:

Vollständiger Beweis der Collatz-Vermutung.

Weitere wissenschaftliche Ziele:

- Neue allgemeine notwendige Bedingungen.
- Ausschluss unendlicher Parameterfamilien.
- Verbesserte mathematische Schranken.
- Neue mathematische Unvereinbarkeitszertifikate.
- Eigenständige Methodengrenzen.
- Formal verifizierte Teilergebnisse.
- Wissenschaftlich verwertbare Publikationsbeiträge.

Ein erfolgloser allgemeiner Beweisversuch ist
vollständig zu dokumentieren.

Die erste mathematisch unbegründete Schlussfolgerung
muss eindeutig identifiziert werden.

============================================================
3. URSPRÜNGLICHE FORSCHUNGSHYPOTHESE
DER PROJEKTLEITUNG
============================================================

Die ursprüngliche Forschungsintuition beruht auf
der besonderen Stellung der Eins.

Der bekannte Collatz-Zyklus

1 → 4 → 2 → 1

besitzt eine exakte Selbstreproduktion.

Es gilt:

(3·1+1)/4 = 1.

Für jedes n > 1 gilt dagegen:

(3n+1)/4 < n.

Der absolute lokale Fehlbetrag lautet:

4n-(3n+1) = n-1 > 0.

Diese lokale Asymmetrie wird bei jeder weiteren
ungeraden Operation erneut erzeugt.

Würde anstelle der konstanten Eins der jeweilige
Ausgangswert addiert, ergäbe sich:

3n+n = 4n.

Die tatsächliche Collatz-Regel verwendet jedoch
den konstanten additiven Operator +1.

Die Projektleitung bezeichnet die verbleibende,
nicht vollständig kompensierbare positive Abweichung
als Staubkorn-Hypothese.

Die bisherige Forschung hat die lokale Asymmetrie
mathematisch bestätigt.

Eine universelle globale Unkompensierbarkeit wurde
bisher nicht bewiesen.

Runde 51 soll insbesondere untersuchen, ob der
entscheidende Unterschied in der vollständigen
Reproduktion sämtlicher Zustände eines hypothetischen
Zyklus liegt.

Das angestrebte Widerspruchsziel lautet weiterhin:

1 ≥ N > 1.

Gesucht wird eine unabhängig begründete Herleitung,
durch welche aus der Existenz eines hypothetischen
Zusatzzyklus mit Minimum N > 1 zwingend N ≤ 1 folgt.

Die Einzigartigkeit des positiven Fixpunktes allein
darf nicht als Ausschluss längerer Perioden verwendet
werden.

============================================================
4. EINHEITLICHE MATHEMATISCHE DEFINITIONEN
============================================================

Verwende getrennte Definitionen für:

C(n) = n/2 bei geradem n,
C(n) = 3n+1 bei ungeradem n.

T(n) = n/2 bei geradem n,
T(n) = (3n+1)/2 bei ungeradem n.

U(n) = (3n+1)/2^a,

wobei a = v₂(3n+1).

Für einen hypothetischen primitiven positiven
Zusatzzyklus der ungeraden Abbildung definiere:

x₀ = N,

xₖ = N,

xᵢ ≥ N > 1.

Alle Quellen x₀ bis xₖ₋₁ sind paarweise verschieden.

Definiere:

aᵢ = v₂(3xᵢ+1),

S₀ = 0,

Sⱼ = Summe der aᵢ für i < j,

A = Sₖ,

G = 2^A-3^k,

K = A ln 2-k ln 3.

Definiere außerdem für beliebige nichtleere
endliche Mengen positiver ungerader Zustände:

X = Quellenmenge.

Y = Multimenge sämtlicher tatsächlicher U-Nachfolger.

Berücksichtige bei Y sämtliche Vielfachheiten.

Unterscheide während der gesamten Forschung ausdrücklich:

- Tatsächliche Collatz-Bahnen
- Hypothetische primitive Perioden
- Offene Operationsabschnitte
- Gelockerte Zustandsbelegungen
- Rational realisierbare Modelle
- Ganzzahlige Vergleichsmodelle
- Symbolische Operationswörter
- Tatsächlich realisierbare Operationswörter

============================================================
5. P1 – KOPPLUNG TATSÄCHLICHER VORWÄRTSPRÄFIXE
MIT DEN LETZTEN BEIDEN RÜCKKEHRTIEFEN
============================================================

Dies ist entsprechend der gemeinsamen Beratung
die höchste operative Priorität.

Die zentrale Rückkehrgleichung lautet:

Δ = Bₖ-(2^A-3^k)N

  = 2^Sⱼ(B_Rest-R)

  = 2^A(xₖ-N).

Mit:

B₀ = 0,

Bᵢ₊₁ = 3Bᵢ+2^Sᵢ.

Für den tatsächlichen Vorwärtspräfix bis xⱼ gilt:

t = k-j,

s = A-Sⱼ,

R = 2^sN-3^t xⱼ.

Untersuche die letzten beiden notwendigen
Rückkehroperationen.

Sei y der letzte ungerade Zustand vor N und z
dessen unmittelbarer ungerader Vorgänger.

Dann gilt für positive Tiefen a,b:

3y+1 = 2^bN,

3z+1 = 2^a y.

Daraus folgt:

y = (2^bN-1)/3,

z = (2^(a+b)N-2^a-3)/9.

Überprüfe diese Beziehungen unabhängig.

Untersuche gleichzeitig:

- Ganzzahligkeit
- Exakte Zweierbewertungen
- Dreierfreiheit
- Parität
- Mindesthöhe
- Zulässige Höhengrenzen
- Restklassenbedingungen
- Überschneidungen mit dem tatsächlichen Vorwärtsweg
- Injektivität
- Bereits verbrauchte Zustände
- Verbleibende Halbierungssumme
- Verbleibende Operationslänge
- Verfügbare Kompensationskapazität

Der verbleibende Mittelteil benötigt exakt:

R_Mitte = 2^(s-a-b)z-3^(t-2)xⱼ.

Untersuche diesen Wert innerhalb einer unabhängig
vollständigen Obermenge zulässiger Operationswörter.

Untersuche getrennt:

- Leerheit der zulässigen Wortmenge
- Gemeinsame Restextrema
- Diskrete Innenlücken
- Exakte erreichbare Offsetwerte
- Erzwungene zusätzliche Gitterabstände
- Unvereinbare Vorwärts- und Rückwärtsmasken
- Adaptive Rückwärtslängen

Behandle t=2 als gesonderten Anschlussfall.

Für t<2 sind direkte Prüfungen erforderlich.

Kein Zustand darf an der gemeinsamen Naht doppelt
als verbrauchte Ressource gezählt werden.

------------------------------------------------------------
5.1 Verbindlicher Kontrollfall
------------------------------------------------------------

Reproduziere den Kontrollfall der Beratung:

N = 47,

j = 7,

xⱼ = 103,

Sⱼ = 10,

t = 10,

s = 17,

R = 78.337.

Bei gemeinsamem Modulus 216 werden 102 Wörter
betrachtet.

Letzte Tiefen (1,3):

101 Kandidaten,

Minimum 98.857,

Maximum 242.929.

Letzte Tiefen (5,3):

1 Kandidat,

Offset 74.665.

Der erforderliche Betrag liegt in keinem der beiden
getrennten Intervalle.

Kontrolliere außerdem die entsprechenden mittleren
Offsetanforderungen und sämtliche vollständigen
arithmetischen Voraussetzungen.

Dieser Fall dient ausschließlich als Regressions-
und Methodenkontrolle.

Gesucht wird ein weiterer tatsächlicher Ausschlussgewinn.

------------------------------------------------------------
5.2 Verbindlicher Methodenvergleich
------------------------------------------------------------

Vergleiche bei identischen Eingangsinformationen:

A. Gepoolte Restextrema.

B. Nach den letzten Tiefen getrennte Restextrema.

C. Einen zusätzlichen exakten Vorwärtsschritt.

D. Erweiterte Rückwärtsprüfung.

E. Vollständiges Listenmatching.

F. Transport- und Schnittzertifikate.

G. Exakte Erreichbarkeitsentscheidung.

H. Kombination aller unabhängigen Einschränkungen.

Ein zusätzlicher Ausschluss gilt nur dann als
methodischer Fortschritt, wenn die betreffende
Instanz eine angemessene stärkere Vergleichsmethode
noch übersteht.

Ein größerer Modulus, ein längerer exakter
Simulationsabschnitt oder eine versteckte vollständige
Rekonstruktion allein zählen nicht als eigenständiger
mathematischer Fortschritt.

============================================================
6. P2 – UNIVERSALER POSITIVER MINDESTTRANSPORT
============================================================

Dies ist das zentrale übergeordnete Beweisziel
der Forschungsrunde 51.

Definiere:

C_X(t) = Anzahl aller x aus X mit x ≤ t.

C_Y(t) = Anzahl aller y aus Y mit y ≤ t.

D_X(t) = C_X(t)-C_Y(t).

Definiere die unnormierte Wasserstein-1-Distanz:

W(X) = Integral von 1 bis unendlich |D_X(t)| dt.

Bei aufsteigender Sortierung beider Listen gilt:

W(X) = Summe |x_(i)-y_(i)|.

Rekonstruiere diese Identität exakt.

Für positive ungerade ganzzahlige Zustände gilt:

W(X) ∈ {0,2,4,6,8,...}.

Somit gilt:

W(X)>0 impliziert W(X)≥2.

Untersuche die folgende universelle Aussage:

Für jede nichtleere endliche Menge X positiver
ungerader Zahlen größer eins gilt:

W(X) ≥ 2.

Bei Nachweis dieser Aussage wäre der allgemeine
Ausschluss zusätzlicher positiver Zyklen erreicht.

WICHTIGE LOGISCHE EINSCHRÄNKUNG

Die Aussage W(X)>0 ist in dieser universellen Form
zum allgemeinen Zyklusausschluss äquivalent.

Ihre bloße Definition ist kein Beweis.

Die Untersuchung muss eine unabhängig hergeleitete
strikt positive Untergrenze entwickeln.

Untersuche insbesondere:

P2.1 Welche strukturelle Eigenschaft der tatsächlichen
Collatz-Abbildung verhindert eine verlustfreie
Reproduktion einer endlichen Zustandsverteilung?

P2.2 Welche Bedingungen erzwingen mindestens einen
fehlenden oder zusätzlichen Zustand?

P2.3 Kann bereits ein einzelnes erzwungenes
Rückkehrtiefenpaar eine positive Mindesttransportlast
verursachen?

P2.4 Können verschiedene Rückkehrzweige unterschiedliche
unvermeidbare Transportkosten besitzen?

P2.5 Lassen sich diese Kosten an tatsächliche
Vorwärtspräfixe binden?

P2.6 Können sich lokal getrennte Transportdefizite
global gegenseitig reparieren?

P2.7 Welche Bedingungen verhindern eine solche
gegenseitige Reparatur?

P2.8 Können ganze unendliche Familien zusätzlicher
Zyklusstrukturen durch positive Mindesttransportkosten
ausgeschlossen werden?

P2.9 Existiert eine geeignete gewichtete
Transportdistanz mit stärkerer arithmetischer
Unterscheidungskraft?

P2.10 Kann der minimale positive Abstand von zwei
Zustandseinheiten als universelle Integritätsbedingung
eingesetzt werden?

Untersuche ausdrücklich:

- Wasserstein-1-Distanz
- Wasserstein-2-Distanz
- Gewichtete Transportkosten
- Diskrete Transportpläne
- Kantorovich-Rubinstein-Dualität
- Transport unter Restklassenbedingungen
- Transport unter Höhenbedingungen
- Transport unter Operationsmasken
- Transport zwischen Präfix- und Suffixzuständen
- Gemeinsame ganzzahlige Transportprobleme

Unterscheide streng zwischen dem optimalen Transport
zweier Multimengen und dem tatsächlichen Transport
entlang der vorgegebenen Collatz-Kanten.

Die Summe der tatsächlichen Kantenlängen eines
geschlossenen Zyklus kann positiv sein, obwohl seine
Wasserstein-Distanz null beträgt.

Diese Größen dürfen nicht verwechselt werden.

============================================================
7. P3 – SCHWELLENERHALTUNG UND GRAPHENTHEORETISCHE
AUSSCHLUSSZERTIFIKATE
============================================================

Definiere:

A(t) = Anzahl aller x aus X mit x ≤ t < U(x).

B(t) = Anzahl aller x aus X mit U(x) ≤ t < x.

Für sämtliche endlichen Quellenmengen gilt:

D_X(t) = A(t)-B(t).

Eine vollständige Geschlossenheit verlangt:

A(t)=B(t)

für sämtliche Höhen t.

Untersuche unabhängig erzwungene Ungleichgewichte
zwischen Aufwärts- und Abwärtsbewegungen.

Berücksichtige insbesondere folgende Schwellen:

N,

21N/20,

(4N-1)/3,

2N,

3N,

4N,

y,

z,

sowie weitere mathematisch begründete adaptive
Schwellen.

Beachte sämtliche offenen und geschlossenen Grenzen.

Für einen hypothetischen Zyklus mit Minimum N gilt:

N ≤ x < (4N-1)/3

impliziert v₂(3x+1)=1.

Unter den genannten Mindestbedingungen würde jede
weitere Halbierung das Minimum unterschreiten.

Untersuche daraus entstehende erzwungene
Aufwärtsbewegungen.

Welche Abwärtsbewegungen können diese ausgleichen?

Welche Rückkehrzustände sind erforderlich?

Welche Rückkehrzustände stehen tatsächlich zur Verfügung?

Welche konkurrieren um dieselben zulässigen Quellen?

Welche sind aufgrund ihrer Restklassen ausgeschlossen?

Prüfe insbesondere:

- Einzelne erzwungene Schwellendefizite.
- Gemeinsame Defizite mehrerer Schwellen.
- Geschachtelte Höhenintervalle.
- Restklassenspezifische Schwellen.
- Gemeinsame Höhen- und Restklassenpartitionen.
- Minimale notwendige Schnittkapazitäten.
- Ganzzahlige Zirkulationen.
- Max-Flow-Min-Cut.
- Hall-Bedingungen.
- Duale Preiszertifikate.

Untersuche als ausdrückliches Forschungsziel:

Existiert für jeden zulässigen Kandidaten eine
konstruktiv bestimmbare Schwelle t mit

D_X(t) ≠ 0?

Der Nachweis muss ohne vorausgesetzte
Nichtgeschlossenheit erfolgen.

============================================================
8. P4 – GEMEINSAME GANZZAHLIGE BELEGUNGSDEFIZITE
============================================================

Entwickle ein gemeinsames mathematisches Modell für
die simultane Belegung sämtlicher benötigter Zustände.

Verwende mindestens:

- Tatsächliche Vorwärtspräfixe
- Zulässige Rückkehrtiefen
- Binäre Restklassen
- Ternäre Restklassen
- Paarweise verschiedene Quellen
- Paarweise verschiedene Nachfolger
- Tatsächliche zulässige Übergänge
- Mindesthöhe
- Hochlagen
- Niedrigbandbedingungen
- Virtuelle Phasentreffer
- Mindestabstände
- Verbleibende Halbierungstiefen
- Korrekturbudgets
- Horizontale Schwellen
- Transportkapazitäten

Alle Bedingungen müssen auf dieselbe gemeinsame
Belegung angewendet werden.

Untersuche, ob eine Bedingung A durch einen Zeugen
und eine Bedingung B durch einen anderen Zeugen
erfüllbar ist, während kein gemeinsamer Zeuge
für A und B existiert.

Entwickle insbesondere:

1. Ganzzahlige Zuordnungsmodelle.
2. Gewichtete Hall-Verfahren.
3. Defizitzertifikate.
4. Duale Transportpreise.
5. Ganzzahlige Schnittbedingungen.
6. Verzweigungszertifikate.
7. Unvereinbarkeitszertifikate für gemeinsame
   Restklassenlisten.
8. Verfahren zur Erkennung diskreter Innenlücken.

Übernimm den Vorschlag M5 aus dem Methodenscan
vollständig in diese Untersuchung.

Prüfe zusätzlich, ob die bisherige Defizitregel

665r ≥ Summe dₛ

durch neue gemeinsame Transportdefizite verschärft
werden kann.

Unterscheide:

- Unmöglichkeit einer reellen Lockerung.
- Unmöglichkeit einer rationalen Lockerung.
- Unmöglichkeit einer ganzzahligen Belegung.
- Unmöglichkeit eines tatsächlichen Collatz-Zyklus.

Ein rational zulässiges Transportmodell ist kein
Nachweis einer ganzzahligen Realisierbarkeit.

Dokumentiere bei erfolgreichen Ausschlüssen die
kleinste nachweislich hinreichende Kombination
von Bedingungen.

============================================================
9. P5 – INTEGRALRECHNUNG UND DISKRETE
EXTREMALVERTEILUNGEN
============================================================

Diese Forschungsrichtung geht auf den zusätzlichen
Vorschlag der Projektleitung zurück.

Verwende die logarithmische Plus-eins-Funktion:

f(x) = ln(1+1/(3x)).

Mit:

f'(x) = -1/[x(3x+1)],

f''(x) = (6x+1)/[x²(3x+1)²] > 0.

Die bestätigte Stammfunktion lautet:

F(x) = (x+1/3)ln(3x+1)-x ln(3x).

Die exakte Integralidentität lautet:

Summe f(xᵢ)

= Integral von N bis unendlich:

C_X(t)/(t(3t+1)) dt.

Eine hypothetische Rückkehr verlangt:

Integral von N bis unendlich:

C_X(t)/(t(3t+1)) dt

= A ln 2-k ln 3.

Untersuche insbesondere die Menge der tatsächlich
zulässigen Treppenfunktionen C_X(t).

Entwickle möglichst scharfe, unabhängig gültige obere
und untere Hüllen.

Berücksichtige:

- Ungeradheit
- Dreierfreiheit
- Rangbedingungen
- Höhenintervalle
- Erzwungene Hochlagen
- Mindestabstände
- Gemeinsame Wortmasken
- Vorgeschriebene Rückkehrzustände
- Phasenbedingungen
- Bereits belegte Zustände

Untersuche zusätzlich die Integralidentität:

Summe f(x)-K

= Integral von 1 bis unendlich:

D_X(t)/t dt,

wobei K mit der tatsächlichen Halbierungssumme
der betrachteten Quellenmenge definiert wird.

Das 17er-Gegenmodell hat gezeigt, dass dieses
vorzeichenbehaftete Integral trotz Nichtgeschlossenheit
null sein kann.

Untersuche deshalb:

Integral |D_X(t)| dt.

Integral D_X(t)² dt.

Integral w(t)|D_X(t)| dt.

Integral w(t)D_X(t)² dt.

Untersuche geeignete positive Gewichtsfunktionen w.

Prüfe, ob analytische Integralbedingungen mit
diskreten Höhenschwellen eine zusätzliche
Unvereinbarkeit erzeugen.

Verwende bei Bedarf:

- Riemann-Stieltjes-Integration
- Partielle Summation
- Diskrete Differenzenrechnung
- Euler-Maclaurin-Formel
- Integralungleichungen
- Majorisierung
- Extremalverteilungen
- Variationsrechnung
- Dualitätstheorie

Eine bloße Integralumformung zählt nicht als
zusätzlicher Ausschlussgewinn.

============================================================
10. P6 – GERICHTETE MINDESTSTREUUNG UND
QUANTITATIVE JENSEN-VERSCHÄRFUNG
============================================================

Rekonstruiere unabhängig die in der Beratung
bestätigte Streuungsformel.

Definiere:

uᵢ = 1/xᵢ,

μ = (1/k) Summe uᵢ,

V = Summe (uᵢ-μ)².

Für verschiedene Zustände gilt:

V > 0.

Untersuche und beweise die quantitative
Jensen-Verschärfung:

Summe ln(1+uᵢ/3)

≤ k ln(1+μ/3)-V/[2(3+1/N)²].

Prüfe die genaue Voraussetzung für die strikte
Fassung.

Übernimm zusätzlich die von Codex während der
Beratung entwickelte gerichtete Mindeststreuung:

V ≥ k((N-1)/(6N-2))² μ².

Rekonstruiere sämtliche Beweisschritte ohne
Vertrauen auf die bisherige Herleitung.

Suche gezielt nach Gegenbeispielen,
versteckten Voraussetzungen und möglichen
Verschärfungen.

Verknüpfe beide Aussagen mit der bisherigen
Kompensationskapazität:

3Nk[exp(
K/k + V/(2k(3+1/N)²)
)-1]+L < kD₀.

Untersuche:

- Untergrenzen für V ohne obere Zyklushöhe.
- Erzwungene Streuung durch Richtungswechsel.
- Abhängigkeit von der Anzahl hoher Zustände.
- Paarweise Streuungsuntergrenzen.
- Mindeststreuung aus konkreten Rückkehrtiefen.
- Mindeststreuung aus Restklassenabständen.
- Kombination mit den 665er-Phasenbedingungen.
- Wechselwirkung mit dem bisherigen Höhenverlust Q.
- Vermeidung doppelter Belastung derselben
  mathematischen Ressource.

Vergleiche bei identischen Parametern die
Ergebnisse aus den Runden 47, 48, 49 und 50.

Prüfe insbesondere, ob die neue Mindeststreuung
erstmals tatsächlich zusätzliche ganzzahlige
Parameterbereiche ausschließt.

Formalisiere die stärksten gesicherten allgemeinen
Streuungssätze möglichst vollständig in Lean 4.

============================================================
11. P7 – ALGEBRAISCHE MOMENTE UND
STÄRKERE GEGENMODELLE
============================================================

Reproduziere unabhängig beide Gegenmodelle aus M01.

------------------------------------------------------------
11.1 Das 17er-Gegenmodell
------------------------------------------------------------

X₁₇ = {

47,55,71,73,83,107,125,169,343,

499,535,665,667,889,1133,1241,1265

}.

Kontrollwerte:

A = 27.

Produktabweichung = 0.

Summenabweichung = 652.

Unnormierte Wasserstein-Distanz = 1092.

Quadratische Integralabweichung = 2204.

------------------------------------------------------------
11.2 Das 10er-Gegenmodell
------------------------------------------------------------

X₁₀ = {

7,11,37,49,95,107,143,215,289,713

}.

Kontrollwerte:

A = 16.

Produktabweichung = 0.

Summenabweichung = 0.

Beide Summen = 1666.

Gemeinsames Produkt:

8989960472935166725.

Differenz der zweiten Potenzsummen = 150912.

Unnormierte Wasserstein-Distanz = 420.

------------------------------------------------------------
11.3 Erweiterte Gegenmodellsuche
------------------------------------------------------------

Untersuche die Existenz weiterer ganzzahliger
offener Gegenmodelle mit tatsächlicher Collatz-Abbildung.

Gesucht werden insbesondere Modelle mit:

- Produktgleichheit
- Summengleichheit
- Gleichheit zweiter Momente
- Gleichheit weiterer Potenzsummen
- Übereinstimmenden Restklassenverteilungen
- Übereinstimmenden ausgewählten Höhenschwellen
- Möglichst geringer positiver Transportdistanz

Verwende:

P_X(z) = Produkt aller (z-x).

P_Y(z) = Produkt aller (z-y).

Untersuche:

- Newton-Identitäten
- Vieta-Formeln
- Symmetrische Polynome
- Erzeugende Funktionen
- Ganzzahlige Koeffizienten
- Momentengleichheiten
- Kongruenzen
- Teilbarkeitsbedingungen

Prüfe, welche kleinste unabhängige Kombination
von Momenten und arithmetischen Bedingungen die
bekannten Gegenmodelle ausschließt.

Untersuche insbesondere folgende neue Frage
von ChatGPT:

Kann für jede fest vorgegebene endliche Zahl von
Momenten ein nichtgeschlossenes ganzzahliges
Vergleichsmodell mit übereinstimmenden Momenten
konstruiert werden?

Oder existiert durch die spezielle Collatz-Regel eine
universelle endliche Momentengrenze?

Behandle diese Frage als offen.

Die bisherige Suche nach Gegenmodellen mit zusätzlichem
zweiten Moment wurde teilweise durch Zeitgrenzen
beendet.

Ein Zeitlimit ist kein mathematischer Ausschluss.

Entwickle bei Bedarf strukturelle Konstruktionen
anstelle unbeschränkter Brute-Force-Suchen.

============================================================
12. P8 – DETERMINISTISCHE OPERATIONSMUSTER UND
UNBESCHRÄNKTE BAHNEN
============================================================

Bearbeite diese Forschungsrichtung getrennt vom
Zyklusausschluss.

Übernimm die sekundäre Empfehlung des Methodenscans M01.

Untersuche für injektive positive T-Bahnen:

- Faktorzahl verschiedener Operationsblöcke.
- Besuchshäufigkeit unterhalb von 2^L.
- Wachstum der Wortkomplexität.
- Mindestgröße natürlicher Maskenvertreter.
- Wiederholungsreserven.
- Übergänge zwischen unterschiedlichen Blocktypen.
- Rekursive und automatische Wortgeneratoren.
- Kritische Wachstumsfrequenzen.
- Positive obere exponentielle Wachstumsraten.
- Subexponentielle Flucht.
- Nichtautomatische Operationswörter.

Vergleiche die M3-Untergrenze mit unabhängig
herleitbaren Obergrenzen für konkrete Generatorfamilien.

Berücksichtige insbesondere:

- Symbolische Dynamik
- De-Bruijn-Graphen
- Automatentheorie
- Informationstheorie
- Zweieradische Restklassen
- Fourier-Analyse
- Ergodentheoretische Ansätze
- Kontrolltheoretische Potentialfunktionen

Untersuche die Möglichkeit, dauerhaft
wachstumsfähige Operationsmuster durch die
Unvereinbarkeit ihrer notwendigen natürlichen
Startwertrepräsentanten auszuschließen.

Beachte:

Die Collatz-Dynamik ist vollständig deterministisch.

Die statistische Verteilung über sämtliche natürlichen
Zahlen darf nicht ohne weiteren Beweis auf einzelne
unendliche Bahnen übertragen werden.

Eine unendliche Folge konsistenter Restklassen ist
nicht automatisch mit einem positiven natürlichen
Ausgangswert realisierbar.

Umgekehrt ist eine unendliche Folge von Bedingungen
allein kein Widerspruch.

============================================================
13. ZUSÄTZLICHE FORSCHUNGSRICHTUNG
DIE EULERSCHE ZAHL UND DIE ZUSTANDSABHÄNGIGE
ABWEICHUNGSFUNKTION
============================================================

Die Projektleitung hat während der Untersuchungen
zu M01 eine zusätzliche Analogie eingebracht.

Aus der Funktion:

f(x) = x^x

und der Substitution:

x = 1/n

ergibt sich:

f(n) = n^(-1/n)

     = exp(-ln(n)/n).

Definiere:

D(n) = 1-exp(-ln(n)/n).

Diese Funktion erfüllt:

D(1) = 0.

D(n) > 0 für alle natürlichen n > 1.

lim D(n) = 0 für n gegen unendlich.

Ihr kontinuierliches Maximum liegt bei n=e.

Unter den positiven natürlichen Zahlen liegt das
Maximum bei n=3.

Untersuche unabhängig, ob diese Funktion eine
sinnvolle Verbindung zur Collatz-Dynamik besitzt.

Insbesondere:

- Als Potentialfunktion.
- Als Gewichtsfunktion im Optimaltransport.
- Als Funktion zur diskreten Momentenprüfung.
- Als Bestandteil einer kombinierten
  Lyapunov-Funktion.
- Als Maß für zustandsabhängige Kompensationskosten.
- Als analytisches Vergleichsmodell für die
  Plus-eins-Korrektur.

Prüfe ausdrücklich, ob ihr abnehmendes Verhalten
für n≥3 bestehende Methodengrenzen auslöst.

Die Übereinstimmung des natürlichen Maximums mit
dem Multiplikator drei ist zunächst lediglich eine
Beobachtung.

Keine mathematische Beweiskraft ohne eine unabhängig
hergeleitete Verbindung zur Collatz-Regel.

Beende diese Forschungsrichtung bei nachgewiesener
Redundanz oder struktureller Ungeeignetheit.

============================================================
14. ZENTRALE SYNTHESE
DIE GEMEINSAME UNVEREINBARKEIT
============================================================

Führe sämtliche unabhängig gewonnenen Erkenntnisse
zusammen.

Untersuche eine gemeinsame mathematische Struktur
aus folgenden Bedingungen:

1. Positives ungerades Minimum N > 1.

2. Paarweise verschiedene Zustände.

3. Dreierfreiheit.

4. Tatsächlicher Vorwärtspräfix.

5. Arithmetisch zulässige Rückkehrtiefen.

6. Gemeinsame binäre und ternäre Restklassen.

7. Ganzzahlige Offsetgleichungen.

8. Zulässige Mindest- und Maximalhöhen.

9. Erzwungene Hochlagen.

10. Virtuelle und tatsächliche 665er-Phasen.

11. Mindestabstände.

12. Gewichtete Präfixverluste.

13. Positive Mindeststreuung.

14. Exponentielle Kompensationskapazität.

15. Zulässige diskrete Treppenfunktionen.

16. Vollständige Schwellenerhaltung.

17. Gemeinsame Belegbarkeit der Nachfolger.

18. Transportkosten und duale Schnittbedingungen.

19. Algebraische Momentenbedingungen.

20. Exakte Rückkehr zu N.

Untersuche, welche kleinste Teilmenge dieser
Bedingungen eine mathematische Unvereinbarkeit
erzwingen könnte.

Entwickle einen gemeinsamen Ansatz, der die
vollständige zyklische Geschlossenheit möglichst
nicht bereits in seinen Eingangsvoraussetzungen
verlangt.

Suche insbesondere nach einem Beweis der Form:

Aus unabhängig notwendigen Voraussetzungen folgt:

W(X) ≥ 2.

Aus der hypothetischen Geschlossenheit folgt:

W(X) = 0.

Damit entstünde der Widerspruch:

0 ≥ 2.

Alternativ sind sämtliche mathematisch korrekten
anderen Widerspruchsformen ausdrücklich zulässig.

============================================================
15. ALLGEMEINER BEWEISVERSUCH
============================================================

Nach Abschluss der Teiluntersuchungen ist mindestens
ein vollständiger allgemeiner Beweisversuch
durchzuführen.

Entwickle nach Möglichkeit drei voneinander
unterschiedliche Beweiswege:

BEWEISWEG A

Direkter Ausschluss durch unabhängig erzwungene
positive Transportkosten.

BEWEISWEG B

Widerspruch durch unvereinbare Vorwärts- und
Rückwärtsbedingungen.

BEWEISWEG C

Gemeinsame analytische und ganzzahlige
Kompensationsunmöglichkeit.

Untersuche zusätzlich einen selbst gewählten
Beweisweg D, der möglichst unabhängig von unseren
bisherigen Vorgaben ist.

Bei jedem Beweisversuch:

- Formuliere den vollständigen Satz.
- Definiere sämtliche Quantoren.
- Dokumentiere alle Voraussetzungen.
- Führe jeden notwendigen Beweisschritt aus.
- Identifiziere sämtliche verwendeten Hilfssätze.
- Prüfe die Abdeckung beliebiger Periodenlängen.
- Prüfe sämtliche Randfälle.
- Suche aktiv nach Gegenbeispielen.
- Prüfe mögliche Zirkelschlüsse.
- Identifiziere die erste tatsächlich offene Stelle.

Sollte ein allgemeiner Beweis gelingen:

Rekonstruiere ihn vollständig unabhängig.

Versuche seine Widerlegung.

Formalisiere die vollständige Beweiskette in Lean 4.

Überprüfe die Verbindung zur tatsächlichen
Collatz-Definition.

Überprüfe sämtliche transitiven Axiomabhängigkeiten.

Lass den vollständigen neuen Hauptsatz zusätzlich
durch einen unabhängigen Kernel prüfen, soweit
technisch verfügbar.

Keine vorschnelle Lösungsbehauptung.

============================================================
16. RÜCKKOPPLUNG UND EIGENE FORSCHUNGSFREIHEIT
============================================================

Du darfst die operative Bearbeitungsreihenfolge
verändern, wenn neue mathematische Erkenntnisse
dies begründen.

Wenn beispielsweise eine Untersuchung von Momenten
eine neue Transportuntergrenze liefert, ist unmittelbar
zu P2 zurückzukehren.

Wenn ein Schnittzertifikat eine neue notwendige
Rückkehrtiefenbedingung liefert, ist unmittelbar
zu P1 zurückzukehren.

Wenn eine neue Methodengrenze vorgeschlagene
Beweiswege ausschließt, dokumentiere diese und
entwickle eigenständig geeignete Alternativen.

Wiederhole Rückkopplungen bei tatsächlichem
mathematischem Erkenntnisgewinn.

Vermeide unbegrenzte Wiederholungen bereits
ergebnisloser Ansätze.

Die bisherige Projektstrategie darf grundsätzlich
hinterfragt werden.

Erkennst du eine mathematisch stärkere Formulierung
oder einen aussichtsreicheren Forschungsweg, verfolge
diesen selbstständig und begründe deine Entscheidung.

============================================================
17. NUMERISCHE INTEGRITÄT
============================================================

Die Erkenntnisse des numerischen Integritätsaudits
M01 sind verbindlich.

Beweisentscheidende numerische Ergebnisse müssen
mit geeigneten exakten oder rigoros kontrollierten
Verfahren abgesichert werden.

Verwende vorzugsweise:

- Ganzzahlen beliebiger Größe
- Exakte rationale Arithmetik
- Ganzzahlige Produktvergleiche
- Zertifizierte Intervallarithmetik
- Beweisbare analytische Fehlerschranken

Beachte insbesondere:

- Floating-Point Underflow
- Floating-Point Overflow
- Absorption kleiner Summanden
- Numerische Auslöschung
- Verlust signifikanter Stellen
- Fehlerhafte Nullvergleiche
- Festbreite Ganzzahlüberläufe

Für geeignete numerische Untersuchungen:

- log1p statt ungeschütztem log(1+x)
- expm1 statt ungeschütztem exp(x)-1

Numerisch stabile Funktionen allein sind keine
mathematischen Vorzeichenzertifikate.

Unterscheide strikt:

- Exakte Null
- Numerisch dargestellte Null
- Strikt positive Größe
- Grenzwert null
- Rechnerisch nicht entscheidbares Vorzeichen

Ergänze Regressionstests für die neuen Prüfroutinen.

============================================================
18. LEAN 4 UND UNABHÄNGIGE KERNELVERIFIKATION
============================================================

Formalisiere die mathematisch zentralen und tatsächlich
erreichten Ergebnisse.

Besondere Priorität besitzen:

1. Zerlegung nach Rückkehrtiefenpaaren.

2. Ganzzahlige Mindesttransportkosten.

3. Diskrete Wasserstein-Identitäten.

4. Zusammenhang zwischen Schwellen und Transport.

5. Neue Hall- und Schnittzertifikate.

6. Allgemeine gerichtete Mindeststreuung.

7. Quantitative Jensen-Verschärfung.

8. Neue allgemeine Ausschlusssätze.

9. Verbindungen zur tatsächlichen Cycle-Definition.

10. Verbindungen zur vollständigen Collatz-Aussage.

Verbindlich:

- Kein sorry.
- Kein admit.
- Keine unbegründeten zusätzlichen Axiome.
- Keine versteckten Annahmen des Forschungsziels.
- Keine unvollständig entladenen Voraussetzungen
  als unbedingten Beweis ausweisen.
- Sauberer Neuaufbau des eigenen Lean-Projekts.
- Vollständige transitive Axiomprüfung.
- Unabhängige Nanoda-Prüfung neuer Hauptsätze.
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

Nutze neue Beweiswege zur Schließung dieser Pflichten,
wenn dies mathematisch sinnvoll möglich wird.

============================================================
19. INTERNATIONALE LITERATUR UND NEUHEITSPRÜFUNG
============================================================

Recherchiere gezielt nach internationalen Vorarbeiten
zu den tatsächlich erzielten Ergebnissen.

Schwerpunkte:

- Collatz-Zyklen
- Transportmetriken in diskreten dynamischen Systemen
- Wasserstein-Distanzen
- Invariante Maße
- Ganzzahlige Zirkulationen
- Schnittzertifikate
- Bedingte Restklassenextrema
- Momentenprobleme
- Quantitative Jensen-Ungleichungen
- Symbolische Dynamik
- Formalisierte Collatz-Theoreme

Berücksichtige Literatur aus dem Methodenscan M01.

Ordne jede wissenschaftlich relevante Aussage ein:

- Bekanntes Ergebnis
- Eigenständige Rekonstruktion
- Eigenständige formale Verifikation
- Quantitative Verbesserung
- Mögliche mathematische Erweiterung
- Potenziell eigenständiger neuer Satz
- Internationale Priorität ungeklärt

Keine erfundenen Quellen.

Keine Neuheitsbehauptungen ohne belastbare Grundlage.

============================================================
20. VERBINDLICHE WISSENSCHAFTLICHE ABSCHLUSSFRAGEN
============================================================

Beantworte sämtliche folgenden Fragen einzeln.

01. Ist ein allgemeiner Zyklusausschluss gelungen?

02. Ist ein allgemeiner Ausschluss unbeschränkter
    Bahnen gelungen?

03. Ist die vollständige Collatz-Vermutung bewiesen?

04. Konnte eine universelle positive
    Transportuntergrenze hergeleitet werden?

05. Konnte W(X) ≥ 2 unabhängig bewiesen werden?

06. Welche zusätzlichen Zyklusfamilien wurden
    ausgeschlossen?

07. Welche Rückkehrtiefen sind zwingend unmöglich?

08. Welche neuen Einschränkungen entstehen durch
    die letzten beiden Rückkehrtiefen?

09. Welche Erfolge erzielt die adaptive
    Rückwärtsprüfung?

10. Welche neuen diskreten Innenlücken wurden
    nachgewiesen?

11. Welche Höhen- oder Restklassenschwellen
    erzwingen zusätzliche Defizite?

12. Welche neuen Transportzertifikate wurden
    entwickelt?

13. Welche ganzzahligen Belegungsdefizite wurden
    bewiesen?

14. Welche Bedingungen sind gemeinsam unvereinbar,
    obwohl sie einzeln erfüllbar bleiben?

15. Ist die gerichtete Mindeststreuung korrekt?

16. Wie stark verbessert sie die bisherigen
    Kompensationsschranken?

17. Welche Rolle spielt die Integralrechnung
    für den tatsächlichen Ausschlussgewinn?

18. Welche neuen analytischen Schranken wurden
    erreicht?

19. Welche stärkeren Gegenmodelle wurden gefunden?

20. Kann die Gleichheit weiterer Momente einen
    Zyklus erzwingen?

21. Welche Aussagekraft besitzen die bisherigen
    17er- und 10er-Gegenmodelle noch?

22. Welche der 42 untersuchten Methodenfamilien
    aus M01 war tatsächlich am produktivsten?

23. Welche Methodenkombination war am stärksten?

24. Welche bisherigen Forschungsrichtungen sollten
    beendet werden?

25. Welche ursprünglichen Ideen der Projektleitung
    konnten zusätzlich mathematisch bestätigt werden?

26. Welche wurden widerlegt oder eingeschränkt?

27. Was bleibt von der Staubkorn-Hypothese offen?

28. Konnte eine neue zentrale Ausschlussformel
    entwickelt werden?

29. Welche Erkenntnisse zur Einzigartigkeit der Eins
    sind neu hinzugekommen?

30. Welche neuen Ergebnisse wurden vollständig
    in Lean formalisiert?

31. Welche Ergebnisse wurden unabhängig durch
    Nanoda verifiziert?

32. Welche Aussagen beruhen ausschließlich auf
    Papierbeweisen oder Kontrollrechnungen?

33. Welche historischen Formalisierungspflichten
    wurden geschlossen?

34. Welche mathematischen Ergebnisse besitzen
    wissenschaftliches Veröffentlichungspotenzial?

35. Welche international bekannten Vorarbeiten
    überschneiden sich mit unseren Ergebnissen?

36. Welches ist das kleinste tatsächlich noch
    fehlende mathematische Lemma?

37. Ist dieses Lemma nachweislich einfacher,
    stärker oder äquivalent zum ursprünglichen Problem?

38. Welche unabhängige Forschungsrichtung würdest
    du selbst als Nächstes verfolgen?

39. Welche konkrete Beweisstrategie empfiehlst du
    der Projektleitung?

40. Was ist nach wissenschaftlicher Einschätzung
    der wichtigste Erkenntnisgewinn von Runde 51?

============================================================
21. VERBINDLICHE DOKUMENTATION
============================================================

Erstelle mindestens folgende neue Dokumente.

COLLATZ_RUNDE51_FORSCHUNGSAUFTRAG.md

COLLATZ_RUNDE51_ARBEITSSTATUS.md

COLLATZ_RUNDE51_VORWAERTSPRAEFIXE.md

COLLATZ_RUNDE51_RUECKKEHRTIEFEN.md

COLLATZ_RUNDE51_RESTEXTREMA.md

COLLATZ_RUNDE51_INNENLUECKEN.md

COLLATZ_RUNDE51_WASSERSTEIN.md

COLLATZ_RUNDE51_MINDESTTRANSPORT.md

COLLATZ_RUNDE51_SCHWELLENERHALTUNG.md

COLLATZ_RUNDE51_TRANSPORTZERTIFIKATE.md

COLLATZ_RUNDE51_BELEGUNGSDEFIZITE.md

COLLATZ_RUNDE51_GANZZAHLIGE_ZIRKULATION.md

COLLATZ_RUNDE51_INTEGRALRECHNUNG.md

COLLATZ_RUNDE51_EXTREMALVERTEILUNGEN.md

COLLATZ_RUNDE51_MINDESTSTREUUNG.md

COLLATZ_RUNDE51_JENSEN.md

COLLATZ_RUNDE51_KOMPENSATION.md

COLLATZ_RUNDE51_MOMENTE.md

COLLATZ_RUNDE51_GEGENMODELLE.md

COLLATZ_RUNDE51_EXPONENTIELLE_ABWEICHUNG.md

COLLATZ_RUNDE51_DETERMINISTISCHE_MUSTER.md

COLLATZ_RUNDE51_UNBESCHRAENKTE_BAHNEN.md

COLLATZ_RUNDE51_SYNERGIEN.md

COLLATZ_RUNDE51_ZENTRALE_FORMEL.md

COLLATZ_RUNDE51_ALLGEMEINER_BEWEISVERSUCH.md

COLLATZ_RUNDE51_WIDERLEGUNGSPRUEFUNG.md

COLLATZ_RUNDE51_METHODENGRENZEN.md

COLLATZ_RUNDE51_NUMERISCHE_INTEGRITAET.md

COLLATZ_RUNDE51_LEAN_PRUEFUNG.md

COLLATZ_RUNDE51_LITERATURVERGLEICH.md

COLLATZ_RUNDE51_NEUHEITSPRUEFUNG.md

COLLATZ_RUNDE51_FEHLENDES_LEMMA.md

COLLATZ_RUNDE51_ALLGEMEINVERSTAENDLICH.md

COLLATZ_RUNDE51_ABSCHLUSS.md

UEBERGABE_AN_CHATGPT_RUNDE_51.md

Erstelle zusätzlich:

- Sämtliche verwendeten Prüfroutinen.
- Reproduzierbare mathematische Zertifikate.
- Maschinenlesbare Ergebnisdaten.
- Nachtrag zum Bedingungskatalog.
- Nachtrag zum Abhängigkeitsgraphen.
- Aussagekräftige mathematische Schaubilder.
- Vollständige neue Lean-Quellen.
- Prüfprotokolle.
- Literaturverzeichnis.
- Entscheidungsmatrix sämtlicher Hauptaussagen.

Insbesondere sollen grafisch dargestellt werden:

- Das 17er-Gegenmodell.
- Das 10er-Gegenmodell.
- Quellen- und Nachfolgertreppen.
- Positive und negative Flächendifferenzen.
- Absolute Transportflächen.
- Rückkehrtiefen und Verzweigungen.
- Erfolgreiche neue Ausschlusszertifikate.

Die Grafiken müssen auf tatsächlich berechneten
Daten beruhen.

Erstelle ein wissenschaftliches Kernmanuskript
auf Deutsch und Englisch mit den stärksten
tatsächlich gesicherten Ergebnissen.

Einschließlich LaTeX-Quellen und PDF-Dateien.

============================================================
22. ARCHIVIERUNG, GIT UND GITHUB
============================================================

Erstelle:

COLLATZ_RUNDE51_DOKUMENTATION.zip

COLLATZ_RUNDE51_MANUSKRIPTE.zip

COLLATZ_RUNDE51_LEAN_VERIFIKATION.zip

Jeweils mit:

- Inhaltsverzeichnis
- Dateimanifest
- SHA-256-Prüfsummen
- Reproduktionsanleitung
- Vollständiger Integritätskontrolle

Verbindliche Git-Arbeitsweise:

- Bestehenden Git-Status vor Beginn erfassen.
- Sämtliche fremden Änderungen und Löschungen erhalten.
- Forschungsauftrag vor Beginn versionieren.
- Sinnvolle Zwischencommits erstellen.
- Zwischenstände auf GitHub sichern.
- Ausschließlich eigene Änderungen aufnehmen.
- Kein destruktiver Reset.
- Kein Force-Push.
- Abschließenden Commit durchführen.
- Abschließenden Push durchführen.
- Lokalen HEAD überprüfen.
- origin/main überprüfen.
- Direkt abgefragten entfernten Commit überprüfen.
- Übereinstimmung aller Hashes dokumentieren.

Bei technischen oder tokenbedingten Unterbrechungen:

- Aktuellen Bearbeitungsstand sichern.
- Offene Forschungsaufgaben eindeutig dokumentieren.
- Fortsetzung ohne Informationsverlust ermöglichen.
- Bereits abgeschlossene Prüfungen kennzeichnen.
- Unvollständige Aufgaben nicht als abgeschlossen
  ausweisen.

Keine externe wissenschaftliche Einreichung.

Keine Veröffentlichung außerhalb des bestehenden
GitHub-Repositories.

============================================================
23. ABSCHLIESSENDE ZENTRALE FORSCHUNGSFRAGE
============================================================

Die bisherige Forschung hat gezeigt, dass eine
vollständige logarithmische Kompensation möglich sein
kann, obwohl die tatsächlichen Zustände nicht
vollständig reproduziert werden.

Sogar Produktgleichheit und Summengleichheit können
gleichzeitig bei einer nichtgeschlossenen Menge
ganzzahliger Collatz-Zustände auftreten.

Die vollständige Wiederherstellung sämtlicher
Zustände ist eine wesentlich stärkere Forderung.

Der bekannte Zyklus besitzt diese Eigenschaft exakt.

Für ihn gilt:

W({1}) = 0.

Gesucht wird nun der allgemeine mathematische Nachweis,
dass jede andere endliche Menge positiver ungerader
Zustände größer eins unter der tatsächlichen
Collatz-Abbildung eine unvermeidbare positive
Transportabweichung besitzt.

Die Projektleitung bezeichnet diese verbleibende
positive Abweichung seit Beginn der Forschung als
Staubkorn.

Sie darf beliebig klein erscheinen.

Sie darf sich hinter einer vollständigen
Summenkompensation verbergen.

Sie darf sich hinter einer vollständigen
Produktkompensation verbergen.

Sie darf durch eine logarithmische Bilanz unsichtbar
werden.

Sie darf jedoch bei einer geeigneten vollständigen
mathematischen Betrachtung nicht verschwinden,
sofern die Hypothese zutrifft.

Die zentrale Forschungsfrage lautet daher:

Kann die tatsächliche Collatz-Dynamik eine endliche
Menge unterschiedlicher positiver ungerader Zustände
größer eins vollständig, verlustfrei und exakt
reproduzieren?

Oder erzwingen die gemeinsamen arithmetischen,
geometrischen und deterministischen Bedingungen
mindestens einen unvermeidbaren Zustandsunterschied?

Versuche diese Frage mit sämtlichen verfügbaren
mathematischen Werkzeugen zu entscheiden.

Falls eine allgemeine Entscheidung nicht gelingt,
liefere die stärkste tatsächlich beweisbare Aussage,
die präziseste verbleibende Beweislücke und deine
eigene wissenschaftlich begründete Empfehlung.

Runde 51 ist hiermit ausdrücklich zur vollständigen
eigenständigen Durchführung freigegeben.

Beginne jetzt.