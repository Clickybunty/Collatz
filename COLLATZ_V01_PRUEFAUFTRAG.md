# V01 – Vollständige wissenschaftliche Revision vor Publikation
# Gesamtaudit der Collatz-Forschung einschließlich Runde 1–51, M01 und M02

Projektleitung: Stevan Menicanin
Wissenschaftliche Koordination: ChatGPT
Durchführung: AG Codex
Status: Verbindlicher wissenschaftlicher Prüfauftrag
Priorität: Höchste Priorität

======================================================================
0. VERBINDLICHER ARBEITSAUFTRAG
======================================================================

Hiermit wird eine vollständige wissenschaftliche, mathematische,
logische, numerische, formale und bibliografische Revision des
gesamten bisherigen Collatz-Forschungsprojekts beauftragt.

Forschungsrunde 52 bleibt bis zum Abschluss und zur gemeinsamen
Auswertung dieser Revision ausdrücklich zurückgestellt.

Eine externe wissenschaftliche Einreichung oder Veröffentlichung
eines neuen Papers ist noch nicht freigegeben.

Dieser Auftrag ist selbstständig, vollständig und ohne routinemäßige
Rückfragen durchzuführen.

Du besitzt ausdrücklich die Freiheit, eigene Prüfmethoden,
Gegenmodelle, Kontrollrechnungen, alternative Herleitungen und
zusätzliche mathematische Untersuchungen zu entwickeln.

Arbeite wie ein unabhängiger, kritisch eingestellter wissenschaftlicher
Gutachter, dessen Aufgabe darin besteht, mögliche Fehler aufzudecken.

Verteidige keine frühere Aussage allein aufgrund ihrer Herkunft,
ihres bisherigen Status, ihres Autors oder einer früheren
Bestätigung durch eine KI.

Das gilt ausdrücklich auch für Aussagen der Projektleitung,
von ChatGPT und für deine eigenen früheren Ergebnisse.

Wissenschaftliche Korrektheit steht über der Bestätigung unserer
bisherigen Forschungshypothesen.

Eine Widerlegung eigener Ergebnisse ist ein wertvolles Ergebnis
dieser Revision.

======================================================================
1. ANLASS DER WISSENSCHAFTLICHEN REVISION
======================================================================

Während der gemeinsamen Auswertung von M02 entstand eine Diskussion
über Vielfache von drei innerhalb hypothetischer Collatz-Zyklen
und innerhalb ihrer Einzugsgebiete.

Dabei wurde deutlich, dass verschiedene mathematische Bezugsobjekte
sprachlich und möglicherweise auch innerhalb bisheriger
Forschungsargumentationen miteinander verwechselt werden können.

Die Projektleitung möchte deshalb vor jeder weiteren Forschung und
vor der geplanten wissenschaftlichen Publikation vollständig
sichergestellt wissen, dass sämtliche bisherigen Ergebnisse
tatsächlich auf die jeweils behaupteten mathematischen Gegenstände
anwendbar sind.

Das ursprüngliche und weiterhin zentrale Forschungsziel lautet:

Wir untersuchen hypothetische zusätzliche positive Collatz-Zyklen
und sämtliche zwingenden mathematischen Voraussetzungen, die ein
solcher Zyklus gleichzeitig erfüllen müsste.

Wir wollen herausarbeiten, ob diese notwendigen Voraussetzungen
in ihrer Gesamtheit zu einem mathematischen Widerspruch führen.

Die Existenz des bekannten Zyklus 1–4–2 ist bekannt.

Seine Eigenschaften dürfen als Referenz, Kontrollfall und
Vergleichsmodell verwendet werden.

Seine Eigenschaften dürfen jedoch niemals ohne Beweis auf einen
hypothetischen zusätzlichen Zyklus übertragen werden.

Ebenso darf die Nichtexistenz zusätzlicher Zyklen an keiner Stelle
als bereits gesicherte Voraussetzung verwendet werden.

======================================================================
2. VERBINDLICHER PRÜFUMFANG
======================================================================

Untersuche den vollständigen verfügbaren Forschungsbestand.

Insbesondere:

- Sämtliche Forschungsrunden von Runde 1 bis einschließlich Runde 51.
- Sämtliche Zwischenrunden und Sonderuntersuchungen.
- M01 und M02.
- Sämtliche Forschungsberatungen.
- Sämtliche historischen Forschungsaufträge, soweit verfügbar.
- Sämtliche Übergabedokumente.
- Sämtliche Abschlussberichte.
- Sämtliche mathematischen Anlagen.
- Sämtliche Manuskripte in deutscher und englischer Sprache.
- Sämtliche publizierten und vorbereiteten PDF-Dokumente.
- Sämtliche LaTeX-Quellen.
- Sämtliche Markdown-Dokumente.
- Sämtliche Lean-Module.
- Sämtliche Python-Prüfprogramme.
- Sämtliche weiteren verwendeten Programmiersprachen.
- Sämtliche numerischen Zertifikate.
- Sämtliche Datensätze und Tabellen.
- Sämtliche Gegenmodelle und Gegenbeispiele.
- Sämtliche Abhängigkeitsgraphen.
- Sämtliche Literaturverzeichnisse.
- Sämtliche relevanten historischen Git-Versionen.
- Sämtliche vorhandenen Forschungsarchive.
- README, Forschungsstatus und öffentlich sichtbare Projekttexte.

Nutze das Gesamtaudit aus Runde 44 als historischen Vergleichspunkt.

Übernimm dessen Bewertungen jedoch nicht ungeprüft.

Erstelle zuerst eine vollständige Bestandsaufnahme und eine
maschinenlesbare Prüfliste.

Dokumentiere für jeden Prüfgegenstand, ob er:

1. vollständig geprüft,
2. teilweise geprüft,
3. ausschließlich automatisiert geprüft,
4. mathematisch rekonstruiert,
5. wegen fehlender Unterlagen nicht prüfbar,
6. oder noch ungeprüft ist.

Ein vollständiges Audit darf nur behauptet werden, wenn der
tatsächliche Prüfungsumfang diese Aussage rechtfertigt.

======================================================================
3. VERBINDLICHE MATHEMATISCHE GRUNDDEFINITIONEN
======================================================================

Erstelle vor Beginn der inhaltlichen Revision ein einheitliches
mathematisches Definitionsregister.

Unterscheide insbesondere die vollständige Collatz-Abbildung

T(n) = n/2                 für gerade n,
T(n) = 3n+1                für ungerade n,

von der beschleunigten ungeraden Collatz-Abbildung

U(n) = (3n+1)/2^v₂(3n+1).

Erfasse zusätzlich sämtliche historisch verwendeten Varianten,
insbesondere Abbildungen mit unmittelbar integrierter Halbierung.

Prüfe konsequent, ob Ergebnisse zwischen diesen Abbildungen korrekt
übertragen wurden.

Definiere mindestens folgende mathematische Gegenstände getrennt:

A. Bekannter positiver Zyklus 1–4–2.

B. Positiver Fixpunkt der beschleunigten ungeraden Abbildung.

C. Hypothetischer zusätzlicher positiver Zyklus.

D. Hypothetischer primitiver zusätzlicher positiver Zyklus.

E. Nichtprimitive Wiederholung eines Zyklus.

F. Minimum N eines hypothetischen zusätzlichen Zyklus.

G. Maximum eines hypothetischen zusätzlichen Zyklus.

H. Menge sämtlicher Zustände eines hypothetischen Zyklus.

I. Menge sämtlicher ungerader Zustände eines hypothetischen Zyklus.

J. Einzugsgebiet eines hypothetischen zusätzlichen Zyklus.

K. Minimum M dieses Einzugsgebietes.

L. Kleinstes hypothetisches Gegenbeispiel G zur Collatz-Vermutung.

M. Unbeschränkte, nichtperiodische positive Collatz-Bahn.

N. Endlicher tatsächlicher Collatz-Präfix.

O. Formal zulässiges Operationswort.

P. Tatsächlich ganzzahlig realisierbares Operationswort.

Q. Rationales Vergleichsmodell.

R. Reelles Vergleichsmodell.

S. Gelockertes kombinatorisches Belegungsmodell.

T. Gesamtheit aller periodischen Punkte.

U. Vereinigungsmenge aller hypothetischen zusätzlichen Zyklen.

V. Vollständig vorwärtsinvariante und vollständig rückwärtsinvariante
   Mengen.

Erweitere diese Liste eigenständig bei Bedarf.

Prüfe anschließend sämtliche historischen Forschungsergebnisse darauf,
welches dieser Objekte tatsächlich untersucht wurde und welches
Objekt laut Forschungsbericht untersucht worden sein soll.

Dokumentiere jede Abweichung.

======================================================================
4. ZENTRALE FORSCHUNGSFRAGE UND QUANTOREN
======================================================================

Formuliere die zentrale Forschungsfrage vollständig formal.

Untersucht werden positive ungerade Zahlen N > 1 und eine endliche
Anzahl k ≥ 1 ungerader Operationsschritte.

Für einen hypothetischen primitiven zusätzlichen Zyklus gilt:

x₀ = N

xᵢ₊₁ = (3xᵢ+1)/2^aᵢ

aᵢ = v₂(3xᵢ+1) ≥ 1

xₖ = N

xᵢ ≥ N für sämtliche Zykluszustände

xᵢ ≠ xⱼ für unterschiedliche Indizes innerhalb einer primitiven
Periode.

Das zentrale Ausschlussziel lautet:

Es existiert keine solche Konfiguration mit N > 1.

Prüfe sämtliche historischen Aussagen auf ihre Quantorenstruktur.

Insbesondere:

- Für alle N.
- Für mindestens ein N.
- Für alle hinreichend großen N.
- Für jedes feste k.
- Für beliebig große k.
- Für alle k gleichzeitig.
- Für jedes feste Operationswort.
- Für sämtliche Operationswörter.
- Für eine unendliche Familie.
- Für sämtliche möglichen Familien.
- Für jede feste Prüfpräzision.
- Für eine universell gültige Prüfpräzision.
- Für abhängig wachsende Prüfpräzision.

Untersuche ausdrücklich mögliche unzulässige Vertauschungen von
Existenz- und Allquantoren.

Prüfe, ob irgendwo eine Aussage der Form

∀k ∃B(k)

unzulässig als

∃B ∀k

interpretiert worden ist.

Untersuche außerdem sämtliche historischen Aussagen auf die
Verwechslung notwendiger und hinreichender Bedingungen.

======================================================================
5. SONDERPRÜFUNG – DREIERFREIHEIT UND EINZUGSGEBIETE
======================================================================

Dieser Abschnitt besitzt höchste Einzelpriorität.

Prüfe vollständig und unabhängig folgende Aussagen.

5.1

Für jedes ungerade n gilt:

3n+1 ≡ 1 mod 3.

5.2

Eine Halbierung einer geraden, nicht durch drei teilbaren Zahl
erzeugt keine durch drei teilbare Zahl.

5.3

Nach dem ersten ungeraden Collatz-Operationsschritt kann innerhalb
einer positiven Collatz-Bahn keine Dreierteilbarkeit erneut entstehen.

5.4

Kein positiver periodischer Collatz-Zustand kann durch drei
teilbar sein.

Prüfe dies für die vollständige und die beschleunigte Abbildung.

5.5

Das Minimum eines hypothetischen zusätzlichen Zyklus kann nicht
durch drei teilbar sein.

5.6

Kein weiterer Zustand eines hypothetischen zusätzlichen Zyklus
kann durch drei teilbar sein.

5.7

Untersuche die davon unabhängige Aussage, ob das Einzugsgebiet
eines hypothetischen zusätzlichen Zyklus Vielfache von drei
enthalten muss.

Prüfe ausdrücklich die Konstruktion:

x = (2^a N - 1)/3

mit

2^a N ≡ 1 mod 9.

Für jedes nicht durch drei teilbare N ist zu untersuchen,
ob unendlich viele Exponenten a existieren, für welche

- x positiv ist,
- x ungerade ist,
- x > N gilt,
- 3 | x gilt,
- U(x) = N gilt.

Prüfe sämtliche sechs invertierbaren Restklassen modulo neun.

5.8

Unterscheide ausdrücklich:

- Ein beliebiges Vielfaches von drei.
- Eine Zahl der Form 3n mit variabler Zahl n.
- Die konkrete Zahl 3N bei festem Zyklusminimum N.

Prüfe insbesondere, ob eine Aussage über die Existenz beliebiger
Vielfacher von drei innerhalb eines Einzugsgebietes unzulässig
auf die konkrete Zahl 3N übertragen wurde.

5.9

Kontrolliere sämtliche Aussagen aus M02 zu arithmetischen
Progressionen und Einzugsgebieten.

Unterscheide:

- Eine Progression wird mindestens einmal getroffen.
- Eine Progression wird unendlich oft getroffen.
- Eine Progression besitzt positive Trefferdichte.
- Jedes Element einer Progression wird getroffen.
- Eine Progression besteht ausschließlich aus periodischen Punkten.

5.10

Erstelle einen vollständigen mathematischen Bericht darüber,
welche Aussagen zur Dreierfreiheit

- universell bewiesen,
- bedingt bewiesen,
- falsch formuliert,
- missverständlich formuliert,
- oder tatsächlich falsch sind.

======================================================================
6. SONDERPRÜFUNG – DIE RÜCKKEHR ÜBER 4N
======================================================================

Die ursprüngliche Forschungsintuition der Projektleitung basiert
auf der besonderen Symmetrie des bekannten Zyklus:

3·1+1 = 4.

Für N > 1 gilt dagegen:

4N-(3N+1)=N-1>0.

Diese lokale Abweichung ist exakt.

Prüfe jedoch sämtliche bisherigen Forschungsarbeiten darauf,
ob aus dieser lokalen Identität unzulässige globale Folgerungen
gezogen worden sind.

Untersuche insbesondere:

6.1

Muss jeder hypothetische zusätzliche Zyklus zwingend 4N enthalten,
wenn N sein Minimum ist?

Leite die Antwort vollständig aus der letzten Rückkehrtiefe her.

6.2

Welche Bedingungen gelten für den letzten ungeraden Vorgänger y?

3y+1 = 2^a N.

6.3

Welche Rückkehrtiefen a sind bei einem primitiven zusätzlichen
Zyklus mit Minimum N überhaupt möglich?

Berücksichtige insbesondere y > N.

6.4

Kann die Rückkehr über 8N, 16N, 32N oder höhere Zweierpotenzen
erfolgen?

Prüfe dabei ausdrücklich, ob innerhalb dieser Halbierungsketten
4N und 2N zwangsläufig durchlaufen werden.

6.5

Unterscheide die Aussagen:

- Der Zyklus muss 4N enthalten.
- Der erste ungerade Zustand N muss unmittelbar 4N erzeugen.
- Ein anderer ungerader Zustand darf 4N erzeugen.
- Eine längere Halbierungskette darf durch 4N verlaufen.

6.6

Prüfe sämtliche früheren Argumentationen, in denen diese
unterschiedlichen Aussagen möglicherweise miteinander
gleichgesetzt worden sind.

6.7

Untersuche, ob aus der zwingenden Existenz der Zustände

N, 2N, 4N

weitere gemeinsame Teilbarkeits-, Vorgänger-, Höhen- oder
Abstandsbedingungen folgen.

Kontrolliere sämtliche Folgerungen auf Redundanz und
Zirkelschlussfreiheit.

======================================================================
7. VOLLSTÄNDIGER KATALOG ALLER ZWINGENDEN BEDINGUNGEN
======================================================================

Dies ist eines der zentralen Hauptprodukte der gesamten Revision.

Erstelle erstmals beziehungsweise aktualisiere vollständig einen
zentralen, mathematisch deduplizierten Gesamtkatalog aller bisher
erarbeiteten Bedingungen für hypothetische zusätzliche positive
Collatz-Zyklen.

Erfasse sämtliche Bedingungen aus allen Forschungsrunden.

Insbesondere:

A. Grundbedingungen und Positivität.

B. Parität und ungerade Zustände.

C. Minimalität und Maximalität.

D. Dreierfreiheit.

E. Restklassenbedingungen.

F. Binäre Bewertungen.

G. Ternäre Bewertungen.

H. Weitere Primzahlbewertungen.

I. Vorgängerbedingungen.

J. Nachfolgerbedingungen.

K. Rückkehrtiefen.

L. Exakte Zyklusgleichungen.

M. Produktbedingungen.

N. Summenbedingungen.

O. Logarithmische Bedingungen.

P. Exponentielle Bedingungen.

Q. Additive Plus-eins-Korrekturen.

R. Akkumulierte Skalierungsdefekte.

S. Gewichtete Präfixverluste.

T. Ganzzahlige Mindestabstände.

U. Injektivität und Bijektivität innerhalb des Zyklus.

V. Gemeinsame arithmetische Belegbarkeit.

W. Operationswörter und Wortmasken.

X. Vorwärts- und Rückwärtsbedingungen.

Y. Präfix- und Suffixverträglichkeit.

Z. Kompensationskapazitäten.

Erweitere den Katalog insbesondere um:

- Höhenintervalle.
- Hochlagen.
- Niedrigbandzustände.
- Virtuelle Treffer.
- Reale Treffer.
- Überschuss E.
- Zerlegung E = c+r.
- Hochlaufanfänge.
- 12er-, 17er- und 29er-Abstände.
- 53er-Potenzrelation.
- 665er-Phasenbedingungen.
- Mindeststreuungen.
- Jensen-Verschärfungen.
- Integralbedingungen.
- Quellen- und Nachfolgertreppen.
- Wasserstein-Distanzen.
- Transportbedingungen.
- Hall-Bedingungen.
- Euler-Funktion D(n).
- Binärkodierungen.
- Periodische Punktkapazitäten.
- Einzugsgebietsbedingungen.
- Geometrische Bedingungen.
- Potentialfunktionen.
- Sämtliche weiteren tatsächlich entwickelten Kriterien.

Für jede einzelne Bedingung sind mindestens folgende Angaben
verpflichtend:

1. Eindeutige Bedingungs-ID.
2. Mathematische Aussage.
3. Allgemeinverständliche Erklärung.
4. Exakter Definitionsbereich.
5. Betroffenes mathematisches Objekt.
6. Sämtliche Voraussetzungen.
7. Quantorenstruktur.
8. Notwendigkeit oder Hinlänglichkeit.
9. Universelle oder bedingte Gültigkeit.
10. Mathematischer Beweis.
11. Historische Herkunft.
12. Forschungsrunde.
13. Quelldatei und Fundstelle.
14. Abhängigkeiten.
15. Gegenbeispiele und Methodengrenzen.
16. Lean-Status.
17. Numerischer Prüfstatus.
18. Literaturbezug.
19. Eigenständigkeitsbewertung.
20. Tatsächlicher zusätzlicher Ausschlussgewinn.

Erstelle diesen Katalog sowohl menschenlesbar als auch
maschinenlesbar in Markdown, CSV und JSON.

======================================================================
8. SEMANTISCHE DEDUPLIZIERUNG
======================================================================

Die Anzahl unserer Lean-Theoreme darf nicht mit der Anzahl
mathematisch unabhängiger Ausschlussbedingungen gleichgesetzt werden.

Untersuche deshalb:

- Identische Aussagen in unterschiedlicher Schreibweise.
- Algebraisch äquivalente Aussagen.
- Logarithmische Umformulierungen.
- Exponentielle Umformulierungen.
- Unmittelbare Folgerungen anderer Aussagen.
- Spezialfälle allgemeiner Aussagen.
- Rein technische Lean-Hilfssätze.
- Wiederholte Formalisierungen.
- Tatsächlich zusätzliche Einschränkungen.

Ermittle nachvollziehbar:

1. Anzahl sämtlicher historischer mathematischer Aussagen.
2. Anzahl formal unterschiedlicher Aussagen.
3. Anzahl semantisch zusammengefasster Aussagen.
4. Anzahl zwingender Bedingungen eines hypothetischen Zyklus.
5. Anzahl bedingt gültiger Zusatzbedingungen.
6. Anzahl nachweislich unabhängiger Bedingungen innerhalb der
   jeweils definierten Vergleichsmodelle.
7. Anzahl bekannter redundanter Bedingungen.
8. Anzahl widerlegter Hypothesen.
9. Anzahl offener Hypothesen.
10. Anzahl vollständig formal verifizierter Hauptaussagen.

Wo eine vollständige Unabhängigkeitsprüfung nicht möglich ist,
weise den Status ausdrücklich als ungeklärt aus.

Erfinde keine absolute Anzahl mathematisch unabhängiger
Entdeckungen.

======================================================================
9. GEMEINSAME VERTRÄGLICHKEIT ALLER BEDINGUNGEN
======================================================================

Das ursprüngliche Forschungsziel der Projektleitung besteht darin,
sämtliche zwingenden Bedingungen gemeinsam zu betrachten.

Eine Bedingung A kann isoliert erfüllbar sein.

Eine Bedingung B kann isoliert erfüllbar sein.

Ihre gemeinsame Erfüllbarkeit kann dennoch ausgeschlossen sein.

Untersuche deshalb systematisch die gemeinsame Verträglichkeit
aller verifizierten Bedingungen.

Erstelle:

- Einen vollständigen Abhängigkeitsgraphen.
- Eine Verträglichkeitsmatrix.
- Eine Redundanzmatrix.
- Eine Ausschlussmatrix.
- Eine Übersicht sämtlicher bekannter minimaler
  Unvereinbarkeitsmengen.
- Eine Übersicht sämtlicher bisher nicht gemeinsam untersuchter
  aussichtsreicher Bedingungskombinationen.

Untersuche insbesondere, ob historische Ergebnisse verschiedener
Forschungsrunden bislang getrennt behandelt wurden, obwohl sie
dieselben Zustände oder Ressourcen gleichzeitig beanspruchen.

Prüfe gemeinsame:

- Zustandswerte.
- Vorgänger.
- Nachfolger.
- Höhenplätze.
- Restklassen.
- Operationspositionen.
- Zeitverschiebungen.
- Kompensationsbudgets.
- Mindestabstände.
- Produktbudgets.
- Periodische Bildplätze.

Achte darauf, mathematische Ressourcen nicht mehrfach zu zählen.

Prüfe jede behauptete Unvereinbarkeit darauf, ob alle beteiligten
Bedingungen tatsächlich unter derselben Voraussetzung und für
dasselbe mathematische Objekt gelten.

Bei gefundenen Widersprüchen:

- Rekonstruiere den Beweis unabhängig.
- Entferne versuchsweise einzelne Bedingungen.
- Suche Gegenmodelle für die verbleibenden Bedingungen.
- Bestimme möglichst minimale Widerspruchskerne.
- Prüfe die Übertragbarkeit auf beliebige Periodenlängen.

Ein vollständiger universeller Zyklusausschluss darf nur dann
behauptet werden, wenn sämtliche zulässigen Fälle abgedeckt sind.

======================================================================
10. SONDERPRÜFUNG – DIE STAUBKORN-HYPOTHESE
======================================================================

Rekonstruiere die ursprüngliche Grundidee der Projektleitung
vollständig und mathematisch präzise.

Der bekannte Zyklus besitzt die exakte Selbstreproduktion:

(3·1+1)/4 = 1.

Für jedes N > 1 gilt:

(3N+1)/4 < N.

Der absolute lokale Skalierungsdefekt lautet:

δ(N) = 4N-(3N+1) = N-1 > 0.

Der relative Skalierungsdefekt gegenüber 4N lautet:

δ_rel(N) = (N-1)/(4N) > 0.

Die relative Plus-eins-Korrektur gegenüber 3N lautet:

ε(N) = 1/(3N) > 0.

Prüfe sämtliche historischen Definitionen dieser Größen auf
korrekte Normierung.

Unterscheide ausdrücklich:

- Absolute Abweichung.
- Relative Abweichung.
- Abweichung gegenüber 3N.
- Abweichung gegenüber 4N.
- Abweichung gegenüber dem Zyklusminimum.
- Abweichung gegenüber dem aktuellen Zustand.
- Lokale Abweichung.
- Akkumulierte gewichtete Abweichung.
- Tatsächliche globale Rückkehrabweichung.

Prüfe insbesondere, ob überall mathematisch sauber zwischen
folgenden Aussagen unterschieden wurde:

1. Jede lokale Abweichung ist positiv.

2. Die Summe positiver lokaler Abweichungen ist positiv.

3. Eine normierte Größe ist streng monoton.

4. Der tatsächliche Collatz-Zustand kann nicht zurückkehren.

5. Die globale Rückkehrabweichung ist zwingend ungleich null.

Für jeden Übergang zwischen diesen Aussagen ist ein eigener
mathematischer Beweis erforderlich.

Untersuche, welche Übergänge bereits bewiesen sind und an welcher
Stelle die erste tatsächlich offene Beweisverpflichtung liegt.

Prüfe außerdem sämtliche historischen Aussagen zu:

- Grenzwerten.
- Unendlichen Dezimaldarstellungen.
- Periodischen Dezimalzahlen.
- Exakter Null.
- Strikter Positivität.
- Maschineller Rundung.
- Numerischem Unterlauf.
- Endlichen Approximationen.

Die mathematische Identität 0,999… = 1 innerhalb der reellen Zahlen
ist von jeder endlichen Dezimalapproximation zu unterscheiden.

======================================================================
11. PRÜFUNG DER EXAKTEN ZYKLUSGLEICHUNG
======================================================================

Rekonstruiere unabhängig die zentrale algebraische Darstellung.

Definiere:

S₀ = 0

Sⱼ = a₀ + ... + aⱼ₋₁

A = Sₖ

Bₖ = Σ_{i=0}^{k-1} 3^{k-1-i} 2^{Sᵢ}.

Dann gilt für tatsächliche Operationsfolgen:

2^A xₖ = 3^k N + Bₖ.

Für eine Rückkehr ist notwendig:

(2^A - 3^k)N = Bₖ.

Definiere:

Δ = Bₖ - (2^A - 3^k)N.

Damit gilt:

Δ = 2^A(xₖ-N).

Prüfe:

- Sämtliche historischen Varianten dieser Gleichung.
- Vorzeichen.
- Indizes.
- Exponenten.
- Integritätsbedingungen.
- Zwischenzustände.
- Exakte Zweierbewertungen.
- Primitive Periodizität.
- Erforderliche Mindesthöhe.
- Tatsächliche Realisierbarkeit.

Besonders wichtig:

Prüfe, welche zusätzlichen Bedingungen beim Übergang von einer
formalen Lösung der Zyklusgleichung zu einem tatsächlichen
ganzzahligen Collatz-Zyklus erforderlich oder bereits automatisch
enthalten sind.

Untersuche mögliche historische Überforderungen und mögliche
historische Auslassungen.

Prüfe außerdem sämtliche Präfix-Restweg-Zerlegungen aus den
Runden 49 bis 51.

======================================================================
12. PRÜFUNG SÄMTLICHER GEGENMODELLE
======================================================================

Erstelle einen vollständigen Gegenmodellkatalog.

Untersuche insbesondere:

- Rationale geschlossene Vergleichsmodelle.
- Reelle Vergleichsmodelle.
- Ganzzahlige nicht geschlossene Zustandsmengen.
- Das 17er-Gegenmodell.
- Das 10er-Gegenmodell.
- Die beiden minimalen 5er-Gegenmodelle.
- Die rationalen Modelle mit 47.468 Zuständen.
- Die Gegenfamilien für feste Prüfpräzisionen.
- Sämtliche früheren Widerlegungen eigener Hypothesen.

Für jedes Gegenmodell dokumentiere:

1. Welche Bedingungen erfüllt sind.
2. Welche Bedingungen verletzt sind.
3. Welche Aussage es tatsächlich widerlegt.
4. Welche Aussage es ausdrücklich nicht widerlegt.
5. Ob das Modell korrekt konstruiert wurde.
6. Ob seine Minimalität tatsächlich bewiesen wurde.
7. Ob historische Schlussfolgerungen daraus korrekt sind.

Überprüfe sämtliche behaupteten vollständigen Erschöpfungen
einschließlich der zugrunde liegenden Endlichkeitsargumente.

Eine endliche Suche darf nur dann als vollständige Untersuchung
einer unendlichen Kandidatenklasse bezeichnet werden, wenn die
Reduktion auf die endliche Suche mathematisch bewiesen wurde.

======================================================================
13. VOLLSTÄNDIGES LEAN- UND KERNEL-AUDIT
======================================================================

Führe eine vollständige formale Revision sämtlicher verfügbarer
Lean-Module durch.

Prüfe insbesondere:

- Exakte Lean-Version.
- Mathlib-Version.
- Abhängigkeiten.
- Reproduzierbarkeit.
- Sauberen vollständigen Neuaufbau.
- Sämtliche öffentlichen Theoreme.
- Sämtliche privaten Hilfssätze.
- Sämtliche Definitionen.
- Sämtliche verwendeten Voraussetzungen.
- Sämtliche transitiven Axiomabhängigkeiten.

Verwende insbesondere #print axioms.

Die bisher akzeptierten Standardaxiome sind:

- propext
- Classical.choice
- Quot.sound

Prüfe ausdrücklich auf:

- sorry.
- sorryAx.
- admit.
- Eigene unbegründete Axiome.
- Verdeckte zusätzliche Annahmen.
- Unbeabsichtigte leere Definitionsbereiche.
- Widersprüchliche Voraussetzungen.
- Vakuos wahre Implikationen.
- Trivialisierte Definitionen.
- Unzulässige Gleichsetzungen.
- Vertrauensabhängigkeiten externer Entscheidungsverfahren.
- Unterschiede zwischen formalem Satz und behaupteter
  mathematischer Bedeutung.

Besonders wichtig:

Ein vom Lean-Kernel akzeptierter Satz kann eine schwächere oder
andere Aussage beweisen als im begleitenden Forschungstext
behauptet wird.

Prüfe deshalb für jeden zentralen Lean-Satz zusätzlich die
semantische Übereinstimmung mit seiner menschlichen Beschreibung.

Erstelle für jeden Hauptsatz eine Gegenüberstellung:

- Behauptung im Forschungsbericht.
- Tatsächliche Lean-Aussage.
- Tatsächliche Voraussetzungen.
- Tatsächliche Schlussfolgerung.
- Reichweite.
- Abweichungen.

Wiederhole nach Möglichkeit die unabhängige Kernelprüfung mit Nanoda
für den vollständigen relevanten Bestand.

Dokumentiere nicht unabhängig geprüfte Bereiche ausdrücklich.

Führe aussagekräftige Negativkontrollen durch.

Prüfe die historischen offenen Formalisierungspflichten:

E ≥ 141

k ≥ 79.335

E ≥ 358

Kläre jeweils exakt, welche Voraussetzungen bereits formal bewiesen
und welche weiterhin außerhalb von Lean abgesichert sind.

Verwende die Zahl der erfolgreichen Builds oder Lean-Theoreme
niemals als Ersatz für die inhaltliche Aussagekraft der Sätze.

======================================================================
14. NUMERISCHES UND PROGRAMMTECHNISCHES INTEGRITÄTSAUDIT
======================================================================

Wiederhole und erweitere das numerische Integritätsaudit aus M01.

Prüfe sämtliche relevanten Programme auf:

- Gleitkommarundung.
- Unterlauf.
- Überlauf.
- Integer-Überlauf.
- Vorzeichenfehler.
- Konvertierungsfehler.
- Auslöschung nahezu gleicher Zahlen.
- Ungenaue logarithmische Vergleiche.
- Unzulässige Toleranzentscheidungen.
- Fehlerhafte Intervallgrenzen.
- Off-by-one-Fehler.
- Unvollständige Schleifenbereiche.
- Fehlerhafte Restklassenaufteilungen.
- Unvollständige Erschöpfungen.
- Fehlerhafte Parallelisierung.
- Doppelte oder fehlende Kandidaten.
- Nicht reproduzierbare Rechenergebnisse.

Verwende für beweisentscheidende Vergleiche bevorzugt:

- Exakte Ganzzahlarithmetik.
- Rationale Arithmetik.
- Zertifizierte Intervallarithmetik.
- Nachweislich sichere ganzzahlige Schranken.

Prüfe insbesondere historische Entscheidungen der Form:

Ausdruck > 0

Ausdruck = 0

Ausdruck < 0

Die bereits in M01 untersuchten Fälle numerischen
Präzisionsverlusts sind erneut als Negativkontrollen einzusetzen.

Vollständig wiederholte Rechnungen und ausschließlich statisch
geprüfte Programme sind getrennt auszuweisen.

======================================================================
15. EXTERNE FORSCHUNG UND WISSENSCHAFTLICHE URHEBERSCHAFT
======================================================================

Dieser Prüfbereich besitzt im Hinblick auf die geplante
wissenschaftliche Publikation höchste Priorität.

Die Projektleitung erinnert sich an frühere Diskussionen über
mögliche methodische oder systematische Fehler in externen
Collatz-Arbeiten, insbesondere im Zusammenhang mit
Lean-Formalisationen.

Diese Erinnerung ist ausdrücklich keine bestätigte Feststellung.

Rekonstruiere anhand der verfügbaren historischen Unterlagen,
Git-Versionen, Forschungsberichte und Quellen, ob tatsächlich
solche Bewertungen vorgenommen wurden.

Für jede identifizierte externe Arbeit:

1. Ermittle den korrekten Autor.
2. Ermittle den vollständigen Titel.
3. Ermittle die genaue Version und das Veröffentlichungsdatum.
4. Ermittle die Originalquelle.
5. Ermittle den exakten betroffenen Satz.
6. Rekonstruiere dessen Voraussetzungen.
7. Prüfe den Originalbeweis.
8. Prüfe gegebenenfalls den tatsächlichen Lean-Code.
9. Prüfe spätere Korrekturen und aktualisierte Versionen.
10. Prüfe, ob unsere damalige Kritik tatsächlich gerechtfertigt war.

Unterscheide zwingend:

A. Nachgewiesener mathematischer Fehler.

B. Nachgewiesener Implementierungsfehler.

C. Fehler in der formalen Übersetzung einer Prosaaussage.

D. Unvollständiger Beweis.

E. Unbewiesene Zusatzannahme.

F. Methodische Reichweitenbegrenzung.

G. Schwächere mathematische Aussage.

H. Andere Zielsetzung.

I. Missverständnis unsererseits.

J. Nicht reproduzierbare oder nicht überprüfbare Kritik.

Eine wissenschaftliche Arbeit darf niemals allein deshalb als
fehlerhaft bezeichnet werden, weil unsere Methode einen anderen
Ansatz verfolgt oder eine stärkere Aussage anstrebt.

Überprüfe insbesondere die bereits projektintern behandelten
Arbeiten und Autoren, darunter:

- Terence Tao.
- David Barina.
- Kenneth M. Monks.
- García und Tal.
- Rozier und Terracol.
- Carr und O’Sullivan.
- Lech Mazur.
- Relevante Arbeiten zu den 665er-Phasenmethoden.
- Arbeiten über erste Einmündungen in kleinere Bahnen.
- Verfügbare externe Lean-Formalisationen.
- Sämtliche weiteren tatsächlich zitierten Vorarbeiten.

Prüfe alle bibliografischen Angaben anhand der Primärquellen.

Unterscheide Peer-Review-Publikationen, Preprints, Manuskripte,
GitHub-Repositorien, formale Beweisarchive und informelle Beiträge.

Unbestätigte Fehlervorwürfe dürfen nicht als Tatsachen in öffentlich
zugängliche Dokumente übernommen werden.

======================================================================
16. EINORDNUNG UNSERES EIGENEN WISSENSCHAFTLICHEN BEITRAGS
======================================================================

Erstelle für sämtliche wesentlichen Projektergebnisse eine
wissenschaftliche Herkunfts- und Beitragsmatrix.

Verwende mindestens folgende Kategorien:

K1 – Bereits bekanntes mathematisches Ergebnis.

K2 – Eigenständig wiederentdecktes bekanntes Ergebnis.

K3 – Anwendung eines bekannten Verfahrens auf unseren Gegenstand.

K4 – Alternative Herleitung oder alternative Beweisführung.

K5 – Erweiterung eines bekannten Ergebnisses.

K6 – Quantitative Verschärfung eines bekannten Ergebnisses.

K7 – Neue Kombination bestehender mathematischer Verfahren.

K8 – Eigenständige formale Verifikation eines bekannten Ergebnisses.

K9 – Eigenständige Gegenmodelle oder Methodengrenzen.

K10 – Potenziell eigenständiges mathematisches Ergebnis mit
      ungeklärter internationaler Priorität.

K11 – Nachgewiesene Korrektur eines früheren eigenen Fehlers.

K12 – Nachgewiesene Korrektur eines externen Ergebnisses,
      ausschließlich bei zweifelsfreier Quellenlage.

K13 – Offene Hypothese oder unvollständiger Beweisversuch.

Dokumentiere jeweils:

- Welche Vorarbeiten existieren?
- Was wurde übernommen?
- Was wurde adaptiert?
- Was wurde verändert?
- Was wurde erweitert?
- Welche mathematische Verbesserung liegt tatsächlich vor?
- Sind die Voraussetzungen identisch?
- Ist der Vergleich wissenschaftlich fair?
- Ist die neue Aussage tatsächlich stärker?
- Welcher konkrete Beitrag stammt aus diesem Projekt?
- Welche internationale Priorität kann belegt werden?
- Welche Priorität bleibt ungeklärt?

Prüfe insbesondere, ob unsere vermeintlich neuen Resultate bereits
unmittelbare Folgerungen bekannter Sätze sind.

Eine erfolglose Literaturrecherche begründet keine internationale
Erstentdeckung.

======================================================================
17. UNABHÄNGIGE WIDERLEGUNGSPRÜFUNG
======================================================================

Führe für sämtliche zentralen Hauptresultate eine gezielte
Gegenprüfung durch.

Versuche ausdrücklich, unsere eigenen Aussagen zu widerlegen.

Verwende dafür unter anderem:

- Kleine Gegenbeispiele.
- Große Gegenbeispiele.
- Extremalparameter.
- Randfälle.
- Degenerierte Konfigurationen.
- Wiederholte Zustände.
- Nichtprimitive Perioden.
- Rationale Vergleichsmodelle.
- Ganzzahlige Vergleichsmodelle.
- Alternative Operationswörter.
- Ungewöhnliche Zweierbewertungen.
- Abweichende Normierungen.
- Weglassen einzelner Voraussetzungen.
- Umkehrung behaupteter Implikationen.
- Unabhängige algebraische Herleitungen.

Wiederhole die Prüfung anschließend aus der Perspektive eines
skeptischen externen Gutachters.

Identifiziere die stärksten möglichen Einwände gegen eine
wissenschaftliche Veröffentlichung unserer Arbeit.

======================================================================
18. KLASSIFIZIERUNG ALLER GEFUNDENEN FEHLER
======================================================================

Verwende folgende Schweregrade:

KRITISCH:

Ein bestätigter Fehler macht einen zentralen Hauptsatz oder eine
wesentliche Beweiskette ungültig.

HOCH:

Ein Ergebnis wurde mit größerer Reichweite dargestellt, als durch
den tatsächlichen Beweis gerechtfertigt ist.

MITTEL:

Eine Voraussetzung, Einschränkung oder mathematische Unterscheidung
fehlt oder ist missverständlich beschrieben.

NIEDRIG:

Notation, Darstellung, Verweis, Quellenangabe oder redaktionelle
Ungenauigkeit.

HINWEIS:

Verbesserungsmöglichkeit ohne nachgewiesenen Fehler.

Für jeden Befund dokumentiere:

- Eindeutige Fehler-ID.
- Betroffene Forschungsrunde.
- Datei und genaue Fundstelle.
- Ursprüngliche Aussage.
- Tatsächliches Problem.
- Mathematische Begründung.
- Gegebenenfalls Gegenbeispiel.
- Betroffene Folgeergebnisse.
- Korrekturmöglichkeit.
- Korrigierte Aussage.
- Prüfstatus.
- Verbleibendes Risiko.

Historische Originaldokumente sind nachvollziehbar zu erhalten.

Korrekturen müssen versioniert und über ein transparentes
Errata-Verzeichnis mit den ursprünglichen Aussagen verbunden werden.

Keine stillschweigende Umschreibung der Forschungsgeschichte.

======================================================================
19. ZENTRALE ABSCHLUSSFRAGEN DER PROJEKTLEITUNG
======================================================================

Beantworte sämtliche folgenden Fragen einzeln und ausdrücklich.

01. Haben wir tatsächlich während der gesamten Forschung
    hypothetische zusätzliche positive Zyklen untersucht?

02. Wo haben wir stattdessen andere mathematische Objekte untersucht?

03. Wo wurden diese Objekte möglicherweise miteinander verwechselt?

04. Sind sämtliche Aussagen zur Dreierfreiheit korrekt?

05. Sind sämtliche Aussagen zu Einzugsgebieten korrekt?

06. Muss jeder hypothetische Zusatzzyklus 4N enthalten?

07. Welche Rolle spielt die letzte Rückkehrtiefe tatsächlich?

08. Ist die ursprüngliche lokale Asymmetriehypothese korrekt?

09. Welche globale Aussage folgt tatsächlich daraus?

10. Wo genau endet ihre bisherige Beweiskraft?

11. Wie viele unterschiedliche zwingende Bedingungen für einen
    hypothetischen zusätzlichen Zyklus haben wir insgesamt ermittelt?

12. Wie viele dieser Bedingungen gelten universell?

13. Wie viele gelten nur unter zusätzlichen Voraussetzungen?

14. Wie viele sind algebraisch oder logisch redundant?

15. Wie viele besitzen nachweislich zusätzlichen Ausschlussgewinn?

16. Welche Bedingungen haben wir bislang noch nicht gemeinsam
    untersucht?

17. Existiert bereits eine übersehene allgemeine Unvereinbarkeit?

18. Gibt es eine frühere, zu Unrecht verworfene Forschungsrichtung?

19. Wurden irgendwo endliche Prüfungen unzulässig auf unendliche
    Bereiche übertragen?

20. Wurden irgendwo notwendige Bedingungen als hinreichend behandelt?

21. Wurden irgendwo unzulässige Quantorenwechsel vorgenommen?

22. Wurden irgendwo Eigenschaften des bekannten Zyklus unbewiesen
    auf hypothetische Zusatzzyklen übertragen?

23. Welche Lean-Theoreme beweisen exakt die beschriebenen Aussagen?

24. Welche Lean-Theoreme besitzen zusätzliche Voraussetzungen?

25. Welche mathematischen Hauptaussagen sind noch nicht vollständig
    formalisiert?

26. Welche historischen numerischen Entscheidungen müssen korrigiert
    werden?

27. Welche unserer Ergebnisse beruhen auf bekannten Vorarbeiten?

28. Welche Vorarbeiten haben wir tatsächlich erweitert?

29. Welche Ergebnisse haben wir unabhängig wiederentdeckt?

30. Welche Ergebnisse sind potenziell eigenständig?

31. Haben wir nachweislich Fehler in externen Arbeiten gefunden?

32. Haben wir externe Arbeiten möglicherweise falsch interpretiert?

33. Haben wir selbst wissenschaftlich relevante Fehler gemacht?

34. Welche bisherigen Ergebnisse bleiben nach der Revision
    uneingeschränkt bestehen?

35. Welche Ergebnisse müssen eingeschränkt werden?

36. Welche Ergebnisse müssen zurückgezogen werden?

37. Welche Ergebnisse sind für eine eigenständige Publikation
    besonders geeignet?

38. Welche Ergebnisse sollten vorerst nicht veröffentlicht werden?

39. Welches konkrete mathematische Lemma fehlt nach der Revision
    noch zum allgemeinen Zyklusausschluss?

40. Welche zusätzliche Aussage wäre anschließend zum Ausschluss
    unbeschränkter Bahnen erforderlich?

41. Kann die Forschung auf Grundlage des korrigierten Bestands
    wissenschaftlich verantwortbar veröffentlicht werden?

42. Welche drei Forschungsrichtungen besitzen nach unabhängiger
    Neubewertung das größte weitere Potenzial?

======================================================================
20. VERBINDLICHE ERGEBNISDOKUMENTE
======================================================================

Erstelle mindestens folgende Dokumente:

01. COLLATZ_V01_GESAMTAUDIT.md
02. COLLATZ_V01_BESTANDSAUFNAHME.md
03. COLLATZ_V01_DEFINITIONEN.md
04. COLLATZ_V01_HYPOTHETISCHE_ZYKLEN.md
05. COLLATZ_V01_DREIERFREIHEIT.md
06. COLLATZ_V01_EINZUGSGEBIETE.md
07. COLLATZ_V01_RUECKKEHR_4N.md
08. COLLATZ_V01_BEDINGUNGSKATALOG.md
09. COLLATZ_V01_DEDUPLIZIERUNG.md
10. COLLATZ_V01_ABHAENGIGKEITEN.md
11. COLLATZ_V01_GEMEINSAME_VERTRAEGLICHKEIT.md
12. COLLATZ_V01_STAUBKORN_HYPOTHESE.md
13. COLLATZ_V01_ZYKLUSGLEICHUNG.md
14. COLLATZ_V01_GEGENMODELLE.md
15. COLLATZ_V01_LEAN_GESAMTPRUEFUNG.md
16. COLLATZ_V01_NANODA_PRUEFUNG.md
17. COLLATZ_V01_NUMERISCHE_INTEGRITAET.md
18. COLLATZ_V01_LITERATURVERGLEICH.md
19. COLLATZ_V01_EXTERNE_FORSCHUNG.md
20. COLLATZ_V01_EIGENSTAENDIGKEIT.md
21. COLLATZ_V01_WIDERLEGUNGSPRUEFUNG.md
22. COLLATZ_V01_FEHLERREGISTER.md
23. COLLATZ_V01_ERRATA.md
24. COLLATZ_V01_KORREKTURFOLGEN.md
25. COLLATZ_V01_PUBLIKATIONSREIFE.md
26. COLLATZ_V01_OFFENE_MATHEMATIK.md
27. COLLATZ_V01_WISSENSCHAFTLICHER_BEITRAG.md
28. COLLATZ_V01_ENTSCHEIDUNGSFRAGEN.md
29. COLLATZ_V01_ALLGEMEINVERSTAENDLICH.md
30. UEBERGABE_AN_CHATGPT_V01.md

Zusätzlich:

- Vollständiger Bedingungskatalog als CSV und JSON.
- Maschinenlesbares Fehlerregister.
- Aktualisierter mathematischer Abhängigkeitsgraph.
- Verträglichkeitsmatrix.
- Quellen- und Beitragsmatrix.
- Aktualisiertes BibTeX-Verzeichnis.
- Reproduzierbare Prüfroutinen.
- Prüfprotokolle.
- Dateimanifest.
- SHA-256-Prüfsummen.
- Vollständiges wissenschaftliches Revisionsarchiv als ZIP.

Die Dokumentation muss inhaltlich substanziell sein.

Vermeide künstliche Aufblähung durch wiederholte identische Texte.

======================================================================
21. EIGENE WISSENSCHAFTLICHE INITIATIVE
======================================================================

Du bist ausdrücklich berechtigt, während der Revision zusätzliche
mathematische Probleme zu identifizieren und selbstständig zu lösen.

Falls du feststellst, dass bisher getrennte, bereits bewiesene
Bedingungen gemeinsam einen bislang übersehenen Widerspruch
erzeugen, untersuche diesen vollständig.

Falls sich ein möglicher allgemeiner Zyklusausschluss ergibt:

1. Unterbrich nicht die wissenschaftliche Gegenprüfung.
2. Rekonstruiere den Beweis vollständig unabhängig.
3. Suche gezielt nach Gegenbeispielen.
4. Prüfe sämtliche Quantoren und Definitionsbereiche.
5. Prüfe sämtliche verwendeten Voraussetzungen.
6. Prüfe auf Zirkelschlüsse.
7. Formalisiere den Beweis möglichst vollständig in Lean.
8. Prüfe die Axiomabhängigkeiten.
9. Führe eine unabhängige Kernelprüfung durch.
10. Dokumentiere jede verbleibende Beweisverpflichtung.

Unterscheide jederzeit zwischen:

- Ausschluss einzelner Zyklusklassen.
- Allgemeinem Ausschluss zusätzlicher positiver Zyklen.
- Ausschluss unbeschränkter positiver Bahnen.
- Vollständigem Beweis der Collatz-Vermutung.

Sollte kein allgemeiner Beweis gelingen, ist dies ausdrücklich
und ohne beschönigende Formulierungen festzuhalten.

======================================================================
22. ARBEITSWEISE UND GIT-SICHERUNG
======================================================================

Arbeite dynamisch, agil, eigenständig und wissenschaftlich kritisch.

Sichere vor Beginn den vollständigen Forschungsauftrag.

Ermittle den aktuellen Git-Stand.

Der zuletzt gemeldete Abschlusscommit aus M02 lautet:

5305b9055f345f2b9fb880378f03127bccf4a887

Prüfe den tatsächlichen aktuellen Repository-Stand.

Erhalte sämtliche vorbestehenden fremden Änderungen,
unversionierten Dateien und lokalen Löschungen.

Keine fremden Änderungen überschreiben.

Keine destruktiven Git-Operationen.

Erstelle nachvollziehbare Zwischenstände und regelmäßige
Arbeitsstatusdokumente, damit die Revision bei einer technischen
Unterbrechung exakt fortgesetzt werden kann.

Nach abgeschlossenen Arbeitspaketen:

- Eigene Änderungen kontrollieren.
- Git-Commit durchführen.
- Git-Push durchführen.
- Erfolgreiche Übertragung überprüfen.
- Arbeitsstatus aktualisieren.

Zum Abschluss verbindlich prüfen:

- Lokaler HEAD.
- origin/main beziehungsweise der tatsächlich verwendete Branch.
- Direkt abgefragter entfernter Git-Commit.
- Übereinstimmung der Referenzen.
- ZIP-Integrität.
- SHA-256-Prüfsummen.
- Vollständigkeit des Archivs.
- Reproduzierbarkeit der Prüfroutinen.

Technische Einschränkungen und fehlgeschlagene Prüfungen sind
vollständig offenzulegen.

Keine externe wissenschaftliche Einreichung.

Keine Kontaktaufnahme mit externen Wissenschaftlern.

Keine ungeprüften Fehlervorwürfe gegenüber anderen Autoren
öffentlich versionieren.

======================================================================
23. ABSCHLIESSENDE WISSENSCHAFTLICHE ENTSCHEIDUNG
======================================================================

Erstelle zum Abschluss eine eindeutige Gesamtbewertung.

GRÜN:

Die geprüften Ergebnisse sind innerhalb ihrer angegebenen
Voraussetzungen mathematisch und wissenschaftlich belastbar.

GELB:

Die Ergebnisse sind grundsätzlich brauchbar, benötigen jedoch
konkrete Einschränkungen, Korrekturen oder zusätzliche Prüfungen.

ROT:

Wesentliche Ergebnisse oder Beweisketten sind fehlerhaft und
müssen vor weiterer Verwendung korrigiert oder zurückgezogen werden.

GRAU:

Die verfügbare Evidenz reicht für eine belastbare Bewertung
noch nicht aus.

Vergib diese Bewertung für jeden wesentlichen Forschungsbereich
einzeln und anschließend für den Gesamtbestand.

Gib abschließend eine begründete Empfehlung ab, ob:

A. die wissenschaftliche Publikationsvorbereitung beginnen kann,

B. zunächst eine gezielte Korrekturrunde notwendig ist,

C. zunächst eine weitere formale Verifikationsrunde notwendig ist,

D. zunächst eine unabhängige menschliche Fachbegutachtung
   erforderlich ist,

E. oder wesentliche Teile des Forschungsansatzes neu
   strukturiert werden müssen.

Mehrere Empfehlungen dürfen gleichzeitig zutreffen.

======================================================================
ABSCHLIESSENDE WEISUNG DER PROJEKTLEITUNG
======================================================================

Wir möchten wissen, was wir tatsächlich bewiesen haben.

Wir möchten wissen, welche notwendigen Bedingungen ein
hypothetischer zusätzlicher positiver Collatz-Zyklus zwingend
gleichzeitig erfüllen müsste.

Wir möchten wissen, welche dieser Bedingungen miteinander
unvereinbar sind und welche weiterhin gemeinsam erfüllbar
erscheinen.

Wir möchten wissen, welchen eigenständigen wissenschaftlichen
Beitrag unsere bisherige Arbeit tatsächlich geleistet hat.

Wir möchten weder fremde wissenschaftliche Leistungen
vereinnahmen noch eigene Fehler übersehen.

Wir möchten insbesondere verhindern, dass wir aufgrund einer
Verwechslung zwischen bekannten Zyklen, hypothetischen Zyklen,
Einzugsgebieten, periodischen Punkten und allgemeinen
Collatz-Bahnen falsche mathematische Schlussfolgerungen ziehen.

Die ursprüngliche Forschungsintuition der Projektleitung bleibt:

Die Eins besitzt eine besondere exakte Selbstreproduktion.

Für größere Zahlen entsteht eine strikt positive lokale
Skalierungsabweichung.

Die entscheidende wissenschaftliche Frage lautet, ob sämtliche
zwingenden arithmetischen und strukturellen Bedingungen gemeinsam
verhindern, dass diese Abweichung innerhalb einer endlichen
positiven Zusatzperiode vollständig kompensiert werden kann.

Diese Aussage ist ergebnisoffen zu untersuchen.

Die Aufgabe ist vollständig, selbstständig und ohne routinemäßige
Rückfragen durchzuführen.

Beginne jetzt mit der wissenschaftlichen Gesamtrevision V01.

Forschungsrunde 52 bleibt zurückgestellt.

Ende des verbindlichen Prüfauftrags.