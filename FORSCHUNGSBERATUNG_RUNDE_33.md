# Strategische Forschungsberatung vor Runde 33

An Stevan Menicanin und die Forschungskoordination · Stand [Abschluss Runde 32](https://github.com/Clickybunty/Collatz/tree/85c704889934a053ac0feffef6c763bfd30b2e38) · Entscheidungsvorlage, keine Durchführung

**Votum.** Ich würde den Auftrag auf zwei echte Teilwege mit gemeinsamer Fehlerkomponente konzentrieren. Erst danach würde ich den Fall eines ganzen Umlaufs zulassen. Das 200er-Beispiel eignet sich hervorragend als Kontrollfall. Seine Endkongruenz ist als Test auf ein festes Wort auch ohne jede Komponentenrechnung verfügbar. Genau diese Konkurrenz muss die neue Methode bestehen.

Die mathematischen Vorschläge, eine konkrete unendliche Testfamilie, die Beweisskizzen und das Versuchsprotokoll stehen im [Strategievorschlag](COLLATZ_RUNDE33_STRATEGIEVORSCHLAG.md).

## A–D · Zustimmung, Widerspruch und Änderungen

**A.** Die Suche nach unverträglichen notwendigen Bedingungen ist sinnvoll, sofern alle Aussagen gleichzeitig für dasselbe Wort, dieselbe Rotation, denselben Anker und dieselben inneren Zustände gelten. Der wichtigste Wechsel ist der von einzelnen Tests zur gemeinsamen Existenz ihrer Zeugen. Zwei Projektionen können je einen Zeugen haben, obwohl ihre gemeinsamen Koordinaten niemals übereinstimmen. Genau hier passen die [Dreiecke aus Runde 31](COLLATZ_RUNDE31_P5_FAMILIEN.md) und die [Startteiler aus Runde 32](COLLATZ_RUNDE32_P8_MATRIXVERKETTUNG.md) zusammen.

**B.** Ich widerspreche einer Priorisierung allein nach der Zahl freier Positionen oder der Größe des Moduls. Im 200er-Wort bleiben 45 Positionen, aber nur **ein** ganzzahliger Fehlerparameter. Selbst dieser könnte durch andere Bedingungen bereits implizit bestimmt sein. Eine nichtleere Spaltenliste garantiert keine echte Freiheit. Ein Widerspruch modulo 242789 kann bei einem festen Wort direkt aus der notwendigen Gleichung $GN=P$ gezogen werden. Der stärkere Satz betrifft die größere Menge fehlerbehafteter Belegungen. Das ist ein anderes Forschungsziel als ein neuer Wortfilter.

Ich korrigiere deshalb meine Empfehlung aus Runde 32 in einem Punkt. Die uniforme Existenz eines großen gemeinsamen Teilers ist ein zu enges Leitbild. Die große Zahl kann mit G gemeinsame Faktoren haben, eine zugelassene Klasse treffen oder nur einen bekannten Anfangsrest reproduzieren. Auch bei ggT eins können beschränkte Fehlerintervalle und zwei verschiedene Teilwegzeilen unvereinbar sein.

**C.** P3 gehört in den ersten mathematischen Versuch von P1. Der Katalog P4 bekommt vorab eine kleine, verbindliche Schnittstelle. Eine rückwirkende Vollklassifikation würde den entscheidenden Vergleich verzögern. P5 liefere Gewichte und Präfixschranken direkt für P1. Die Vorbereitung eines Papers folgt nach einer unabhängigen Nachprüfung der Trennbehauptungen.

**D.** Ich ergänze drei Prüfungen. Erstens vergleiche man zwei innere Abschnitte über denselben Fehler. Zweitens suche man lineare Kombinationen mehrerer Zeilen, die freie Spalten modulo m beseitigen. Drittens verlange man für einen behaupteten Gewinn über eine Relaxation positive Gegenzeugen der schwächeren Modelle. Bei vermeintlich freien Fehlern zusätzlich im Modell **vor** der letzten Prüfung zwei verschiedene mögliche Werte nachweisen, sofern echte Variabilität behauptet wird.

## E–G · Erster Versuch und Erfolgskriterien

**E.** Dieselbe äußere Ankermenge wie in Runde 32, D03, Höhenintervalle, exakte Zweierklassen, kurze Dreierkontexte, zwei verkettete Dreiecke und gerichtete Reste an **inneren** Schnitten. Zuerst 7 und 23 am Anker 4991 getrennt als ggT-Bedingungen reproduzieren. Dann gerichtete Reste separat zuschalten. Eine neue Kombination wäre die Projektion zweier kurzer Teilwege auf denselben Komponentenfehler unter diesen Endpunktklassen. Der Test darf keinen letzten Rückkehrschritt benötigen. Zum Vergleich muss man auch die lokale fehlerfreie Teilweggleichung allein testen. Sie ist für echte Zyklen immer zulässig.

**F.** Besonders wertvoll wäre ein Satz über eine unendliche primitive Familie mit wachsender Anzahl von Minima, bei dem eine definierte alte Relaxation Zeugen hat und ein Zertifikat beschränkter Beschreibungslänge sämtliche neuen Belegungen ausschließt. Ebenfalls wertvoll wäre ein negativer Satz, dass eine ganze Klasse von Gewichtstests auf bekannte Restklassen reduziert. Beide Ergebnisse könnten die Suche dauerhaft verkürzen.

**G.** Drei getrennte Erfolgsmessungen sind nötig.

| Behauptung | Erforderlicher Nachweis |
|---|---|
| Strengere Projektion | Gleicher Grundbereich, alter Zeuge, neue Unmöglichkeit, bei Synergie zusätzlich Zeugen nach Weglassen jedes beteiligten Tests |
| Neuer praktischer Filter | Bestandenes vorab fixiertes Altprogramm, unabhängiges Zertifikat, Vergleich gegen direkte modulare Schließung und exakte Präfixe bei ausgewiesenem Aufwand |
| Struktureller Fortschritt | Einheitlicher Beweis für alle Parameter oder beweisbare Kompression der Prüfung ganzer Klassen, einschließlich Randfällen und Überdeckung |

Ein vollständiger Altentscheid für jedes feste Wort lässt keinen zusätzlichen korrekt ausgeschlossenen Nichtzyklus übrig. Dann sind frühere Erkennung, schwächere Voraussetzungen oder ein einheitlicher Familienbeweis die sinnvollen Vergleichsgrößen. Eine kostenbeschränkte Vergleichsgruppe muss ausdrücklich als solche bezeichnet bleiben. Ein einzelner Fehlversuch widerlegt die gewählte Zertifikatsform nur bei vollständiger Suche über ihre zugelassenen Optionen.

## P3 · Was ich tatsächlich einsetzen würde

| Verfahren | Entscheidung und konkreter Zweck |
|---|---|
| 1 MUS | Nach einem Widerspruch Gruppen einzeln entfernen und die verbleibenden Modelle erneut lösen. Inklusionsminimalität genügt. Kleinste Kardinalität wäre ein weiteres Optimierungsproblem. |
| 2 Unsat Cores | Günstiger Einstieg über benannte Annahmen. Ein Kern kann überflüssige Bedingungen enthalten. Hintergrundannahmen und erzeugte Hilfsgleichungen offenlegen. |
| 3 SMT | Für feste Tiefen lineare Ganzzahlarithmetik mit konstanten Modulen. Faktoren und Bewertungsfälle vorher spezifizieren. Keine Hoffnung auf einen allgemeinen Entscheid über variable Exponentialterme. |
| 4 SAT | Erst für dicht besetzte, endliche Resttabellen oder Automaten. Bitbreiten und Überlauf beweisen. Keine stillschweigende Reduktion unbeschränkter Zustände. |
| 5 Ganzzahlige lineare Optimierung | Untere Breiten, Extremabweichungen, ganzzahlige Quotienten. Exakte Nachprüfung jedes Ausschlusses. Keine Gleitkomma-Unzulässigkeit als Beweis. |
| 6 Constraint Programming | Für endliche Faktoren, Vorzeichen und paarweise Verschiedenheit zweckmäßig. Tabellen über gemeinsam benutzte Variablen verknüpfen. |
| 7 Intervallpropagation | Zuerst, in beiden Richtungen. Rationale Grenzen vorzeichenrichtig runden, danach auf die nächste zulässige Restklasse setzen. |
| 8 Kongruenzpropagation | Gleichrangig mit 7. Nicht teilerfremde Module über verallgemeinerten CRT verbinden. Vereinigungen von Klassen erhalten. |
| 9 Smith-Normalform | Für kleine exakte Mehrzeilensysteme und Bildgitter. Bei nur einer Zeile reicht der ggT. Eine unimodulare Transformation macht eine Box meist schief. |
| 10 Abhängigkeitsgraph | Für Beweisursprung, wiederholte Datennutzung, Zyklen im Beweisaufbau und Modellwechsel. Eine Importkante beweist keine mathematische Implikation. |
| 11 Hypergraph | Eine Kante je Satz mit allen gleichzeitig erforderlichen Prämissen oder je geprüftem Konflikt. Getrennte Kantentypen für Herleitung und Unvereinbarkeit. |
| 12 Symbolische Elimination | Vorrangig bei zwei Wegen und wenigen freien Spalten. Nenner, Teilbarkeit und Vorzeichen während der Elimination mitführen. |
| 13 Lemma-Synthese | Kleine Schablonen für lineare Kombinationen und periodische Blockreste lernen, an zurückgehaltenen Beispielen widerlegen, danach parametrisch beweisen. |
| 14 Lean | Kleiner Prüfer für Intervall-, Rest-, Eliminations- und Überdeckungszertifikate. Solver bleibt außerhalb der Vertrauensbasis. |

Zusätzlich empfehle ich dynamische Programmierung entlang kleiner gemeinsamer Schnittmengen und Gitterbasenreduktion zur Suche kurzer ganzzahliger Zeilenkombinationen. Den Treffer durch direkte Multiplikation prüfen. Ein übergroßes Produkt von Restautomaten oder eine vollständige Smith-Normalform für jede Rotation wäre vorerst verschwendeter Aufwand.

**Auswahl der Kombinationen.** Von 116 Markierungen gäbe es schon 7.160.245 Vierermengen, wenn jede eine eigene Bedingung bezeichnete. Zuerst Familien mit gemeinsamen Variablen und unterschiedlichen Informationsquellen verbinden. Paare vollständig im Pilotmodell prüfen, Dreier und Vierer über verbundene Teilgraphen und verkleinerte Kerne gewinnen. Auch Gruppen ohne direkte gemeinsame Variable zulassen, wenn die Hintergrundgleichungen sie verbinden. Das ist eine Heuristik. Für Vollständigkeit im kleinen Modell alle Teilmengen bis Größe vier separat durchlaufen. Erfüllbare Paare rechtfertigen kein Abschneiden ihrer Obermengen. Bereits unvereinbare Teilmengen dagegen schließen größere **minimale** Kerne aus. Mehrere Kerne über Sperrklauseln und minimale Treffermengen suchen.

**Überdeckung.** Für ein Wort genügen alle zulässigen Anker, für eine endliche Klasse ein geprüfter vollständiger Generator einschließlich Rotationen. Eine unendliche Familie erfordert Induktion, eine Blockidentität oder einen bewiesenen endlichen Quotienten. Universell müsste jedes zulässige zyklische Wort mindestens einen verbotenen Kontext mit passenden Seitenbedingungen enthalten. Bei fester endlicher Tiefenmenge und festen Fenstern kann man den Graphen der überlappenden erlaubten Fenster bilden. Azyklizität verbietet geschlossene Wörter. Verbleibende Kreise sind zunächst nur abstrakte Zeugen. Für beliebige Tiefen braucht es eine bewiesene Abstraktion, die jeden echten Zyklus erhält. Wachstumsbilanz, Primitivität und die Ausnahme des trivialen Zyklus müssen dabei separat behandelt werden. Ein Restgraph ohne Weg zum Widerspruch ist kein Existenzbeweis.

## P4 · Katalog ohne Verlust nützlicher Darstellungen

Die zwölf Gruppen eignen sich als Suchbegriffe. Als disjunkte mathematische Klassen vermischen sie Objekt, Methode und Ziel. Ich würde 01 und 09 unter Wort und Zyklus mit getrennten Untergruppen führen, 02 und 10 unter Ordnung und Geometrie, 05 und 08 unter lokaler Arithmetik mit getrennter Bewertung, gerichtetem Rest und ggT. 03 bleibt für die exakte Dynamik, 04 trennt globale Bilanz und Abschätzungen, 07 bleibt als affine Zerlegung. 06 trennt Ankerfixpunkt und Existenz eines ganzzahligen Ankers. 11 kennzeichnet das Zahlenmodell jeder Aussage. 12 kennzeichnet die Reichweite einer Kopplung. Hinzu kommen Skalenwechsel, Beweisübertragung zwischen Modellen, Gegenmodelle und algorithmische Kosten. Die bisherigen Kennungen bleiben erhalten.

JSON als Quelle, TSV für Suche und Inventur. Ein Datensatz je präzisierter Aussage, mehrere Darstellungen pro kanonischer Aussage. Beispiel eines Entwurfs mit bewusst leerer Liste für noch nicht geprüfte Beziehungen.

~~~json
{
  "id": "R32.REL.1",
  "origin_round": 32,
  "legacy_ids": [],
  "statement": "P(i+1)/(3^(i+1)*N) > P(i)/(3^i*N)",
  "description": "Der relative additive Überschuss wächst streng.",
  "scope": {"model":"affine_rational","range":"prefix","rotation":"fixed"},
  "variables": {"a":"Nat -> Nat","N":"Nat","i":"Nat"},
  "quantifiers": [["forall",["a","N","i"]]],
  "requires": ["N > 0","S(0)=P(0)=0","S(j+1)=S(j)+a(j)","P(j+1)=3*P(j)+2^S(j) for all j"],
  "logic": "identity_consequence",
  "proof": {"status":"LEAN-VERIFIZIERT","module":"CollatzFormal.Recovery","theorem":"relativeStrict","axioms_ref":"formal/lean/AXIOMS32.txt#relativeStrict"},
  "depends_immediately": ["prefix_recurrence","power_positive"],
  "equivalences": [],
  "counterexamples": [],
  "gain": {"baseline":"prefix_recurrence","kind":"redundant","witness":null},
  "synergies": ["partialPath","component_prefix_bounds"],
  "literature": [],
  "source": "COLLATZ_RUNDE32_P4_STAUBKORN_ASYMMETRIE.md"
}
~~~

Der Verweis nach # ist ein Suchschlüssel im Protokoll. Die Kurzbezeichner der Abhängigkeiten sind im Entwurf Platzhalter für geprüfte IDs. Für die spätere Ausführung braucht jede mathematische Formel einen typisierten Ausdruck oder einen geprüften Übersetzer. Freitext darf keine Solver-Formel erzeugen, ohne dass die Übersetzung kontrolliert wird.

**Aufwand begrenzen.** Das [Register](research/round32/catalog.tsv) und die [Lean-Inventur](formal/lean/INVENTORY32.tsv) zunächst nur verlinken. Für den ersten Versuch etwa 15 bis 25 tatsächlich verwendete Aussagen einzeln validieren. Pro Einsatz die noch fehlende Vorgeschichte nachziehen. Aliase nur bei bewiesener beidseitiger Implikation unter denselben Hypothesen zusammenführen. Eine äquivalente Darstellung kann billiger, lokal einsetzbar oder propagationsstärker sein. Deshalb je Darstellung Kosten, Abbildung der Zeugen und Gegenbeispiel zur Umkehrung speichern. Ohne solche Daten bleibt die Beziehung ungeklärt.

## P6 · Entscheidung über eine Veröffentlichung

Ein Hauptpaper von 25–40 Seiten sollte **Projektionen von Abstandsgleichungen** behandeln. Vorgeschlagene Reihenfolge: präzise Relaxationshierarchie, Potentialdimension und Lückenformel, unendliche E3-Trennung, gemeinsamer Startteiler-Test, partielle Fehlergleichung, positive und negative Kontrollen. Die Familie aus Runde 31 hat kleines rationales Minimum. Ihre Leistung betrifft E3. Die beiden Wiedergewinnbeispiele und die Abgrenzung zur allgemeinen Vermutung passen in eine kurze separate Notiz oder einen Anhang. Der Lean-Prüfer mit reproduzierbaren Daten wäre ein technischer Begleitbeitrag. Externe Beweiskritik gehört außerhalb des Hauptpapers.

Vor einer Prioritätsaussage abgleichen:

* Böhm–Sontacchi und [Lagarias zu rationalen Zyklen](https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf), ferner Belaga–Mignotte zu verallgemeinerten 3x+d-Zyklen. Fixpunkt, primitive Wortdarstellung, Nenner und Rotationen abgleichen.
* [Halbeisen–Hungerbühler](https://people.math.ethz.ch/~halorenz/publications/pdf/collatz.pdf) zu optimalen rationalen Schranken, dazu Arbeiten über ausgewogene Wörter und Rotationsordnung. Schrittzählung und Schärfe bei identischem Parameterpaar vergleichen.
* Steiner, Brox, Simons–de Weger und [Hercher](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html) zu Minima und Blockzyklen. Lokale Mindestzahlen, verifizierte Startbereiche und Logarithmenschranken ausdrücklich trennen. Ergänzend neuere Preprints und Lean-Quellen auf aktualisierte Schranken prüfen.
* Literatur zu ganzzahligen Gittern, minimalen Konflikten, endlichen Automaten und Zertifikatsprüfung. Den Standardanteil der linearen Algebra von der Collatz-spezifischen Modellierung abgrenzen.

Das ist eine Abgleichliste, keine abgeschlossene Neuheitsrecherche. Bei den abgeschlossenen Teilresultaten sehe ich aus der Beratung keinen nachgewiesenen neuen Beweisfehler. Offen bleibt die lückenlose Verifikation vom Operationswort über Rotation und zyklische Komponenten bis zu den konkreten Eingabedaten der Lean-Sätze. Vor Einreichung insbesondere die Dimension für allgemeine Verschiebungen im angegebenen Geltungsbereich, sämtliche E3-Zeugen samt Intervallen für alle Parameter, den endlichen Zählvergleich 100/8/3/0 und die Herleitung der 200er-Konstanten prüfen. Erst ein solcher Anschluss deckt die semantische Lücke zwischen Rechenprotokoll und bedingtem Lean-Satz. Keine Erstheitsbehauptung, keine Behauptung eines neuen universellen Ausschlusses, keine Gleichsetzung von Axiomfreiheit mit korrekter Modellierung.

## H · Empfohlener Auftrag zur späteren Freigabe

1. Vergleichsmodelle und G03-Sperre festschreiben, alte Zeugen und bekannte Fehlschläge reproduzieren.
2. Zwei innere Wege mit gemeinsamer Fehlerkomponente untersuchen. Minimalen Widerspruch oder ein belastbares Gegenmodell suchen und unabhängig prüfen.
3. Den vorgeschlagenen Blocktest als positive Kontrolle und seine degenerierten Varianten als negative Kontrollen behandeln. Danach gezielt Familien suchen, bei denen der einfache Endrest nichts entscheidet.
4. Eine uniforme Aussage nur für die nachweislich abgedeckte Klasse formulieren. Bei Misserfolg die Grenze der Zertifikatsform beweisen oder das kleinste Gegenmodell dokumentieren.
5. Tragende Resultate formalisieren und die Reichweite jedes Zertifikats einschließlich der Altvergleiche auditieren. Über ein Paper erst danach entscheiden.

Diese Empfehlung lässt die Durchführung bis zur gemeinsamen Freigabe offen. Die Versionierung der beiden Beratungstexte erfolgt gemeinsam auf main. Der vollständige Hash und der unabhängig gelesene Remote-Stand stehen im Übergabeprotokoll der Antwort.
