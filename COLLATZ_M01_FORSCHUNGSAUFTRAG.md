WISSENSCHAFTLICHER FORSCHUNGSAUFTRAG M01

FACHÜBERGREIFENDE MATHEMATISCHE METHODENRECHERCHE
ZUR COLLATZ-VERMUTUNG

Projektleitung: Stevan Menicanin
Wissenschaftliche Zusammenarbeit: ChatGPT und AG Codex
Repository: Clickybunty/Collatz

ARBEITSTITEL

Mathematische Verwandtschaften, strukturelle Analogien,
universelle Ausschlussmechanismen und bislang ungenutzte
Werkzeuge zur Untersuchung der Collatz-Vermutung.

============================================================
0. AUSDRÜCKLICHE FREIGABE UND EINORDNUNG
============================================================

Hiermit wird der eigenständige Forschungsauftrag M01
vollständig zur Durchführung freigegeben.

M01 ist eine zusätzliche fachübergreifende Forschungsrunde
zwischen den Forschungsrunden 50 und 51.

Die eigentliche Forschungsrunde 51 bleibt bis zur
gemeinsamen Auswertung von M01 zurückgestellt.

Arbeite selbstständig, wissenschaftlich, ergebnisoffen,
kritisch und ohne Zwischenfragen.

Du erhältst ausdrücklich die Freiheit, über sämtliche
vorgegebenen Forschungsrichtungen hinauszugehen und
weitere mathematische Fachgebiete, Theoreme, Methoden
und wissenschaftliche Arbeiten einzubeziehen.

Du darfst eigene mathematische Herleitungen,
Beweisversuche, Gegenbeispiele und kleinere
reproduzierbare Experimente durchführen.

Sollte sich während dieser Untersuchung eine
außergewöhnlich aussichtsreiche mathematische
Verbindung ergeben, darfst du diese unmittelbar
vertiefen und einen vollständigen Beweis versuchen.

Die wissenschaftliche Qualität hat Vorrang vor
der Anzahl untersuchter Methoden.

============================================================
1. MOTIVATION DER PROJEKTLEITUNG
============================================================

Nach 50 Forschungsrunden verfügen wir über einen
umfangreichen Bestand mathematischer Bedingungen,
Ausschlussverfahren, Gegenmodelle, numerischer
Zertifikate und Lean-verifizierter Theoreme.

Die ursprüngliche Forschungsintuition der Projektleitung
betrifft die Einzigartigkeit der Eins und die positive
Asymmetrie sämtlicher größerer ungerader Zustände.

Während der letzten Forschungsrunden haben zusätzliche
Gedanken aus anderen mathematischen Bereichen zu
konkreten neuen Untersuchungsmöglichkeiten geführt.

Beispiele:

- Eulersche Exponentialfunktion
- Exponentielle Wachstums- und Zerfallsprozesse
- Differentialrechnung
- Integralrechnung
- Riemannsummen
- Konvexität
- Jensen-Ungleichung
- Quadratische Streuung
- Erhaltungssätze
- Diskrete Zustandsverteilungen
- Geometrische Phasenbedingungen

Diese Entwicklung führt zu der übergeordneten Frage:

Existieren in anderen mathematischen Fachgebieten
bereits etablierte Werkzeuge, die genau jene
strukturelle Schwierigkeit behandeln, an der unsere
bisherigen Beweisversuche scheitern?

Wir möchten vermeiden, dass wir innerhalb unserer
bisherigen Methoden immer feinere Verbesserungen
entwickeln, während ein anderer mathematischer
Fachbereich eine grundsätzlich geeignetere
Betrachtungsweise bereitstellt.

M01 soll deshalb eine systematische fachübergreifende
Bestandsaufnahme durchführen.

============================================================
2. VERBINDLICHE FORSCHUNGSGRUNDLAGE
============================================================

Lies vor Beginn insbesondere vollständig:

FORSCHUNGSBERATUNG_RUNDE_51.md

COLLATZ_RUNDE51_STRATEGIEVORSCHLAG.md

COLLATZ_RUNDE51_MATHEMATISCHE_ANLAGE.md

COLLATZ_RUNDE51_STREUUNG_VORPRUEFUNG.md

COLLATZ_RUNDE51_INTEGRALRECHNUNG_VORPRUEFUNG.md

COLLATZ_RUNDE51_EIGENE_FORSCHUNGSIDEEN.md

Berücksichtige zusätzlich:

- Gesamtaudit Runde 44
- Forschungsarbeiten der Runden 45 bis 50
- Gesamtsynthese der Jubiläumsrunde 50
- Historische Bedingungskataloge
- Mathematische Abhängigkeitsgraphen
- Sämtliche relevanten Lean-Module
- Bisherige Gegenmodelle
- Bekannte Methodengrenzen
- Historische widerlegte Hypothesen
- Bisherige internationale Literaturvergleiche

Erstelle vor Beginn der eigentlichen Untersuchung
eine Übersicht bereits verwendeter mathematischer
Methoden.

Kennzeichne später ausdrücklich, welche Verfahren
tatsächlich neu für unser Projekt sind.

Sichere diesen Forschungsauftrag vor Beginn der
Forschungsarbeiten im Repository.

============================================================
3. ÜBERGEORDNETE MATHEMATISCHE FORSCHUNGSZIELE
============================================================

Priorität 1:

Allgemeiner Ausschluss zusätzlicher positiver
Collatz-Zyklen.

Priorität 2:

Ausschluss unbeschränkter positiver Collatz-Bahnen.

Priorität 3:

Vollständiger deterministischer Abstiegsnachweis
und damit eine mögliche Lösung der Collatz-Vermutung.

Priorität 4:

Entwicklung eigenständiger mathematischer Teilresultate,
neuer Ausschlussverfahren und nachweisbarer Grenzen
bisheriger Beweismethoden.

Für sämtliche Forschungsrichtungen gilt:

Sollte sich eine Erkenntnis ergeben, die für ein
höher priorisiertes Forschungsziel relevant ist,
ist unmittelbar eine entsprechende Rückkopplung
durchzuführen.

============================================================
4. BESONDERE NEUE AUSGANGSLAGE
DAS GEGENMODELL MIT 17 ZUSTÄNDEN
============================================================

Rekonstruiere unabhängig das Gegenmodell aus der
Forschungsberatung zur Runde 51.

Gegeben ist:

X = {
47,55,71,73,83,107,125,169,343,
499,535,665,667,889,1133,1241,1265
}.

Verwende die tatsächliche ungerade Collatz-Abbildung:

U(x) = (3x+1)/2^v₂(3x+1).

Definiere Y als die Multimenge sämtlicher Nachfolger.

Das bisherige Ergebnis lautet:

- 17 verschiedene positive ungerade Quellen
- 17 verschiedene positive ungerade Nachfolger
- Minimum 47 auf beiden Seiten
- Halbierungssumme A = 27
- Dreierfreiheit
- Positive Streuung
- Exakte logarithmische Kompensation
- Keine vollständige Geschlossenheit

Insbesondere gilt:

Produkt aller x aus X

=

Produkt aller y aus Y.

ChatGPT hat folgende zusätzliche Ergebnisse
unabhängig berechnet:

X ohne Y:

73,169,343,535,665,889,1133,1241,1265.

Y ohne X:

127,161,425,515,749,803,931,949,1001.

Differenz der Zustandssummen:

Summe X - Summe Y = 652.

Absolute Fläche zwischen den kumulativen
Zustandsverteilungen:

1092.

Überprüfe sämtliche Ergebnisse unabhängig mit
exakter Ganzzahlarithmetik.

Verwende dieses Gegenmodell anschließend als
verbindliches gemeinsames Testobjekt für möglichst
viele mathematische Methoden.

Eine Methode, die dieses Gegenmodell ausschließt,
ist damit noch kein allgemeiner Zyklusbeweis.

Sie kann jedoch eine zusätzliche Unterscheidungskraft
gegenüber der reinen logarithmischen Bilanz besitzen.

============================================================
5. PRIORITÄT A
OPTIMALTRANSPORT UND WASSERSTEIN-DISTANZ
============================================================

Dieser Vorschlag entstand während der gemeinsamen
Auswertung der Forschungsberatung zur Runde 51.

Definiere:

C_X(t) = Anzahl aller x aus X mit x ≤ t.

C_Y(t) = Anzahl aller y aus Y mit y ≤ t.

Berücksichtige bei Y sämtliche Vielfachheiten.

Definiere:

D_X(t) = C_X(t)-C_Y(t).

Die bisherige Beratung liefert die gewichtete
Integralbeziehung:

Integral von 1 bis unendlich:

D_X(t)/t dt.

Die positiven und negativen Beiträge können sich
gegenseitig vollständig kompensieren.

Untersuche deshalb zusätzlich:

W(X) = Integral von 1 bis unendlich:

|D_X(t)| dt.

Bei gleich gewichteten endlichen Multimengen
entspricht diese Größe der unnormierten
eindimensionalen Wasserstein-1-Distanz.

Überprüfe unabhängig:

W(X) = Summe |x_(i)-y_(i)|,

wobei beide Zustandslisten aufsteigend sortiert sind.

Für das 17er-Gegenmodell soll gelten:

W(X) = 1092.

Für jede vollständig geschlossene Zustandsmultimenge
gilt:

W(X) = 0.

Das allgemeine Forschungsziel lautet:

Für jede nichtleere endliche Menge positiver ungerader
Zahlen größer eins gilt:

W(X) > 0.

Beachte ausdrücklich:

Diese Aussage ist zum allgemeinen Ausschluss
zusätzlicher positiver Zyklen äquivalent.

Die Definition selbst ist kein Beweis.

Gesucht werden unabhängige mathematische Untergrenzen.

Untersuche insbesondere:

A1. Wasserstein-1-Distanz.

A2. Wasserstein-2-Distanz und höhere Transportkosten.

A3. Gewichtete Wasserstein-Distanzen.

A4. Kantorovich-Rubinstein-Dualität.

A5. Diskrete Transportpläne.

A6. Transportkosten unter Restklassenbedingungen.

A7. Höhenabhängige Transportkosten.

A8. Transport über wiederkehrende Operationsmuster.

A9. Erzwungene Mindesttransportkosten für
    hypothetische Zusatzzyklen.

A10. Gemeinsame Behandlung tatsächlicher Collatz-Kanten
     und optimaler Transportzuordnungen.

A11. Möglichkeiten dualer Ausschlusszertifikate.

A12. Verbindung mit den bisherigen Hall-Verfahren
     und Belegungsdefiziten.

A13. Verbindung zur ursprünglichen positiven
     Rückkehrabweichung der Projektleitung.

Untersuche besonders die duale Darstellung:

W(X) = Supremum über alle 1-Lipschitz-Funktionen φ

der absoluten Differenz

|Summe φ(x)-Summe φ(U(x))|.

Kann eine konstruktiv definierte Funktion oder eine
adaptive Funktionenfamilie für sämtliche zulässigen
Kandidaten eine strikt positive Differenz erzwingen?

Prüfe die Grenzen solcher Ansätze anhand vorhandener
Methodengegenbeispiele.

============================================================
6. PRIORITÄT B
INTEGRALRECHNUNG UND GLEICHGERICHTETE ABWEICHUNGEN
============================================================

Untersuche sämtliche relevanten Formen der
Integralrechnung und diskreten Summation.

Insbesondere:

- Riemann-Integration
- Darboux-Summen
- Lebesgue-Integration
- Riemann-Stieltjes-Integration
- Partielle Summation
- Euler-Maclaurin-Formel
- Schichtdarstellungen von Integralen
- Trapezregel und Fehlerabschätzungen
- Integraltransformationen
- Variationsrechnung
- Integralungleichungen
- Diskrete Integraloperatoren

Untersuche die tatsächliche Plus-eins-Kurve:

f(x) = ln(1+1/(3x)).

Sowie die bereits bestätigte Identität:

Summe f(xᵢ)

= Integral von N bis unendlich:

C_X(t)/(t(3t+1)) dt.

Untersuche insbesondere:

- Welche Treppenfunktionen sind tatsächlich möglich?
- Welche Bereiche müssen zwingend unbelegt bleiben?
- Welche Mindestflächenverluste entstehen?
- Wann können sich lokale Verluste nicht kompensieren?
- Welche unabhängigen Ober- und Unterhüllen existieren?
- Welche Kombinationen mit Optimaltransport sind möglich?
- Können wir eine diskrete Extremalverteilung bestimmen?
- Welche zusätzlichen Bedingungen erzwingt die
  Ganzzahligkeit der Sprungpositionen?

Prüfe auch absolute und quadratische Abweichungen:

Integral |D_X(t)| dt.

Integral D_X(t)² dt.

Integral w(t)|D_X(t)| dt.

Integral w(t)D_X(t)² dt.

Gesucht werden gewichtete Darstellungen, für die
unabhängige positive Untergrenzen zugänglich sind.

============================================================
7. PRIORITÄT C
ALGEBRAISCHE POLYNOME UND SYMMETRISCHE FUNKTIONEN
============================================================

Untersuche folgenden zusätzlichen Vorschlag von ChatGPT.

Definiere:

P_X(z) = Produkt aller (z-x).

P_Y(z) = Produkt aller (z-y).

Für eine geschlossene Zustandsmenge gilt notwendig:

P_X(z) = P_Y(z).

Daraus folgt die Übereinstimmung sämtlicher
elementarsymmetrischer Polynome.

Das 17er-Gegenmodell erfüllt die Übereinstimmung
der Produkte, verletzt aber bereits die Gleichheit
der Zustandssummen.

Untersuche deshalb:

- Vieta-Formeln
- Newton-Identitäten
- Elementarsymmetrische Polynome
- Potenzsummen
- Momentenprobleme
- Erzeugende Funktionen
- Resultanten
- Diskriminanten
- Polynomidentitäten
- Ganzzahlige Polynomkoeffizienten
- Diskrete charakteristische Funktionen
- Algebraische Invarianten

Definiere zusätzlich:

D(z) = P_X(z)-P_Y(z).

Untersuche, ob sich für X mit Minimum N > 1
mindestens ein unvermeidbar von null verschiedener
Koeffizient unabhängig nachweisen lässt.

Untersuche die Transformation:

2^aᵢ yᵢ = 3xᵢ+1.

Kann daraus eine Unvereinbarkeit bestimmter
symmetrischer Funktionen folgen?

Welche Kombination weniger Momente liefert bereits
einen tatsächlichen zusätzlichen Ausschluss?

Existieren Gegenmodelle, die gleichzeitig mehrere
Momente, Produkte und Restklassenbedingungen erfüllen?

Versuche solche Gegenmodelle gezielt zu konstruieren.

============================================================
8. PRIORITÄT D
GRAPHENTHEORIE UND SCHWELLENERHALTUNG
============================================================

Untersuche die von Projektleitung und ChatGPT
entwickelte geometrische Betrachtung horizontaler
Schnittlinien durch hypothetische Collatz-Zyklen.

Definiere:

A(t) = Anzahl aller x aus X mit

x ≤ t < U(x).

B(t) = Anzahl aller x aus X mit

U(x) ≤ t < x.

Für eine geschlossene Zustandsmenge gilt:

A(t) = B(t)

für sämtliche Höhen t.

Prüfe die exakte Beziehung zu D_X(t).

Berücksichtige insbesondere die bereits bekannte
oder unmittelbar ableitbare Bedingung:

Für

N ≤ x < (4N-1)/3

muss innerhalb eines hypothetischen Zyklus mit
Minimum N die Halbierungstiefe exakt eins betragen.

Andernfalls würde U(x) < N gelten.

Untersuche, ob mehrere gleichzeitig betrachtete
Höhenschwellen einen unvermeidbaren Konflikt zwischen
Aufwärts- und Abwärtsbewegungen erzeugen.

Berücksichtige:

- Gerichtete Graphen
- Flusserhaltung
- Max-Flow-Min-Cut
- Zirkulationsprobleme
- Ganzzahlige Flüsse
- Hall-Bedingungen
- Matchings
- Schnitte und Schnittkapazitäten
- Stark zusammenhängende Komponenten
- Expandergraphen
- Spektrale Graphentheorie
- De-Bruijn-Graphen
- Graphüberlagerungen und Quotientengraphen

Untersuche insbesondere, ob eine einzige Höhe oder
eine endliche adaptive Menge von Höhen existieren
kann, an denen ein notwendiges Ungleichgewicht
nachweisbar ist.

============================================================
9. PRIORITÄT E
DETERMINISTISCHE MUSTER UND SCHEINBARER ZUFALL
============================================================

Die Projektleitung weist darauf hin, dass Collatz-Folgen
vollständig deterministisch sind, obwohl ihre
Operationsmuster optisch häufig zufällig wirken.

Untersuche deshalb ausdrücklich die mathematischen
Verwandtschaften zwischen der Collatz-Dynamik und:

- Deterministischem Chaos
- Symbolischer Dynamik
- Pseudozufälligen Folgen
- Binären Schieberegistern
- Automaten und formalen Sprachen
- Zellulären Automaten
- Substitutionssystemen
- Sturmianischen Wörtern
- Christoffel-Wörtern
- Mechanischen Wörtern
- Ausgeglichenen Binärwörtern
- De-Bruijn-Folgen
- Rekursiven Folgen
- Selbstähnlichen Operationsmustern
- Wiederkehrzeiten und Wortkomplexität

Untersuche die Möglichkeiten einer vollständigen
Klassifizierung von Operationsmustern.

Welche Muster sind lokal zulässig?

Welche sind global realisierbar?

Welche sind ausschließlich rational oder zweieradisch
realisierbar?

Welche können von einem einzigen positiven natürlichen
Ausgangswert dauerhaft erzeugt werden?

Untersuche insbesondere, welche strukturellen
Eigenschaften bei dauerhaft wachstumsfähigen oder
periodischen Operationsmustern auftreten müssen.

Berücksichtige die bereits bekannten Grenzen aus
den Forschungsrunden 45 bis 50.

============================================================
10. VERBINDLICHER FACHÜBERGREIFENDER METHODENSCAN
============================================================

Untersuche mindestens die folgenden 40 mathematischen
Fachgebiete und Methodenfamilien.

01. Differentialrechnung
02. Integralrechnung
03. Diskrete Analysis und Differenzenrechnung
04. Dynamische Systeme
05. Ergodentheorie
06. Informationstheorie
07. Graphentheorie
08. Fourier-Analyse
09. Wavelet-Analyse
10. Fraktale Geometrie
11. Chaostheorie
12. Wahrscheinlichkeitstheorie
13. Markow-Ketten
14. Martingale und Supermartingale
15. Mathematische Optimierung
16. Optimaltransport
17. Maßtheorie
18. Spektraltheorie
19. Kombinatorik
20. Automatentheorie
21. Symbolische Dynamik
22. p-adische Analysis
23. Diophantische Approximation
24. Konvexitätslehre
25. Variationsrechnung
26. Kontroll- und Regelungstheorie
27. Thermodynamischer Formalismus
28. Ramsey-Theorie
29. Erzeugende Funktionen
30. Komplexe Dynamik
31. Symmetrische Polynome und Momententheorie
32. Funktionalanalysis
33. Operatorentheorie und Transferoperatoren
34. Additive Kombinatorik
35. Diskrete Geometrie und Geometrie der Zahlen
36. Majorisierung und Schur-Konvexität
37. Extremaltheorie
38. Rekurrenztheorie und Rückkehrsätze
39. Mathematische Logik und Beweistheorie
40. Ganzzahlige lineare und nichtlineare Optimierung

Diese Liste ist ausdrücklich offen.

Ergänze eigenständig weitere mathematische
Fachgebiete, wenn du relevantes Potenzial erkennst.

Du sollst auch solche Methoden untersuchen, deren
Verwandtschaft mit Collatz zunächst nicht offensichtlich
erscheint.

Eine rein optische Ähnlichkeit mathematischer Kurven
oder geometrischer Figuren ist ein möglicher Anlass
für eine Untersuchung.

Sie stellt für sich allein keine mathematische
Verwandtschaft oder Beweisführung dar.

============================================================
11. BESONDERE UNTERSUCHUNG VON KURVEN UND VERTEILUNGEN
============================================================

Die Projektleitung möchte wiederkehrende mathematische
Formen ausdrücklich in die Untersuchung einbeziehen.

Untersuche funktionale und strukturelle Verbindungen zu:

- Exponentialfunktionen
- Logarithmusfunktionen
- Hyperbeln
- Potenzfunktionen
- Wurzelfunktionen
- Logistischen Wachstumskurven
- Sigmoidfunktionen
- Geometrischen Reihen
- Harmonischen Reihen
- Fibonacci-Folgen
- Rekursiven Differenzengleichungen
- Sägezahnsignalen
- Periodischen und quasiperiodischen Funktionen
- Sinus- und Kosinusfunktionen
- Gedämpften Schwingungen
- Spiralen
- Selbstähnlichen Verzweigungen
- Fraktalen Strukturen
- Geometrischen Wahrscheinlichkeitsverteilungen
- Abweichungen von Gleichverteilungen

Prüfe insbesondere:

Welche Darstellungen sind durch exakte
Variablentransformationen miteinander verbunden?

Welche Kurven beschreiben tatsächlich dieselbe
mathematische Struktur?

Welche Ähnlichkeiten entstehen ausschließlich durch
die gewählte Darstellung oder Achsenskalierung?

Welche Verbindungen liefern eigenständige
mathematische Einschränkungen?

Welche Rolle spielen Skalierungsverhalten,
Krümmung, Symmetrie, Symmetriebruch und
Selbstähnlichkeit?

Erstelle aussagekräftige Vergleichsgrafiken,
wenn diese einen mathematischen Zusammenhang
verdeutlichen.

============================================================
12. INFORMATIONSTHEORIE UND ENDLICHE AUSGANGSWERTE
============================================================

Untersuche vertieft die Frage:

Kann ein endlicher positiver natürlicher Ausgangswert
eine unendlich lange, dauerhaft ausreichend
wachstumsfähige Operationsfolge erzeugen?

Analysiere:

- Informationsgehalt binärer Ausgangswerte
- Algorithmische Komplexität
- Entropie von Operationswörtern
- Komprimierbarkeit
- Wiederholungsstrukturen
- Rekursive Erzeugbarkeit
- Benötigte und neu entstehende Binärinformationen
- Verschachtelte natürliche Restklassenvertreter
- Stabilisierung von Präfixrepräsentanten
- Grenzen endlicher Zustandsbeschreibungen

Beachte ausdrücklich:

Ein endlicher Ausgangswert oder eine endliche
Vorschrift kann grundsätzlich eine unendliche
deterministische Folge erzeugen.

Gesucht wird eine Collatz-spezifische Unvereinbarkeit.

Untersuche außerdem, welche Resultate aus der
Automatentheorie, Informationstheorie und symbolischen
Dynamik hierfür kombiniert werden könnten.

============================================================
13. FOURIER-ANALYSE UND SPEKTRALE METHODEN
============================================================

Untersuche vertieft die von der Projektleitung
beobachteten wellenartigen und wiederkehrenden
geometrischen Strukturen.

Analysiere geeignete Signale:

- Paritätsfolgen
- Halbierungstiefen
- Logarithmische Zustandshöhen
- Relative Plus-eins-Korrekturen
- Höhenabweichungen
- Niedrigbandbesuche
- 12er-, 17er- und 29er-Abstände
- 665er-Phasenstruktur
- Quellen- und Nachfolgerverteilungen

Prüfe die charakteristischen Funktionen:

Φ_X(θ) = Summe exp(iθx).

Φ_Y(θ) = Summe exp(iθU(x)).

Ein geschlossener Zyklus erfordert:

Φ_X(θ) = Φ_Y(θ)

für alle reellen θ.

Untersuche, ob einzelne unabhängig ausgewählte
Frequenzen oder Frequenzfamilien eine unvermeidbare
Abweichung liefern.

Prüfe insbesondere die Verbindung zwischen:

- Fourier-Koeffizienten
- Restklassenverteilungen
- Binären und ternären Masken
- Ganzzahligen Zustandsmomenten
- Wasserstein-Distanzen
- Spektralen Energien

Verhindere, dass eine vollständige Fourier-Rekonstruktion
der Zustandsmenge als eigenständiger Zyklusausschluss
missverstanden wird.

============================================================
14. INTERNATIONALE LITERATURRECHERCHE
============================================================

Führe eine tatsächliche internationale wissenschaftliche
Literaturrecherche durch.

Berücksichtige insbesondere:

- arXiv
- Google Scholar, soweit zugänglich
- zbMATH Open
- MathSciNet, soweit zugänglich
- Wissenschaftliche Fachzeitschriften
- Universitäre Veröffentlichungen
- Forschungsrepositorys
- GitHub-Formalisationen
- Lean und Mathlib
- Rocq
- Isabelle/HOL

Berücksichtige unter anderem die Arbeiten von:

- Jeffrey C. Lagarias
- Terence Tao
- Günther Wirsching
- Richard Terras
- Crandall
- John Simons
- Benne de Weger
- Thijs Laarhoven
- Kenneth M. Monks
- Lorenz Halbeisen
- Norbert Hungerbühler

Diese Autorenliste ist ausdrücklich nicht abschließend.

Prüfe insbesondere bereits bekannte wissenschaftliche
Verbindungen zwischen Collatz und den untersuchten
Fachgebieten.

Suche zusätzlich nach wissenschaftlichen Arbeiten
außerhalb der unmittelbaren Collatz-Forschung,
deren Methoden auf unser Problem übertragbar sein könnten.

Für jede wesentliche Quelle dokumentiere:

- Vollständigen Titel
- Autoren
- Veröffentlichungsjahr
- DOI oder dauerhaften Link
- Veröffentlichungsstatus
- Tatsächlich verwendetes Theorem
- Voraussetzungen
- Übertragbarkeit
- Grenzen der Übertragung
- Bedeutung für unsere bisherigen Ergebnisse

Unterscheide begutachtete Publikationen,
Preprints, technische Berichte, formale Beweise
und ungeprüfte Behauptungen.

Keine erfundenen Quellen.

Keine Neuheitsbehauptungen ohne belastbare Recherche.

Dokumentiere technische Zugriffsbeschränkungen.

============================================================
15. EINHEITLICHE BEWERTUNG JEDES FACHGEBIETES
============================================================

Beantworte für jedes untersuchte Fachgebiet mindestens
folgende Fragen:

1. Welches mathematische Grundprinzip liegt vor?

2. Welche strukturelle Verwandtschaft besitzt es
   zur Collatz-Dynamik?

3. Welche konkreten Formeln, Sätze und Methoden
   könnten übertragen werden?

4. Welche Voraussetzungen müssten dafür erfüllt sein?

5. Welche Voraussetzungen sind bereits erfüllt?

6. Welche unserer bisherigen Ergebnisse lassen sich
   unmittelbar anschließen?

7. Welche internationalen Vorarbeiten existieren?

8. Ist die Methode bereits in unserem Projekt enthalten?

9. Handelt es sich um eine neue Darstellung oder um
   tatsächlich zusätzliche mathematische Information?

10. Welche bekannten Gegenmodelle überstehen die Methode?

11. Erkennt die Methode die fehlende Geschlossenheit
    des 17er-Gegenmodells?

12. Welche neuen Gegenmodelle wären zu erwarten?

13. Kann die Methode zusätzliche Zyklen ausschließen?

14. Kann die Methode unbeschränkte Bahnen ausschließen?

15. Welche Verbindung mit anderen Methoden ist sinnvoll?

16. Welches konkrete nächste Lemma ergibt sich?

17. Ist eine Lean-Formalisierung realistisch?

18. Welches Risiko eines Zirkelschlusses besteht?

19. Wie hoch ist der mathematische Erkenntnisgewinn?

20. Empfiehlst du eine vertiefte Forschungsrunde?

Bei offensichtlich ungeeigneten Methoden genügt eine
präzise fachliche Negativbewertung.

Keine künstliche Erzeugung umfangreicher Texte ohne
mathematischen Erkenntnisgewinn.

============================================================
16. METHODENKOMBINATIONEN UND SYNERGIEN
============================================================

Untersuche ausdrücklich die gemeinsame Anwendung
mehrerer mathematischer Fachgebiete.

Mindestens folgende Kombinationen sind zu prüfen:

K1. Integralrechnung + Optimaltransport
    + Erhaltungssätze.

K2. Wasserstein-Distanz + Restklassenbedingungen
    + diskrete Höhenverteilungen.

K3. Graphentheorie + Max-Flow-Min-Cut
    + ganzzahlige Belegung.

K4. Symmetrische Polynome + Momententheorie
    + arithmetische Bewertungen.

K5. Fourier-Analyse + Phasenstruktur
    + Restklassen.

K6. Konvexität + Streuung
    + exponentielle Kompensationsschranken.

K7. Symbolische Dynamik + De-Bruijn-Graphen
    + p-adische Analysis.

K8. Informationstheorie + Wiederholungsreserven
    + natürliche Realisierbarkeit.

K9. Automatentheorie + erzwungene Erweiterungen
    + Graphentheorie.

K10. Dynamische Systeme + Potentialfunktionen
     + deterministische Wachstumsgrenzen.

K11. Integralrechnung + diskrete Differenzenrechnung
     + Euler-Maclaurin-Formel.

K12. Optimaltransport + gerichtete Mindeststreuung
     + gemeinsame Rückkehrtiefen.

K13. Spektraltheorie + Transferoperatoren
     + invariante Zustandsverteilungen.

K14. Majorisierung + ganzzahlige Extremalverteilungen
     + logarithmische Plus-eins-Korrektur.

K15. Exakte Vorwärtspräfixe + adaptive Rückwärtswege
     + Transportdefizite.

Entwickle zusätzlich eigene Kombinationen.

Erstelle eine Synergiematrix.

Kennzeichne für jede Kombination, ob die Methoden
unabhängige Informationen beitragen oder dieselbe
Bedingung in unterschiedlichen Koordinaten darstellen.

============================================================
17. THESEN- UND ANTITHESENPRÜFUNG
============================================================

Untersuche jede besonders vielversprechende Methode
unter zwei entgegengesetzten Zielsetzungen.

THESE:

Die Methode ermöglicht unter geeigneten
Voraussetzungen einen allgemeinen Widerspruch.

ANTITHESE:

Es existiert eine mathematische Konstruktion, welche
die untersuchten Bedingungen erfüllt und dennoch
einen Widerspruch verhindert.

Versuche aktiv beide Richtungen zu verfolgen.

Konstruiere insbesondere:

- Rationale geschlossene Gegenmodelle
- Ganzzahlige offene Gegenmodelle
- Modelle mit übereinstimmenden Momenten
- Modelle mit übereinstimmenden Produkten
- Modelle mit übereinstimmenden Restklassenverteilungen
- Modelle mit übereinstimmenden Frequenzbedingungen
- Modelle mit minimalen positiven Transportkosten
- Modelle mit beliebig langen konsistenten Präfixen

Trenne stets zwischen tatsächlichen Collatz-Bahnen
und gelockerten mathematischen Modellen.

Ein überzeugendes Gegenmodell kann eine ganze
Forschungsrichtung sinnvoll begrenzen.

============================================================
18. EIGENE MATHEMATISCHE ENTWICKLUNGEN VON CODEX
============================================================

Du erhältst ausdrücklich den Auftrag, eigene Ideen
einzubringen.

Beantworte unabhängig von sämtlichen Vorschlägen
der Projektleitung und ChatGPT:

1. Welche mathematischen Fachgebiete fehlen bisher
   vollständig in unserer Untersuchung?

2. Welche Verbindung hältst du für besonders
   überraschend und aussichtsreich?

3. Welches mathematische Problem aus einem anderen
   Fachgebiet besitzt die größte strukturelle
   Ähnlichkeit mit unserem Problem?

4. Gibt es bereits einen allgemeinen mathematischen
   Satz, dessen Voraussetzungen wir möglicherweise
   durch unsere bestehenden Ergebnisse erfüllen?

5. Welche mathematische Größe würdest du selbst
   als zentrale Ausschlussvariable definieren?

6. Ist eine gemeinsame Charakterisierung sämtlicher
   notwendiger Bedingungen durch ein einziges
   Funktional möglich?

7. Welche Methoden sollten wir endgültig verwerfen?

8. Welche Methoden sollten wir ausschließlich als
   Hilfswerkzeuge verwenden?

9. Welche Methoden könnten eine eigenständige
   wissenschaftliche Veröffentlichung rechtfertigen?

10. Wie würdest du die Collatz-Vermutung untersuchen,
    wenn du bei null beginnen und alle bisherigen
    Projektentscheidungen frei hinterfragen dürftest?

11. Welcher Ansatz erscheint dir am geeignetsten,
    um die ursprüngliche Staubkorn-Hypothese in eine
    echte universelle Ungleichung zu überführen?

12. Welche konkrete Forschungsrichtung würdest du
    selbst als Erstes vollständig durchführen?

Begründe sämtliche Empfehlungen mathematisch.

============================================================
19. KONKRETE VORUNTERSUCHUNGEN DER BESTEN METHODEN
============================================================

Wähle nach der ersten Bestandsaufnahme mindestens
fünf besonders aussichtsreiche Methoden oder
Methodenkombinationen aus.

Führe für diese vertiefte Voruntersuchungen durch.

Für jede dieser Methoden:

- Formuliere ein konkretes mathematisches Lemma.
- Definiere sämtliche Voraussetzungen.
- Entwickle einen Beweisweg.
- Suche aktiv nach Gegenbeispielen.
- Überprüfe geeignete kleine Kontrollfälle.
- Vergleiche mit bestehenden Projektmethoden.
- Untersuche den möglichen Ausschlussgewinn.
- Prüfe die Verallgemeinerbarkeit.
- Identifiziere die erste offene Beweisstelle.
- Bewerte mögliche Lean-Formalisationen.

Wenn ein vollständiger allgemeiner Beweis oder
ein eigenständiger Teilbeweis erreichbar erscheint,
darf dieser unmittelbar ausgearbeitet werden.

Bei einem möglichen Durchbruch:

- Rekonstruiere den Beweis unabhängig.
- Prüfe sämtliche Quantoren.
- Prüfe alle Randfälle.
- Suche nach versteckten Voraussetzungen.
- Versuche eine formale Verifikation.
- Überprüfe die verwendeten Axiome.
- Kennzeichne den tatsächlichen Verifikationsstatus.

============================================================
20. WISSENSCHAFTLICHE BEWERTUNGSMATRIX
============================================================

Erstelle eine einheitliche Bewertungsmatrix für
sämtliche untersuchten Methoden.

Bewerte getrennt:

- Mathematische Relevanz
- Tatsächliche Übertragbarkeit
- Zusätzliche Ausschlusskraft
- Unabhängigkeit von bisherigen Verfahren
- Potenzial für allgemeine Aussagen
- Potenzial gegen hypothetische Zyklen
- Potenzial gegen unbeschränkte Bahnen
- Widerstandsfähigkeit gegen Gegenmodelle
- Formalisierbarkeit
- Rechnerischer Aufwand
- Risiko eines Zirkelschlusses
- Wissenschaftliches Veröffentlichungspotenzial

Verwende nachvollziehbare Bewertungskriterien.

Erstelle keine unbegründeten Erfolgswahrscheinlichkeiten
für eine mögliche Lösung der Collatz-Vermutung.

Erstelle anschließend:

- Eine Rangliste der zehn aussichtsreichsten Methoden.
- Eine Rangliste der zehn aussichtsreichsten Kombinationen.
- Eine Liste der fünf interessantesten neuen Lemmata.
- Eine Negativliste ungeeigneter Verfahren.
- Eine Übersicht bereits ausgeschöpfter Verfahren.
- Eine konkrete Entscheidungsempfehlung für Runde 51.

============================================================
21. VERBINDLICHE DOKUMENTATION
============================================================

Erstelle mindestens folgende Dateien:

COLLATZ_M01_FORSCHUNGSAUFTRAG.md

COLLATZ_M01_ARBEITSSTATUS.md

COLLATZ_M01_BESTANDSAUFNAHME.md

COLLATZ_M01_METHODENKATALOG.md

COLLATZ_M01_OPTIMALTRANSPORT.md

COLLATZ_M01_WASSERSTEIN.md

COLLATZ_M01_INTEGRALRECHNUNG.md

COLLATZ_M01_POLYNOME_UND_MOMENTE.md

COLLATZ_M01_GRAPHENTHEORIE.md

COLLATZ_M01_DETERMINISTISCHE_MUSTER.md

COLLATZ_M01_INFORMATIONSTHEORIE.md

COLLATZ_M01_FOURIER_ANALYSE.md

COLLATZ_M01_KURVEN_UND_VERTEILUNGEN.md

COLLATZ_M01_DYNAMISCHE_SYSTEME.md

COLLATZ_M01_GEGENMODELL_17.md

COLLATZ_M01_INTERNATIONALE_LITERATUR.md

COLLATZ_M01_SYNERGIEMATRIX.md

COLLATZ_M01_METHODENGRENZEN.md

COLLATZ_M01_EIGENE_FORSCHUNGSIDEEN.md

COLLATZ_M01_VERTIEFTE_VORUNTERSUCHUNGEN.md

COLLATZ_M01_LEMMAKANDIDATEN.md

COLLATZ_M01_BEWERTUNGSMATRIX.md

COLLATZ_M01_RANGLISTE.md

COLLATZ_M01_EMPFEHLUNG_RUNDE51.md

COLLATZ_M01_ALLGEMEINVERSTAENDLICH.md

COLLATZ_M01_ABSCHLUSS.md

UEBERGABE_AN_CHATGPT_M01.md

Erstelle zusätzlich:

- Maschinenlesbaren Methodenkatalog als CSV.
- Maschinenlesbare Bewertungsmatrix.
- Literaturverzeichnis als BibTeX.
- Reproduzierbare mathematische Prüfroutinen.
- Tatsächlich verwendete Datensätze.
- Vergleichsgrafiken, soweit mathematisch hilfreich.
- Abhängigkeitsdiagramm der wichtigsten Methoden.
- Prüfprotokolle der eigenen Voruntersuchungen.

Erstelle ein vollständiges Archiv:

COLLATZ_M01_DOKUMENTATION.zip

Mit:

- Inhaltsverzeichnis
- Dateimanifest
- SHA-256-Prüfsummen
- Reproduktionsanleitung
- Vollständiger Integritätskontrolle

============================================================
22. LEAN UND FORMALE PRÜFUNG
============================================================

M01 ist vorrangig eine methodische Forschungsrunde.

Eine vollständige Formalisierung sämtlicher untersuchter
Fachgebiete ist nicht erforderlich.

Wenn jedoch neue mathematisch relevante Teilergebnisse
entstehen, formalisiere sie nach Möglichkeit in
eigenständigen neuen Lean-Modulen.

Verbindlich für neue formale Ergebnisse:

- Kein sorry.
- Kein admit.
- Keine unbegründeten zusätzlichen Axiome.
- Keine versteckte Annahme der Collatz-Vermutung.
- Transitive Axiomprüfung.
- Unabhängige Kernelprüfung mit Nanoda,
  soweit technisch verfügbar.
- Geeignete Negativkontrollen.
- Saubere Dokumentation der tatsächlichen Reichweite.

Standardaxiome dürfen verwendet werden, soweit nötig:

propext
Classical.choice
Quot.sound

Bestehende mathematische Ergebnisse dürfen nicht
beschädigt oder stillschweigend verändert werden.

============================================================
23. GIT, GITHUB UND ARBEITSSICHERUNG
============================================================

Verbindlich:

- Bestehenden Git-Status vor Beginn erfassen.
- Fremde Änderungen und Löschungen vollständig erhalten.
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
- Übereinstimmung der Hashes dokumentieren.
- Archivintegrität und Prüfsummen kontrollieren.

Bei einer technischen oder tokenbedingten Unterbrechung
muss der Arbeitsstatus eine eindeutige Fortsetzung
ermöglichen.

Führe eine fortlaufende Checkliste aller untersuchten
Fachgebiete und offenen Arbeitsschritte.

Markiere M01 erst nach tatsächlichem Abschluss
als abgeschlossen.

Keine externe wissenschaftliche Einreichung.

Keine Veröffentlichung außerhalb des bestehenden
GitHub-Repositories.

============================================================
24. ABSCHLIESSENDE FORSCHUNGSFRAGE DER PROJEKTLEITUNG
============================================================

Wir haben über 50 Forschungsrunden hinweg zahlreiche
mathematische Eigenschaften der Collatz-Dynamik
beschrieben, bewiesen, formalisiert und miteinander
verbunden.

Möglicherweise besteht die verbleibende Schwierigkeit
darin, dass wir eine mathematische Struktur untersuchen,
für deren Behandlung in einem anderen Fachgebiet
bereits leistungsfähigere Werkzeuge existieren.

Gesucht wird deshalb insbesondere eine mathematische
Größe, die folgende Eigenschaften besitzt:

1. Sie ist für den bekannten Zyklus 1 → 4 → 2 → 1
   exakt null.

2. Sie ist für sämtliche hypothetischen zusätzlichen
   positiven Zyklen mit Minimum N > 1 unabhängig
   nachweisbar strikt positiv.

3. Ihre positiven Beiträge können nicht durch
   gegenläufige Beiträge vollständig aufgehoben werden.

4. Sie berücksichtigt die tatsächliche deterministische
   Collatz-Dynamik.

5. Sie kann ohne vorausgesetzte Nichtexistenz weiterer
   Zyklen mathematisch untersucht werden.

6. Sie besitzt möglichst eine Verbindung zur
   Ganzzahligkeit, zur geometrischen Struktur,
   zur Zustandsverteilung oder zur ursprünglichen
   Asymmetrie des Plus-eins-Operators.

Die entscheidende Frage lautet:

Gibt es innerhalb der Mathematik bereits ein Prinzip,
einen Satz, eine Ungleichung, eine Invariante oder
eine Methodenkombination, mit der diese Eigenschaften
unabhängig erzwungen werden können?

Untersuche diese Frage mit größtmöglicher
wissenschaftlicher Offenheit.

Solltest du eine grundsätzlich andere Formulierung
für aussichtsreicher halten, entwickle sie eigenständig
und begründe deine Entscheidung.

Das Ziel ist eine belastbare mathematische Landkarte
für die kommenden Forschungsrunden und möglicherweise
die Identifikation des bislang fehlenden Werkzeugs.

M01 ist hiermit vollständig freigegeben.

Beginne jetzt.

Die eigentliche Forschungsrunde 51 bleibt bis zur
gemeinsamen Auswertung der Ergebnisse von M01
zurückgestellt.