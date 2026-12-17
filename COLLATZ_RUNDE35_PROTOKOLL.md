# Vorabprotokoll · Runde 35

Ausgang f8ef9311132a58c6b5e507f93a5d9e4985afc8f4 auf main. Vor neuen Läufen bestätigt der alte Audit 488 Theoreme und 219 Zeilen. Beide 306er-Wörter sind mit pruefe_runde34.py geprüft. 7 erzeugt 22 und 34 um 28. Die Liste 47,59,173 liefert die Fehler −24,168,−144. Die rationalen Zähler 19,31,49 beim Nenner 5 erfüllen die Tiefen 1,1,3.

## V7

Zuerst h=14, dann 20. Je h höchstens 300000 lokale Zufallsversuche mit Seed 35000+h. k=306, Summe 485, ungerades N zwischen 1001 und 99001 einschließlich, dreierfrei. Am Anfang und rückwärts mindestens h richtige Schritte oberhalb N, ungerade und dreierfrei. Zur Vermeidung sofortiger Fehler dürfen die Generatoren acht Reserveschritte je Seite vorsehen. Nachtests für h+1,2,4,8 deshalb als Kontrollen mit Kennzeichnung der Konstruktionshilfe, anschließend erstmals ungeschützten Fehler je Richtung unabhängig ermitteln. In die V2-Hüllen gehen ausschließlich h Schritte ein.

Fenster ab i=85 bis 235, vier Schritte, beide Hälften Permutationen desselben Paars verschiedener Tiefen aus 1,2,3. Äußere Tiefen 1 bis 4. Präfixsumme floor(log2(3^i)) minus 0 bis 4. Alte B-Domänen wie Runde 34, neue zusätzlich mit beiden V2-Hüllen. Höchstens 40 Werte je neuer Stelle. Erst alter gemeinsamer Nullweg, dann exakte Einzelhälften, gemeinsam nichtnegativer getrennter Weg, vollständige gemeinsame Projektion durch Anfangstripel und deterministische Ergänzung. Identifikation gleicher Tiefen bis Abstand drei. Positive Einzelzeugen, keine gemeinsame Nichtnegativität. Beide Trennungsarten prüfen. Bis zu 150 lokale Treffer je Typ und h für die Ergänzung, bis zu 5000 Brückenversuche je Treffer. Stopp je h bei beiden vollständigen Typen oder Budgetende.

Vollständiger Filter verlangt Primitivität, globale Bilanz aus Runde 34, höchstens sechs Einsen zyklisch hintereinander, Endaktionen mod 5 und 7 fixieren N, globale M02 über alle wiederholten Kontexte aus Runde 34. D03 an jeder maximalen Einsenphase mit einem gemeinsamen Start und Ende in ihren jeweiligen alten B-Intervallen, N am Minimum, Randwerte der h Schritte fest. V2-D03 getrennt nachtesten. Keine Verkettung der Phasenzeugen. Auf jeder Seite mindestens zwei offene Schritte und mindestens eine freie innere Domäne mit zwei möglichen Werten. Zusätzliche lokale Mehrdeutigkeit an unbenutzten Kanten nachprüfen. Aufwand als Zustandszahlen, Fünfertupel, Anfangstripel, direkte Testschritte und Liste erreichter Fehler, keine Zeitprognose. Keine volle affine Schließung zur Fenstererzeugung.

## Kapazitätskontrollen

Zuerst kleine exakte Zuordnungsmodelle mit zwei bis acht Stellen, festen endlichen Listen und allen injektiven Wahlen, mindestens beide Vorzeichen und eine diskrete Lücke als Ziel. Vergleich mit getrennten Extrema, reiner Packung, Einzelvorzeichen, gemeinsamen Teilwegen und direkter Momentenzeile jeweils getrennt. Zusätzliche gezielte Tests an vollständigen V7-Wörtern mit unabhängigen Höhen und festen Randwerten. Kein positiver Befund aus reinen Modelllisten wird als Bestehen der vollständigen Wortfilter gezählt. Bei global gemeinsam nichtnegativen Fehlern die Nullsummenfalle vor jeder Auswertung prüfen.

## Nachtrag nach dem ersten Lauf

Alle vier Ersttreffer scheitern an verschärftem V2-D03. Deshalb zweiter Durchgang mit identischer lokaler Folge und denselben Brückenbudgets, diesmal bis zum ersten Erfolg mit V2-D03 und nichtleeren V2-Einzelgittern auf dem gesamten offenen Innenabschnitt. Die vier Ersttreffer bleiben separat gespeichert. Die verschärfte Suche wird mit den zuerst gefundenen Fenstern begonnen. Bei Bedarf weitere Fenster aus derselben Folge. Keine Erweiterung der Zustandszahlen.

## Zusatzvergleich V4 und V5

Nach den V7-Treffern derselbe lokale Strom für h=14 bis 300000 Versuche, hier ohne Forderung nach altem Nullweg, neue Listen maximal 14 Werte und insgesamt höchstens 30000 Kombinationen. Verlange beide Nullhälften und einen gemeinsam nichtnegativen Weg auch mit beiden Bindungen. Vergleiche die randkorrigierte Kapazität mit F über alle gemeinsamen Belegungen vor der Vorzeichenprüfung. Ziel sind strikte Trennung trotz überlappender getrennter Summenintervalle und diskrete Null-Lücke bei beiden Vorzeichen. Prüfe jede gefundene Form anschließend auf Wortergänzung mit den verschärften Filtern. Bis zu 30 Ergänzungskandidaten je Form. Getrennte Ausgabe für reine Modellversuche.
Nach erstem Kapazitätslauf Zusatztest mit denselben Grenzen für strict und gap. Nun auch Schnitt der getrennten diskreten Summenmengen und ein injektiver, global nichtnegativer Weg mit exakten Endblöcken ohne Fehlerbindungen erforderlich.
Die erste Gap-Kette war nur ohne Bindung global positiv. Zusatzlauf --link mit gleicher Grenze fordert jetzt auch den gebundenen positiven Fensterzeugen in der global injektiven Kette.
14Aplus scheitert an der globalen L2-Kette. Nächster Zusatzvergleich mit unverändertem lokalen Bereich und Brückenbudget nur für 14A, Abbruch beim ersten global injektiven L2-Weg ohne Fehlerbindungen.
