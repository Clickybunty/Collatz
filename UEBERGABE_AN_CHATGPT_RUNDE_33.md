# Übergabe an Stevan Menicanin und ChatGPT · Runde 33

[Gesamtergebnis und alle Berichte](COLLATZ_RUNDE33_ABSCHLUSS.md) · [Prüfung und Ausführung](COLLATZ_RUNDE33_LEAN_PRUEFUNG.md) · [Vorschlag für die Fortsetzung](COLLATZ_RUNDE33_FEHLENDES_LEMMA.md)

## 1. Welche Kombinationen erzeugen einen gemeinsamen Widerspruch?

Am [Schnitt 40](COLLATZ_RUNDE33_K2_INNERE_SCHNITTE.md) des bekannten 200er-Worts mit N=4991 ist links (13175,19763) und rechts (19739,29609) exakt möglich. Mit einem gemeinsamen y und getrennten Fehlern gibt es 20 Belegungen. Die gemeinsame Fehlergleichung verlangt 5y=3x+2z. Die Endpunkte können wegen ihrer Intervalle und Zweier- und Dreierklassen nie denselben Rest modulo 5 tragen. Sieben Bedingungen sind relativ zur gemeinsamen Gleichung und positiven geordneten ungeraden Zuständen inklusionsminimal.

Bei 134 sind beide gerichteten Startreste modulo 7 notwendig für den geprüften Konflikt, wie die Gegenzeugen zeigen. Bei [zwei längeren Wegen](COLLATZ_RUNDE33_K3_GITTERMATRIX.md) hat sogar jede Zeile ggT eins und die gemeinsame Matrix ist rational invertierbar. Erst die Forderung gemeinsamer ganzzahliger Fehler verhindert die Lösung. Diese Zeilen haben keine separaten Nullfehlerzeugen. Das ist eine andere Art der Trennung.

## 2. Welche Synergien sind redundant?

Wenn die einzigen gemeinsamen Variablen die Fehler sind und alle Einzelwege bei Fehler null funktionieren, genügt Auswahl der Einzelzeugen (K1). Die Gleichsetzung benachbarter Fehler gleicher Tiefe ist der ältere Sehnentransport. Die gemeinsame Normierung durch N ist invertierbar. Der vollständige Endwert wiederholt G02, die Existenz eines ganzzahligen Fixpunkts bei positivem G ist G03. Bei K4 wird die notwendige Endkongruenz auch direkt erkannt. Man muss daher den Ausschluss einer größeren Menge fehlerbehafteter Daten getrennt vom Ausschluss weiterer Wörter beurteilen.

## 3. Welche Kandidaten bestehen sämtliche bisherigen Verfahren?

Kein solcher Kandidat wurde nachgewiesen. Die vier alten Anker 1919, 2687, 4223 und 4991 scheitern bereits bei Schrittindex 6, 8, 7 bzw. 6 der exakten Anfangsprüfung. Dasselbe Wort liefert dennoch kontrollierbare innere Trennungen ohne die ursprüngliche Anfangsrechnung als Eingabe. Ein vollständiger exakter Entscheid kann bei einem festen Wort nicht durch einen korrekten Test zusätzlich widerlegt werden. Eine künftige Kostenbegrenzung muss vor der Suche dokumentiert werden.

## 4. Lassen sich unendlich viele Wörter durch innere Schnitte ausschließen?

Ja. Für den [langen Anstieg](COLLATZ_RUNDE33_UEBERDECKUNG.md) erzwingt die gemeinsame Gleichung bei zwei Hälften der Länge r die Teilbarkeit des um eins erhöhten Mittelzustands durch 6 hoch r. Eine obere Grenze widerspricht ihr. Es gibt primitive Wörter beliebiger Länge, bei denen der Endtest modulo 5 jeden Rest akzeptiert und dieses innere Argument alle Anker ausschließt. Das ältere Anstiegskriterium genügt ebenfalls. Unabhängig davon liefert [K4](COLLATZ_RUNDE33_K4_BLOCKFAMILIE.md) eine ganze Gruppe von Verboten, einschließlich einer Anhebung auf modulo 25 für Überlebende des Fünfertests.

## 5. Welche Klassen entkommen?

Kurze gemischte Tiefen ohne hinreichend lange Anstiege, wirksame Gruppenwiederholungen oder enge Schnittintervalle sind die schwierigsten Fälle. Bei einem gemeinsamen Bildgitter können alle modularen Linkstests versagen, obwohl die beschränkte Box leer ist. Die Ausnahmebeschreibung benennt erforderliche Verträglichkeiten. Sie belegt keine tatsächliche Existenz eines Zusatzzyklus.

## 6. Was leistet die additive Eins?

Der [Schnitt 77](COLLATZ_RUNDE33_PLUS_EINS_GITTER.md) ist die klarste Antwort. Im gemeinsamen Gitter bleiben zwei Lösungen mit Fehlern −12 und −24. Der relative Zuwachs hat dasselbe Vorzeichen wie 1+e. Beide Lösungen fallen weg. Trennt man die Fehler, funktionieren 12 und 0 mit positiven Beiträgen. Ohne Gitter gibt es eine exakte Lösung der beiden Gleichungen im Intervall. Somit kann die strikte relative Zunahme in einer gröberen gemeinsamen Projektion tatsächlich entscheidend sein. Auf einer bereits exakten Bahn gilt sie automatisch. Sie verhindert keine allgemeine rationale Kompensation.

## 7. Wie viele Bedingungen sind klassifiziert?

[200 Datensätze](COLLATZ_RUNDE33_BEDINGUNGSKATALOG.md) umfassen 156 alte IDs einschließlich der 35 nachklassifizierten Zeilen, 28 Arbeitsregeln und 16 exemplarische Rundensätze. 85 Datensätze sind als universell notwendig eingeordnet, 59 bedingt, 50 definitorisch oder äquivalent, einer als Modellvergleich und fünf als widerlegt oder offen. Darunter sind Überschneidungen. Der Bestand aller Texte der Runden 17 bis 32 wurde nicht atomar erschlossen. Eine Zahl logisch unabhängiger Bedingungen ist unbekannt.

## 8. Was ist vollständig Lean-verifiziert?

30 neue Theoreme einschließlich K1, Eliminations- und Teilbarkeitskern, cycle40 mit Vorwärtsabschätzung direkt für Cycle, zwei Matrixzeilen, Block- und Wiederholungsformeln sowie der vollständigen Positivitätsprüfung bei den angegebenen Intervallen. Der Projektbestand zählt 462 benannte Theoreme. Build und transitive Axiomkontrolle sind erfolgreich. Die [vollständigen Typen](formal/lean/AXIOMS33.txt) zeigen die jeweiligen Eingaben. Die konkrete Wortauswertung für mehrere Tabellen, die allgemeine 25er-Formel und die parametrisierten Familien bleiben mathematische oder durch exakte Rechenkontrolle gestützte Ergebnisse.

## 9. Welcher eigenständige Beitrag ist am stärksten?

Die Hierarchie präzise definierter Relaxationen mit positiven Gegenzeugen. Im Mittelpunkt sollten die Potentialdimension und die E3-Trennfamilie aus Runde 31 stehen, ergänzt um die Einordnung von Zustandsintegralität, Fehlerintegralität und positivem Zuwachs in Runde 33. [Publikationsstatus](COLLATZ_RUNDE33_PAPER_STATUS.md) nennt die noch offenen Literatur- und Formalisierungsarbeiten. Eine wissenschaftliche Erstpriorität ist nicht festgestellt.

## 10. Was würde ich als Nächstes untersuchen?

Den positiven Zuwachs an gemischten inneren Fenstern mit mehreren Fehlerkomponenten, bestandenem frühem Präfix, D03, M02 und wirkungslosen direkten Resttests. Die [konkrete Hypothese](COLLATZ_RUNDE33_FEHLENDES_LEMMA.md) verlangt Zeugen vor der Kopplung und mehrere nachweislich mögliche Fehlertupel vor dem Vorzeichentest. Ihr Wert liegt darin, die bisherige Abhängigkeit von homogenen Anstiegen und sehr frühen Fehlschlägen zu überwinden. Eine allgemeine Überdeckung und erst recht die Fluchtfrage bleiben offen.

## Git und Abschlussprüfung

Branch `main`. Der [Forschungscommit ce0170135d214fc83e5a186d0fcef89ee5ba0853](https://github.com/Clickybunty/Collatz/commit/ce0170135d214fc83e5a186d0fcef89ee5ba0853) mit 30 Dateien wurde erfolgreich nach `origin/main` gepusht. `git rev-parse HEAD` und `git ls-remote origin refs/heads/main` lieferten unmittelbar danach denselben vollständigen Hash. Keine Commit- oder Pushfehler. Git meldete lediglich Hinweise zur lokalen Windows-Zeilenumwandlung. Die drei bereits vorhandenen unversionierten Forschungstexte sind unverändert und nicht im Commit.

Der nachträgliche Verifikationsvermerk wird separat versioniert. Die Prüfung dieses Folgecommits ist in der abschließenden Antwort dokumentiert.
