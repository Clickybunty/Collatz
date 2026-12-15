# Übergabe · Collatz Runde 15

**Entscheidung über einen weiteren positiven Zyklus OFFEN.** Alle Herleitungen sind theoretisch und beziehen auch $1<N<2^{73}$ ein. Es gab keine Simulationen, Kandidatentests oder Enumeration von Wörtern.

## Falsifikationsbefund

[Prüfbericht mit vollständigen Beweisen](COLLATZ_FALSIFIKATION_R06_R09_RUNDE_15.md)

| Satz | Ergebnis | Kritischer Punkt |
|---|---|---|
| R06 | **BESTÄTIGT** | Die Fenster sind bei der gewählten Tiefe verschieden. Die gerade Differenz stammt aus den normierten Endzählern. Die Spanne ist $q(M-N)$. |
| R07 | **BESTÄTIGT** | Der Exponent ist absolut. Die Konstante für die Schranke in N hängt von der festen relativen Höhengrenze ab. Die Aufrundung gilt schließlich in diesem Familienzweig. |
| R08 | **BESTÄTIGT** | Unabhängig über Einzelklassen und Differenzen geprüft. Die beiden Startklassen sind 379 modulo 384 und 619 modulo 1536. Die erste gemeinsame Talrestklasse liefert schon $N\ge43$ und ersetzt den Umweg über K02. |
| R09 | **BESTÄTIGT** | Die Präfixfreiheit gilt auch bei mehrfachen Umläufen. Für den Faktor 48 werden Anfangs- und Endklasse benötigt. |

Keine Originalformel musste geändert werden. Im [Graphen](COLLATZ_ABHAENGIGKEITSGRAPH.md) ist präzisiert, dass R09 die Talstruktur aus R08 verwendet. Die beiden schärferen Einzelintervalle werden dafür nicht benötigt.

## Ergebnisse nach mathematischer Bedeutung

1. **Schärfere Periodengrenze im engen Bereich.** [S07](COLLATZ_SYNERGIEN_RUNDE_15.md) berücksichtigt die tatsächlichen Häufigkeiten beider Phasentypen. Unter $4M<9N+5$ und bei wachsenden Perioden ist ein fester Exponent $\tau<\sigma$ mit $k=O(N^\tau)$ möglich, wobei $\sigma$ aus R09 stammt. Das ist eine asymptotische Verschärfung. Kein Vergleich sämtlicher endlicher Vorfaktoren ist behauptet.
2. **Exakte gemeinsame Messung.** [S01–S04](COLLATZ_GANZZAHLIGE_SCHLIESSBARKEIT_RUNDE_15.md) behandeln dieselben Zustände an mehreren Stellen. S01 begrenzt den beim Kürzen verborgenen Teil von q durch Determinanten der Zeit- und Halbierungsdaten. S02 ergibt bei direkt benachbarten verschiedenen Testtypen den ggT $4D/q$ der Rotationszählerdifferenzen. Ein von $4D$ verschiedener Wert schließt dann Ganzzahligkeit aus. Dieser Test ist eine Äquivalenz mit zusätzlicher lokaler Struktur. Ein solcher Wechsel ist keine universelle Voraussetzung.
3. **Rang und Verbindungen.** S03 zählt die R03-Verbindungen als gerichtete Pfade. Gemeinsame Überschreitungen zweier benachbarter Anstiege liefern eine logarithmische Bilanz an derselben Schwelle. S04 nutzt die Symbole vor und nach gleichen Läufen und kann auch bei größeren Alphabeten den vollen Nenner erfassen.
4. **Spannweite bei beliebiger Höhe.** S05 verschärft R06 durch den Differenzenteiler aus P10 und die Häufigkeiten geordneter Paare. Ein Widerspruch mit der oberen Wortschranke B07 schließt die betroffene Klasse aus. S06 verbindet die lokale Packung mit Q03, Q05 und Q10. Hier muss man die wirkliche mittlere Exponentenhöhe der ausgewählten Fenster verwenden.

Die [Bereichstabelle](COLLATZ_SYNERGIEN_RUNDE_15.md) ordnet alle 140 bisherigen Einträge in die Untersuchung ein. Vollständig neu geprüft wurden R06–R09. [Katalog](COLLATZ_BEDINGUNGSKATALOG.md) und [Gegebenheitenregister](COLLATZ_GEGEBENHEITEN_REGISTER.md) enthalten nun je 147 IDs. Die Einträge sind keine Zählung unabhängiger Gesetze.

## Grenzen und nächste Fragen

Die identifizierten Konflikte sind Ausschlusskriterien für Wörter mit den jeweiligen Zusatzmerkmalen. Kein Beweis zeigt, dass jedes Wort einen Konflikt besitzt. Insbesondere fehlen eine universelle Verbindung zwischen dem Schnitt aus S03 und der Maximalbelegung von Q05 sowie eine Kontrolle der lokalen Fenstermittel in S06. Bei unbeschränkter relativer Höhe gilt R07 für die Spanne, der Aufrundungsschluss bleibt dort ohne weitere Annahme offen. Als Nächstes lohnt die Frage, ob die Matrix der tatsächlichen Übergänge in S05 die fehlenden Verbindungen in S01 oder S04 erzwingt und ob dann ein sichtbar gebliebener Nennerfaktor zwingend größer als eins ist.

## Git

Ausgangspunkt war main bei 807920e9d3f4a70df02aee0a823eb2e9d1f744cd. Die drei bereits unversionierten Dateien FORSCHUNG_GESCHLOSSENE_KOMPONENTEN_3X_PLUS_C.md, FORSCHUNG_PRODUKT_ANSTIEGE_UND_ABSTIEGE.md und FORSCHUNG_SYNTHESE_EINS_UND_HALBIERUNGEN.md bleiben außerhalb dieser Runde.

**Prüfprotokoll.** Der [Forschungscommit 666260853d7c0bfdd5ab5128ee97fd92074dd1e0](https://github.com/Clickybunty/Collatz/commit/666260853d7c0bfdd5ab5128ee97fd92074dd1e0) wurde nach origin/main übertragen. HEAD und die mit git ls-remote abgerufene Referenz waren identisch. Der ID-Abgleich der Bereichstabelle erfasste die 140 bisherigen Einträge. Beide Register enthalten je 147 eindeutige IDs. Git diff --check war vor und nach dem Commit fehlerfrei. Git meldete nur die lokale Zeilenendenkonvertierung von LF nach CRLF. Nach dem Push blieben die drei oben genannten unversionierten Dateien und keine offenen Änderungen an versionierten Dateien. Dieser Vermerk folgt als separater Dokumentationscommit.
