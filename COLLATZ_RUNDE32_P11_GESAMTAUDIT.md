# Runde 32 · Bestandsaufnahme und Grenzen der Beweisbasis

[Ausgangsstand a6dd4d7](https://github.com/Clickybunty/Collatz/tree/a6dd4d70840e37376488176885b168b48c665bda) · [Prüfprogramm](audit_runde32.py) · [Katalogregister](research/round32/catalog.tsv) · [Lean-Umgebung](formal/lean/INVENTORY32.tsv)

Der Ausgangsstand enthielt 210 versionierte Markdown-Dateien, 64 Lean-Dateien, 15 CSV-Dateien und 13 Python-Dateien. Die folgenden Lean-Zahlen umfassen Runde 32. Die drei fremden unversionierten Texte und alle Lake-Abhängigkeiten sind ausgeschlossen. Markdown-Dateien enthalten auch Übergaben, Wiederholungen und Vorschläge. Sie bilden kein Register logisch atomarer Sätze.

## Formale Inventur

| Einheit | Zahl | Zählregel |
|---|---:|---|
| Eigene mathematische Lean-Dateien | 50 | Wurzelmodul und 49 Dateien in CollatzFormal |
| Forschungsquelltext | 7403 | physische Zeilen, davon 6848 nicht leer |
| Alle eigenen Lean-Dateien | 67 | zusätzlich 16 Audit-Dateien und Inventory32 |
| Gesamtzeilen | 8275 | davon 7692 nicht leer, Kommentare mitgezählt |
| Benannte Definitionen | 92 | explizite def-Deklarationen |
| Strukturen | 5 | zusätzlich zu def, keine erzeugten Projektionen gezählt |
| Eigene benannte Theoreme | 432 | 412 öffentlich, 20 privat |
| Öffentlich mit eigenem Axiomabruf in den Auditdateien | 412 | ohne Matveev.matveev_real |
| Mit vollständigem transitivem Axiomenscan im aktuellen Build | 432 | einschließlich aller privaten Sätze |
| Davon neu in Runde 32 | 38 | Typ und Axiome einzeln ausgegeben |

[Inventory32](formal/lean/Inventory32.lean) filtert nach Ursprungsmodul in der importierten Lean-Umgebung und wendet collectAxioms auf jede gefundene deklarierte Konstante an. Die 1334 thm-Einträge enthalten generierte Gleichungen, Hilfsbeweise und Implementierungsdetails. Das Skript ordnet jedem ausdrücklich geschriebenen Theorem genau einen Eintrag nach Modul, Sichtbarkeit und Namensende zu. Unter den 432 Sätzen haben 397 die Liste propext, Classical.choice, Quot.sound, 24 nur propext und Quot.sound, acht nur propext, drei keine Axiome. Keine eigene Axiomdeklaration und kein zusätzlicher Axiomname im gescannten Bestand. Das ist eine Abhängigkeitsprüfung des Builds, kein unabhängiges erneutes Prüfen aller Bibliotheksbeweise mit einem zweiten Kernel. Vollständig geprüfter Typ bedeutet nicht automatisch vollständige semantische Übersetzung jeder Prosabehauptung.

## Mathematischer Katalog

[156 eindeutige IDs](COLLATZ_BEDINGUNGSKATALOG.md), einschließlich 00–04. Durch Mehrfachmarkierungen entstehen 116 N-Etiketten, 32 I, 29 Ä, fünf H, vier V und einmal F im Artfeld. Dies zählt formulierte Zeilen und eingetragene Äquivalenzrollen. Eine Zeile kann mehrere Implikationen enthalten. Es gibt keine nachgewiesene Menge von 116 logisch unabhängigen notwendigen Bedingungen.

Der [semantische Audit aus Runde 12](COLLATZ_KATALOG_AUDIT_RUNDE_12.md) umfasst die ersten 121 IDs. Von diesen sind 56 universelle Einschränkungen, 26 bedingte Tests, eine spezielle Modellgegenüberstellung, 34 Identitäten oder Äquivalenzen sowie zwei widerlegte und zwei offene Aussagen. Die vier letzten sind O01/O02 beziehungsweise O03/O04. Die 34 sind nicht pauschal als redundant zu zählen. Enthaltene notwendige Folgerungen können in schwächeren Modellen trennen.

Die übrigen 35 IDs verteilen sich auf Q (10), R (9), S (7) und T (9). Q bündelt Paarwiederholungen, Phasen, Schwellen und Komplementärteiler. Q02 und Q08 benötigen besondere Lagen. R und S benutzen auch rationale Nenner, enge Schleifen oder asymptotische Familien. T umfasst endliche, bedingte und asymptotische Aussagen. Beispielsweise ist T02 eine Limesaussage, T03 dagegen eine feste Ausschlusszone. Das Register lässt die Spalte audit12 hier bewusst leer markiert. Keiner dieser 35 Einträge wurde nachträglich als Teil des früheren Audits ausgegeben.

**Nachgewiesene Redundanzen relativ zu genannten Prämissen.** Mindestens fünf konkret überprüfbare Fälle im erweiterten Projektbestand sind (1) F05 nach G02 am selben Endzeitpunkt, (2) J01 mit vollständiger sortierter Menge nach G10, (3) volle normierte Rückkehr nach G02, (4) die 665-Minimumsgrenze nach der HH-Klassengrenze und (5) alle geraden normierten Sehnen bei gegebenen geraden ersten Differenzen. Diese Liste zählt fünf Folgerungen in verschiedenen Modellen, keine fünf disjunkten Katalogzeilen. Weitere Beispiele sind D03 gegenüber der vollständigen Anfangsfolge und die Dezimalperiode gegenüber dem Nenner.

**WIDERLEGT.** Zusätzlich zu O01/O02 scheitern unter anderem das Verbot jedes späteren Vielfachen, das Verbot vor der ersten Unterschreitung, monotone absolute Akkumulation sowie die Identifikation gleichzeitiger Primarten mit voller Vielfachheit. Die ersten beiden sind logisch verwandt. **OFFEN** sind außer den Katalogfragen mindestens die Abdeckung durch partielle Festlegungen und die Kontrolle von Gegenmodellen ohne innere volle Treffer. Eine globale Anzahl aller verschiedenen Definitionen in Prosa, Äquivalenzen, offenen Lemmaformulierungen, widerlegten Hypothesen und Redundanzen ist mangels stabiler IDs außerhalb des Katalogs nicht eindeutig bestimmbar. Insbesondere wäre das Zählen von Statuswörtern in Übergaben irreführend. Die angegebenen Register und Untergrenzen ersetzen keine erneute Begutachtung jeder historischen Herleitung.

## Wesentliche Beweislücken

1. Keine allquantifizierte Unmöglichkeit von $G\mid P_k$ für primitive positive Zusatzwörter. Ein fixes Wort ist endlich entscheidbar.
2. Keine Größen- und Verteilungsaussage, die jede mögliche ggT-Belegung unabhängig von der vollständigen Rekursion verwirft. Die rationale Skalierung bleibt ein Test für jede vorgeschlagene Verschärfung.
3. Keine automatische Übertragung einer Widerspruchsrechnung mit Zahlenparametern in eine globale Lean-Klassifikation. Bei lockIntervals sind die Parameter aus exakter Arithmetik separat nachzuweisen.
4. Keine Ableitung der vollständigen Konvergenz aus einem etwaigen Zyklenausschluss. Unbeschränkte Bahnen bleiben ein eigener Quantor.
5. Die externen Abhängigkeiten und Fehlstellen in [P9](COLLATZ_RUNDE32_P9_EXTERNE_LEAN_ANALYSE.md) gehören nicht zum importierten eigenen Theorembestand.

## Publikationsplanung

Redaktionelle Schätzung bei etwa 300 bis 400 Wörtern je mathematischer Textseite und größerem Platzbedarf für Tabellen und Beweiscode. Sie ist keine Messung vorhandener druckfertiger Seiten.

| Form | Umfang | Sinnvolle Auswahl |
|---|---:|---|
| Hauptpaper | 25–40 Seiten | Problem, Potentialdimension, Gittertest, Komponentensatz, vollständiges Trennzertifikat, Grenzen |
| Monografie | 220–340 Seiten | deduplizierte Grundlagen, Katalog, historische Gegenmodelle, Höhen, Wiederholungen, rationale und ganzzahlige Schließung, offene Probleme |
| Technischer Anhang | 130–210 Seiten | 7403 Zeilen bei etwa 40–60 Zeilen je Seite, Auswahl der Typen, Reproduktions- und Axiomprotokoll |

Eigenständig prüfenswert sind die Kombination von Komponentenrang und häufungsabhängigen Breiten, die Familie aus Runde 31, die Verstärkung durch zwei gleichzeitig benötigte Primfaktoren und der Übergang vom lokalen Defekt zur ganzen Komponente. Die elementare ggT-Invarianz, die affine Formel und die Dezimalbeobachtung sind als Motivation geeignet. Bevor eine Originalitätsbehauptung vertretbar wäre, fehlen ein gezielter Literaturvergleich zu Wortgleichungen und eine unabhängige fachliche Begutachtung.
