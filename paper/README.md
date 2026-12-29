# Positive Collatz-Zyklen

**Arithmetik, Phasen und Grenzen des Ausschlusses** · Stevan Menicanin · Projekt Collatz · 29. Dezember 2026

[Manuskript als PDF](collatz_forschung.pdf) · [LaTeX](collatz_forschung.tex) · [Literatur](references.bib) · [Datenindex](daten.tsv)

Die 30-seitige Synthese verbindet die historische Auswertung von `bf42b174543b59e3bc4c0b161e42626de90ab432` mit einem Nachtrag zu `f029a4a` in Anhang B. Der Datenindex und die historischen Projektlinks bleiben auf ihren ursprünglichen Stand bezogen.

**Nachtrag** · [Deutsch](Teiler_DE.pdf) · [English](Teiler_EN.pdf) · [LaTeX DE](Teiler_DE.tex) · [LaTeX EN](Teiler_EN.tex) · [Änderungen](NACHTRAG.md) · [Reproduktion und formale Grenzen](../research/ausschluss/TEILER_A.md)

Der Ergänzungslauf umfasst 109 Projektmodule einschließlich Escape44 und drei separate Ergänzungsmodule. 28 neue Sätze und ein historischer Satz wurden gemeinsam durch Nanoda geprüft. Auf demselben frischen Build wurden die unten dokumentierten 14 R51- und 59 S03-Wurzeln erneut bestätigt. Der optionale Pfadparameter von `lean_replay.py` bezeichnet dafür das frische Build-Verzeichnis aus `verify_lean.py`. Ohne Parameter bleibt der historische 108-Modul-Lauf erhalten. Der PDF-Baubefehl erstellt alle drei aktuellen Fassungen.

## Was sich entscheiden lässt

Die Abstiegsrechnung für zulässige Minima bis $2^{33}$, der Vergleich benachbarter Brüche und die Rangschranke liefern folgende **notwendige** Bereiche. Die Rechnung ist endlich und wird separat von den Lean-Sätzen ausgewiesen.

| Bereich | Ungerade Schritte und Halbierungen | Kleinstes ungerades Element | Offenes Ziel |
| --- | --- | --- | --- |
| A | $(k,s)=(190537,301994)$ | $2^{33}<N\le691374249164$ | Lemma A müsste für alle verbleibenden Höhenfolgen die Teilbarkeit widerlegen. |
| B | $k\ge269872$, zusätzliche Bedingungen in Abschnitt 11 | $N>2^{33}$ | Lemma B wäre eine hinreichende einheitliche Überdeckung durch Belegungs- oder Kostenausschlüsse. |

Die 33 Kriterien stehen im Anhang, ihre [ursprüngliche Nummerierung](../research/ausschluss/KRITERIEN.md) bleibt erhalten. Der Faktor $1{,}0001$ in den 665er-Fenstern begrenzt eine lokale Verzerrung. Die Forderung $q_{\mathrm{Zyklus}}>1{,}0001$ ist offen. Die im Paper angenommene klassische abc-Aussage würde mit einer festen Qualitätslücke nur Endlichkeit liefern. Beide Bereiche und der Fall unbeschränkter Bahnen bleiben offen. **Das Manuskript beansprucht keinen vollständigen Collatz-Beweis.**

## PDF erzeugen und prüfen

Alle Befehle laufen aus dem Repository-Stamm. Die Prüfung benötigt die Git-Historie bis zum untersuchten Stand. Mit Python 3.13.6 ohne `-O`, MiKTeX 25.12, pdfTeX 4.23, BibTeX und PyMuPDF 1.28.0 wurde folgender Ablauf getestet.

```powershell
python -B -X utf8 paper/inventar.py
python -B -X utf8 paper/build.py
python -B -X utf8 paper/pdf_check.py
```

[build.py](build.py) prüft die lokalen Projektquellen in TeX und BibTeX. Es startet pdfLaTeX, BibTeX und drei weitere pdfLaTeX-Läufe in einem leeren temporären Verzeichnis. Es benötigt die deutschen Babel-Trennmuster sowie Latin Modern, AMS-LaTeX, booktabs, tabularx, xcolor, microtype, geometry und hyperref. MiKTeX installiert dabei keine Pakete nach. Die PDF wird erst nach erfolgreicher Prüfung des letzten LaTeX-Protokolls und der BibTeX-Ausgabe ersetzt. Der Inhalt ist reproduzierbar, PDF-Metadaten und Dateihashes können je nach Installation variieren.

[pdf_check.py](pdf_check.py) gleicht alle `\src`-Ziele mit dem Git-Baum und den PDF-Links ab, kontrolliert interne Sprungziele, Seitenränder, Schlüsselangaben und die Folge 1 bis 33 im TeX-Katalog. Optional rendert Poppler mit `pdftoppm` und Pillow 12.1.1 alle Seiten als Übersichtsbilder. Der Zielordner enthält nur Prüfbilder und gehört nicht zur Veröffentlichung.

```powershell
python -B -X utf8 paper/pdf_check.py --render tmp/pdfs
```

Der dokumentierte Satzlauf ergab 29 Seiten, 0 Underfull-Boxen, keine Overfull-Box, keine fehlende Referenz und keine Warnung im Endprotokoll. Die Nachprüfung ergab diese Ausgabe. Alle Seiten wurden zusätzlich visuell kontrolliert.

```text
29 pages, 90 distinct repository links, 33 criteria OK
Text boundaries, internal links and key statements OK
Rendered 29 pages
```

## Rechenprüfungen

Die vier Gruppen in [tests.py](tests.py) starten insgesamt 46 Unterprogramme mit aktiven Assertions. Für die historischen Skripte wurden zusätzlich NumPy 2.3.2, Matplotlib 3.10.8 und PyMuPDF 1.28.0 verwendet. Die Neuberechnung historischer Ausgabedateien läuft in temporären Kopien. Die Abstiegsrechnung und die frühen Zellenprüfungen können mehrere Minuten benötigen.

```powershell
python -B -X utf8 paper/tests.py core
python -B -X utf8 paper/tests.py early
python -B -X utf8 paper/tests.py rounds
python -B -X utf8 paper/tests.py historical
```

| Lauf und Originalausgabe | Gegenstand und Ergebnis |
| --- | --- |
| [core.txt](core.txt) | `core OK`. Bis $2^{22}$ wurden 62.129 und bis $2^{33}$ insgesamt 127.279.096 Einzelwerte nach dem Vorfilter mit Abstieg bestätigt. Außerdem Worttests bis Länge sieben bei Tiefen 1 bis 4, Exponentensieb, Rangpreis, 665er-Fenster, Varianz und abc-Gegenproben. [crosscheck.py](crosscheck.py) zählt die 13.412 virtuellen Treffer in A nach und prüft weitere konkrete Wege. |
| [early.txt](early.txt) | `early OK`. R45 und R46 mit 188.244, 895.110 und 8.756.541 offenen Zellen. Zehn Dateien einschließlich der Eltern-Kind-Tabelle stimmen inhaltlich überein. |
| [rounds.txt](rounds.txt) | `rounds OK`. 17 JSON-Dateien aus R47 bis R50 stimmen nach dem Einlesen mit den Vorlagen überein. Dies umfasst die historischen Höhenschranken und die beiden Präfixprüfungen. |
| [historical.txt](historical.txt) | `historical OK`. S01 bis S03 und R51 einschließlich der 306er-Wörter, Klassifikationen, Kosten und Negativbeispiele. Vergleich von 18 JSON-Dateien und zwei CSV-Tabellen. Das ältere R51-Audit prüft sein eigenes achtseitiges Manuskript. |

Die Protokolle enthalten die ausgeführten Befehle und ihre Ausgaben. Die Dezimalwerte für die abc-Qualität in `core.txt` sind gerundete **Untergrenzen** mit $D$ anstelle von $\operatorname{rad}(D)$. Eine Untergrenze unter der Schwelle entscheidet die tatsächliche Qualität nicht.

## Lean und Nanoda

Die folgenden Befehle wurden unter Windows mit der Elan-Toolchain Lean 4.36.0, `leanexport` und `nanoda_bin.exe` neben dem Lean-Programm ausgeführt. Erforderlich sind die im [Lake-Manifest](../formal/lean/lake-manifest.json) verzeichneten, bereits gebauten externen Pakete in `formal/lean/.lake/packages` und der Basis-Commit aus [s03/build.json](../s03/build.json). Der Aufbau verwendet die vorhandenen Projektwerkzeuge und setzt die darin angegebenen Windows-Pfade voraus.

```powershell
python -B -X utf8 paper/lean_replay.py
python -B -X utf8 s03/kernel.py "$env:USERPROFILE/.elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin.exe"
```

[lean_replay.py](lean_replay.py) prüft den Paketstand, baut 108 Projektmodule ohne frühere Projekt-`.olean`-Dateien neu und prüft die Zusatzmodule für S03. [lean.txt](lean.txt) enthält den Auszug des Laufs mit dem temporären Pfad als `<BUILD>`. Nanoda akzeptierte 14 R51-Wurzeln und 59 S03-Wurzeln. Der frische gemeinsame Export und der gespeicherte S03-Export hatten beide den SHA-256-Wert `02c0c96929cc918a209e0a4727775da5baacf546ffab238babc21401fedd34a1`.

[nanoda.txt](nanoda.txt) dokumentiert die getrennte Prüfung des [archivierten Exports](../s03/proofs.zip). Rückgabecode 0 bezeichnet die Annahme mit allen drei erlaubten Standardaxiomen. Die absichtlich eingeschränkten Kontrollläufe müssen beim Entzug von `propext`, `Classical.choice` bzw. `Quot.sound` mit der passenden Meldung scheitern. Diese Sätze decken weder die vollständige Python-Enumeration noch Lemma A oder B ab.

## Umfang und Grenzen

[inventar.py](inventar.py) liest die Git-Objekte des festgelegten Stands unabhängig von lokalen Änderungen und prüft [daten.tsv](daten.tsv). Zum Neuerzeugen dient `--write`. Der Baum umfasst 1.966 Pfade, darunter 895 Markdown-, 164 Lean-, 256 Python-, 18 TeX- und sieben BibTeX-Dateien. Der Index erfasst die 454 Dateien der Formate CSV, TSV, JSON, TXT und LOG mit Git-Objekt, Größe und Zeilen- oder Eintragszahl. Das Inventar ist ein Quellenregister. Es zählt auch historische Zwischenstände, deren Ergebnisse sich überschneiden können.

Die Testgruppen wiederholen die für die Synthese ausgewählten Rechnungen. Sie bauen keine alten Veröffentlichungsarchive neu und wiederholen keine zeitbeschränkten heuristischen Suchläufe. Der R51-Vergleich verwendet den bereits gespeicherten Suchdatensatz `search1.json` als Eingabe. Formale Prüfung, externe Zertifikate, analytische Schlüsse und offene Forschungsziele werden im Manuskript getrennt ausgewiesen.
