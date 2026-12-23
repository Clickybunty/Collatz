# S02 – Wissenschaftlicher Sonderforschungsauftrag
# Arithmetische Mehrfachdifferenzen, diskrete Symmetrieverletzungen
# und universelle Überdeckung hypothetischer Collatz-Zyklen

Projektleitung: Stevan Menicanin
Wissenschaftliche Koordination und Voruntersuchung: ChatGPT
Durchführung: AG Codex
Priorität: Höchste mathematische Forschungspriorität

Repository:
https://github.com/Clickybunty/Collatz

Git Remote:
https://github.com/Clickybunty/Collatz.git

Branch: main

Letzter bestätigter S01-Abschlusscommit:
1ebb7069ca066ae63be7b33e80593d058ab8425e

======================================================================
0. VERBINDLICHE FORSCHUNGSFREIGABE
======================================================================

Hiermit wird der wissenschaftliche Sonderforschungsauftrag S02
ausdrücklich zur vollständigen Durchführung freigegeben.

Es handelt sich um einen aktiven mathematischen Forschungsauftrag
einschließlich unabhängiger Beweisprüfung, eigener Forschung,
Lean-4-Formalisierung, Axiomaudit, unabhängiger Kernelprüfung,
wissenschaftlicher Dokumentation und GitHub-Sicherung.

Arbeite selbstständig, dynamisch, agil und ohne routinemäßige
Rückfragen.

Du besitzt ausdrücklich die Freiheit, eigene mathematische
Beweisstrategien, Gegenbeispiele, Erweiterungen, Verallgemeinerungen
und alternative Verfahren zu entwickeln.

Überprüfe sämtliche Aussagen von ChatGPT unabhängig.

Keine Aussage gilt allein aufgrund ihrer Herkunft als bestätigt.

Priorisiere mathematische Korrektheit vor der Bestätigung der
Forschungshypothesen.

Eine Widerlegung ist ein vollwertiges wissenschaftliches Ergebnis.

Die wissenschaftliche Revision V01-B bleibt bei T0051 gesichert.

V01-C, V01-D, M03 und Forschungsrunde 52 bleiben zurückgestellt.

Eine externe wissenschaftliche Einreichung ist nicht freigegeben.

======================================================================
1. AUSGANGSLAGE
======================================================================

S01 hat die vollständige arithmetische Charakterisierung der
Existenz zusätzlicher positiver Collatz-Zyklen mathematisch
rekonstruiert und laut Abschlussbericht in Lean formalisiert.

Ausgangspunkt ist ein nichtleeres endliches Operationswort

w=(a₀,a₁,...,aₖ₋₁)

mit positiven ganzzahligen Halbierungstiefen.

Definiere:

S₀=0

Sᵢ=Σ_{j=0}^{i-1}aⱼ

A=Sₖ

B=Σ_{i=0}^{k-1}3^{k-1-i}2^{Sᵢ}

D=2^A-3^k.

Ein zusätzlicher positiver Collatz-Zyklus existiert genau dann,
wenn ein entsprechendes Operationswort existiert mit:

D>0

D | B

B>D.

Die ganzzahlige Staubkorn-Hypothese lautet:

D>0 ∧ B>D → B mod D ≥ 1.

Diese Aussage ist äquivalent zum allgemeinen Ausschluss
zusätzlicher positiver Collatz-Zyklen.

Die Gleichwertigkeit ist vom allgemeinen Beweis der Aussage
streng zu unterscheiden.

Der allgemeine Zyklusausschluss bleibt derzeit offen.

======================================================================
2. VERBINDLICHE EINARBEITUNG
======================================================================

Lies vor der mathematischen Hauptuntersuchung insbesondere:

- COLLATZ_S01_ABSCHLUSS.md
- UEBERGABE_AN_CHATGPT_S01.md
- COLLATZ_S01_GANZZAHLIGKEIT.md
- COLLATZ_S01_AEQUIVALENZBEWEIS.md
- COLLATZ_S01_RESTINVARIANZ.md
- COLLATZ_S01_GGT_INVARIANZ.md
- COLLATZ_S01_REDUZIERTER_NENNER.md
- COLLATZ_S01_WORTWIEDERHOLUNGEN.md
- COLLATZ_S01_GEMEINSAME_UNVEREINBARKEIT.md
- COLLATZ_S01_UNIVERSELLER_BEWEISVERSUCH.md
- COLLATZ_S01_FEHLENDES_LEMMA.md
- COLLATZ_S01_LEAN_PRUEFUNG.md
- s01/Grain.lean

Berücksichtige außerdem die relevanten früheren Arbeiten aus:

- Runde 28.
- Runde 39.
- Runde 41.
- Runde 46.
- Runde 47.
- Runde 48.
- Runde 49.
- Runde 50.
- Runde 51.
- M01 und M02.
- V01 und V01-B.

Nutze vorhandene Lean-Theoreme und Definitionen.

Die offene semantische Revision historischer Arbeiten ist zu
berücksichtigen.

Ungeprüfte historische Aussagen dürfen nicht ungekennzeichnet als
gesicherte mathematische Voraussetzungen übernommen werden.

======================================================================
3. VORUNTERSUCHUNG VON CHATGPT
======================================================================

ChatGPT hat vor diesem Forschungsauftrag mehrere eigene
mathematische Untersuchungen durchgeführt.

Das zugehörige Archiv lautet:

S02_Vorpruefung.zip

Es enthält:

- README.txt
- scan52.py
- scan17.py
- scanind.py
- treffer.csv

Die CSV-Datei enthält 428 zusätzliche Ausschlusszeugen für
Rotationsklassen, welche einer bestimmten Paarprüfung entgehen.

Falls das Archiv verfügbar ist:

- Prüfe sämtliche Dateien vollständig.
- Dokumentiere ihre Prüfsummen.
- Prüfe den Quellcode vor der Ausführung.
- Rekonstruiere sämtliche mathematischen Voraussetzungen.
- Führe die enthaltenen Programme unabhängig aus.
- Vergleiche die Resultate mit einer eigenen Implementierung.

Falls das Archiv nicht verfügbar ist, rekonstruiere die Untersuchung
vollständig anhand der folgenden Definitionen und Kontrollwerte.

Das Fehlen des Archivs darf die selbstständige Durchführung des
Forschungsauftrags nicht verhindern.

Die bisherigen Ergebnisse sind als zu überprüfende Voruntersuchung
zu behandeln.

======================================================================
4. URSPRÜNGLICHE ASYMMETRIEHYPOTHESE
======================================================================

Die Projektleitung verfolgt seit Beginn der Forschung die
Hypothese einer dauerhaft wirksamen arithmetischen Asymmetrie.

Für die Eins gilt:

3·1+1=4.

Für jedes N>1 gilt:

4N-(3N+1)=N-1>0.

Die Multiplikation mit drei und die additive Eins verändern die
bisherige Teilbarkeitsstruktur.

Für jeden positiven ungeraden Zustand gilt:

gcd(n,3n+1)=1

und damit

gcd(n,U(n))=1.

Die Primfaktoren des aktuellen Zustands können im unmittelbar
nachfolgenden ungeraden Zustand nicht erhalten bleiben.

Frühere Primfaktoren können später erneut auftreten.

Dreierteilbarkeit besitzt eine besondere irreversible Eigenschaft.

Nach einem ungeraden Collatz-Schritt kann Dreierteilbarkeit niemals
erneut auftreten.

Die Projektleitung möchte untersuchen, ob sich diese lokalen
Veränderungen der Teilbarkeitsstruktur über mehrere Zustände zu
einer globalen arithmetischen Unvereinbarkeit verbinden lassen.

Besonders relevant ist die Frage, ob eine vollständige arithmetische
Selbstreproduktion aller Zustände gleichzeitig unmöglich wird,
sobald mehrere Zustandsdifferenzen miteinander gekoppelt werden.

Diese Hypothese ist ergebnisoffen zu untersuchen.

======================================================================
5. GEMEINSAME GRUNDDEFINITIONEN AUS S01
======================================================================

Für jede zyklische Verschiebung wᵢ des Operationswortes definiere:

Bᵢ=B(wᵢ).

Verwende die in S01 bewiesene Identität:

3Bᵢ+D=2^{aᵢ}Bᵢ₊₁.

Definiere:

g=gcd(B₀,D)

q=D/g

σᵢ=Bᵢ mod D.

Prüfe beziehungsweise importiere die bereits vorhandenen Aussagen:

gcd(D,6)=1

gcd(Bᵢ,6)=1

gcd(Bᵢ,D)=g

σᵢ=0 ⇔ σⱼ=0

q=1 ⇔ D | Bᵢ

q>1 → q≥5.

Definiere zusätzlich für jede positive ganze Zahl z:

C(z)=z/(2^{v₂(z)}3^{v₃(z)}).

C(z) bezeichnet den vollständig von Zweier- und Dreierfaktoren
befreiten positiven ganzzahligen Anteil von z.

Für z=0 ist entweder eine gesonderte Definition oder eine explizite
Ausschlussvoraussetzung zu verwenden.

Die Bewertungen von null dürfen nicht unbeabsichtigt als gewöhnliche
endliche Bewertungen verwendet werden.

Untersuche:

- C(z) ist positiv für z>0.
- C(z) ist teilerfremd zu 6.
- C(C(z))=C(z).
- C(xy)=C(x)C(y) für positive x,y.
- Ist d teilerfremd zu 6, dann gilt:

  d | z ⇔ d | C(z)

  für z>0.

Formalisiere die benötigten Aussagen in Lean 4.

======================================================================
6. S02-L1 – ZYKLISCHE NACHBARVERTAUSCHUNG
======================================================================

ChatGPT hat folgende Identität vorgeschlagen.

Unterscheiden sich zwei gleich lange Operationswörter mit gleicher
Halbierungssumme ausschließlich durch die Vertauschung zweier
benachbarter Exponenten a und b an den Positionen i und i+1, dann:

B'-B=3^{k-2-i}2^{Sᵢ}(2^b-2^a).

Prüfe:

- Exakte Orientierung.
- Vorzeichen.
- Indexbedingungen.
- Randfälle.
- Zulässigkeit zyklischer Vertauschungen.

Falls beide Wörter gleichzeitig zyklische Verschiebungen desselben
Wortes sind, gilt:

g | B'-B.

Für |a-b|=1 ergibt sich:

|B'-B|=2^u3^v.

Daraus folgt:

g=1.

Prüfe zusätzlich den Fall |a-b|=2.

Hier entsteht der Faktor:

2²-1=3.

Auch dieser sollte vollständig entfernt werden können.

Untersuche allgemein:

g | C(2^{|a-b|}-1)

für unterschiedliche a und b.

Prüfe die stärkste korrekte Verallgemeinerung.

Beweise insbesondere, unter welchen Voraussetzungen daraus

q=D>1

und damit ein vollständiger Zyklusausschluss folgt.

Behandle den Sonderfall D=1 explizit.

Formalisiere die korrekten Kernaussagen in Lean.

======================================================================
7. S02-L2 – GLEICHMÄSSIG VERTEILTE OPERATIONSWÖRTER
======================================================================

ChatGPT hat eine unabhängige Herleitung für folgende Wortfamilie
vorgeschlagen:

aᵢ=⌊(i+1)A/k⌋-⌊iA/k⌋.

Damit gilt:

Sᵢ=⌊iA/k⌋.

Voraussetzungen:

k≥2

A>k

gcd(A,k)=1

D>0.

Wähle h mit:

hA≡1 mod k.

Die zyklische Verschiebung um h Positionen besitzt dann nach der
Voruntersuchung die Präfixsummen:

S'ᵢ=⌊(iA+1)/k⌋.

Damit unterscheidet sich genau eine innere Präfixsumme um eine
Einheit.

Die betroffene Position j erfüllt:

jA≡-1 mod k.

Folglich:

B'-B=3^{k-1-j}2^{Sⱼ}.

Daraus sollte unmittelbar folgen:

gcd(B,D)=1.

Überprüfe diese gesamte Argumentation unabhängig.

Untersuche die Beziehung zu:

- Mechanischen Wörtern.
- Christoffel-Wörtern.
- Balancierten Wörtern.
- Zyklischen Verschiebungen.
- Euklidischen Algorithmen.
- Diskrepanztheorie.
- Symbolischer Dynamik.
- Bereits vorhandenen Collatz-Theoremen.

Prüfe außerdem den Fall gcd(A,k)>1 und die Reduktion auf
primitive Grundwörter.

Ermittle, ob sich damit sämtliche vollständig balancierten
nichttrivialen Kandidatenwörter ausschließen lassen.

Kontrollwerte der Voruntersuchung:

3.043 Parameterpaare bei

2≤k≤100

k<A<2k

gcd(A,k)=1.

Keine Verletzung der Rotationsidentität oder Teilerfremdheit
wurde gefunden.

Zusätzliche Kontrollpaare:

(k,A)=(3,5)
(k,A)=(5,8)
(k,A)=(7,12)
(k,A)=(17,27)
(k,A)=(29,46)
(k,A)=(53,85)
(k,A)=(306,485)
(k,A)=(47468,75235).

Formalisiere das allgemeine Ergebnis möglichst vollständig in Lean.

Prüfe ausdrücklich, ob es bereits international bekannt ist.

======================================================================
8. S02-L3 – ZWEI VERÄNDERTE PRÄFIXSUMMEN
======================================================================

Betrachte zwei zyklische Verschiebungen desselben Operationswortes.

Angenommen, ihre Präfixsummen unterscheiden sich an genau zwei
Positionen i<j jeweils um eine Einheit.

Setze:

u=min(Sᵢ,S'ᵢ)

v=min(Sⱼ,S'ⱼ)

m=v-u.

Untersuche die Identität:

B'-B=
2^u 3^{k-1-j}
(εᵢ3^{j-i}+εⱼ2^m)

mit geeigneten Vorzeichen εᵢ,εⱼ∈{-1,+1}.

Daraus folgt möglicherweise:

g | |3^{j-i}±2^m|.

Untersuche insbesondere das Ausschlusskriterium:

0<|3^{j-i}±2^m|<D.

Prüfe dessen Voraussetzungen, seine Verallgemeinerung auf größere
Präfixabweichungen und seine tatsächliche zusätzliche Ausschlusskraft.

Kontrolluntersuchung von ChatGPT:

- Ausschließlich Halbierungstiefen 1 und 2.
- Wortlängen von 2 bis einschließlich 16.
- Primitive Rotationsklassen.
- D>0.
- B>D beim lexikografisch kleinsten Vertreter.

Ergebnis:

2.205 untersuchte Kandidatenklassen.

32 Ausschlüsse durch eine einzelne Präfixänderung um eins.

135 zusätzliche Ausschlüsse durch zwei entsprechende
Präfixänderungen.

167 insgesamt durch diese beiden speziellen Tests ausgeschlossene
Klassen.

2.038 durch diese Tests nicht erfasste Klassen.

Rekonstruiere die Berechnung unabhängig.

Unterscheide ausdrücklich die Nichtabdeckung durch einen Filter
von der tatsächlichen Existenz eines Zyklus.

======================================================================
9. S02-L4 – ZUSAMMENHÄNGENDE EINSER- UND ZWEIERBLÖCKE
======================================================================

Untersuche die Wortfamilie:

w=(1^r,2^s)

mit r,s≥1.

Die Hochstellung bezeichnet hier die Wiederholungsanzahl eines
Operationssymbols.

ChatGPT hat folgende Identitäten vorgeschlagen:

D=2^{r+2s}-3^{r+s}.

Bei Verschiebung der letzten Zwei an den Anfang:

B'-B=2·3^{s-1}(3^r-2^r).

Weiterhin:

gcd(B,D)=gcd(D,3^r-2^r).

Prüfe insbesondere die vollständige Gleichheit der beiden ggT
und nicht lediglich eine Teilbarkeitsrichtung.

Nutze gegebenenfalls die zusätzliche Identität:

4B=3B'+D.

Untersuche die Folgerungen:

g≤3^r-2^r

q≥D/(3^r-2^r).

Damit folgt ein Ausschluss bei:

D>3^r-2^r.

Prüfe die vorgeschlagenen Identitäten unabhängig für sämtliche
r,s≥1 mit korrekter Behandlung des Vorzeichens von D.

ChatGPT hat 10.000 Parameterkombinationen bei

1≤r,s≤100

ohne Verletzung kontrolliert.

Untersuche zusätzlich die allgemeine Familie:

w=(a^r,b^s)

mit unterschiedlichen positiven ganzzahligen Tiefen a und b.

Ermittle eine möglichst scharfe allgemeine ggT-Formel.

Prüfe die Verbindung zu bestehenden internationalen Ergebnissen
über Collatz-Zyklen mit einer begrenzten Anzahl lokaler Minima.

Prüfe außerdem die Identität:

3^6-2^6=665.

Untersuche, ob eine mathematisch relevante Verbindung zu den
historischen 665er-Phasenbedingungen besteht.

Eine bloße Übereinstimmung der Zahl 665 darf nicht als
wissenschaftlicher Zusammenhang gewertet werden.

======================================================================
10. S02-L5 – ALLGEMEINES PAARDIFFERENZENKRITERIUM
======================================================================

Für sämtliche unterschiedlichen zyklischen Zähler Bᵢ und Bⱼ
definiere:

Pᵢⱼ=C(|Bᵢ-Bⱼ|).

Unter der Annahme eines tatsächlichen ganzzahligen Zyklus müsste
gelten:

D | Pᵢⱼ.

Somit genügt bereits die Existenz eines Paares mit:

0<Pᵢⱼ<D

zum Ausschluss des Operationswortes.

Beweise dieses Kriterium allgemein und formalisiere es in Lean.

Untersuche seine genaue Beziehung zum Determinantenverfahren
aus S01.

Prüfe, welche Aussagen bereits äquivalent in früheren Arbeiten
enthalten waren.

Die universelle Überdeckung durch dieses einzelne Kriterium
wurde in der Voruntersuchung widerlegt.

Das folgende Gegenmodell ist unabhängig zu rekonstruieren.

======================================================================
11. VERBINDLICHES GEGENMODELL ZUR PAARÜBERDECKUNG
======================================================================

Operationswort:

w=(2,2,1,1,1,1,1,3,3,4,1,1,2,1,1,1,1).

Parameter:

k=17

A=27

D=2^27-3^17=5.077.565.

Erwartete zyklische Zähler, beginnend bei Index null:

B₀  = 1760545693
B₁  = 1321678661
B₂  =  992528387
B₃  = 1491331363
B₄  = 2239535827
B₅  = 3361842523
B₆  = 5045302567
B₇  = 7570492633
B₈  = 2839569433
B₉  = 1065473233
B₁₀ =  200093579
B₁₁ =  302679151
B₁₂ =  456557509
B₁₃ =  343687523
B₁₄ =  518070067
B₁₅ =  779643883
B₁₆ = 1172004607.

Für sämtliche 136 unterschiedlichen Paare wurde ermittelt:

min C(|Bᵢ-Bⱼ|)=5.983.081.

Dieser Wert ist größer als D.

Gleichzeitig gilt:

gcd(B₀,D)=1.

Das Operationswort beschreibt somit keinen zusätzlichen
ganzzahligen Collatz-Zyklus.

Es widerlegt jedoch die Behauptung, dass jede nichtganzzahlige
primitive Kandidatenstruktur über das angegebene
Paardifferenzen-Größenkriterium ausgeschlossen werden kann.

Überprüfe sämtliche Zahlen unabhängig.

Formalisiere nach Möglichkeit dieses konkrete Gegenmodell
vollständig in Lean einschließlich der endlichen Paarprüfung.

======================================================================
12. MATHEMATISCHES HAUPTLEMMA S02-L6
    DREIFACHE ARITHMETISCHE UNVEREINBARKEIT
======================================================================

Dies ist einer der wichtigsten unmittelbaren Prüfaufträge.

Betrachte drei paarweise verschiedene Rotationspositionen i,j,h.

Definiere:

Lᵢⱼₕ=Bᵢ+Bⱼ-2Bₕ.

Sämtliche Rechnungen mit möglicherweise negativen Differenzen
sind in ℤ durchzuführen.

Unter der Annahme vollständiger Teilbarkeit gilt:

D | Bᵢ
D | Bⱼ
D | Bₕ.

Daraus folgt:

D | Lᵢⱼₕ.

Da sämtliche Bᵢ ungerade und D ungerade sind, folgt zusätzlich:

2D | Lᵢⱼₕ.

Damit ergibt sich das erste Ausschlusskriterium:

0<|Lᵢⱼₕ|<2D

impliziert

D ∤ B₀.

Unter Verwendung der Zweier- und Dreierfreiheit von D folgt
das verschärfte Kriterium:

0<C(|Bᵢ+Bⱼ-2Bₕ|)<D

impliziert

D ∤ B₀.

Und damit:

B₀ mod D ≥ 1.

Beweise die vollständige Implikationskette.

Erforderlich sind mindestens folgende getrennte Lean-Theoreme:

L6a – Teilbarkeit jeder Dreierdifferenz.

L6b – Verstärkte Teilbarkeit durch 2D.

L6c – Entfernung sämtlicher Zweier- und Dreierfaktoren.

L6d – Ausschluss bei positiver bereinigter Differenz kleiner D.

L6e – Übergang zum positiven ganzzahligen Rest.

L6f – Übergang zum Ausschluss eines tatsächlichen Collatz-Zyklus
      mit dem untersuchten Operationswort.

L6g – Quantitative untere Schranke für q aus einer solchen
      Dreierdifferenz.

Untersuche insbesondere:

g | C(|Lᵢⱼₕ|)

und damit

q≥D/C(|Lᵢⱼₕ|).

Nutze eine vollständig ganzzahlige Darstellung der quantitativen
Schranke, um unnötige rationale Rundungsprobleme zu vermeiden.

Prüfe sämtliche Randfälle einschließlich L=0.

Eine verschwindende Dreierdifferenz liefert für sich genommen
keinen Ausschluss.

======================================================================
13. KONKRETER LEAN-PRÜFFALL DER DREIERDIFFERENZ
======================================================================

Verwende das Gegenmodell aus Abschnitt 11.

Setze:

i=11

j=14

h=9.

Damit:

B₁₁=302679151

B₁₄=518070067

B₉=1065473233.

Es ergibt sich:

L=B₁₁+B₁₄-2B₉

L=-1310197248.

Die vorgeschlagene exakte Zerlegung lautet:

|L|=2^9·3^3·94777.

Damit:

C(|L|)=94777.

Verglichen mit:

D=5077565.

Es gilt:

0<94777<5077565.

Somit folgt der Ausschluss durch das Dreierkriterium.

Erstelle einen vollständigen Lean-Beweis, der unmittelbar mit dem
Operationswort beginnt.

Vermeide eine Formalisierung, bei der sämtliche entscheidenden
Zählerwerte lediglich als unbelegte Voraussetzungen eingeführt
werden.

Die Zähler müssen aus dem tatsächlichen Operationswort berechnet
oder über zuvor bewiesene Identitäten ermittelt werden.

Beweise ausdrücklich:

1. Das Wort erfüllt die Grundvoraussetzungen.

2. Die Parameter k und A sind korrekt.

3. D ist korrekt.

4. Die betreffenden zyklischen Zähler sind korrekt.

5. Die Differenz ist korrekt.

6. Die Zerlegung in Zweier- und Dreierfaktoren ist korrekt.

7. Der verbleibende Kern ist strikt positiv.

8. Der verbleibende Kern ist kleiner als D.

9. Das Operationswort besitzt keine ganzzahlige Rückkehr.

10. Die tatsächliche Cycle-Definition kann dieses Operationswort
    nicht realisieren.

Prüfe jeden zentralen Abschlusssatz mit #print axioms und Nanoda.

======================================================================
14. VOLLSTÄNDIGE ENDLICHE ÜBERDECKUNG
    k=17 UND A=27
======================================================================

Dies ist das zweite mathematische Hauptziel.

Betrachte sämtliche nichtleeren Operationswörter mit:

k=17

A=27

aᵢ≥1.

Die Anzahl sämtlicher linearer Operationswörter beträgt:

binom(26,16)=5.311.735.

Da gcd(17,27)=1 gilt, besitzt jedes entsprechende Operationswort
eine primitive zyklische Periode.

Somit ergeben sich:

5.311.735/17=312.455 Rotationsklassen.

Überprüfe die vollständige Reduktion auf Rotationsklassen
mathematisch.

Insbesondere:

- Keine verlorenen Operationswörter.
- Keine mehrfach gezählten Rotationsklassen.
- Keine unzulässigen Exponentenbeschränkungen.
- Keine unberechtigte Voraussetzung einer bestimmten Wortform.
- Vollständige Behandlung aller zulässigen Halbierungstiefen.
- Exakte Behandlung der Orientierung.
- Vollständige Erfassung sämtlicher Paar- und Dreierpositionen.

Die Voruntersuchung von ChatGPT ergibt:

Gesamtzahl der Rotationsklassen:
312455.

Nach dem allgemeinen bereinigten Paardifferenzentest verbleiben:
428.

Nach dem zusätzlichen Dreiertest mit

0<|L|<2D

verbleiben:
13.

Nach vollständiger Zweier- und Dreierbereinigung der
Dreierdifferenzen verbleiben:
0.

Damit wurden folgende zusätzliche Ausschlüsse ermittelt:

312027 durch den Paartest.

415 weitere durch die unbereinigte Dreierdifferenz mit
Paritätsverschärfung.

13 weitere durch die vollständige Bereinigung.

428 insgesamt zusätzlich durch die Dreierprüfung.

Prüfe sämtliche Werte unabhängig.

Untersuche zusätzlich separat:

- Wie viele Klassen erfasst das Dreierkriterium allein?
- Wie viele Klassen werden ausschließlich durch den Paartest erfasst?
- Wie viele Klassen werden durch beide Verfahren erfasst?
- Welche Klassen benötigen tatsächlich die vollständige
  Zweier- und Dreierbereinigung?
- Wie groß sind die minimalen Ausschlusszeugen?
- Welche Positionen treten besonders häufig auf?
- Welche Wortstrukturen entgehen der Paarprüfung?
- Welche gemeinsamen Eigenschaften besitzen die letzten 13 Fälle?

Erstelle vollständige reproduzierbare Prüfdaten.

======================================================================
15. LEAN-FORMALISIERUNG DER VOLLSTÄNDIGEN ENDLICHEN PRÜFUNG
======================================================================

Das dritte zentrale Ziel besteht darin, den endlichen Ausschluss

k=17 und A=27

vollständig formal überprüfbar zu machen.

Untersuche dafür mehrere technische Möglichkeiten:

- Rekursive vollständige Erzeugung positiver Kompositionen.
- Formal bewiesene Rotationsreduktion.
- Zertifizierte Aufteilung in Teilbereiche.
- Kompakte Ausschlusszeugen.
- Reflektierende Beweisverfahren.
- Verifizierte Entscheidungsverfahren.
- Formal bewiesene vollständige Abdeckung durch Zertifikate.
- Verwendung bereits vorhandener Lean-Lemmata aus S01.

Eine externe CSV-Datei mit den 428 Zeugen darf nicht ohne
Vollständigkeitsnachweis als vollständiger Ausschlussbeweis
verwendet werden.

Die ausgeschlossenen 312.027 übrigen Klassen müssen ebenfalls
mathematisch oder formal nachvollziehbar abgedeckt sein.

Prüfe unterschiedliche Formalisierungsstrategien hinsichtlich:

- Kernelvertrauen.
- Laufzeit.
- Speicherbedarf.
- Zertifikatsgröße.
- Wiederholbarkeit.
- Unabhängiger Nanoda-Prüfbarkeit.

Falls eine vollständige Erschöpfung innerhalb Lean technisch
aufwendig ist, suche nach einer kürzeren mathematischen Reduktion.

Eine bereits bestehende größere Periodenuntergrenze darf als
unabhängiger Vergleich verwendet werden.

Sie darf nicht die Untersuchung der tatsächlichen
Paar- und Dreierüberdeckung ersetzen.

Unterscheide ausdrücklich folgende Ergebnisse:

A. Allgemeines formal bewiesenes Ausschlusskriterium.

B. Formal bestätigter konkreter Einzelzeuge.

C. Formal bestätigte 428 zusätzliche Ausschlusszeugen.

D. Vollständig formal bestätigte Überdeckung sämtlicher 312.455
   Rotationsklassen durch die vorgeschlagenen Kriterien.

E. Ausschluss des Parameterpaares durch einen anderen,
   bereits bekannten stärkeren Satz.

Jede dieser fünf Leistungen besitzt einen eigenen Nachweisstatus.

======================================================================
16. ALLGEMEINE DREIER-ÜBERDECKUNGSHYPOTHESE
======================================================================

Dies ist das zentrale offene mathematische Forschungsziel.

Untersuche folgende Hypothese für primitive Operationswörter
der Länge k≥3 mit D>0 und B>D:

Es existieren drei paarweise verschiedene Rotationspositionen
i,j,h, für die gilt:

0<C(|Bᵢ+Bⱼ-2Bₕ|)<D.

Formuliere zusätzlich die auf sämtliche Bᵢ>D beschränkte Variante.

Prüfe beide Varianten getrennt.

Untersuche zunächst gezielt mögliche Gegenbeispiele.

Priorisiere:

- Besonders kleine positive Potenzdifferenzen relativ zu 2^A.
- Gute rationale Approximationen von log₂3.
- Kandidaten ohne geeignete kontrahierende Blockzerlegung.
- Lange primitive Operationswörter.
- Hochgradig unregelmäßige Operationsfolgen.
- Große rationale Vergleichsmodelle.
- Kandidaten mit großen Rohabständen zwischen Zählern.
- Kandidaten mit besonders wenigen kurzen Präfixverschiebungen.

Verwende insbesondere die historischen Parameterpaare:

(17,27)
(29,46)
(41,65)
(306,485)
(47468,75235)

sowie eigenständig bestimmte weitere kritische Parameter.

Nutze bei großen Kandidaten effiziente Suchverfahren.

Behaupte bei Stichproben niemals vollständige Erschöpfung.

Falls die Hypothese widerlegt wird:

- Ermittle ein möglichst kleines Gegenmodell.
- Verifiziere sämtliche relevanten Dreierkombinationen.
- Bestimme die Ursache des Versagens.
- Untersuche eine Kombination mit S01-Blockschranken.
- Entwickle eine verbesserte Hypothese.
- Erhalte sämtliche erfolgreich bewiesenen Spezialfälle.

Falls kein Gegenmodell gefunden wird:

- Versuche eine mathematische Verallgemeinerung.
- Untersuche unabhängige Existenzargumente.
- Identifiziere die erste fehlende Beweisverpflichtung.

======================================================================
17. DISKRETE DIFFERENTIALRECHNUNG UND PASCALSCHES DREIECK
======================================================================

Die neue Dreierbedingung besitzt eine unmittelbare Verbindung
zur diskreten Differentialrechnung.

Für aufeinanderfolgende Zustände gilt:

ΔBᵢ=Bᵢ₊₁-Bᵢ

Δ²Bᵢ=Bᵢ₊₂-2Bᵢ₊₁+Bᵢ.

Allgemein:

ΔʳBᵢ=
Σ_{j=0}^r (-1)^{r-j} binom(r,j) Bᵢ₊ⱼ.

Untersuche die Koeffizientenfolgen:

(1,-1)

(1,-2,1)

(1,-3,3,-1)

(1,-4,6,-4,1)

und höhere Differenzen.

Berücksichtige die historischen Forschungsintuitionen der
Projektleitung zu:

- Differentialrechnung.
- Integralrechnung.
- Wachstumskurven.
- Geometrischer Asymmetrie.
- Wiederkehrenden organischen Mustern.
- Erhaltungssätzen.
- Permanenter Plus-eins-Verschiebung.
- Harmonischen Reihen.

Untersuche mathematisch:

1. Welche Differenzen besitzen automatisch zusätzliche
   Teilbarkeiten durch Zweierpotenzen?

2. Welche Differenzen besitzen automatisch zusätzliche
   Teilbarkeiten durch Dreierpotenzen?

3. Welche Rolle spielen die Primfaktorbewertungen der
   Binomialkoeffizienten?

4. Lassen sich höhere Differenzen durch kleinere
   Operationsfenster ausdrücken?

5. Können die Koeffizienten des Pascalschen Dreiecks
   einen zusätzlichen Ausschlussgewinn erzeugen?

6. Welche Unterschiede bestehen zwischen aufeinanderfolgenden
   und frei gewählten Positionen?

7. Können feste Differenzenordnungen sämtliche primitiven
   Kandidaten abdecken?

8. Muss die benötigte Differenzenordnung mit k wachsen?

9. Gibt es geeignete gewichtete Differenzen, deren Größe
   unabhängig vom angenommenen Ausschluss beschränkt werden kann?

10. Welche dieser Verfahren entsprechen lediglich bereits
    bekannten Teilbarkeitstests?

Entwickle eigene mathematische Varianten.

======================================================================
18. ALLGEMEINE GANZZAHLIGE LINEARKOMBINATIONEN
======================================================================

Definiere für einen ganzzahligen Koeffizientenvektor λ:

L(λ)=Σᵢ λᵢBᵢ.

Unter der Annahme q=1 gilt:

D | L(λ).

Für L(λ)≠0 folgt:

D | C(|L(λ)|).

Damit genügt:

0<C(|L(λ)|)<D.

Untersuche die Einschränkungen:

Σλᵢ=0

max |λᵢ|≤M

Anzahl nichtverschwindender Koeffizienten ≤r.

Prüfe insbesondere kleine, strukturell vorgegebene
Koeffizientenmengen.

Untersuche, ob sich ein allgemeiner Satz über die Existenz
geeigneter kleiner Linearkombinationen herleiten lässt.

Berücksichtige dabei:

- Additive Kombinatorik.
- Schubfachprinzip.
- Ganzzahlige Gitter.
- Affine Abhängigkeiten.
- Diskrete Konvexität.
- Summen- und Differenzmengen.
- Extremalprinzipien.
- Diskrepanztheorie.
- Zyklische Symmetrien.
- Primzahlbewertungen.
- Endliche Differenzen.

Prüfe ausdrücklich die Gefahr der Zirkularität.

Beliebig gewählte ganzzahlige Koeffizienten ermöglichen über
Bézout-Identitäten möglicherweise lediglich eine erneute Berechnung
des bereits bekannten größten gemeinsamen Teilers.

Ein mathematischer Zusatzgewinn erfordert unabhängige
Koeffizientenschranken, strukturelle Existenzargumente oder
anderweitig begründete Einschränkungen.

======================================================================
19. VOLLSTÄNDIGE FORMALISIERUNG DER OFFENEN S01-BLOCKSCHRANKE
======================================================================

Die Projektleitung beauftragt ausdrücklich die weitere Bearbeitung
der bislang offenen quantitativen Formalisierung aus S01.

Prüfe und formalisiere insbesondere:

q(max Cⱼ-min Cⱼ)≥2s²

sowie die stärkere allgemeine Wiederholungsschranke für h gleiche
aufeinanderfolgende Blöcke.

Berücksichtige auch die Erweiterung auf ungleich lange
kontrahierende Blöcke:

q bⱼ R ≥ 2sⱼ^h.

Prüfe die vollständigen Voraussetzungen anhand der
S01-Originaldokumentation.

Formalisiere insbesondere die bereits mathematisch ausgeschlossene
unendliche Familie:

w=(1,1,3)^m(2)

für m≥1.

Ziel:

q≥32^m/7.

Prüfe zusätzlich:

D=4·32^m-3·27^m

5B-19D=-14·32^m

und die genaue ggT-Klassifizierung:

g=7 für m≡3 mod 6

g=1 andernfalls.

Untersuche die stärkste technisch und mathematisch sinnvoll
formalisierbare allgemeine Fassung.

Dokumentiere verbleibende Formalisierungspflichten ausdrücklich.

======================================================================
20. GEMEINSAME ÜBERDECKUNG ALLER BISHERIGEN VERFAHREN
======================================================================

Erstelle eine gemeinsame Ausschlusshierarchie.

Mindestens:

A. Bestehende elementare Restklassenbedingungen.

B. Bestehende Minimum- und Maximumsbedingungen.

C. S01-Blockschranken.

D. S01-Determinantenverfahren.

E. Gleichmäßig verteilte Operationswörter.

F. Zyklische Nachbarvertauschungen.

G. Eine veränderte Präfixsumme.

H. Zwei veränderte Präfixsummen.

I. Allgemeine Paardifferenzen.

J. Dreierkombinationen mit Parität.

K. Vollständig bereinigte Dreierkombinationen.

L. Höhere diskrete Differenzen.

M. Weitere eigenständig entwickelte Verfahren.

Untersuche jedes Verfahren zunächst isoliert.

Untersuche danach die Kombination aller mathematisch bestätigten
Verfahren.

Erstelle eine Überdeckungsmatrix mit:

- Anzahl untersuchter Kandidaten.
- Anzahl isolierter Ausschlüsse.
- Anzahl zusätzlicher Ausschlüsse.
- Überschneidungen.
- Redundanzen.
- Minimalen unverzichtbaren Verfahrenskombinationen.
- Verbleibenden Kandidaten.
- Strukturellen Eigenschaften der Restklassen.

Die Reihenfolge der Filter darf nicht zu irreführenden Aussagen
über die tatsächliche Stärke einzelner Verfahren führen.

Untersuche deshalb zusätzlich Weglassproben und alternative
Filterreihenfolgen.

======================================================================
21. EIGENSTÄNDIGER ALLGEMEINER BEWEISVERSUCH
======================================================================

Versuche unabhängig von den vorgeschlagenen Methoden einen
allgemeinen Überdeckungssatz zu entwickeln.

Das gewünschte Ergebnis lautet:

Für jedes primitive positive Operationswort mit D>0 und B>D
existiert mindestens ein mathematisch bewiesenes Ausschlusskriterium.

Falls dieser Satz gelingt, folgt:

B mod D ≥ 1.

Damit:

gcd(B,D)<D.

Damit:

q>1.

Damit ist ein zusätzlicher positiver ganzzahliger Collatz-Zyklus
ausgeschlossen.

Prüfe jede einzelne Implikation.

Berücksichtige ausdrücklich, dass ein solcher Beweis weiterhin
vom Ausschluss unbeschränkter positiver Bahnen zu unterscheiden ist.

Falls ein vollständiger allgemeiner Beweis möglich erscheint:

- Rekonstruiere ihn unabhängig.
- Versuche ihn gezielt zu widerlegen.
- Prüfe sämtliche Quantoren.
- Prüfe sämtliche Randfälle.
- Prüfe sämtliche Voraussetzungen.
- Prüfe auf Zirkelschlüsse.
- Formalisiere ihn vollständig in Lean.
- Prüfe sämtliche transitiven Axiomabhängigkeiten.
- Führe eine unabhängige Kernelprüfung durch.
- Erstelle einen separaten wissenschaftlichen Beweisbericht.

Kein vollständiger Beweis darf aufgrund numerischer Evidenz,
statistischer Häufigkeit oder lediglich fehlender Gegenbeispiele
behauptet werden.

======================================================================
22. VERBINDLICHES LEAN- UND AXIOMPRÜFVERFAHREN
======================================================================

Sämtliche neuen mathematischen Hauptlemmata sind möglichst
vollständig in Lean 4 zu formalisieren.

Verwende bestehende Projektdefinitionen und etablierte
Beweisverbindungen.

Die zugelassenen Standardaxiome sind:

propext

Classical.choice

Quot.sound

Diese drei Standardaxiome dürfen verwendet werden.

Es besteht keine Verpflichtung, alle drei künstlich einzusetzen.

Prüfe für jedes neue zentrale Theorem:

#print axioms

Untersuche zusätzlich die vollständigen transitiven
Axiomabhängigkeiten.

Verboten sind:

- sorry.
- admit.
- sorryAx.
- Unbegründete benutzerdefinierte Axiome.
- Versteckte Einführung der Zielhypothese.
- Ungeprüfte externe Beweisannahmen.
- Unbeabsichtigte widersprüchliche Voraussetzungen.
- Künstlich trivialisierte Definitionsbereiche.

Prüfe explizit:

- Unterschied zwischen Nat und Int.
- Negative Differenzen.
- Abgeschnittene Subtraktion.
- Division durch null.
- Restbildung.
- Bewertungen von null.
- Leere Operationswörter.
- Zyklische Indexgrenzen.
- Wiederholte Positionen.
- Primitive und nichtprimitive Wörter.

Führe einen sauberen vollständigen Projektneuaufbau durch.

Prüfe die neuen Theoreme unabhängig mit Nanoda, soweit technisch
möglich.

Führe Negativkontrollen durch, bei denen tatsächlich benötigte
Axiome oder Beweisabhängigkeiten gezielt entfernt werden.

Dokumentiere genau, welche Aussagen vom Lean-Kernel und welche
zusätzlich vom unabhängigen Kernel bestätigt wurden.

Prüfe außerdem die semantische Übereinstimmung jedes zentralen
Lean-Theorems mit seiner mathematischen Prosaaussage.

Eine erfolgreiche Kompilierung allein genügt nicht.

======================================================================
23. INTERNATIONALE LITERATUR- UND NEUHEITSPRÜFUNG
======================================================================

Untersuche gezielt internationale Vorarbeiten zu:

- Collatz cycle equations.
- Böhm-Sontacchi parametrization.
- Rational Collatz cycles.
- Collatz exponent vectors.
- Cyclic permutations.
- Christoffel words.
- Balanced words.
- Mechanical words.
- Parity vectors.
- Collatz divisibility criteria.
- Collatz cycle determinants.
- Finite differences.
- Higher-order differences.
- Binomial coefficients and Collatz dynamics.
- Additive combinatorics in Collatz problems.
- Common denominators in rational cycles.
- Periodic points of generalized 3x+c maps.
- Formal verification of Collatz cycle exclusions.

Prüfe Originalquellen, genaue Satznummern, Veröffentlichungsdaten
und tatsächliche mathematische Übereinstimmungen.

Unterscheide:

- Bekanntes Ergebnis.
- Unabhängige Wiederentdeckung.
- Alternative Beweisführung.
- Anwendung eines bekannten Prinzips.
- Quantitative Erweiterung.
- Neue Kombination bekannter Verfahren.
- Eigenständige Lean-Formalisierung.
- Potenziell neues mathematisches Ergebnis.
- Ungeklärte internationale Priorität.

Insbesondere ist zu untersuchen, ob die vorgeschlagenen
Dreierkombinationen bereits unmittelbar aus bekannten
Determinanten- oder Teilbarkeitsverfahren folgen.

Keine ungesicherte internationale Erstentdeckung behaupten.

======================================================================
24. VERBINDLICHE ABSCHLUSSFRAGEN
======================================================================

Beantworte sämtliche folgenden Fragen einzeln.

01. Ist die Nachbarvertauschungsformel korrekt?

02. Gilt der Ausschluss bei Exponentendifferenz eins?

03. Gilt er auch bei Exponentendifferenz zwei?

04. Ist die Herleitung für gleichmäßig verteilte Wörter korrekt?

05. Sind sämtliche entsprechenden primitiven Wortfamilien
    ausgeschlossen?

06. Ist die Formel für zwei veränderte Präfixsummen korrekt?

07. Lassen sich die 2.205 historischen Kontrollklassen reproduzieren?

08. Ist die ggT-Formel für zusammenhängende Einser- und
    Zweierblöcke korrekt?

09. Welche Verallgemeinerung gilt für beliebige Blocktiefen?

10. Besteht eine substanzielle Verbindung zur Zahl 665?

11. Ist das allgemeine Paardifferenzenkriterium korrekt?

12. Ist das vorgeschlagene Gegenmodell zur Paarüberdeckung korrekt?

13. Ist sein kleinster bereinigter Paarwert tatsächlich 5.983.081?

14. Ist das allgemeine Dreierdifferenzenkriterium mathematisch
    vollständig korrekt?

15. Ist es vollständig in Lean formalisiert?

16. Ist der konkrete Dreierzeuge mit dem Kern 94.777 korrekt?

17. Ist dieser konkrete Ausschluss vollständig durch Lean bestätigt?

18. Ist die Anzahl von 5.311.735 linearen Operationswörtern korrekt?

19. Ist die Reduktion auf 312.455 Rotationsklassen vollständig?

20. Bleiben nach der Paarprüfung tatsächlich 428 Klassen übrig?

21. Bleiben nach dem Paritäts-Dreiertest tatsächlich 13 Klassen?

22. Werden sämtliche letzten 13 Klassen durch die vollständige
    Bereinigung ausgeschlossen?

23. Ist die vollständige Überdeckung formal bewiesen?

24. Welche Teile beruhen weiterhin auf externen Berechnungen?

25. Kann die Dreierprüfung allein sämtliche untersuchten
    Rotationsklassen ausschließen?

26. Existiert ein Gegenmodell zur universellen Dreierhypothese?

27. Welches ist das kleinste bestätigte Gegenmodell?

28. Welche strukturelle Ursache besitzt ein mögliches Scheitern?

29. Besitzen höhere diskrete Differenzen zusätzliche Beweiskraft?

30. Welche Rolle spielt das Pascalsche Dreieck tatsächlich?

31. Lassen sich unabhängige allgemeine Koeffizientenschranken
    entwickeln?

32. Welche Ergebnisse sind bereits international bekannt?

33. Welche Ergebnisse stellen eigenständige Erweiterungen dar?

34. Ist die quantitative S01-Blockschranke nun vollständig
    formalisiert?

35. Ist die Familie (1,1,3)^m(2) vollständig formal ausgeschlossen?

36. Welche Kombination besitzt die größte nachgewiesene
    Ausschlusswirkung?

37. Welche Wortfamilien bleiben weiterhin unerfasst?

38. Ist ein allgemeiner Überdeckungssatz gelungen?

39. Ist der allgemeine Ausschluss zusätzlicher positiver
    Collatz-Zyklen gelungen?

40. Welche exakte mathematische Beweisverpflichtung verbleibt?

41. Welche Verbindung zur ursprünglichen Staubkorn-Hypothese
    konnte tatsächlich bewiesen werden?

42. Welche weiteren eigenen Forschungsansätze empfiehlst du?

======================================================================
25. VERBINDLICHE ERGEBNISDOKUMENTATION
======================================================================

Erstelle mindestens folgende wissenschaftlich substanzielle
Dokumente:

01. COLLATZ_S02_ABSCHLUSS.md
02. COLLATZ_S02_ARBEITSSTATUS.md
03. COLLATZ_S02_GRUNDDEFINITIONEN.md
04. COLLATZ_S02_VORUNTERSUCHUNG_CHATGPT.md
05. COLLATZ_S02_NACHBARVERTAUSCHUNG.md
06. COLLATZ_S02_BALANCIERTE_WOERTER.md
07. COLLATZ_S02_PRAEFIXDIFFERENZEN.md
08. COLLATZ_S02_BLOCKFAMILIEN.md
09. COLLATZ_S02_PAARDIFFERENZEN.md
10. COLLATZ_S02_GEGENMODELL_PAAR.md
11. COLLATZ_S02_DREIERDIFFERENZEN.md
12. COLLATZ_S02_KONKRETER_LEAN_PRUEFFALL.md
13. COLLATZ_S02_312455_ROTATIONSKLASSEN.md
14. COLLATZ_S02_428_ZUSATZAUSSCHLUESSE.md
15. COLLATZ_S02_LETZTE_13_KLASSEN.md
16. COLLATZ_S02_UNIVERSELLE_DREIERHYPOTHESE.md
17. COLLATZ_S02_DISKRETE_DIFFERENTIALRECHNUNG.md
18. COLLATZ_S02_PASCALSCHES_DREIECK.md
19. COLLATZ_S02_LINEARKOMBINATIONEN.md
20. COLLATZ_S02_BLOCKSCHRANKE_S01.md
21. COLLATZ_S02_GEMEINSAME_UEBERDECKUNG.md
22. COLLATZ_S02_ALLGEMEINER_BEWEISVERSUCH.md
23. COLLATZ_S02_WIDERLEGUNGSPRUEFUNG.md
24. COLLATZ_S02_LEAN_PRUEFUNG.md
25. COLLATZ_S02_AXIOMAUDIT.md
26. COLLATZ_S02_NANODA_PRUEFUNG.md
27. COLLATZ_S02_LITERATURVERGLEICH.md
28. COLLATZ_S02_EIGENSTAENDIGKEIT.md
29. COLLATZ_S02_FEHLENDES_LEMMA.md
30. COLLATZ_S02_ENTSCHEIDUNGSFRAGEN.md
31. COLLATZ_S02_ALLGEMEINVERSTAENDLICH.md
32. UEBERGABE_AN_CHATGPT_S02.md

Zusätzlich:

- Sämtliche Lean-Quellen.
- Reproduzierbare unabhängige Prüfprogramme.
- Exakte Ausschlusszeugen.
- Vollständige Überdeckungsmatrix.
- Maschinenlesbare Ergebnisdatensätze.
- Gegenmodellkatalog.
- Axiomprotokolle.
- Kernelprüfprotokolle.
- Literaturverzeichnis.
- Abhängigkeitsgraph.
- Dateimanifest.
- SHA-256-Prüfsummen.

Erstelle nach Möglichkeit drei getrennte Archive:

COLLATZ_S02_DOKUMENTATION.zip

COLLATZ_S02_LEAN_VERIFIKATION.zip

COLLATZ_S02_MANUSKRIPTE.zip

Erstelle ein wissenschaftliches Kernmanuskript in deutscher und
englischer Sprache einschließlich LaTeX-Quellen und PDF.

Alle Manuskripte müssen den tatsächlichen mathematischen
Verifikationsstatus transparent wiedergeben.

======================================================================
26. GIT-SICHERUNG UND UNTERBRECHUNGSSCHUTZ
======================================================================

Verwende ausschließlich das autorisierte Forschungsrepository:

https://github.com/Clickybunty/Collatz.git

Branch main.

Nutze die bestehende lokale Git-Konfiguration und vorhandene
Authentifizierung.

Verwende für projektbezogene Git-Operationen keinen zusätzlichen
ChatGPT-GitHub-Connector, sofern die lokale Git-Konfiguration
ausreicht.

Prüfe zunächst:

git remote -v
git branch --show-current
git status
git rev-parse HEAD
git ls-remote origin refs/heads/main

Sichere den vollständigen Forschungsauftrag vor Beginn.

Erhalte sämtliche bestehenden fremden Änderungen,
unversionierten Dateien und lokalen Löschungen.

Erhalte sämtliche bisherigen Forschungsstände einschließlich:

- V01-B bei T0051.
- S01 einschließlich seiner Verifikationsdaten.
- Historische Revisionswarteschlangen.
- Offene Formalisierungspflichten.

Keine destruktiven Git-Befehle.

Kein Force-Push.

Keine eigenmächtigen Änderungen des Kontos oder Remote-Ziels.

Erstelle regelmäßige Zwischencommits und Pushes.

Dokumentiere den Arbeitsfortschritt so, dass bei einer technischen
Unterbrechung sämtliche Arbeiten unmittelbar fortgesetzt werden
können.

Verifiziere abschließend:

- Lokalen HEAD.
- origin/main.
- Direkt abgefragten entfernten Git-Commit.
- Übereinstimmung der Commit-Hashes.
- ZIP-Integrität.
- SHA-256-Prüfsummen.
- Vollständigkeit sämtlicher Archive.
- Reproduzierbarkeit der wichtigsten Berechnungen.
- Erhaltung fremder Änderungen.
- Erhaltung der zurückgestellten Revisionsstände.

Keine externe wissenschaftliche Einreichung.

Keine Kontaktaufnahme mit externen Wissenschaftlern.

======================================================================
27. ABSCHLIESSENDE WEISUNG DER PROJEKTLEITUNG
======================================================================

Die zentrale Erkenntnis der Voruntersuchung lautet:

Eine Eigenschaft, die bei der gemeinsamen Untersuchung zweier
Zustände keinen Widerspruch erzeugt, kann bei der gleichzeitigen
Betrachtung dreier Zustände eine zwingende arithmetische
Unvereinbarkeit ergeben.

ChatGPT hat für das vollständige Parameterpaar k=17 und A=27
eine entsprechende Kontrolluntersuchung durchgeführt.

428 Rotationsklassen entgingen einer bestimmten
Paardifferenzenprüfung.

Sämtliche 428 wurden durch die zusätzliche Betrachtung von
Dreierkombinationen ausgeschlossen.

Diese Ergebnisse sind unabhängig zu verifizieren.

Die Projektleitung möchte insbesondere wissen, ob die
ursprüngliche Vorstellung einer permanenten arithmetischen
Asymmetrie durch gemeinsame Differenzen mehrerer Zustände in
einen allgemeinen mathematischen Widerspruch überführt werden kann.

Das zentrale Fernziel bleibt:

D>0 ∧ B>D → B mod D≥1.

Der unmittelbare verbindliche Auftrag besteht zunächst in der
vollständigen mathematischen und formalen Absicherung der bereits
konkret vorliegenden Ausschlusskriterien.

Ein erfolgreich bewiesener Spezialfall ist als solcher wertvoll,
auch wenn der allgemeine Überdeckungssatz offen bleibt.

Versuche anschließend eigenständig, die verbleibende mathematische
Lücke zu schließen.

Entwickle eigene Forschungsansätze.

Suche aktiv nach Gegenbeispielen.

Überprüfe sämtliche Voraussetzungen.

Prüfe deine eigenen Ergebnisse mindestens ebenso kritisch wie die
Vorschläge der Projektleitung und von ChatGPT.

Falls ein allgemeiner Beweis nicht gelingt, erwarte ich eine
präzise wissenschaftliche Einordnung der stärksten erreichten
Ergebnisse und der nächsten konkreten Beweisverpflichtung.

Arbeite vollständig und selbstständig ohne routinemäßige Rückfragen.

Beginne jetzt mit der wissenschaftlichen Sonderforschungsrunde S02.

Ende des verbindlichen Forschungsauftrags.======================================================================
28. VERBINDLICHE ERGÄNZUNG – ÜBERGEORDNETES MATHEMATISCHES BEWEISZIEL
======================================================================

Der allgemeine Ausschluss zusätzlicher positiver Collatz-Zyklen
bleibt gegenwärtig offen und soll im Rahmen dieses Forschungsauftrags
ausdrücklich zu beweisen versucht werden.

Die Verifikation der bisherigen mathematischen Erkenntnisse,
Ausschlusskriterien und Kontrollrechnungen bildet die Grundlage
dieses Forschungsauftrags.

Das übergeordnete wissenschaftliche Ziel ist die Entwicklung eines
allgemeingültigen, von der Größe des Ausgangswertes und der Länge
der Operationsfolge unabhängigen mathematischen Beweises für die
Unmöglichkeit zusätzlicher positiver Collatz-Zyklen.

Insbesondere soll versucht werden, die universelle Aussage

D>0 ∧ B>D → B mod D≥1

vollständig mathematisch herzuleiten und anschließend formal
in Lean 4 zu verifizieren.

Das angestrebte Ergebnis ist der Nachweis, dass kein hypothetischer
zusätzlicher positiver Collatz-Zyklus sämtliche für seine Existenz
zwingend erforderlichen mathematischen Bedingungen gleichzeitig
erfüllen kann.

Hierfür sind sämtliche bisherigen Forschungsergebnisse, die neu
entwickelten Ausschlussverfahren sowie eigenständig entwickelte
mathematische Ansätze gemeinsam heranzuziehen.

Der Forschungsauftrag endet nicht automatisch mit der erfolgreichen
Verifikation der bereits vorliegenden Spezialfälle.

Versuche darüber hinaus aktiv:

1. Sämtliche verbliebenen Operationsklassen mathematisch zu erfassen.

2. Eine universelle Überdeckung durch die vorhandenen und neu
   entwickelten Ausschlusskriterien zu beweisen.

3. Die unvermeidbare Existenz einer strikt positiven ganzzahligen
   Restabweichung nachzuweisen.

4. Einen allgemeinen Widerspruch aus den zwingenden Voraussetzungen
   eines hypothetischen Zusatzzyklus herzuleiten.

5. Die ursprüngliche Asymmetrie- und Staubkorn-Hypothese der
   Projektleitung in einen vollständigen mathematischen Beweis
   zu überführen.

6. Alternative eigenständige Beweiswege zu entwickeln, falls die
   vorgeschlagenen Verfahren ihre mathematischen Grenzen erreichen.

Sollte der allgemeine Zyklusausschluss gelingen, ist unmittelbar
anschließend zu untersuchen, ob die gewonnenen Erkenntnisse auch
auf den Ausschluss unbeschränkter positiver Collatz-Bahnen
übertragen werden können.

Das übergeordnete Gesamtziel bleibt die vollständige mathematische
Bestätigung der Collatz-Vermutung:

Für jede positive natürliche Zahl n existiert eine endliche Anzahl
von Collatz-Operationen k, sodass

T^k(n)=1.

Beide notwendigen Teilprobleme sind getrennt zu behandeln:

TEILPROBLEM A:
Ausschluss sämtlicher zusätzlicher positiver Collatz-Zyklen.

TEILPROBLEM B:
Ausschluss sämtlicher unbeschränkter positiver Collatz-Bahnen.

Ein erfolgreicher allgemeiner Zyklusausschluss wäre bereits ein
eigenständiges bedeutendes mathematisches Ergebnis.

Die vollständige Collatz-Vermutung darf erst dann als bewiesen
bezeichnet werden, wenn beide Teilprobleme vollständig gelöst sind
oder ein direkter Beweis die Gesamtaussage anderweitig herleitet.

Jeder mögliche Durchbruch ist vollständig unabhängig zu überprüfen,
gezielt zu widerlegen zu versuchen, mathematisch zu rekonstruieren
und möglichst vollständig in Lean 4 einschließlich Axiomaudit und
unabhängiger Nanoda-Kernelprüfung abzusichern.

Die Projektleitung erteilt ausdrücklich die wissenschaftliche
Freiheit, über sämtliche bisherigen Forschungsvorschläge
hinauszugehen und eigenständig neue Lösungswege zu entwickeln.

Arbeite ergebnisoffen, ambitioniert, wissenschaftlich kritisch
und mit dem ausdrücklichen Ziel eines vollständigen Beweises.

Ein bislang ungelöstes mathematisches Problem ist kein Grund,
einen begründeten Beweisversuch vorzeitig abzubrechen.

Die Offenheit des Problems darf zugleich niemals durch eine
unbewiesene Annahme oder eine überhöhte Ergebnisinterpretation
verdeckt werden.

Priorisiere die tatsächliche mathematische Problemlösung vor
der bloßen Produktion weiterer Forschungsdokumente.

Diese Ergänzung ist verbindlicher Bestandteil des
Sonderforschungsauftrags S02.
======================================================================