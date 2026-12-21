# Veröffentlichungsstrategie

**Empfehlung an die Projektleitung.** Zuerst eine englische mathematische Kurzarbeit zum Einmündungsproblem vorbereiten. Eine zweite Arbeit zur Formalisierung lohnt sich nur mit überprüfbarem Zusatznutzen gegenüber vorhandenen Bibliotheken. Der Gesamtbestand eignet sich als Forschungsarchiv. Eine externe Einreichung wurde nicht durchgeführt.

## Umfang und Reihenfolge

| Format | Inhalt und Abnahmekriterium |
|---|---|
| 1 Hauptartikel | Arbeitstitel *Lower bounds for smaller merging witnesses in the Collatz graph*. Definiere C, S und U, bessere die Verwechslung der beiden Monks-Autoren aus, stelle das feste und adaptive Hindernis gegenüber und beweise beide ohne versteckte Tiefenschranke. Die expliziten Progressionen zeigen, was ein kleinerer Zeuge leisten kann. |
| 2 Teilpublikationen | Nur bei eigenständigem Resultat. Die Schalenvariante, die exakte Rangschärfe und ein belastbarer Vergleich mit Garcia–Tal, NFB und Runde 23 gehören zusammen. Reine Rekordtabellen und umbenannte Identitäten tragen keine weitere Arbeit. |
| 3 Formale Verifikation | Modularer Lean-Beitrag über den Übergang von Wort, Uhr und Bahn zu expliziten Schranken. Zwischen Papier und Typen ein zweisprachiges Wörterbuch anlegen. Adaptive Sperre und die genutzten endlichen Zertifikate zuerst formalisieren. |
| 4 Monografie | Als historische Forschungsdokumentation mit Errata, negativen Ergebnissen und klarer Trennung von Motivation und Beweis. Erst nach fachlicher Rückmeldung. |
| 5 Allgemeinverständlich | Deutsche Kurzfassung „Warum eine kleinere Begegnung hilft“. Beispiel 79, ein gezeichneter Bahnschnitt und die Warnung vor dem Quantorentausch. Englische Fassung mit denselben Beispielen und Nummern. |
| 6 Forschungsarchiv | Git-Stand, aufgelöste Paketstände, Neuaufbau, unabhängige Nachrechnungen, Prüfsummen und ausführbare Minimalbeispiele. Vor der Bezeichnung Open Source Lizenz und Rechte für Texte, Code und Fremddaten klären. Der geprüfte Baum hat keine eigenständige LICENSE-Datei. |

## Geeignete Adressaten

Primär elementare und algorithmische Zahlentheorie, diskrete Dynamik und formale Mathematik. Ein englischer Preprint in math.NT wäre nach Prüfung der jeweiligen [arXiv-Einreichungsvorgaben](https://info.arxiv.org/help/submit/index.html) sinnvoll. Ein Preprint ist keine Begutachtung. Für einen zahlenfolgenbezogenen Artikel bietet das [Journal of Integer Sequences](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.pdf) mit Herchers Arbeit ein fachliches Vergleichsbeispiel. Bei Schwerpunkt auf diskreten Kriterien ist [Discrete Mathematics](https://doi.org/10.1016/j.disc.2026.115167) ein möglicher fachlicher Adressat. Das ist keine Aussage über Annahmechancen.

Für einen Lean-Beitrag sind die [Richtlinien der Annals of Formalized Mathematics](https://afm.episciences.org/page/instructions-for-authors) entscheidend. Sie fordern menschlich verfasste Manuskripte, direkte Verweise auf die Hauptresultate im Artefakt und die Offenlegung des KI-Einsatzes in Text und Code sowie der Finanzierung. Dieser von Codex erstellte Arbeitsbericht ist dafür **nicht einreichungsfähig**. Ein Mensch müsste das Manuskript selbst verfassen und sämtliche verwendeten Angaben prüfen.

## Konkreter Prüfplan vor einer Freigabe

1. Zwei voneinander unabhängige fachliche Lesungen anstreben. Eine Person prüft die adaptive Rückübertragung einschließlich i=0, b=i und übergroßer Tiefen. Die andere vergleicht den Satz mit der Literatur zu sufficient sets und untersucht, ob z<n schon aus einer bekannten Konstruktion folgt.
2. Einen externen Lean-Prüfer mit einem frischen Klon, leerem Projektcache und neu gebauten Abhängigkeiten arbeiten lassen. Hauptsätze nur über ihre Typen bewerten lassen, bevor die Ergebnisprosa gezeigt wird. Paketversionen und verbleibende Annahmen tabellieren.
3. Ein unabhängiges Programm in anderer Sprache soll die siebenstufige Klassifikation mit exakten Integern reproduzieren. Jede Zahl braucht Definition von Grundmenge, Modul, Schwelle und Zähler. Keine Gleitkommaentscheidung als Zertifikat.
4. Eine englische Hauptfassung und eine deutsche, versionsgleiche Erläuterung führen. Formeln, Satznummern, Fundstellen und Errata synchronisieren. Der GitHub-Einstieg soll nur den geprüften Stand und den reproduzierbaren Weg nennen.
5. Nach Rechteklärung und gesonderter Freigabe eine versionierte Veröffentlichung samt CITATION.cff, Lizenz, Prüfsummen und Versionshinweisen vorbereiten. [Zenodo dokumentiert die Archivierung einer GitHub-Version](https://help.zenodo.org/docs/vcs/archive-software/vcs-upload/). Die DOI einer konkreten Version erst nach bestätigter Archivierung zitieren. Kein DOI- oder Release-Vorgang gehört zum jetzigen Git-Push.

**Entscheidungskriterium.** Falls der adaptive Satz aus einer bekannten Quelle mit denselben Quantoren folgt, die Hauptarbeit auf die geprüfte Formalisierung und reproduzierbare Gegenbeispiele umstellen. Falls die Formalisierung ebenfalls schon gleichwertig existiert, genügt das kommentierte Archiv.
