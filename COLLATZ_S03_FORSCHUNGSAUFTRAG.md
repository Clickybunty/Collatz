# S03 – Wissenschaftlicher Sonderforschungsauftrag
# Arithmetische Synchronisation, Primfaktorbewertungen,
# erweiterte Staubkorn-Hypothese und universeller
# Ausschluss hypothetischer positiver Collatz-Zyklen

Projektleitung: Stevan Menicanin
Wissenschaftliche Konzeption: Projektleitung und ChatGPT
Durchführung: AG Codex
Status: AUSDRÜCKLICH FREIGEGEBEN
Arbeitsmodus: Autonom, wissenschaftlich, ergebnisoffen,
dynamisch und hypothesenkritisch

================================================================
0. FORSCHUNGSFREIGABE UND ÜBERGEORDNETES ZIEL
================================================================

Hiermit wird der wissenschaftliche Sonderforschungsauftrag S03
vollständig zur Durchführung freigegeben.

Die vorausgegangene Forschungsberatung S03 ist abgeschlossen.
Ihre Ergebnisse bilden zusammen mit den nachfolgenden zusätzlichen
mathematischen Überlegungen die Grundlage dieses Forschungsauftrags.

Du erhältst ausdrücklich die wissenschaftliche Freiheit,
eigenständig neue mathematische Zusammenhänge zu entwickeln,
bestehende Hypothesen zu verändern, zu verwerfen, zu erweitern
und alternative Beweiswege zu verfolgen.

Du sollst ohne routinemäßige Rückfragen selbstständig arbeiten.

Das ausdrückliche Hauptziel ist der Versuch eines vollständigen,
mathematisch allgemeingültigen und möglichst in Lean 4
formalisierten Ausschlusses sämtlicher zusätzlichen positiven
Collatz-Zyklen.

Die Untersuchung soll ausdrücklich über eine weitere endliche
Erweiterung numerischer Prüfbereiche hinausgehen.

Suche nach einem universellen mathematischen Satz.

Ein allgemeiner Zyklusausschluss wäre ein wesentlicher Teilbeweis
der Collatz-Vermutung.

Der zusätzliche Ausschluss unbeschränkter Bahnen bleibt davon
logisch getrennt.

Die vollständige Collatz-Vermutung darf ausschließlich dann als
bewiesen bezeichnet werden, wenn beide Beweisverpflichtungen
tatsächlich erfüllt sind.

Es besteht keinerlei Verpflichtung, die Hypothesen der
Projektleitung oder von ChatGPT zu bestätigen.

Eine korrekt nachgewiesene Widerlegung ist ein vollwertiges
wissenschaftliches Ergebnis.

================================================================
1. REPOSITORY, AUSGANGSBESTAND UND DATENSICHERHEIT
================================================================

Ausschließlich autorisiertes Forschungsrepository:

https://github.com/Clickybunty/Collatz

Git-Remote:

https://github.com/Clickybunty/Collatz.git

Branch:

main

Ausgangscommit der abgeschlossenen S03-Beratung:

0a0ef7b8f00192aabbbc65cb27c11bb35ca28fd5

Abschlusscommit S02:

fb2323e50497eccff7fea8e83f2b4da8e3841eca

Abschlusscommit S01:

1ebb7069ca066ae63be7b33e80593d058ab8425e

Prüfe vor Arbeitsbeginn:

- Aktuelles Arbeitsverzeichnis
- Git-Repository
- Fetch-Remote
- Push-Remote
- Aktuellen Branch
- Lokalen HEAD
- origin/main
- Direkt abgefragten entfernten GitHub-Stand
- Vorhandene Änderungen
- Unversionierte Dateien
- Bereits vorhandene Löschungen

Verwende für das Forschungsrepository die bestehende lokale
Git-Konfiguration.

Keine eigenmächtige Änderung der Remotes.

Keine privaten Zugangsdaten veröffentlichen.

Keine fremden Änderungen überschreiben.

Keine fremden Dateien in eigene Commits aufnehmen.

Keine bestehenden historischen Forschungsdaten löschen.

Kein Force-Push.
Kein destruktiver Reset.
Keine automatische Bereinigung des Arbeitsverzeichnisses.

Externe wissenschaftliche Repositories dürfen ausschließlich
lesend zur wissenschaftlichen Prüfung verwendet werden.

Sichere diesen vollständigen Forschungsauftrag vor Beginn
der eigentlichen Forschungsarbeiten im Repository.

Commit und Push der eigenen Arbeitsergebnisse sind verpflichtend.

Nimm geeignete Zwischencommits und Zwischenpushes vor,
insbesondere bei längeren Berechnungen und abgeschlossenen
mathematischen Teilbeweisen.

Dokumentiere einen fortsetzbaren Forschungsstand, damit eine
technische Unterbrechung oder ein Kontextverlust keinen Verlust
des bisherigen Arbeitsfortschritts verursacht.

V01-B bleibt ausdrücklich bei T0051.

V01-C, V01-D, M03 und die reguläre Forschungsrunde 52 bleiben
zurückgestellt.

S03 ist ein eigenständiger Sonderforschungsauftrag.

================================================================
2. VERBINDLICHE WISSENSCHAFTLICHE AUSGANGSUNTERLAGEN
================================================================

Lies insbesondere vollständig:

- FORSCHUNGSBERATUNG_S03.md
- COLLATZ_S03_STRATEGIEVORSCHLAG.md
- COLLATZ_S03_MATHEMATISCHE_ANLAGE.md
- COLLATZ_S03_EIGENE_FORSCHUNGSIDEEN.md
- COLLATZ_S03_ERHALTUNGSIDENTITAET_VORPRUEFUNG.md
- COLLATZ_S03_SYNCHRONISATION_VORPRUEFUNG.md
- COLLATZ_S03_GEGENMODELL_306_VORPRUEFUNG.md
- COLLATZ_S03_PAARSUMMEN_VORPRUEFUNG.md
- COLLATZ_S03_ORDNUNG_UND_UNORDNUNG.md
- COLLATZ_S03_LEMMAPLAN.md
- COLLATZ_S03_LITERATUR_VORPRUEFUNG.md
- UEBERGABE_AN_CHATGPT_BERATUNG_S03.md

Berücksichtige außerdem die vollständigen relevanten Ergebnisse
von S01 und S02 einschließlich aller Gegenmodelle, Prüfroutinen,
Datensätze, bisherigen Lean-Module und offenen Beweisverpflichtungen.

Ziehe insbesondere die früheren Forschungsrunden 28 sowie
41 bis 51, M01, M02, V01 und V01-B heran, soweit sie für die
aktuellen Beweiswege zusätzliche mathematische Information liefern.

Beachte sämtliche dokumentierten Fehlerkorrekturen,
zurückgenommenen Behauptungen und methodischen Einschränkungen.

Bereits widerlegte Hypothesen dürfen ausschließlich in einer
präzise veränderten Form erneut untersucht werden.

================================================================
3. ZENTRALE MATHEMATISCHE DEFINITIONEN
================================================================

Verwende die ungerade beschleunigte Collatz-Abbildung

U(x) = (3x+1)/2^v₂(3x+1).

Betrachte ein nichtleeres Operationswort

w = (a₀,a₁,...,aₖ₋₁)

mit positiven ganzzahligen Exponenten.

Definiere

A = Σ aᵢ

S₀ = 0

Sⱼ = Σ_{i<j} aᵢ

D = 2^A - 3^k

B = Σ_{i=0}^{k-1} 3^(k-1-i) · 2^Sᵢ.

Für die zyklischen Verschiebungen des Operationswortes
bezeichne Bᵢ die jeweiligen zyklischen Zähler.

Es gilt

2^aᵢ Bᵢ₊₁ = 3Bᵢ + D.

Alle zyklischen Indizes sind korrekt modulo k zu behandeln.

D ist zunächst als ganze Zahl zu definieren, damit negative
Differenzen nicht durch abgeschnittene natürliche Subtraktion
verfälscht werden.

Aus S01 ist die arithmetische Zyklusäquivalenz zu berücksichtigen.

Ein zusätzlicher positiver Collatz-Zyklus existiert genau dann,
wenn ein zulässiges nichtleeres Operationswort existiert mit

D > 0,
B > D,
D | B.

Das zentrale allgemeine Beweisziel lautet daher:

∀ w:

D > 0 ∧ B > D
⇒ B mod D ≥ 1.

Äquivalent:

D > 0 ∧ B > D
⇒ D ∤ B.

Verwende außerdem

g = gcd(B,D)

q = D/g.

Untersuche die bereits nachgewiesene Invarianz unter zyklischen
Verschiebungen und Wortwiederholungen.

Das Ziel kann auch formuliert werden als

q > 1

und wegen der Teilerfremdheit zu sechs als

q ≥ 5.

Prüfe sämtliche Äquivalenzen nochmals unabhängig auf ihre
exakten Voraussetzungen.

Trenne konsequent:

- Beliebige Operationswörter
- Primitive Operationswörter
- Wiederholte Operationswörter
- Rationale geschlossene Vergleichsmodelle
- Ganzzahlige geschlossene Bahnen
- Hypothetische positive Zusatzzyklen
- Den bekannten trivialen Zyklus
- Nichtperiodische Bahnen
- Einzugsgebiete periodischer Bahnen

D ist ein arithmetischer Differenzparameter und kein
Collatz-Zykluszustand.

================================================================
4. FORSCHUNGSBLOCK A – ERWEITERTE STAUBKORN-SCHRANKE
================================================================

Nach Abschluss der S03-Beratung wurde durch ChatGPT eine
elementare zusätzliche Ausschlussregel hergeleitet.

Diese ist zunächst unabhängig zu rekonstruieren, kritisch zu
prüfen und gegebenenfalls zu korrigieren.

Sei

L = Σ λᵢ Bᵢ

eine ganzzahlige Linearkombination zyklischer Zähler.

Die Koeffizienten λᵢ seien ganze Zahlen.

Für L ≠ 0 definiere

e = v₂(|L|)

p = v₃(|L|)

H = |L| / (2^e · 3^p).

Damit gilt

gcd(H,6) = 1.

Unter der Annahme eines ganzzahligen Zyklus gilt wegen der
gemeinsamen Teilbarkeit sämtlicher zyklischer Zähler

D | L.

Wegen

gcd(D,6) = 1

folgt

D | H.

Daher existiert eine positive ganze Zahl m mit

H = mD.

Wegen der Teilerfremdheit folgt ebenfalls

gcd(m,6) = 1.

Die möglichen Multiplikatoren sind damit auf

1,5,7,11,13,17,19,23,25,29,31,35,...

beschränkt.

Prüfe und formalisiere insbesondere:

LEMMA A1:

D > 0
∧ L ≠ 0
∧ 0 < H < 5D
∧ H ≠ D

⇒ D ∤ B.

LEMMA A2:

D < H < 5D

⇒ D ∤ B.

LEMMA A3:

5D < H < 7D

⇒ D ∤ B.

LEMMA A4:

7D < H < 11D

⇒ D ∤ B.

Entwickle daraus einen allgemeinen Satz über sämtliche
verbotenen Intervalle zwischen aufeinanderfolgenden positiven,
zu sechs teilerfremden Multiplikatoren.

Untersuche allgemeine Bedingungen der Form

αD < H < βD,

wobei das offene Intervall (α,β) keine positive zu sechs
teilerfremde ganze Zahl enthält.

Behandle sämtliche Randfälle ausdrücklich.

Insbesondere:

H = 0
H = D
H = 5D
H = 7D
H = 11D
D = 1
L = 0

dürfen nicht unzulässig ausgeschlossen werden.

Prüfe außerdem folgende mögliche Verschärfung.

Falls zusätzliche Primfaktoren nachweislich aus H und damit
aus m ausgeschlossen werden können, erweitern sich möglicherweise
die verbotenen Intervalle.

Entwickle hierfür eine allgemeine mathematische Formulierung.

WICHTIG:

Eine direkte vollständige Berechnung von H mod D ist bereits
eine Teilbarkeitsprüfung.

Der wissenschaftliche Zusatznutzen der neuen Schranken muss
deshalb ausdrücklich untersucht werden.

Gesucht werden insbesondere unabhängig aus der Operationsstruktur
hergeleitete obere und untere Grenzen für H, mit denen eine
Teilbarkeit ausgeschlossen werden kann, ohne die ursprüngliche
Nullrestfrage einfach vorauszusetzen oder vollständig auszurechnen.

Unterscheide zwischen:

- Logisch stärkerem Ausschlusskriterium
- Rechnerisch günstigerem Zertifikat
- Äquivalenter Umformulierung
- Tatsächlich zusätzlicher mathematischer Information
- Zirkulärer Wiederholung der ursprünglichen Beweisfrage

================================================================
5. FORSCHUNGSBLOCK B – NEUBEWERTUNG DER GEGENMODELLE
================================================================

Untersuche sämtliche relevanten bisherigen Gegenmodelle erneut
unter Anwendung der erweiterten Staubkorn-Schranke.

Insbesondere:

---------------------------------------------------------------
B1. Fünfer-Gegenmodell
---------------------------------------------------------------

w = (1,1,1,1,4)

k = 5
A = 8
D = 13

Bᵢ = 211,323,491,743,1121.

Der kleinste bisher bereinigte Viererwert beträgt

H = 35.

Das ursprüngliche Viererkriterium versagt wegen

35 > 13.

Die erweiterte Schranke liefert jedoch

13 < 35 < 65.

Prüfe diesen Ausschluss vollständig und formalisiere ihn in Lean.

Untersuche alle 15 Vierervergleiche.

Bestimme, welche Vergleiche unter den verschiedenen ursprünglichen
und erweiterten Ausschlussregeln erfolgreich sind.

---------------------------------------------------------------
B2. Kombiniertes 306er-Gegenmodell
---------------------------------------------------------------

k = 306
A = 485.

Verwende die ursprünglichen, unveränderten Eingangsdaten aus S02.

Der kleinste bereinigte Dreierwert beträgt nach den bisherigen
Prüfungen ungefähr

1,5088382531111366 D.

Prüfe exakt mit Ganzzahlarithmetik:

D < H < 5D.

Falls bestätigt, formalisiere den konkreten Dreierzeugen
einschließlich seines tatsächlichen Operationswortes.

Berechne anschließend erneut:

- Sämtliche Paardifferenzen
- Sämtliche 14.186.160 Dreiervergleiche
- Die relevanten Vierervergleiche
- Sämtliche bereits dokumentierten 44 Viererzeugen
- Die zwölf unterschiedlichen bereinigten Kerne
- Die bekannten Synchronisationsgruppen

Untersuche zusätzlich das Modell valley306.

Bestimme für jedes Verfahren:

- Anzahl erfolgreicher Zeugen
- Anzahl verschiedener Kerne
- Anzahl echter zusätzlicher Ausschlüsse
- Verbleibende Kandidaten
- Kleinster und größter erfolgreicher Kern
- Erforderliche Bewertungsinformationen
- Abhängigkeit von vollständigen Zählerberechnungen

Die vollständige Neuerfassung sämtlicher Vierervergleiche ist
durch ein mathematisch korrektes effizientes Verfahren zulässig.

Dokumentiere dessen Vollständigkeitsbegründung.

---------------------------------------------------------------
B3. Vollständige Vergleichsklasse k=17, A=27
---------------------------------------------------------------

Verwende die bekannten Kontrollzahlen:

5.311.735 lineare Operationswörter
312.455 primitive Rotationsklassen.

Erstelle eine vollständige Vergleichsmatrix für:

- Ursprünglichen Paartest
- Erweiterten Paartest
- Ursprünglichen Dreiertest
- Erweiterten Dreiertest
- Ursprünglichen Vierertest
- Erweiterten Vierertest
- Gemeinsame ursprüngliche Kriterien
- Gemeinsame erweiterte Kriterien

Untersuche insbesondere, ob die bisher verbleibenden
428 Rotationsklassen bereits durch die erweiterte Paarprüfung
weiter reduziert oder vollständig ausgeschlossen werden können.

---------------------------------------------------------------
B4. Neue Gegenmodellsuche
---------------------------------------------------------------

Suche gezielt nach Gegenmodellen gegen die präzise formulierten
erweiterten Hypothesen.

Eine Hypothese ist erst nach vollständiger Definition ihres
Koeffizientenbereichs, ihrer Indexbedingungen, ihrer zulässigen
Wortklassen und ihrer verwendeten Schranken zu testen.

Untersuche beispielsweise:

- Erweiterte universelle Paarhypothese
- Erweiterte universelle Dreierhypothese
- Erweiterte universelle Viererhypothese
- Gemeinsame Paar- und Viererhypothese
- Gemeinsame Paar-, Dreier- und Viererhypothese

Die erweiterte Variante mit H < 5D und H ≠ D ist von einem
unbeschränkten Test aller verbotenen Intervalle zu unterscheiden.

Bei einem Gegenmodell untersuche:

- Minimalität nach Wortlänge
- Minimalität nach Halbierungssumme
- Primitivität
- Sämtliche zyklischen Verschiebungen
- Zusammenhang mit älteren Gegenmodellen
- Erfüllung weiterer notwendiger Zyklusbedingungen
- Möglichkeit der Erweiterung zu einer unendlichen Familie

Ein Gegenmodell gegen ein Ausschlussverfahren ist ausdrücklich
kein Gegenbeispiel zur Collatz-Vermutung.

================================================================
6. FORSCHUNGSBLOCK C – PRIMFAKTOREN UND DER SIEBGEDANKE
================================================================

Die Projektleitung hat die Ähnlichkeit der verbleibenden
Multiplikatoren mit der Verteilung der Primzahlen angesprochen.

Es gilt:

Jede Primzahl größer als drei besitzt die Form 6j±1.

Die Umkehrung gilt nicht.

Insbesondere sind auch 25,35,49 und weitere zusammengesetzte
Zahlen zulässige zu sechs teilerfremde Multiplikatoren.

Untersuche die mathematische Verwandtschaft mit:

- Sieb des Eratosthenes
- Restsiebverfahren
- Rad- beziehungsweise Wheel-Faktorisierung
- Primzahlbewertungen
- Elementarer Siebtheorie
- Chinesischem Restsatz
- Multiplikativen Funktionen
- Primfaktorunterstützung ganzer Zahlen
- Teilbarkeitsgittern
- Multiplikativen Ordnungen
- Potenzkongruenzen

Zentrale Ausgangsgleichung:

H = mD.

Für jede Primzahl ℓ muss bei tatsächlicher Teilbarkeit gelten:

vℓ(H) = vℓ(D) + vℓ(m).

Untersuche drei Fälle.

Fall 1:

vℓ(H) < vℓ(D).

Damit ist der Zykluskandidat unmittelbar ausgeschlossen.

Fall 2:

vℓ(H) = vℓ(D).

Damit ist m nicht durch ℓ teilbar.

Fall 3:

vℓ(H) > vℓ(D).

Damit muss m mindestens den Primfaktor

ℓ^(vℓ(H)-vℓ(D))

enthalten.

Untersuche, ob sich solche Bewertungen bereits aus lokalen oder
teilweise bekannten Operationsstrukturen bestimmen lassen.

Insbesondere für die Primzahlen

5,7,11,13,17,19,23,29,31,37,41,43

sowie für allgemein parametrisierte Primzahlen.

Untersuche die Abhängigkeit von

D = 2^A - 3^k

von den entsprechenden multiplikativen Ordnungen.

Bestimme, welche Bedingungen an k und A eine Teilbarkeit
von D durch eine Primzahl erzwingen oder ausschließen.

Untersuche anschließend die gleichzeitigen Bedingungen an Bᵢ
und die zugelassenen Linearkombinationen.

Es darf kein weiterer Primfaktor allein aufgrund seiner
statistischen Verteilung entfernt werden.

Jeder Ausschluss benötigt eine deterministische mathematische
Begründung.

================================================================
7. FORSCHUNGSBLOCK D – ALLGEMEINES PRIMFAKTOR-KAPAZITÄTSLEMMA
================================================================

Prüfe insbesondere folgende zusätzliche Herleitung von ChatGPT.

Sei P eine endliche Menge verschiedener Primzahlen.

Für jeden Faktor ℓ aus P sei unabhängig bewiesen:

vℓ(m) ≥ cℓ

mit cℓ ≥ 0.

Definiere

M = ∏_{ℓ∈P} ℓ^cℓ.

Dann muss für einen positiven ganzzahligen Multiplikator gelten:

M | m

und damit

m ≥ M.

Falls zusätzlich unabhängig bewiesen werden kann

0 < H < MD,

entsteht unter H=mD ein Widerspruch.

Formalisiere den allgemeinen Satz einschließlich einer
geeigneten endlichen Primfaktormenge und sämtlicher
Positivitätsbedingungen.

Kontrollbeispiel:

H < 35D

5 | H
5 ∤ D

7 | H
7 ∤ D.

Dann folgt unter der Zyklusannahme:

5 | m
7 | m
35 | m
m ≥ 35.

Gleichzeitig folgt:

m < 35.

Widerspruch.

Untersuche die Verallgemeinerung auf beliebige Primzahlpotenzen,
besonders wenn D selbst einige dieser Primfaktoren enthält.

Entwickle darüber hinaus ein gemischtes Verfahren aus:

- Erzwungenen Primfaktoren
- Verbotenen Primfaktoren
- Unteren Multiplikatorgrenzen
- Oberen Multiplikatorgrenzen
- Restklassenbedingungen für m
- Vorzeichenbedingungen für L

Prüfe, ob es sinnvoll ist, statt ausschließlich 2 und 3
auch weitere nachweislich zu D teilerfremde Faktoren aus L
zu entfernen.

Entwickle hierfür einen allgemeinen Bereinigungsoperator C_P.

Untersuche ausdrücklich, wann diese Erweiterung zusätzliche
Information erzeugt und wann sie lediglich die ursprüngliche
ggT-Berechnung in anderer Form wiederholt.

================================================================
8. FORSCHUNGSBLOCK E – DAS MATHEMATISCHE SUDOKU-PRINZIP
================================================================

Dieser Forschungsblock besitzt höchste strategische Priorität.

Die Projektleitung verfolgt folgende Forschungsintuition:

Ein hypothetischer Zusatzzyklus muss möglicherweise jede einzelne
notwendige Bedingung für sich erfüllen können.

Die gleichzeitige Erfüllung sämtlicher Bedingungen könnte
jedoch unmöglich sein.

Die Forschung soll daher gezielt nach einer gemeinsamen
ganzzahligen Unvereinbarkeit suchen.

Entwickle ein mathematisch präzises System von Variablen,
Definitionsbereichen und notwendigen Nebenbedingungen.

Berücksichtige mindestens:

1. Positive ganzzahlige Zustände
2. Ungeradheit der beschleunigten Zustände
3. Dreierfreiheit periodischer Zustände
4. Primitivität der Periode
5. Paarweise verschiedene Zustände
6. Exakte Halbierungstiefen
7. Gemeinsame zyklische Zähler
8. Gemeinsames D
9. Gemeinsamer reduzierter Nenner q
10. Gemeinsamer ggT g
11. Vorwärtspräfixe
12. Rückwärtige Rückkehrtiefen
13. Binäre Operationsmasken
14. Ternäre Operationsmasken
15. Weitere Primzahlbewertungen
16. Zyklische Verschiebungen
17. Höhenminimum und Höhenintervalle
18. Tatsächliche Niedrigbandbesuche
19. Erhöhte virtuelle Treffer
20. Zeitversetzte Belegungsbedingungen
21. Gerichtete Mindeststreuung
22. Globale logarithmische Kompensationsbilanz
23. Ganzzahlige Kompensationsgrenzen
24. Gleichheit der Quellen- und Nachfolgerverteilungen
25. Notwendige Injektivität innerhalb der primitiven Periode
26. Paarsummen und deren Mindestabstände
27. Dreier- und Viererdifferenzen
28. Zulässige Multiplikatoren
29. Erzwungene Primfaktorprodukte
30. Exakte Restgleichung und Nullrestbedingung

Ergänze eigenständig weitere wissenschaftlich geeignete
Bedingungen aus dem historischen Forschungsbestand.

Definiere einen gemeinsamen Kandidatenraum Ω und die
zugehörigen zulässigen Teilmengen Cᵢ.

Das strategische Ziel lautet:

⋂ Cᵢ = ∅.

Verwende hierbei, soweit sinnvoll:

- Constraint Satisfaction
- SAT
- SMT
- Presburger-Arithmetik für geeignete Teilprobleme
- Exakte ganzzahlige Optimierung
- Kongruenzpropagation
- Chinesischen Restsatz
- Graphentheorie
- Hall-Bedingungen
- Matching
- Hypergraphen
- Konfliktgraphen
- Minimale unerfüllbare Bedingungsmengen
- Duale Zertifikate
- Ganzzahlige Schnittbedingungen
- Branch-and-Bound mit überprüfbaren Zertifikaten

Untersuche gezielt Fälle, bei denen jede einzelne Bedingung
und jede kleine Teilkombination erfüllbar bleibt, die
gemeinsame Belegung jedoch unmöglich wird.

Erstelle bei einem solchen Fund eine Weglassprobe.

Für jede als notwendig bezeichnete Bedingung soll möglichst
ein konkretes Gegenmodell angegeben werden, das nach ihrem
Entfernen wieder zulässig wird.

Ermittle inklusionsminimale unvereinbare Bedingungsmengen.

WICHTIG:

Unterschiedliche Linearkombinationen besitzen grundsätzlich
unterschiedliche Multiplikatoren.

Für

H₁ = m₁D

und

H₂ = m₂D

darf nicht ohne Beweis

m₁ = m₂

angenommen werden.

Jede Abhängigkeit zwischen verschiedenen Multiplikatoren
muss aus den gemeinsamen Zählern, den Koeffizienten,
den Bewertungen oder den tatsächlichen Collatz-Kanten
mathematisch hergeleitet werden.

Untersuche gerade diese gegenseitigen Abhängigkeiten
mit besonderer Priorität.

================================================================
9. FORSCHUNGSBLOCK F – GEMEINSAME MULTIPLIKATOREN UND GITTER
================================================================

Entwickle einen zusätzlichen Ansatz über eine Familie von
Linearkombinationen.

Sei

B⃗ = (B₀,...,Bₖ₋₁)

und sei Λ eine ganzzahlige Koeffizientenmatrix.

Definiere

L⃗ = ΛB⃗.

Unter der Annahme eines ganzzahligen Zyklus gilt

B⃗ = DX⃗

mit einem ganzzahligen Zustandsvektor X⃗.

Daher gilt

L⃗ = DΛX⃗.

Untersuche daraus entstehende notwendige Bedingungen für die
gemeinsame Belegbarkeit der verschiedenen Multiplikatoren.

Berücksichtige:

- Lineare Abhängigkeiten zwischen Zeugen
- Vorzeichen der Linearkombinationen
- Entfernte Primzahlpotenzen
- Ganzzahlige Gitterbedingungen
- Ganzzahlige Kernräume
- Gemeinsame Restklassen
- Rangbedingungen
- Paritätsbedingungen
- Begrenzte Zustandsintervalle
- Tatsächliche Übergangsgleichungen

Untersuche insbesondere, ob ein System einzeln zulässiger
Multiplikatoren gemeinsam keinen ganzzahligen Zustandsvektor
besitzen kann.

Entwickle kleine konkrete Beispiele und anschließend
parametrisierte Familien.

Untersuche, ob die beim 306er-Modell vorliegenden 44 Zeugen,
zwölf Kerne und der Rang 32 zusätzliche gemeinsame
Unvereinbarkeiten erklären können.

Unterscheide lineare Unabhängigkeit von logischer Unabhängigkeit.

================================================================
10. FORSCHUNGSBLOCK G – SYNCHRONISATION MIT WECHSELNDER PAARUNG
================================================================

Übernimm die Ergebnisse der S03-Beratung und rekonstruiere
sie unabhängig.

Seien λᵣ ganzzahlige Gewichte und iᵣ zyklische Positionen.

Definiere

Lₜ = Σ λᵣ B_{iᵣ+t}

Sᵣ(j) = Σ_{u<j} a_{iᵣ+u}

Λⱼ = Σ λᵣ 2^Sᵣ(j)

Fⱼ = Σ λᵣ 2^Sᵣ(j) B_{iᵣ+j}.

Beweise zunächst allgemein:

Fⱼ₊₁ = 3Fⱼ + DΛⱼ.

Leite daraus die vollständige Mehrschrittformel her.

Prüfe insbesondere die hinreichende Bedingung:

Λⱼ = 0 für alle 0 ≤ j < m

und

Sᵣ(m) = s für sämtliche beteiligten Positionen.

Dann gilt

2^s Lₘ = 3^m L₀.

Untersuche:

- Erhaltung des bereinigten Kerns
- Exakte Übertragung der Zweierbewertung
- Exakte Übertragung der Dreierbewertung
- Synchronisation trotz unterschiedlicher Einzeltiefen
- Wechselnde Zuordnung positiver und negativer Positionen
- Maximale Länge synchronisierter Bereiche
- Notwendige und hinreichende Bedingungen
- Unvollständige Synchronisation
- Wiedergewinnung nach zwischenzeitlichem Bewertungsverlust

Für Viererdifferenzen mit Gewichten

(+1,+1,-1,-1)

ist die Gleichheit der ungeordneten Paare kumulierter
Halbierungssummen besonders zu untersuchen.

Prüfe die Verallgemeinerung auf sechs, acht und mehr Positionen.

Untersuche dabei die zusätzlichen Möglichkeiten binärer
Überträge und die Grenzen der eindeutigen Darstellung.

================================================================
11. FORSCHUNGSBLOCK H – DIE ERSTE UNAUSGEGLICHENE SPALTE
================================================================

Dieser Block besitzt höchste mathematische Priorität.

Untersuche und formalisiere das folgende Kriterium.

Falls

Λⱼ = 0 für 0 ≤ j < m,

dann gilt

Fₘ = 3^m L₀.

Definiere

e = minᵣ Sᵣ(m)

auf dem nichtleeren relevanten Träger.

Dann gilt zunächst

2^e | L₀.

Ist zusätzlich die Summe der Gewichte an den Minimalstellen
ungerade, folgt

L₀ ≠ 0

und

v₂(L₀) = e.

Rekonstruiere den Beweis vollständig.

Untersuche darüber hinaus:

- Genau eine Minimalstelle
- Mehrere Minimalstellen
- Gerade Gewichtssumme an den Minimalstellen
- Wiederholte Auslöschung
- Exakte Bestimmung weiterer Zweierpotenzen
- Mehrere aufeinanderfolgende unausgeglichene Spalten
- Lokale Bestimmung ohne vollständige Zählerberechnung

Entwickle eine Erweiterung, die bei gerader Gewichtssumme
an den Minimalstellen die nächsten relevanten Bits aus
zusätzlichen Operationsinformationen bestimmt.

Untersuche, ob sich eine endliche oder adaptive Folge
solcher Prüfungen konstruieren lässt.

---------------------------------------------------------------
Verbindlicher Kontrollfall 306
---------------------------------------------------------------

Verwende

L₀ = B₁₆+B₁₉-B₂-B₄.

Prüfe:

- Unmittelbar gemeinsamer Schritt der Tiefe eins
- Ausgeglichene Präfixsummenpaare durch Spalte 25
- Wechselnde Paarzuordnung
- Erste unausgeglichene Spalte 26
- Präfixsummen (29,28,29,29)
- Eindeutige Minimalstelle
- v₂(L₀) = 28
- v₃(L₀) = 0
- Bereinigtes Verhältnis ungefähr 0,0019852632268 D

Die Berechnung des exakten Bewertungszeugen soll ausdrücklich
aus dem Operationswort hergeleitet werden.

Eine nachträgliche Auswertung des vollständigen L₀ genügt
als unabhängige Kontrolle, jedoch nicht als Ersatz für den
strukturellen Präfixbeweis.

================================================================
12. FORSCHUNGSBLOCK I – RÜCKWÄRTIGE DREIERBEWERTUNG
================================================================

Entwickle die rückwärtige Entsprechung der
Zweierbewertungsuntersuchung.

Nutze insbesondere

L₀ = Σ_{j<k} 3^(k-1-j) Λⱼ.

Untersuche die letzten Spalten und die daraus folgenden
notwendigen Dreierpotenzen.

Wenn die letzten p Spalten verschwinden und die unmittelbar
vorangehende Spalte nicht durch drei teilbar ist, prüfe die
exakte Folgerung

v₃(L₀) = p.

Entwickle eine allgemeinere Methode über rückwärtig bestimmte
Reste modulo 3^r.

Untersuche:

- Ersten nichtverschwindenden Rückwärtsrest
- Mehrfache Dreierauslöschung
- Zusätzliche Dreierpotenzen
- Überlappungen mit Vorwärtspräfixen
- Gemeinsame binäre und ternäre Wortbedingungen
- Grenzen rein lokaler Bewertungsverfahren

Versuche, aus unabhängigen Vorwärts- und Rückwärtsinformationen
eine gemeinsame Mindestteilbarkeit

2^e3^p | L₀

sowie gegebenenfalls eine exakte Bewertung abzuleiten.

Kombiniere diese mit den erweiterten Staubkorn-Schranken.

================================================================
13. FORSCHUNGSBLOCK J – ASYNCHRONE TIEFEN
================================================================

Verwende ausschließlich die in der Beratung korrigierte Formel.

Sei

a = minᵣ aᵣ

dᵣ = aᵣ-a.

Für eine Linearkombination mit Gewichtssumme null gilt

2^a Lₜ₊₁
=
3Lₜ
-
2^a Σ λᵣ(2^dᵣ-1)B_{iᵣ+t+1}.

Für genau eine abweichende negative Position gilt

2^a Lₜ₊₁
=
3Lₜ
+
2^a(2^d-1)B_{ℓ+1}.

Prüfe die Formel einschließlich sämtlicher Indexierungen.

Untersuche die behauptete exakte Zweierbewertung bei genau
einer abweichenden Position unter den erforderlichen
Gewichtsvoraussetzungen.

Untersuche zusätzlich:

- Zwei abweichende Positionen
- Abweichungen mit gleichen Vorzeichen
- Abweichungen mit entgegengesetzten Vorzeichen
- Unterschiedliche Abweichungstiefen
- Auslöschung der Korrekturterme
- Kettenreaktionen über mehrere Zeitverschiebungen
- Periodische Wiederkehr derselben Bewertungsstruktur

Eine monotone Entwicklung der Bewertungen darf nicht
vorausgesetzt werden.

Das 306er-Modell enthält bereits Bewertungsverluste und
Wiedergewinne.

Gesucht werden globale Einschränkungen trotz dieser
lokalen Wechselwirkungen.

================================================================
14. FORSCHUNGSBLOCK K – PAARSUMMEN UND KAPAZITÄT
================================================================

Betrachte die eingeschränkte Paarsummenmenge

P = {Bᵢ+Bⱼ : i<j}.

Unterscheide ausdrücklich zwischen:

- Anzahl der Indexpaare
- Anzahl verschiedener Summenwerte
- Anzahl verschiedener Restklassen
- Anzahl gültiger disjunkter Vierervergleiche
- Exakten Summenkollisionen
- Positiven Summenabständen

Gleiche Summen führen zu L=0 und sind keine unmittelbaren
Ausschlusszeugen.

Sei U = 2^a3^b.

Liegen n verschiedene Paarsummen in derselben Restklasse
modulo U und besitzen sie eine Spannweite W, dann muss
unter der Zyklusannahme gelten:

(n−1)UD ≤ W.

Rekonstruiere und formalisiere diesen Satz.

Untersuche dessen Verschärfung unter Verwendung der
erweiterten Staubkorn-Schranken und zusätzlicher,
unabhängig bewiesener Primfaktorbedingungen.

Entwickle unabhängige Methoden zur Sicherung der
Verschiedenheit von Paarsummen.

Untersuche insbesondere:

- Ungerade Minimalränder
- Konfliktgraphen
- Cliquen
- Chromatische Zahlen
- Additive Energie
- Schwache Sidon-Eigenschaften
- Mehrfachdarstellungen
- Arithmetische Progressionen
- Strukturierte Summenmengen

Prüfe das Kriterium

K = 1 + floor(W/(UD))

sowie die Folgerungen aus einer unabhängig nachgewiesenen
Mindestanzahl verschiedener Paarsummen.

Bei M ausgewählten Indexpaaren und additiver Energie E
untersuche insbesondere

M² ≤ N E ≤ K E.

Entwickle vollständig überprüfbare Zertifikate für den Fall

M² > K E.

Verhindere jede unbewiesene Annahme, dass sämtliche
Paarsummen verschieden sein müssten.

================================================================
15. FORSCHUNGSBLOCK L – TRANSFER AUF DIE 665er-FENSTER
================================================================

Verbinde die neuen Ergebnisse mit den früheren
Belegungsdefiziten aus Runde 48.

Untersuche die Übertragung eines nachgewiesenen
Paarsummenüberschusses auf eine zwingende Mindestzahl
erhöhter virtueller Treffer.

Betrachte geeignete Graphen mit:

M ausgewählten Paarkanten,
höchstens K gleichzeitig aktiven Kanten,
Maximalgrad Δ,
r ausweichenden beziehungsweise erhöhten Stellen.

Prüfe die notwendige Ungleichung

M ≤ K + Δr.

Leite daraus bei Δ>0 eine entsprechende ganzzahlige
Untergrenze für r her.

Behandle Δ=0 gesondert.

Übertrage lokale Defizite auf überlappende zyklische Fenster.

Prüfe die Voraussetzungen für

665r ≥ Σ δₛ.

Berücksichtige insbesondere:

- Mehrfachverwendung derselben Zustände
- Überlappende Fenster
- Zyklische Randlagen
- Kleine Perioden
- Unabhängig nachgewiesene Höhenintervalle
- Gemeinsame Nachfolger
- Tatsächlich zulässige Belegungen
- Unterschiedliche zeitliche Verschiebungen
- Gewichtete Defizite
- Höhere Hypergraphen

Untersuche, ob sich eine universelle positive Untergrenze
für r oder eine hinreichend starke kombinierte
Kompensationsbelastung erzwingen lässt.

Eine nur angenommene Existenz positiver lokaler Defizite
darf nicht als Beweis verwendet werden.

================================================================
16. FORSCHUNGSBLOCK M – ORDNUNG GEGEN MUSTERVIELFALT
================================================================

Untersuche erneut die ursprüngliche Forschungsintuition
der Projektleitung über wiederkehrende organische,
geometrische und arithmetische Muster.

Entwickle eine präzise mathematische Fallunterscheidung.

Fall A:

Ein Operationswort besitzt viele Wiederholungen und eine
stark ausgeprägte innere Ordnung.

Untersuche dann:

- Blockwiederholungen
- Gemeinsame Präfixe
- Gemeinsame Suffixe
- Kontrahierende Blockzerlegungen
- Periodizitätslemmata
- Wiederkehrende Bewertungsstrukturen
- Synchronisation mit wechselnder Paarung
- S01-Nennerschranken

Fall B:

Ein Operationswort besitzt eine hohe Mustervielfalt.

Untersuche dann:

- Viele verschiedene Paarsummen
- Arithmetische Mindestabstände
- Restklassenüberbelegung
- Additive Energie
- Belegungsdefizite
- Höhenkapazitäten
- Zwingende zusätzliche Primfaktorbedingungen

Das angestrebte übergeordnete Lemma lautet sinngemäß:

Jedes zulässige primitive Operationswort besitzt entweder
ausreichend viel mathematische Ordnung für einen strukturellen
Ausschluss oder ausreichend viel Vielfalt für einen
Kapazitätsausschluss.

Formuliere diese Dichotomie mathematisch präzise.

Untersuche ausdrücklich mögliche Zwischenbereiche, in denen
keines der beiden Verfahren greift.

Versuche, diese Zwischenbereiche durch eine dritte unabhängige
Bedingungsgruppe abzudecken.

Eine vollständige Fallüberdeckung muss bewiesen werden.

================================================================
17. FORSCHUNGSBLOCK N – ANGESTREBTER ALLGEMEINER BEWEIS
================================================================

Führe eigenständige allgemeine Beweisversuche durch.

Mindestens folgende Beweisrichtungen sind ernsthaft
zu untersuchen.

Beweisweg 1:

Universelle erweiterte Paar-, Dreier- oder Viererüberdeckung.

Beweisweg 2:

Erzwungene Primfaktorverletzung

∃ Primzahl ℓ:

vℓ(B) < vℓ(D).

Beweisweg 3:

Universeller Widerspruch aus oberer und unterer
Multiplikatorgrenze.

Beweisweg 4:

Gemeinsame Unvereinbarkeit mehrerer notwendiger
Multiplikatoren und Zustandsbelegungen.

Beweisweg 5:

Unvereinbarkeit synchronisierter Präfixe und rückwärtiger
Dreierbewertungen mit den erforderlichen Größenintervallen.

Beweisweg 6:

Paarsummenkapazität und erzwungene Defizite in
665er-Fenstern.

Beweisweg 7:

Vollständige Dichotomie zwischen struktureller Wiederholung
und arithmetischer Vielfalt.

Beweisweg 8:

Eigenständiger alternativer Beweisweg von Codex, der nicht
ausdrücklich durch die Projektleitung oder ChatGPT
vorgegeben wurde.

Du darfst weitere mathematisch geeignete Beweiswege entwickeln.

Versuche insbesondere, mindestens eine bislang unbekannte
unendliche Familie hypothetischer Operationswörter vollständig
auszuschließen.

Bei jedem gescheiterten allgemeinen Beweisversuch dokumentiere:

- Exakte Ausgangsannahmen
- Vollständige Herleitung bis zur Beweislücke
- Erste mathematisch ungedeckte Schlussfolgerung
- Kleinstes fehlendes Lemma
- Bekannte Gegenmodelle
- Mögliche Reparatur
- Einschätzung, ob das fehlende Lemma tatsächlich schwächer
  als der allgemeine Zyklusausschluss ist
- Mögliche Zirkelschlüsse

Vermeide es, die ursprüngliche offene Behauptung lediglich
unter einer neuen Bezeichnung als fehlendes Lemma auszugeben.

================================================================
18. BESONDERE LOGISCHE GEGENPRÜFUNGEN
================================================================

Prüfe sämtliche Ergebnisse ausdrücklich auf:

1. Verwechslung notwendiger und hinreichender Bedingungen.
2. Verwechslung von Existenz- und Allquantoren.
3. Unzulässige Extrapolation endlicher Berechnungen.
4. Verwechslung rationaler und ganzzahliger Zyklen.
5. Verwechslung eines Zyklus mit seinem Einzugsgebiet.
6. Verwechslung von D mit einem tatsächlichen Zustand.
7. Unzulässige Annahme vollständiger Injektivität außerhalb
   einer geschlossenen primitiven Periode.
8. Unbewiesene Verschiedenheit von Paarsummen.
9. Unzulässige Gleichsetzung verschiedener Multiplikatoren.
10. Mehrfachverwendung derselben Belegungsressourcen.
11. Unzulässigen Übergang von statistischer Verteilung auf
    jede einzelne deterministische Bahn.
12. Unbewiesene Unabhängigkeit verschiedener Kriterien.
13. Zirkuläre Verwendung des gesuchten Nullrestausschlusses.
14. Fehlerhafte Behandlung verschwindender Differenzen.
15. Fehlerhafte Behandlung von Bewertungen bei null.
16. Fehlerhafte Exponentensubtraktion in natürlichen Zahlen.
17. Fehlerhafte zyklische Indexverschiebungen.
18. Verwechslung von Grenzwerten mit endlichen Zuständen.
19. Numerische Rundungs- und Unterlauffehler.
20. Verwechslung eines formal bewiesenen Hilfssatzes mit
    einer vollständigen Formalisierung der Hauptaussage.

Prüfe insbesondere, ob die gemeinsame Untersuchung aller
verbotenen Multiplikatorintervalle lediglich D ∤ H umformuliert.

Prüfe ferner, ob eine erfolgreiche Primfaktormethode lediglich
den vollständigen ggT in anderer Darstellung berechnet.

Entwickle nach Möglichkeit echte strukturelle Verbesserungen
gegenüber diesen direkten Verfahren.

================================================================
19. NUMERISCHE UND RECHNERISCHE INTEGRITÄT
================================================================

Sämtliche entscheidenden mathematischen Vergleichsoperationen
sind exakt durchzuführen.

Verwende vorzugsweise:

- Beliebig große Ganzzahlen
- Exakte rationale Arithmetik
- Ganzzahlige Intervallzertifikate
- Gerichtete Intervallarithmetik mit Fehlernachweis
- Symbolische Umformungen
- Formal überprüfbare Zertifikate

Keine Beweisentscheidung auf Grundlage von float32,
float64 oder unkontrollierten Näherungswerten.

Insbesondere sind die Ergebnisse des numerischen
Integritätsaudits M01 zu berücksichtigen.

Eine numerisch angezeigte Null ist kein Beweis für
mathematische Gleichheit.

Eine sehr kleine positive Zahl ist kein Beweis für
universelle strikte Positivität.

Verwende Näherungswerte ausschließlich zur Darstellung oder
zur Auswahl weiter zu prüfender Kandidaten.

Stelle für zentrale Ergebnisse mindestens zwei möglichst
unabhängige Prüfroutinen bereit.

Dokumentiere:

- Eingabedaten
- Algorithmus
- Vollständigkeitsargument
- Laufzeit
- Speicherbedarf
- Geprüfte Parameter
- Verbleibende nicht erschöpfte Bereiche
- Reproduktionsbefehle
- Prüfsummen
- Softwareversionen

Untersuche größere Parameterpaare nach vorheriger
Aufwandsabschätzung.

Insbesondere:

(k,A) = (17,27)
(k,A) = (41,65)
(k,A) = (306,485)
(k,A) = (971,1539)
(k,A) = (47468,75235).

Prüfe die Zulässigkeit der jeweiligen Parameter vor ihrer
Verwendung.

Bei großen Paaren dürfen strukturierte Familien,
zertifizierte Teilräume und mathematisch begründete
Reduktionen untersucht werden.

Eine Stichprobe darf niemals als vollständige Erschöpfung
bezeichnet werden.

================================================================
20. LEAN-4-FORMALISIERUNG
================================================================

Die nachfolgenden Formalisierungen sind zentrale
Arbeitsbestandteile von S03.

Verwende die bereits vorhandenen Definitionen und Module,
soweit diese mathematisch korrekt und geeignet sind.

Vermeide unnötige Parallelwelten mit neuen, nicht angebundenen
Zyklusdefinitionen.

Die sechs Lemmakandidaten der Beratung sind vollständig
zu bearbeiten.

1. weightedStep
2. columnTransfer
3. oddBoundary
4. backwardResidue
5. sumCapacity
6. edgeDeficit

Ergänze mindestens folgende Formalisierungsziele:

7. Allgemeine Bereinigung einer Linearkombination
8. Vererbung der D-Teilbarkeit
9. Teilerfremdheit des bereinigten Kerns zu sechs
10. Teilerfremdheit des Multiplikators zu sechs
11. Erweiterte 5D-Schranke
12. Allgemeine verbotene Multiplikatorintervalle
13. Primfaktorverletzung als Ausschlusszeuge
14. Allgemeines Primfaktor-Kapazitätslemma
15. Erweiterte Bereinigung durch zusätzliche zu D
    teilerfremde Faktoren
16. Konkretes Fünfer-Gegenmodell
17. Erweiterter Ausschluss des Fünfermodells
18. Erweiterter Dreierausschluss des 306er-Modells
19. Struktureller Nachweis der Zweierbewertung 28
20. Transport zwischen zeitversetzten Zeugen
21. Verknüpfung mit der bestehenden S01-Zyklusäquivalenz

Bearbeite nach Möglichkeit zusätzlich die noch offenen
S01-Blockschranken.

Priorisiere die vollständige formale Übertragung der
allgemeinen quantitativen Blockschranke, sofern dadurch
die zentrale S03-Untersuchung nicht verdrängt wird.

Die vollständige formale Erschöpfung aller 312.455 Klassen
aus S02 ist weiterhin ein separates technisches Ziel.

Untersuche eine zertifikatsbasierte Umsetzung mit einem
allgemeinen Korrektheitssatz.

Kennzeichne jede verbleibende Formalisierungslücke ausdrücklich.

Kein Einsatz von:

- sorry
- admit
- sorryAx
- Unbegründeten Zusatzaxiomen
- Als Beweis getarnten Annahmen
- Ungeprüften externen Rechenergebnissen als Lean-Axiom

Zulässige Standardaxiome:

propext
Classical.choice
Quot.sound

Prüfe für alle relevanten neuen Theoreme:

#print axioms

Führe einen sauberen vollständigen Neuaufbau des bestehenden
Lean-Projekts durch.

Exportiere die neuen Beweisabhängigkeiten und überprüfe
sämtliche neuen Theoremwurzeln unabhängig mit Nanoda.

Führe Negativkontrollen durch, bei denen tatsächlich benötigte
Axiome oder Abhängigkeiten gezielt entfernt werden.

Dokumentiere bei jedem zentralen Theorem:

- Vollständigen Lean-Namen
- Mathematische Bedeutung
- Exakte Voraussetzungen
- Tatsächliche Schlussfolgerung
- Verwendete Axiome
- Transitive Abhängigkeiten
- Lean-Prüfstatus
- Nanoda-Prüfstatus
- Verbindung zur ursprünglichen Zyklusdefinition
- Verbleibende externe Voraussetzungen

Die Anzahl neuer Theoreme ist kein eigenständiges Qualitätsziel.

Wissenschaftliche Aussagekraft und vollständige
Beweisverknüpfung besitzen Vorrang.

================================================================
21. INTERNATIONALE LITERATUR UND NEUHEITSPRÜFUNG
================================================================

Führe eine eigenständige internationale Literaturrecherche durch.

Untersuche insbesondere bestehende Arbeiten zu:

- Arithmetischen Collatz-Zyklusgleichungen
- Böhm und Sontacchi
- Lagarias
- Belaga und Mignotte
- Collatz-Zählern und gemeinsamen Nennern
- Primzahlbewertungen von Zyklusgleichungen
- Potenzdifferenzen 2^A−3^k
- Verallgemeinerten Collatz-Abbildungen
- Synchronisierten Operationswörtern
- Paritätsvektoren
- Additiver Kombinatorik
- Sidon-Mengen
- Differenzmengen
- Siebmethoden
- Ganzzahligen Belegungsproblemen
- Formalen Collatz-Beweisen in Lean
- Bereits vorhandenen verwandten Online-Manuskripten

Nutze nach Verfügbarkeit:

- arXiv
- Google Scholar
- zbMATH Open
- MathSciNet
- Crossref
- Wissenschaftliche Verlagsarchive
- Universitäre Veröffentlichungen
- Öffentliche Forschungsrepositorien

Unterscheide für jedes eigene Hauptergebnis:

A. Bereits bekannte mathematische Aussage
B. Eigenständige Rekonstruktion bekannter Mathematik
C. Neue formale Verifikation eines bekannten Satzes
D. Quantitative Verschärfung eines bekannten Satzes
E. Methodische Erweiterung
F. Potenziell eigenständiges mathematisches Ergebnis
G. Ungeklärte internationale Priorität
H. Widerlegte eigene Hypothese
I. Festgestellte methodische Grenze

Keine internationale Erstentdeckung behaupten, sofern diese
nicht belastbar nachgewiesen werden kann.

Keine anderen Wissenschaftler oder Forschungsgruppen aufgrund
bloßer Vermutungen eines Fehlers bezichtigen.

Jede fachliche Kritik benötigt:

- Originalquelle
- Genaue Fundstelle
- Exakte Behauptung
- Rekonstruktion ihrer Voraussetzungen
- Mathematische Gegenprüfung
- Gegebenenfalls reproduzierbares Gegenbeispiel
- Abgrenzung zwischen tatsächlichem Fehler und einer
  lediglich schwächeren oder andersartigen Aussage

================================================================
22. WISSENSCHAFTLICHE ENTSCHEIDUNGSFRAGEN
================================================================

Beantworte am Ende einzeln und nachvollziehbar:

1. Ist die erweiterte 5D-Schranke mathematisch korrekt?

2. Ist sie vollständig in Lean formalisiert?

3. Ist die notwendige Form 6j±1 korrekt formalisiert?

4. Lassen sich sämtliche verbotenen Multiplikatorintervalle
   in einem allgemeinen Satz zusammenfassen?

5. Welche tatsächliche zusätzliche Beweiskraft besitzt
   die Erweiterung gegenüber H<D?

6. Welche Teile sind lediglich eine Umformulierung von D∤H?

7. Wird das Fünfer-Gegenmodell durch den erweiterten
   Vierertest ausgeschlossen?

8. Wird das kombinierte 306er-Modell durch den erweiterten
   Dreiertest ausgeschlossen?

9. Wie viele zusätzliche Dreierzeugen ergeben sich?

10. Wie viele zusätzliche Viererzeugen ergeben sich?

11. Reduziert die erweiterte Paarprüfung die historischen
    428 Restklassen?

12. Existiert ein Gegenmodell gegen die erweiterte
    universelle Paarhypothese?

13. Existiert ein Gegenmodell gegen die erweiterte
    universelle Dreierhypothese?

14. Existiert ein Gegenmodell gegen die erweiterte
    universelle Viererhypothese?

15. Existiert ein Gegenmodell gegen die gemeinsame
    erweiterte Überdeckung?

16. Welche zusätzlichen Primfaktoren lassen sich
    unabhängig berücksichtigen?

17. Ist das allgemeine Primfaktor-Kapazitätslemma korrekt?

18. Kann ein notwendiges Primfaktorprodukt die verfügbare
    Multiplikatorgröße überschreiten?

19. Liefert der Sudoku-Ansatz echte zusätzliche Ausschlüsse?

20. Gibt es eine minimale gemeinsam unvereinbare
    Bedingungsmenge mit einzeln erfüllbaren Bedingungen?

21. Können mehrere Multiplikatoren einzeln zulässig und
    gemeinsam unmöglich sein?

22. Welche gegenseitigen Abhängigkeiten sind bewiesen?

23. Ist die Mehrschrittsynchronisation mit wechselnder
    Paarung vollständig formalisiert?

24. Ist die Zweierbewertung 28 ausschließlich aus der
    Operationsstruktur herleitbar?

25. Kann das Verfahren auf gerade Minimalgewichte
    erweitert werden?

26. Ist eine entsprechende rückwärtige Dreierbewertung
    mathematisch und formal möglich?

27. Können beide Bewertungsrichtungen gemeinsam eine
    stärkere Ausschlussbedingung erzeugen?

28. Welche zusätzlichen Erkenntnisse entstehen aus
    asynchronen Übergängen?

29. Was erzwingt die Verschiedenheit von Paarsummen?

30. Welche Rolle spielen exakte Summenkollisionen?

31. Ist die allgemeine Paarsummenkapazität bewiesen?

32. Kann sie mit zusätzlichen Primfaktorbedingungen
    verschärft werden?

33. Ist der Transfer auf die 665er-Fenster erfolgreich?

34. Entsteht eine neue allgemeine Untergrenze für r?

35. Lassen sich bisherige Kompensationsschranken verbessern?

36. Ist eine vollständige mathematische Dichotomie zwischen
    Wiederholung und Mustervielfalt gelungen?

37. Welche unendlichen Operationswortfamilien konnten
    zusätzlich ausgeschlossen werden?

38. Ist die allgemeine quantitative S01-Blockschranke
    inzwischen vollständig formalisiert?

39. Welche bislang offenen Formalisierungspflichten wurden
    tatsächlich geschlossen?

40. Welche internationale Vorarbeit liegt den neuen
    Ergebnissen zugrunde?

41. Welche Resultate sind potenziell eigenständig?

42. Welche eigenen neuen mathematischen Ideen hat Codex
    während S03 entwickelt?

43. Welche Hypothesen wurden widerlegt?

44. Welche methodischen Grenzen wurden bewiesen?

45. Was ist die stärkste vollständig bewiesene
    Ausschlussaussage von S03?

46. Was ist die stärkste vollständig formal verifizierte
    Ausschlussaussage von S03?

47. Welches konkrete fehlende Lemma verhindert gegenwärtig
    den allgemeinen Zyklusausschluss?

48. Ist dieses fehlende Lemma nachweislich schwächer
    als die ursprüngliche Behauptung?

49. Konnte der allgemeine Ausschluss sämtlicher zusätzlichen
    positiven Collatz-Zyklen bewiesen werden?

50. Konnte darüber hinaus ein Ausschluss unbeschränkter
    Bahnen bewiesen werden?

51. Welche nächste Forschungsrichtung besitzt nach den
    tatsächlich erzielten Ergebnissen die größte
    mathematische Aussicht auf zusätzlichen Erkenntnisgewinn?

52. Würdest du aus eigener wissenschaftlicher Einschätzung
    die bisherige Forschungsstrategie fortführen, verändern
    oder grundlegend neu ausrichten?

================================================================
23. VERBINDLICHE FORSCHUNGSDOKUMENTATION
================================================================

Erstelle mindestens folgende Dokumente:

01. COLLATZ_S03_FORSCHUNGSAUFTRAG.md
02. COLLATZ_S03_ARBEITSSTATUS.md
03. COLLATZ_S03_ABSCHLUSS.md
04. COLLATZ_S03_ENTSCHEIDUNGSFRAGEN.md
05. COLLATZ_S03_ALLGEMEINVERSTAENDLICH.md
06. COLLATZ_S03_MATHEMATISCHE_HAUPTSAETZE.md
07. COLLATZ_S03_ERWEITERTE_STAUBKORN_SCHRANKE.md
08. COLLATZ_S03_MULTIPLIKATORINTERVALLE.md
09. COLLATZ_S03_PRIMFAKTORBEWERTUNGEN.md
10. COLLATZ_S03_SIEBVERFAHREN.md
11. COLLATZ_S03_PRIMFAKTOR_KAPAZITAET.md
12. COLLATZ_S03_SUDOKU_PRINZIP.md
13. COLLATZ_S03_GEMEINSAME_MULTIPLIKATOREN.md
14. COLLATZ_S03_SYNCHRONISATION.md
15. COLLATZ_S03_ERSTE_UNAUSGEGLICHENE_SPALTE.md
16. COLLATZ_S03_ZWEIERBEWERTUNG_28.md
17. COLLATZ_S03_RUECKWAERTIGE_DREIERBEWERTUNG.md
18. COLLATZ_S03_ASYNCHRONE_TIEFEN.md
19. COLLATZ_S03_PAARSUMMENKAPAZITAET.md
20. COLLATZ_S03_ADDITIVE_ENERGIE.md
21. COLLATZ_S03_665_TRANSFER.md
22. COLLATZ_S03_ORDNUNG_UND_VIELFALT.md
23. COLLATZ_S03_GEGENMODELLE.md
24. COLLATZ_S03_MODELL_306.md
25. COLLATZ_S03_FUENFERMODELL.md
26. COLLATZ_S03_UEBERDECKUNGSMATRIX.md
27. COLLATZ_S03_UNENDLICHE_FAMILIEN.md
28. COLLATZ_S03_ALLGEMEINE_BEWEISVERSUCHE.md
29. COLLATZ_S03_WIDERLEGUNGSPRUEFUNG.md
30. COLLATZ_S03_LEAN_PRUEFUNG.md
31. COLLATZ_S03_NANODA_PRUEFUNG.md
32. COLLATZ_S03_NUMERISCHE_INTEGRITAET.md
33. COLLATZ_S03_REPRODUZIERBARKEIT.md
34. COLLATZ_S03_LITERATURVERGLEICH.md
35. COLLATZ_S03_NEUHEITSPRUEFUNG.md
36. COLLATZ_S03_EIGENE_FORSCHUNGSERGEBNISSE.md
37. COLLATZ_S03_FEHLENDES_LEMMA.md
38. COLLATZ_S03_EMPFEHLUNG_S04.md
39. COLLATZ_S03_AUSLIEFERUNGSPROTOKOLL.md
40. UEBERGABE_AN_CHATGPT_S03.md

Ergänze weitere Dokumente, wenn die wissenschaftlichen
Ergebnisse dies erforderlich machen.

Vermeide redundante Dokumentation durch nachvollziehbare
Querverweise.

Erstelle außerdem:

- Maschinenlesbare Ergebnisdatensätze
- Vollständige Prüfroutinen
- Reproduktionsanleitungen
- Geeignete mathematische Schaubilder
- Abhängigkeitsübersicht der zentralen Sätze
- Bibliografisches BibTeX-Verzeichnis
- Deutsche wissenschaftliche Kerndarstellung
- Englische wissenschaftliche Kerndarstellung
- Deutsche und englische LaTeX-Quellen
- Kompilierte PDF-Manuskripte

Die Manuskripte müssen den tatsächlichen Beweisstatus
transparent darstellen.

Projektleitung und KI-Unterstützung sind entsprechend
den bisherigen wissenschaftlichen Transparenzgrundsätzen
auszuweisen.

Keine unbelegte Prioritätsbehauptung.
Keine unbelegte Behauptung eines vollständigen Beweises.

================================================================
24. ARCHIVIERUNG
================================================================

Erstelle mindestens folgende vollständige Archive:

COLLATZ_S03_DOKUMENTATION.zip

COLLATZ_S03_LEAN_VERIFIKATION.zip

COLLATZ_S03_MANUSKRIPTE.zip

Jedes Archiv erhält:

- Inhaltsverzeichnis
- Dateimanifest
- SHA-256-Prüfsummen
- Reproduktionsanleitung
- Vollständigkeitsprüfung
- Integritätsprüfung

Entpacke die fertigen Archive in unabhängige temporäre
Verzeichnisse und prüfe ihre tatsächliche Verwendbarkeit.

Überprüfe zentrale Berechnungen unmittelbar aus dem
entpackten Archiv.

Vergewissere dich, dass keine ausschließlich lokal vorhandenen,
nicht dokumentierten Dateien für die Reproduktion erforderlich
sind.

================================================================
25. ABSCHLIESSENDE GIT-VERIFIKATION
================================================================

Nach Abschluss der Forschungsarbeiten:

1. Sämtliche eigenen neuen Dateien prüfen.
2. Bereits vorhandene fremde Änderungen kontrollieren.
3. Ausschließlich eigene S03-Ergebnisse versionieren.
4. Aussagekräftige Git-Commits erstellen.
5. Push nach origin/main durchführen.
6. Lokalen HEAD feststellen.
7. origin/main feststellen.
8. Entfernten GitHub-Stand direkt abfragen.
9. Übereinstimmung der drei Referenzen prüfen.
10. Archivintegrität und Prüfsummen erneut kontrollieren.
11. Erhaltung aller vorbestehenden fremden Änderungen prüfen.

Dokumentiere:

- Vollständigen Abschlusscommit
- Branch
- Remote
- Anzahl eigener versionierter Dateien
- Archivnamen
- SHA-256-Prüfsummen
- Verbleibende technische Einschränkungen
- Verbleibende wissenschaftliche Einschränkungen

Bei technischen Problemen keine erfolgreiche Übertragung
behaupten, solange diese nicht tatsächlich bestätigt wurde.

Keine externe wissenschaftliche Einreichung.

Keine Kontaktaufnahme mit Wissenschaftlern oder Institutionen.

Keine eigenständige Freigabe zur Publikation.

================================================================
26. ABSCHLIESSENDE WEISUNG DER PROJEKTLEITUNG
================================================================

Die ursprüngliche Forschungsintuition der Projektleitung
besteht darin, dass der feste additive Plus-eins-Operator
innerhalb der Collatz-Dynamik eine von der Größe des
jeweiligen Zustands abhängige arithmetische Asymmetrie erzeugt.

Diese lokale Asymmetrie ist mathematisch real.

Ihre universelle Unvereinbarkeit mit einer geschlossenen
zusätzlichen positiven Periode ist weiterhin zu beweisen.

Die sogenannte Staubkorn-Hypothese beschreibt die Vermutung,
dass bei jedem nichttrivialen zulässigen Operationswort
mindestens ein unvermeidbarer ganzzahliger Rest verbleibt.

Dieser Rest darf beliebig klein im Verhältnis zu D sein.

Entscheidend ist seine exakte Nichtverschwindung.

Das von der Projektleitung vorgeschlagene Sudoku-Prinzip
erweitert diese Vorstellung.

Wir suchen die gemeinsame Unvereinbarkeit sämtlicher zwingend
erforderlicher mathematischer Bedingungen eines hypothetischen
Zusatzzyklus.

Jede zusätzliche Bedingung soll die verbleibenden Möglichkeiten
weiter einschränken.

Es ist ausdrücklich zu untersuchen, ob die gemeinsame
Verträglichkeit der notwendigen Bedingungen bereits vor der
vollständigen Rekonstruktion eines Zyklus ausgeschlossen
werden kann.

Das angestrebte endgültige Ergebnis lautet:

D > 0 ∧ B > D
⇒ B mod D > 0.

Oder äquivalent:

Ein positiver ganzzahliger geschlossener Collatz-Umlauf
besitzt ausschließlich die bekannte primitive Periode
1 → 4 → 2 → 1.

Der daraus angestrebte Widerspruch für das Minimum N
eines hypothetischen Zusatzzyklus lautet weiterhin:

1 ≥ N > 1.

Diese Aussage ist das Ziel einer Widerspruchsherleitung.
Sie darf an keiner Stelle vorausgesetzt werden.

Arbeite eigenständig, kreativ, dynamisch und wissenschaftlich.

Untersuche auch Wege, die wir bislang nicht berücksichtigt haben.

Wenn ein Ansatz scheitert, identifiziere die Ursache,
entwickle nach Möglichkeit einen alternativen Ansatz und
setze die Forschung innerhalb des Auftrags fort.

Behandle die vorgegebenen Hypothesen ebenso kritisch wie
deine eigenen.

Wissenschaftliche Korrektheit hat jederzeit Vorrang vor
einem gewünschten Ergebnis.

Die eigentliche Forschungsrunde S03 ist hiermit ausdrücklich
freigegeben.

Beginne unmittelbar mit der Sicherung des Forschungsauftrags
und anschließend mit der vollständigen Durchführung.

Die Forschungsrunde S04 und sämtliche zurückgestellten
Forschungs- und Revisionsaufträge bleiben bis zur gemeinsamen
Auswertung ausdrücklich zurückgestellt.

ENDE DES FORSCHUNGSAUFTRAGS S03