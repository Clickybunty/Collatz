# Wissenschaftliche Forschungsberatung zur Jubiläumsrunde 50

Projektleitung Stevan Menicanin · Beratungsstand nach 49 Runden · [Ausgangsrevision 1211cc1](https://github.com/Clickybunty/Collatz/commit/1211cc12cca7dd6e10705620b0123d51659463b9)

**Meine Entscheidungsempfehlung.** Beide Ausnahmearten gemeinsam über Besuche der Klasse 20 modulo 27 untersuchen. Für Zyklen behält die gekoppelte Restwortprüfung aus Runde 49 die höchste operative Priorität. Die Verschiebung auf $n+1$ macht die Beiträge einzelner Schritte besonders klar. Einen universellen Abstieg begründet sie bisher nicht. Runde 50 wurde nicht begonnen.

[Flipper und Wachstum](COLLATZ_RUNDE50_FLIPPER_HYPOTHESE.md) · [Bilanz und Korridor](COLLATZ_RUNDE50_ENERGIEBILANZ.md) · [Mathematische Anlage mit Kontrollcode](COLLATZ_RUNDE50_MATHEMATISCHE_ANLAGE.md) · [Prioritäten, Lemmaplan und Auftragsentwurf](COLLATZ_RUNDE50_STRATEGIEVORSCHLAG.md) · [Literatur und Publikationsplan](COLLATZ_RUNDE50_PUBLIKATIONSSTRATEGIE.md)

## Status der Aussagen

|Kennzeichnung|Geltung|
|---|---|
|Bereits formal bewiesen|Ausschließlich die mit Namen bzw. Projektverweis ausgewiesenen früheren Lean-Sätze in ihrer tatsächlichen Signatur|
|Mathematisch hergeleitet|Die Rechnungen zu Bilanz, Block, Wiederbesuchen und Merkmalsgrenze sind Beweise auf Papier, vorbehaltlich weiterer Begutachtung|
|Unabhängig kontrolliert|Drei Korridorgrenzen über ganze Potenzen, gemeinsames Restbeispiel über vollständige kleine Wortliste und 30 Blockproben über direkte T-Iteration|
|Vorläufig bestätigt|Praktischer Nutzen gemeinsamer Restextrema gegenüber einfacheren getrennten Tests im kleinen Beispiel|
|Widerlegt|Universeller fester Abstiegshorizont und die genau abgegrenzte Klasse von Besuchsrängen in der Anlage|
|Redundant|Doppelte Nutzung der verschobenen und unverschobenen Rückkehrbilanz|
|Offen|Universelles Gefälle, Ausschluss jeder Zusatzperiode und jeder Fluchtbahn|
|Aussichtsreiche Forschungshypothese|Eine arithmetisch erzwungene Begrenzung der Wiederaufladung über wechselnde Blöcke|

## Antworten auf die 28 Beratungsfragen

1. **Flipper.** Das mathematische Problem ist die Dauer und Wiederholbarkeit der Anstiegsfolgen. Ein größerer Einzelverlust legt deren Anzahl nicht fest.
2. **Begriff.** Potentialbilanz ist präzise. Erst eine unabhängig garantierte negative Bilanz über geeignete Abschnitte wäre ein Dissipationssatz. Eine konservierte physikalische Energie wurde nicht identifiziert.
3. **V.** Ja, als Koordinate für maximale Läufe und die Kosten gerader Quellen. Als streng wachsender Größenrang bleibt die Frage nach irgendwann kleinerem V exakt die Abstiegsfrage.
4. **International.** Die affine Blockform ist spätestens bei Simons und de Weger §2.1 explizit. Der Vorrang für die spezielle Schreibweise ist ungeklärt. Literaturbelege stehen im Publikationsplan.
5. **Intern.** [R21 Wippe](COLLATZ_LOGARITHMISCHE_WIPPE_RUNDE_21.md), [R22 Präfixschwellen](COLLATZ_PRAEFIXSCHWELLEN_RUNDE_22.md), R23 W09–W14 und W17–W37, R41 Monotoniegrenze sowie R45 Einmündungssperre sind die engsten Vorarbeiten. Die Verwendung von $n+1$ ist bereits in longRise und der Wachstumshülle enthalten. Ein fertiger universeller Verschiebungssatz zum Abstieg ist mir im Projekt nicht begegnet.
6. **Korrekt.** Die Formeln A–J stimmen bei der angegebenen Kurzzeit. Insbesondere $H\alpha=\sum D$, $A=k+h$ und die kritische Frequenz gelten mit den in der Anlage getrennten Voraussetzungen.
7. **Redundant.** Auf einer Periode ist die zusätzliche gerade Korrektur gleich der ungeraden Logkorrektur. Das Produkt und seine Primfaktorbewertungen folgen bereits durch Teleskopieren der Kanten.
8. **Unvollständig.** Der obere Frequenzrand ist für primitive Zusatzzyklen sogar strikt. Ein statistischer Mittelwert darf nicht zum individuellen Zeitgesetz werden. Wachsendes n erzwingt keine größere Bewertung. Ein großes Zwischenmaximum allein ist keine Divergenz.
9. **Verschiebung.** Sie isoliert im affinen Offset genau die Schritte mit Tiefe größer eins. Das erlaubt disjunkte Reservierung ganzer Halbierungsketten und eine eigene Abschätzung der Korrektur auf deren Quellen.
10. **Strikte Asymmetrie.** $D>0$ erzwingt mehr O als E auf einem Zusatzumlauf. Die stärkere Aussage $h>k\alpha$ begrenzt diesen Vorteil. Das Intervall bleibt für große Nenner bewohnbar.
11. **Staubkorn.** D misst den Mehrverlust gegenüber dem Umlauf der Eins. Der kleine, gegen null gehende Anteil ist $1-L$, während D gegen $1-\alpha$ wächst. Diese Rollen sollten sprachlich getrennt bleiben.
12. **Mindestfrequenz.** $\liminf k_m/m\ge1/\log_2 3$. Bei Verwendung der R23-Besuchsschranke muss sogar $k_m\log_2 3-m\to+\infty$ gelten.
13. **Grenzfälle.** Kritische Frequenz mit sublinearem Überschuss sowie schwankende Häufigkeiten mit kritischem Limes inferior bleiben möglich im gelockerten Modell. Das Wurzelbeispiel im Flipper-Dokument besteht auch den Summierbarkeitstest.
14. **R49.** Mit $G=2^A-3^k$ ändert sich der Offset von B zu $B+G$. Aus $GN=B$ wird $G(N+1)=B+G$.
15. **Gewichte.** Bei festem k,A bleibt jede Differenz zweier Offsets gleich. Der Gewinn muss aus erzwungenen niedrigeren Präfixdecken oder der gemeinsamen Auswahl entstehen.
16. **Fehlende Arithmetik.** Auf periodischen Wegen fehlt eine allgemeine Trennung zwischen benötigtem Offset und erreichbaren Offsets derselben Klasse. Auf Fluchtwegen fehlt der Ausschluss eines stabilen natürlichen Vertreters für die unendliche Folge kritischer Masken.
17. **Kontrollen.** Das rationale Modell $(19,31,49)/5$ mit Tiefen 1,1,3 besitzt größere Einzelverluste und schließt exakt. Paritäten sind dort über ungerade Nenner definiert. R48 liefert lokale Kopien ohne gemeinsame Bahn. Die Anlage erzeugt beliebig viele steigende Wiederbesuche mit echten positiven Starts.
18. **Mein erster Versuch.** Zuerst L1 mit kleinem gemeinsamen Modulus gegen die getrennten R49-Extrema testen und unabhängig L2 einem Gegenbeweisversuch unterziehen. Beide besitzen ein scharfes Erfolgskriterium.
19. **Ungenutztes Potenzial.** R23 W24 und stableIff verbinden dünne Besuche mit der Existenz eines natürlichen Startwerts. R49.offsetLoss ermöglicht dazu einen gewichteten Vergleich auf endlichen Rückwegen.
20. **Weitere Gebiete.** Induzierte Abbildungen auf wiederkehrenden Teilmengen, p-adische Stetigkeit an rationalen Fixpunkten, dynamische Programmierung mit Resten und wohlfundierte Rangbeweise. Jeder Bereich liefert einen konkreten Baustein von L1–L4.
21. **Eigener Rang.** Für feste Wiederkehrblöcke ist $P_r(n)2^{v_2(P_r(n))}$ streng fallend, obwohl die Höhe wächst. Ein Wechsel des Wortes zerstört die Garantie. Das macht die Wiederherstellung der Bewertung messbar.
22. **Kombination.** Gemeinsam nötig wären eine Kontrolle der Wechselkosten, der natürlichen Maskenvertreter und der tatsächlichen Korrektursumme. Der Satz über merkmalsbeschränkte Besuchsränge verbietet, sich auf endlich viele feste Bewertungen mit entsprechend beschränktem Horizont zu verlassen.
23. **Eigener Lösungsweg.** Auf die notwendige Besuchsmenge reduzieren. Für einen kleinsten hypothetischen nie zur Eins gelangenden S-Wert alle künftigen S-Werte darunter ausschließen. Dann die möglichen Erstwiederkehrwörter mit ihren genauen kleinsten Vertretern verfolgen. Periodische Folgen per Offset, nichtperiodische per Stabilisierung und Besuchsschranke behandeln. Die Existenz des kleinsten S-Wertes folgt im Gegenfall aus dem externen Besuchssatz, der weitere Widerspruch ist offen.
24. **Nächstes Lemma.** Den in §2 der Anlage formulierten Unmöglichkeitssatz für polynomial definierte Merkmale vollständig verifizieren. Seine Beweisidee benötigt keine angenommene Collatz-Konvergenz.
25. **Publikationswert.** Die Methodengrenze mit frei gewählten endlich vielen Polynomen und der Vergleich gemeinsamer gegen getrennte Restextrema verdienen Prüfung. Der lokale Logarithmus allein reicht dafür nicht.
26. **Schwerpunkt.** Gemeinsame Behandlung mit eigener zyklischer Abschlussprüfung. Der R49-Zweig bleibt konkret messbar, während die S-Wiederbesuche beide Ausnahmearten erfassen.
27. **Gesamtbewertung.** Nach 49 Runden liegen formale Teilresultate, methodische Gegenbeispiele und wirksame Filter vor. Aus ihrer Anzahl folgt keine Vollständigkeit. Die verbleibende Schwierigkeit ist eine uniforme Aussage für einen festen natürlichen Realisierer über unbeschränkt lange Abschnitte.
28. **Prioritäten.** Gemeinsame Restextrema und Bewertungssperre zuerst, danach kritische Präfixe und Wechselkosten. Eine erneute reine Produktumformung, unbegrenzte Stichproben, bloße Dichtevergleiche oder die Suche nach monotonen Potentialen bei festem Horizont würde ich nicht finanzieren.

## Entscheidung zu den sieben gemeinsamen Richtungen aus O

A und B sind bei exakter Bilanz die Zielaussage selbst. C ist als Zahlenschranke für echte Divergenz nützlich, beweist allein weder Abstieg noch Ausschluss eines periodischen Falles. D ist ohne unabhängigen Preis die Produktgleichung. E bietet den klarsten endlichen Test über gemeinsame Wörter und Klassen. F ist bei unabhängig erwiesenen Eintrittsmechanismen produktiv, allerdings kann der Eintritt in einen nur lokal fallenden Bereich oberhalb des ursprünglichen Starts enden. G genügt bei wohlfundiertem Rang und nachgewiesener Erreichbarkeit kleinerer Ränge. Die Anlage grenzt eine zu enge Version von G aus.

**Antwort an die Projektleitung.** Ob die deterministische Struktur dauerhaft genügend Wachstumsschritte zulässt, bleibt für einen einzelnen natürlichen Startwert offen. Für jede vorgegebene endliche Zahl von Wiederbesuchen ist das möglich. Der Unterschied zwischen diesen beiden Quantoren ist der entscheidende Punkt für die nächste Runde.
