FORSCHUNGSRUNDE 45 – WISSENSCHAFTLICHE ABSICHERUNG
UND PUBLIKATIONSVORBEREITUNG

Projektleitung: Stevan Menicanin

Nach Abschluss und Auswertung des wissenschaftlichen
Gesamtaudits der Runde 44 wird deiner Empfehlung gefolgt.

Die adaptive Einmündungssperre aus Runde 43 erhält
höchste Priorität.

Ziel dieser Forschungsrunde ist die vollständige
wissenschaftliche Absicherung des gegenwärtig
aussichtsreichsten eigenständigen Publikationskandidaten.

Die Runde dient darüber hinaus der Untersuchung,
ob sich aus diesem negativen mathematischen Ergebnis
weitere positive Erkenntnisse zur Collatz-Vermutung
ableiten lassen.

Runde 45 ist hiermit ausdrücklich zur Durchführung
freigegeben.

==================================================
P0 – VERBINDLICHE FORSCHUNGSGRUNDLAGE
==================================================

Berücksichtige den vollständigen Forschungsbestand
einschließlich aller bisherigen 44 Forschungsrunden.

Lies insbesondere erneut:

COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md
COLLATZ_RUNDE43_EINMUENDUNG.md
COLLATZ_RUNDE43_GEGENMODELLE.md
COLLATZ_RUNDE44_GESAMTAUDIT.md
COLLATZ_RUNDE44_HAUPTSAETZE.md
COLLATZ_RUNDE44_NEUHEITSPRUEFUNG.md
COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md
COLLATZ_RUNDE44_LEAN_GESAMTAUDIT.md
COLLATZ_RUNDE44_PUBLIKATIONSSTRATEGIE.md
COLLATZ_RUNDE44_AUTORENBEITRAEGE.md
UEBERGABE_AN_CHATGPT_RUNDE_44.md

Berücksichtige insbesondere die in Runde 44
identifizierten offenen Prüfpflichten.

Referenzcommit des abgeschlossenen Gesamtaudits:

ad3f33edf16353f9ffd94c361bc3a1c20c6e25d8

Prüfe zunächst den tatsächlichen aktuellen
Repositoryzustand.

==================================================
P1 – UNABHÄNGIGE MATHEMATISCHE NEUPRÜFUNG
DER ADAPTIVEN EINMÜNDUNGSSPERRE
==================================================

Rekonstruiere den vollständigen Beweis der adaptiven
Einmündungssperre aus Runde 43 von Grund auf.

Behandle den bisherigen Papierbeweis wie eine fremde
wissenschaftliche Einreichung.

Übernimm keine mathematische Schlussfolgerung ungeprüft.

Für die beschleunigte Collatz-Abbildung gilt:

U(n) = (3n+1)/2^v₂(3n+1).

Ein kleinerer Einmündungszeuge für n ist eine
positive ungerade Zahl z mit:

z < n

und nichtnegativen ganzen Zahlen i und b mit:

U^b(z) = U^i(n).

Die untersuchte adaptive Hypothese verwendet:

u = v₂(n+1)

r = v₃(n).

Es wurde ursprünglich vermutet, dass eine absolute
Konstante C existiert, sodass für jedes positive
ungerade n > 1 ein Einmündungszeuge mit

i ≤ u+C

und

b ≤ i+r+C

existiert.

Runde 43 hat einen mathematischen Gegenbeweis
entwickelt.

Das übergeordnete Ziel der erneuten Prüfung ist die
stärkere Aussage:

Selbst bei festen Werten

u = 2,
r = 0

existieren für beliebige vorgegebene endliche
Untersuchungsgrenzen I und R unendlich viele
positive ungerade Zahlen n, für die kein kleinerer
Einmündungszeuge mit

i ≤ I,
b ≤ i+R

existiert.

Formuliere sämtliche Quantoren vollständig und präzise.

Prüfe insbesondere die logische Schlussfolgerung,
dass damit auch beliebige endliche Fenstergrenzen
ausgeschlossen sind, die ausschließlich von u und r
abhängen.

==================================================
P2 – MAXIMAL KRITISCHE WIDERLEGUNGSVERSUCHE
==================================================

Versuche aktiv, den bisherigen Beweis zu widerlegen.

Untersuche insbesondere die im Gesamtaudit
identifizierten kritischen Stellen.

1. Vollständige Gültigkeit für i = 0.

2. Vollständige Gültigkeit für b = 0.

3. Grenzfall b = i.

4. Grenzfall c = R gemäß der Notation des
   ursprünglichen Papierbeweises.

5. Positivität des rückwärts rekonstruierten
   Hilfswertes.

6. Einhaltung sämtlicher notwendigen
   Ganzzahligkeitsbedingungen.

7. Exaktheit der Zweierbewertungen.

8. Zulässigkeit beliebiger Halbierungstiefen
   des konkurrierenden Weges.

9. Ausschluss versteckter Beschränkungen der
   Rückwärtsoperationen.

10. Vollständigkeit der konstruierten Gegenfamilie.

11. Tatsächliche Unendlichkeit der Gegenfamilie.

12. Korrekte Anwendung des chinesischen Restsatzes.

13. Vereinbarkeit der binären und ternären
    Startbedingungen.

14. Vermeidung sämtlicher Zirkelschlüsse.

15. Vermeidung einer versteckten Voraussetzung
    der Collatz-Vermutung.

16. Korrekte Behandlung des kleineren
    Einmündungszeugen z.

17. Sämtliche Randfälle bei sehr kleinen
    Untersuchungsgrenzen.

18. Korrekte Unterscheidung zwischen klassischen
    und beschleunigten Collatz-Operationen.

Erstelle eine vollständige Prüfmatrix.

Jeder identifizierte Fehler muss dokumentiert,
mathematisch korrigiert und erneut überprüft werden.

Falls die bisherige Behauptung in ihrer ursprünglichen
Stärke nicht haltbar ist, ermittle den stärksten
tatsächlich beweisbaren Ersatzsatz.

==================================================
P3 – VOLLSTÄNDIGE LEAN-FORMALISIERUNG
HÖCHSTE FORMALE PRIORITÄT
==================================================

Überführe den vollständigen mathematischen Beweis
der adaptiven Einmündungssperre in Lean 4.

Verwende die vorhandene Projektstruktur und bereits
geprüfte Definitionen.

Erstelle neue, nachvollziehbar benannte Lean-Module.

Formalisiere mindestens:

A. Definition des Einmündungszeugen.

B. Definition der festen Untersuchungslängen.

C. Definition der adaptiven Untersuchungslängen.

D. Konstruktion der binären Präfixbedingungen.

E. Konstruktion der ternären Restbedingungen.

F. Gemeinsame Realisierbarkeit beider Bedingungen.

G. Existenz beliebig großer zulässiger Startwerte.

H. Erzwungene anfängliche Operationsstruktur.

I. Affine Rekonstruktion des konkurrierenden Weges.

J. Positivität und Ganzzahligkeit des Hilfswertes.

K. Vollständige Ausschlussungleichung.

L. Nichtexistenz kleinerer Einmündungszeugen
   innerhalb der vorgegebenen Grenzen.

M. Widerlegung der ursprünglichen adaptiven Hypothese.

N. Verallgemeinerung auf beliebige endliche
   Fensterfunktionen der Parameter u und r.

O. Explizite Verbindung mit den vorhandenen
   Einmündungs- und Induktionstheoremen aus den
   Runden 42 bis 44.

Der zentrale Lean-Satz soll sämtliche notwendigen
Quantoren und Voraussetzungen ausdrücklich enthalten.

Die Aussage darf nicht lediglich eine endliche
Beispielprüfung formalisieren.

Keine Verwendung von:

sorry
sorryAx
admit
unbegründeten eigenen Axiomen
ungeprüften externen Beweisannahmen.

==================================================
P4 – UNABHÄNGIGES LEAN- UND VERTRAUENSAUDIT
==================================================

Nach erfolgreicher Formalisierung:

1. Vollständiger sauberer Neuaufbau der eigenen
   Projektmodule.

2. Kontrolle sämtlicher transitiver Abhängigkeiten.

3. Ausführung von #print axioms für alle neuen
   tragenden Theoreme.

4. Dokumentation der tatsächlich verwendeten Axiome.

5. Kontrolle der Standardaxiome:

   propext
   Classical.choice
   Quot.sound

6. Kontrolle möglicher zusätzlicher Vertrauensannahmen.

7. Prüfung der verwendeten Entscheidungsverfahren.

8. Prüfung auf inkonsistente Voraussetzungen.

9. Prüfung auf leere oder unerfüllbare Definitionen.

10. Semantischer Vergleich der Lean-Aussage
    mit dem mathematischen Hauptsatz.

11. Dokumentation der Lean-Version, Mathlib-Version,
    externen Pakete und Commit-IDs.

12. Erstellung eines minimalen reproduzierbaren
    Prüfprojekts für externe Wissenschaftler.

13. Nach Möglichkeit unabhängige Kernel-Nachprüfung
    mit einem geeigneten etablierten Prüfwerkzeug.

Der erfolgreiche Build allein gilt nicht als
vollständiges wissenschaftliches Audit.

Erstelle eine Gegenüberstellung:

Mathematische Aussage
→ formale Lean-Definition
→ formales Theorem
→ verwendete Voraussetzungen
→ verwendete Axiome
→ tatsächliche Beweisreichweite.

==================================================
P5 – INTERNATIONALE NEUHEITS- UND PRIORITÄTSPRÜFUNG
==================================================

Führe eine vertiefte internationale Literaturrecherche
speziell zur adaptiven Einmündungssperre durch.

Die bisherige Recherche aus Runde 44 ist Grundlage,
aber keine abschließende Neuheitsprüfung.

Recherchiere insbesondere in:

- arXiv
- Google Scholar
- zbMATH Open
- MathSciNet, soweit zugänglich
- mathematischen Fachzeitschriften
- universitären Forschungsarchiven
- öffentlich zugänglichen Dissertationen
- GitHub
- Lean- und Mathlib-Repositories
- wissenschaftlichen Preprint-Archiven
- relevanten bibliografischen Datenbanken.

Berücksichtige englischsprachige und weitere
zugängliche internationale Veröffentlichungen.

Verwende insbesondere folgende Suchrichtungen:

- Collatz orbit merging
- Collatz coalescence
- Collatz trajectory intersection
- Collatz smaller starting value
- Collatz predecessor bounds
- Collatz inverse trees
- Collatz stopping time
- Collatz induction barriers
- Collatz bounded induction
- Collatz modular obstructions
- Collatz reverse iteration
- Collatz sufficient sets
- 3x+1 trajectory merging
- 3x+1 induction methods
- lower bounds on merging times
- arithmetic obstructions to Collatz proofs
- adaptive stopping time bounds
- Syracuse map inverse orbit
- Collatz formalization Lean.

Prüfe ausdrücklich, ob das eigene Ergebnis bereits
unter einer anderen Terminologie veröffentlicht wurde.

Vergleiche bei jeder relevanten Quelle:

- mathematische Definition,
- verwendete Abbildung,
- Quantorenstruktur,
- zugelassene Startwerte,
- Bedingung z < n,
- freie oder beschränkte Halbierungstiefen,
- Abhängigkeit von v₂(n+1),
- Abhängigkeit von v₃(n),
- Reichweite der Aussage,
- Stärke des fremden Ergebnisses,
- unmittelbare oder indirekte Ableitbarkeit
  unseres Satzes.

Unterscheide folgende Kategorien:

N0 – Bereits vollständig bekannt.

N1 – Unabhängige Wiederherleitung.

N2 – Eigenständiger Beweis eines bekannten Satzes.

N3 – Mathematische Verschärfung eines bekannten Satzes.

N4 – Eigenständige formale Lean-Verifikation.

N5 – Potenziell neues mathematisches Resultat.

N6 – Neuheit aufgrund fehlender Informationen
     nicht entscheidbar.

Dokumentiere sämtliche Quellen mit DOI,
dauerhaften Links, Satznummern und konkreten
mathematischen Fundstellen.

Eine erfolglose Suche begründet keine internationale
Erstentdeckung.

==================================================
P6 – MATHEMATISCHE VERALLGEMEINERUNG
==================================================

Nach Absicherung des Hauptsatzes darfst du selbstständig
weitere mathematische Verallgemeinerungen untersuchen.

Prüfe insbesondere:

1. Gilt die Sperre auch für weitere feste Werte
   von v₂(n+1) und v₃(n)?

2. Welche zusätzlichen lokalen Parameter können
   ebenfalls keine hinreichende Suchgrenze liefern?

3. Bleibt die Sperre bei Kenntnis beliebig vieler,
   aber fest vorgegebener Anfangsoperationen bestehen?

4. Lassen sich ganze Klassen von Induktionsverfahren
   mathematisch ausschließen?

5. Können beliebige feste Restklasseninformationen
   in das Gegenmodell integriert werden?

6. Welche Mindestinformation benötigt ein potenziell
   erfolgreicher adaptiver Induktionsansatz?

7. Welche Rolle spielen mehrere aufeinanderfolgende
   lange Wachstumsmuster?

8. Ist eine systematische Hierarchie immer stärkerer
   Einmündungssperren möglich?

9. Lassen sich explizite quantitative Untergrenzen
   für die benötigte Suchlänge herleiten?

10. Welche Aussagen gelten unmittelbar für die
    klassische Collatz-Abbildung?

Behalte die wissenschaftliche Veröffentlichung des
bereits vorliegenden Hauptsatzes als Kernziel bei.

Neue Verallgemeinerungen dürfen die Fertigstellung
des Grundbeweises nicht verhindern.

==================================================
P7 – RÜCKKOPPLUNG ZUR VOLLSTÄNDIGEN
COLLATZ-VERMUTUNG
==================================================

Untersuche, ob die nachgewiesenen Grenzen bisheriger
Beweisverfahren Hinweise auf einen erfolgreicheren
Beweisansatz liefern.

Berücksichtige:

- vollständige inverse Überdeckung,
- starke Induktion,
- kleinste Gegenbeispiele,
- minimale Zusammenhangskomponenten,
- Unumkehrbarkeit der Dreierteilbarkeit,
- vollständige deterministische Bahnstruktur,
- Akkumulation des Plus-eins-Operators,
- Asymmetriehypothese der Projektleitung,
- längenunabhängige Kompensationsschranken,
- gemeinsame Vorwärts- und Rückwärtsbedingungen,
- Exponentendefekte,
- Grenzen lokaler Informationen.

Prüfe insbesondere:

Welche mathematischen Informationen fehlen einem
Verfahren, das ausschließlich lokale Eigenschaften
der Ausgangszahl berücksichtigt?

Kann die nachgewiesene Notwendigkeit zusätzlicher
Informationen eine neue globale Beweisstrategie
begründen?

Du erhältst ausdrücklich die Freiheit, eine bislang
übersehene mathematische Verbindung selbstständig
weiterzuverfolgen.

Sollte sich eine realistische Möglichkeit eines
vollständigen Beweises ergeben, darfst du diese
unmittelbar untersuchen.

Die vollständige Durchführung des Kernauftrags
bleibt erforderlich.

==================================================
P8 – UNABHÄNGIGES WISSENSCHAFTLICHES GUTACHTEN
==================================================

Erstelle nach Abschluss der mathematischen und
formalen Prüfung eine kritische interne Begutachtung.

Bewerte die Arbeit aus drei getrennten Perspektiven:

A. Mathematischer Fachgutachter.

B. Experte für das Collatz-Problem und
   dio­phantische Dynamik.

C. Experte für formale Mathematik und Lean.

Bewerte insbesondere:

- mathematische Korrektheit,
- wissenschaftliche Relevanz,
- Eigenständigkeit,
- Verständlichkeit,
- Beweisqualität,
- Reproduzierbarkeit,
- Abgrenzung zur Literatur,
- mögliche Einwände,
- Publikationsfähigkeit.

Kennzeichne diese Begutachtung ausdrücklich als
KI-gestützte interne Prüfung.

Eine unabhängige menschliche Begutachtung darf
dadurch nicht vorgetäuscht werden.

Formuliere anschließend die stärksten möglichen
Einwände eines externen wissenschaftlichen Gutachters.

Versuche diese Einwände nachvollziehbar zu beantworten.

==================================================
P9 – ERSTER WISSENSCHAFTLICHER FACHARTIKEL
==================================================

Sofern der Hauptsatz der kritischen Prüfung standhält,
erstelle einen vollständigen ersten Manuskriptentwurf
in deutscher und englischer Sprache.

Vorläufiger englischer Arbeitstitel:

Limitations of Adaptive Orbit-Merging Criteria
in the Collatz Problem

Formal Verification and Arithmetic Obstructions
to Inductive Proof Strategies

Vorläufiger deutscher Arbeitstitel:

Grenzen adaptiver Einmündungskriterien
im Collatz-Problem

Formale Verifikation und arithmetische Hindernisse
induktiver Beweisstrategien

Passe den Titel an die tatsächlich bewiesene
Reichweite an.

Projektleitung und vorgesehener menschlicher Autor:

Stevan Menicanin

Dokumentiere die KI-Unterstützung transparent gemäß
dem tatsächlichen Forschungsablauf.

Erstelle den Fachartikel in LaTeX einschließlich:

1. Titelblatt
2. Abstract
3. Schlüsselwörter
4. Mathematische Klassifikation
5. Einleitung
6. Forschungsstand
7. Definitionen und Notation
8. Motivation
9. Haupttheorem
10. Vollständiger mathematischer Beweis
11. Hilfslemmata
12. Beispiele und Gegenmodelle
13. Formale Lean-Verifikation
14. Vergleich mit bestehenden Ergebnissen
15. Grenzen der Aussage
16. Offene Forschungsfragen
17. Reproduzierbarkeit
18. Erklärung zum KI-Einsatz
19. Literaturverzeichnis
20. Technischer Anhang

Verwende wissenschaftlich zurückhaltende Sprache.

Keine Behauptung einer Lösung der Collatz-Vermutung.

Keine Behauptung einer internationalen Erstentdeckung,
solange diese nicht hinreichend abgesichert ist.

Der mathematische Papierbeweis muss unabhängig vom
Lean-Quellcode verständlich und überprüfbar sein.

Erstelle kompilierbare LaTeX-Quellen und lesbare PDFs.

==================================================
P10 – REPRODUZIERBARES VERÖFFENTLICHUNGSPAKET
==================================================

Erstelle ein eigenständiges, übersichtliches
Veröffentlichungspaket.

Dieses soll externen Wissenschaftlern eine Prüfung
ermöglichen, ohne dass sie zunächst sämtliche
44 bisherigen Forschungsrunden verstehen müssen.

Enthalten sein sollen:

- deutscher Fachartikel als PDF,
- englischer Fachartikel als PDF,
- vollständige LaTeX-Quellen,
- BibTeX-Literaturverzeichnis,
- minimales Lean-Projekt,
- sämtliche benötigten Lean-Module,
- festgeschriebene Paketversionen,
- Build-Anleitung,
- Axiomprotokoll,
- mathematische Abhängigkeitsübersicht,
- unabhängige Kontrollrechnungen,
- README_DE.md,
- README_EN.md,
- Prüfsummen,
- maschinenlesbares Manifest.

Prüfe das Veröffentlichungspaket in einer sauberen
Umgebung auf Reproduzierbarkeit.

Dokumentiere alle benötigten externen Abhängigkeiten.

Keine Veröffentlichung auf arXiv, Zenodo,
Fachzeitschriften oder sozialen Plattformen vornehmen.

Eine externe wissenschaftliche Einreichung erfolgt
erst nach gesonderter Entscheidung der Projektleitung.

==================================================
P11 – ABSCHLUSSDOKUMENTATION
==================================================

Erstelle mindestens folgende Berichte:

COLLATZ_RUNDE45_ABSCHLUSS.md

COLLATZ_RUNDE45_HAUPTTHEOREM.md

COLLATZ_RUNDE45_BEWEISREKONSTRUKTION.md

COLLATZ_RUNDE45_WIDERLEGUNGSPRUEFUNG.md

COLLATZ_RUNDE45_LEAN_FORMALISIERUNG.md

COLLATZ_RUNDE45_AXIOMAUDIT.md

COLLATZ_RUNDE45_LITERATURRECHERCHE.md

COLLATZ_RUNDE45_NEUHEITSPRUEFUNG.md

COLLATZ_RUNDE45_VERALLGEMEINERUNG.md

COLLATZ_RUNDE45_RUECKKOPPLUNGEN.md

COLLATZ_RUNDE45_INTERNES_GUTACHTEN.md

COLLATZ_RUNDE45_PUBLIKATIONSBEWERTUNG.md

COLLATZ_RUNDE45_REPRODUZIERBARKEIT.md

COLLATZ_RUNDE45_FORSCHUNGSLUECKEN.md

UEBERGABE_AN_CHATGPT_RUNDE_45.md

Erstelle zusätzlich zwei getrennte ZIP-Archive:

1. COLLATZ_RUNDE45_DOKUMENTATION.zip

Vollständige Forschungs- und Prüfdokumentation
für die gemeinsame Auswertung.

2. COLLATZ_RUNDE45_PUBLICATION_PACKAGE.zip

Eigenständiges wissenschaftliches Veröffentlichungspaket
mit Manuskripten, Quellen und Verifikationsmaterial.

==================================================
P12 – ABSICHERUNG GEGEN ARBEITSUNTERBRECHUNGEN
==================================================

Aufgrund der Unterbrechung während Runde 44 soll
dieser Auftrag dauerhaft nachvollziehbar bleiben.

Speichere zunächst den vollständigen Forschungsauftrag
im Projektverzeichnis.

Erstelle eine fortlaufend aktualisierte Datei:

COLLATZ_RUNDE45_ARBEITSSTATUS.md

Dokumentiere für jeden Arbeitspunkt:

- offen,
- begonnen,
- abgeschlossen,
- überprüft,
- blockiert,
- begründet nicht anwendbar.

Halte Zwischenergebnisse nach jedem abgeschlossenen
Hauptabschnitt dauerhaft fest.

Bei einer Unterbrechung durch Tokenlimits,
Kontextkomprimierung oder technische Probleme:

1. Ursprünglichen Forschungsauftrag erneut lesen.
2. Arbeitsstatus einlesen.
3. Bereits abgeschlossene Arbeiten überprüfen.
4. Offene Arbeiten identifizieren.
5. Ohne unnötige Wiederholungen fortsetzen.
6. Sämtliche ursprünglichen Anforderungen erhalten.

Vor dem endgültigen Abschluss ist eine vollständige
Soll-Ist-Prüfung aller Arbeitspunkte durchzuführen.

Kein Teilabschluss darf als vollständiger Abschluss
der Forschungsrunde ausgegeben werden.

==================================================
P13 – GIT-VERSIONIERUNG UND VERIFIKATION
==================================================

Sichere abgeschlossene Hauptabschnitte durch
nachvollziehbare Zwischencommits.

Führe nach Abschluss der Forschungsrunde einen
abschließenden Git-Commit und Git-Push durch.

Verifiziere:

- lokalen Commit-Hash,
- tatsächlichen entfernten Commit-Hash,
- Übereinstimmung mit origin/main,
- Vollständigkeit der vorgesehenen Projektdateien,
- Integrität beider ZIP-Archive.

Bestehende fremde und unversionierte Änderungen
bleiben unangetastet.

Dokumentiere Fehler, ausgelassene Arbeiten und
technische Einschränkungen vollständig.

==================================================
P14 – ABSCHLIESSENDE ENTSCHEIDUNGSFRAGEN
==================================================

Beantworte für die Projektleitung ausdrücklich:

1. Ist die adaptive Einmündungssperre mathematisch
   vollständig bewiesen?

2. Ist sie vollständig in Lean formalisiert?

3. Entspricht die Lean-Formulierung exakt der
   beabsichtigten mathematischen Aussage?

4. Werden zusätzliche unbegründete Axiome verwendet?

5. Wurde eine mathematische Schwachstelle gefunden?

6. Existiert bereits ein identischer oder stärkerer
   wissenschaftlicher Satz?

7. Welche eigenständige wissenschaftliche Leistung
   bleibt nach dem Literaturvergleich übrig?

8. Ist das Ergebnis nach deiner Einschätzung
   publikationsfähig?

9. Welche Aussagen dürfen wir öffentlich vertreten?

10. Welche Aussagen dürfen wir ausdrücklich noch
    nicht öffentlich vertreten?

11. Welche externe Begutachtung ist erforderlich?

12. Welche weiterführenden Forschungsansätze
    ergeben sich aus dem Ergebnis?

13. Hat sich durch diese Untersuchung eine neue
    Möglichkeit zur Lösung der Collatz-Vermutung ergeben?

14. Würdest du das Veröffentlichungspaket in seinem
    aktuellen Zustand einem unabhängigen Mathematiker
    zur Prüfung vorlegen?

==================================================
ABSCHLIESSENDE WISSENSCHAFTLICHE ANWEISUNG
==================================================

Arbeite eigenständig, kritisch, wissenschaftlich
anspruchsvoll und ergebnisoffen.

Das Ziel ist die belastbare Absicherung eines
potenziell eigenständigen mathematischen Beitrags.

Ein nachgewiesener Fehler ist ebenso transparent
zu dokumentieren wie ein erfolgreicher Beweis.

Eine wissenschaftliche Veröffentlichung darf nur
auf tatsächlich abgesicherten Ergebnissen beruhen.

Die ursprüngliche Motivation der Projektleitung war
unter anderem die Frage, weshalb sich die
Collatz-Vermutung bestimmten Beweisverfahren entzieht.

Untersuche deshalb besonders sorgfältig, ob wir mit
der adaptiven Einmündungssperre einen mathematisch
belastbaren Beitrag zur Beantwortung genau dieser
Frage erarbeitet haben.

Runde 45 ist hiermit zur vollständigen Durchführung
freigegeben.
