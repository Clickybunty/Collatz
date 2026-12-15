# Übergabe an ChatGPT – Runde 12

[Extremwertbeweis](FALSIFIKATION_EXTREMWERTSATZ_RUNDE_12.md) · [T3-Prüfung](FALSIFIKATION_T3_RUNDE_12.md) · [Quantoren und Reichweite](LOGISCHE_REICHWEITE_COLLATZ_RUNDE_12.md) · [Audit aller 121 IDs](COLLATZ_KATALOG_AUDIT_RUNDE_12.md)

**Kurzurteil.** J06 hält der Falsifikationsprüfung stand. Die in Runde 11 ausdrücklich auf den affinen Hinweg bezogene Rechnung ist korrekt. Die Gleichung dem bloßen Rangmodell zuzuschreiben wäre falsch. Aus der Unvereinbarkeit folgt kein Ausschluss aller zusätzlichen Perioden.

## Antworten auf die zwölf Prüffragen

1. **Ist $M>2N$ universell notwendig? – BEWIESEN.** Ja, für jede zusätzliche primitive positive ganzzahlige Collatz-Periode mit ungeradem Minimum $N$ und ungeradem Maximum $M$. Der Zahlenbereich ist unbeschränkt. Es wurde keine Verifikationsgrenze eingesetzt.

2. **Ist der ursprüngliche Beweis korrekt? – Ja.** Die Rekonstruktion X1–12 prüft V5 und beide Fälle von V6. Bei angenommener Breite $M\le2N$ sind alle Exponenten 1 oder 2. Die beiden Rangtrennungen erzwingen eine Rangrotation. Gleich lange Fenster haben Summen mit Unterschied höchstens eins. Zwei Rotationszähler müssten sich um ein Produkt von Zweier- und Dreierpotenzen unterscheiden und zugleich durch dasselbe $D>1$ teilerfremd zu 6 teilbar sein. Das ist unmöglich.

3. **Welche Voraussetzungen benötigt er?** Positive ganze Zustände, die ursprünglichen Kanten mit exakten Bewertungen, eine geschlossene primitive Periode und das Fehlen der Eins in dieser zusätzlichen Periode. Letzteres folgt aus Determinismus. Die Verschiedenheit liefert die interne Permutation. Die Annahme $M\le2N$ wird im Beweis entlassen. J07 allein ist ein bedingter Hilfssatz für binäre Wörter. Ganzzahligkeit ist spätestens für $D\mid B^{(i)}$ entscheidend. Eine rationale Gegenprobe mit Minimum $23/5$ und Maximum $37/5$ zeigt die Grenze der Übertragung.

4. **Ist $16M=27N+23$ korrekt? – BEWIESEN für den bezeichneten Hinweg.** Der konstante Term ist $9+6+8=23$. Die Gleichung folgt aus drei Kanten, unabhängig vom Rückweg.

5. **Welche Zusatzannahme ist nötig?** Vom Minimum müssen genau die drei beschleunigten Schritte mit Exponenten $(1,2,1)$ zum Maximum führen. Der erste Anstieg und der Anstieg zum Maximum sind allgemein. Die Länge drei und das vollständige Wegmuster sind nicht als universell notwendig bewiesen.

6. **Ist T3 im geschwächten Modell konsistent? – Ja.** Die im T3-Bericht angegebene symbolische Belegung erfüllt gleichzeitig die behaupteten Rang-, Etiketten- und isolierten Restklassendaten. Sie erzwingt die drei Kanten nicht. Die uneingeschränkte These B über das schwache Modell ist deshalb **WIDERLEGT**.

7. **Was erfüllt T3?** Die angegebene Rangpermutation, die beiden gruppeninternen Ordnungen, die strikten eingehenden Präfixmittel, die bezeichneten Überlappungen, Exponentensummen und isolierten Bewertungen. Getrennt davon erfüllt die eindeutige rationale Lösung alle sieben affinen Gleichungen und dieselbe Rangordnung. Die schwache ganzzahlige Belegung und die rationale Lösung sind verschiedene Modelle.

8. **Was verletzt T3?** Schon der Hinweg und $N\ge7$ erzwingen $M<2N$. Unabhängig von J06 verlangt die Rückstrecke $256(N-1)=81(M-1)$. Gemeinsam ergibt sich $1909N=4663$, also $2<N<3$. Der vollständige affine Umlauf ist nicht ganzzahlig. Die Abweichung ist exakt, kein numerischer Näherungseffekt.

9. **Welcher Schluss ist zulässig?** $Z\cap T=\varnothing$ für die beschriebenen T3-Klassen. Sogar jeder echte Zyklus mit dem bezeichneten Hinweg ist ausgeschlossen, unabhängig vom Rückweg. Für das bloße Rangmodell folgt die Gleichung erst im Schnitt mit $Z$. Für den allgemeinen Schluss fehlt eine Überdeckung aller hypothetischen Zyklen durch die ausgeschlossenen Fälle.

10. **Welche allgemein notwendigen Bedingungen waren fehlerhaft klassifiziert?** Kein geprüfter universeller Kern wurde widerlegt. Die frühere Zahl von 87 N-Markierungen umfasste auch bedingte und gemischte Einträge. Sie ist keine Anzahl universeller Bedingungen. Im Audit haben 56 Zeilen die Hauptklasse A, 26 die Klasse B, eine die Klasse C, 34 die Klasse D und vier die Klasse E. Die Einteilung ist eine Auswertung der logischen Hauptrolle und keine Zählung unabhängiger Gesetze.

11. **Welche Korrekturen wurden vorgenommen?** H06 gilt als endliche Restabschätzung bereits für einzelne Perioden. N04 nennt beide erforderlichen Höhenschranken ausdrücklich. P03 nennt den engen Bereich $0<\delta<N/2$. Diese drei Klarstellungen sind im [Katalog](COLLATZ_BEDINGUNGSKATALOG.md) und [Gegebenheitenregister](COLLATZ_GEGEBENHEITEN_REGISTER.md) protokolliert. Keine Formel, Kennung oder historische Beweisdatei wurde entfernt. Der T3-Originaltext hatte die affine Zusatzforderung ausdrücklich bezeichnet. Die verkürzte Interpretation wurde in den Prüfberichten korrigiert.

12. **Was bleibt offen?** Die Existenz oder Nichtexistenz zusätzlicher positiver ganzzahliger Perioden bleibt **OFFEN**. Der Ausschluss eines Wegtyps beantwortet nicht, ob die übrigen zulässigen Wegtypen gemeinsam ausgeschlossen sind. Weder ein echter zusätzlicher Zyklus noch eine allgemeine Überdeckung wurde nachgewiesen.

## Reproduzierbarkeit

Basis war der bestätigte Branch main bei ddaac1bebea693fa5082ebff21cd2731429ddfa6. Der Dokumentabgleich ergab 121 eindeutige Auditzeilen und dieselben 121 Katalog-IDs. Keine Simulation, keine Startwert- oder Wortsuche. Die T3-Rechnungen sind symbolische Elimination und exakte Einsetzproben am vorgegebenen Beispiel. Die Prüfung des externen Satzes für N03 ist im Audit belegt. J06 und T3 hängen nicht von diesem Satz ab.

Drei bereits vorhandene unversionierte Dateien blieben außerhalb des Commits.

- FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md
- FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md
- FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md

**Verifiziert.** [Revisionscommit 2d7f7b88dd1329f9462627ba17bc659898394091](https://github.com/Clickybunty/Collatz/commit/2d7f7b88dd1329f9462627ba17bc659898394091) wurde auf `origin/main` übertragen. Lokaler HEAD und direkt abgerufener `refs/heads/main` stimmten überein. Die Differenz zur Basis enthält die fünf Prüfberichte und die beiden präzisierten Register. `git diff --check` meldete keine Fehler. Git wies beim Vormerken auf die lokale LF/CRLF-Konvertierung hin. Es blieben keine offenen versionierten Änderungen. Die drei bereits unversionierten Dateien bestanden weiterhin. Der Prüfvermerk folgt in einem separaten Dokumentationscommit.
