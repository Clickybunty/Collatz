# Bestandsaufnahme zum Ende von Runde 43

Stichtag des Audits ist der 21. Dezember 2026. Als Vergleichsstand dient [44b2d4f](https://github.com/Clickybunty/Collatz/tree/44b2d4fecf9d3252e38db08b1e66d7e7acf49837). Der Dateibaum enthält 826 Dateien, darunter 414 Markdown-Texte, vier TeX-Fassungen, vier PDF-Fassungen mit insgesamt 64 Seiten, 107 Lean-Dateien, 75 Python-Dateien, drei ZIPs, 99 JSON-Dateien sowie Tabellen, Bilder und weitere Hilfsdateien. 129 erreichbare Commits enthalten 801 verschiedene Git-Blobs der untersuchten Text-, PDF- und Programmformate. Die [Quellenliste](audit_44/data/corpus.json) enthält Prüfsummen, Überschriften, Links und Prüfstellen. [Frühere Versionen](audit_44/data/versions.json) sind über Blob-ID und Commit auffindbar. Die [Stichwort- und Seitenprüfung](audit_44/data/review.json) erfasst auch die Anhänge. Wiederabdruck, Übersetzung und Archivkopie erzeugen keinen neuen Satz.

## Elf getrennte Antworten

| Frage | Zählergebnis und Bezugsmenge |
|---|---|
| 1 Aussagen | 395 historische Katalogzeilen, 784 formale Satzdeklarationen und 82 redaktionell ausgewählte [Kernaussagen](COLLATZ_RUNDE44_SATZINDEX.md). Diese Mengen schneiden sich. |
| 2 Eigenständige Theoreme | 782 verschiedene gedruckte formale Typen. Die Zahl unabhängiger mathematischer Theoreme ist damit nicht bestimmt. Fünf zusammenhängende Hauptresultate werden im [Gutachten](COLLATZ_RUNDE44_HAUPTSAETZE.md) begründet. |
| 3 Notwendig | 116 historische N-Markierungen einschließlich Mischtypen unter 156 Altzeilen. Im engeren Audit der ersten 121 davon erfüllen 56 Klasse A für jeden Zusatzzyklus. 18 Hauptrollen im aktuellen Auswahlregister. |
| 4 Hinreichend | Fünf alte H-Markierungen, drei primär hinreichende Aussagen T30–32 im Auswahlregister mit jeweils anderem Ziel. |
| 5 Lean | 764 öffentliche und 20 private Sätze. Die beiden neuen Prüflemmas sind separat. |
| 6 Äquivalent | 29 alte Ä-Markierungen, 83 gedruckte Lean-Satztypen mit ↔ auch in Teilausdrücken. Zwölf ausgewählte Umformulierungen verteilen sich auf drei offene Ziele. |
| 7 Redundant | Zwei belegte direkte Satzwiederholungen. Im Auswahlregister werden zwölf Zielfassungen und zwei doppelte Gegenbeispielrollen zusammengeführt. 68 Gruppen verbleiben einschließlich offener Fragen und widerlegter Hypothesen. |
| 8 Widerlegt | Zwölf präzisierte Fehlannahmen X01–12. Eine Familie von Gegenzeugen kann mehrere Aussagen treffen. |
| 9 Offen | Acht explizite Forschungsziele O01–08. O01 zerfällt in O02 und O03. Die Liste ist keine Zahl unabhängiger Probleme. |
| 10 Familien | Acht parametrisierte Ausschlussregeln F01–08. Allein das Siebenerfenster zertifiziert 4 290 732 disjunkte ungerade Progressionen ab 7000 auf dem gewählten Modul. Beliebige feinere Unterteilungen würden den Zähler verändern. |
| 11 Methodische Grenzen | Vier ausdrücklich abgegrenzte Sätze T36–39 zum Fenster, seinen Anfangsparametern, zur Monotonie und zur internen Progressionsinduktion. Weitere Modellfehler stehen unter X. |

Eine exakte globale Anzahl semantisch verschiedener informeller Aussagen würde eine festgelegte Atomisierung, Grundtheorie und Äquivalenzrelation erfordern. Schon ein Satz mit zwei Folgerungen kann eine oder drei Zeilen erzeugen. Das Audit weist daher nachzählbare Einheiten aus. Es gibt keine abgeschlossene semantische Einzelprüfung jedes historischen Absatzes.

## Schichten und Lücken

Die [Altzeilen](audit_44/data/historical.json) bestehen aus 156 übernommenen Datensätzen der Runde 32, 28 Modellregeln und 16 Übersichten aus Runde 33 sowie 195 späteren Katalogzeilen. Die 156 IDs wurden mit der TSV-Datei abgeglichen. Die Unterteilung der ersten 121 ergibt erneut 56 A, 26 B, 1 C, 34 D und 4 E nach dem [damaligen Maßstab](COLLATZ_KATALOG_AUDIT_RUNDE_12.md). Diese Buchstaben sind nicht die Sachgebiete A–V. Bei 322 Lean-Sätzen existiert mindestens ein direkter Namensverweis aus einem historischen lean-Feld. Fehlende Verweise bedeuten keine fehlenden Beweise.

Runde 38 hat im Referenzbaum keine eigene catalog.json. Beratung, Strategie, spätere Module und die [Rückschau aus Runde 39](COLLATZ_RUNDE39_ABSCHLUSS.md) sind versioniert. Die lokal vorhandenen sieben Programme und fünf Ergebnisdateien wurden zusätzlich in Kopien geprüft, siehe [Zusatzprotokoll](audit_44/data/local38.json). Unversionierte Texte aus den Runden 34 und 38 sowie freie Entwürfe zur Komponentenschließung, zu Produktanstiegen und zu Halbierungen bleiben außerhalb der versionierten Zählung. Der im Arbeitsbaum fehlende ältere Graph wurde aus Git gelesen. Die lokale Löschung bleibt bestehen.

Die [Gesamtdatei](audit_44/data/gesamt.json) verbindet die Ebenen über stabile IDs. Die Zählung lässt sich mit [run.py](audit_44/run.py) wiederholen.
