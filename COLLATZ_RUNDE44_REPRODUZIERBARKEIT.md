# Reproduktion und Fehlerprotokoll

Alle Befehle beginnen im Git-Projektstamm. Der vollständige Verlauf einschließlich 44b2d4f ist erforderlich. Ein flacher Export nur der aktuellen Quellen genügt nicht. Die [Quellstände](audit_44/data/build.json) müssen unter formal/lean gemäß Manifest verfügbar sein. Der vollständige Wiederholungslauf benötigt Lean und Lake im PATH, eine initialisierte Toolchain, Git und Python mit aktivierten Assertions. Für Windows empfiehlt sich die vorhandene Elan-Installation im Benutzerprofil.

~~~powershell
$env:ELAN_HOME = "$HOME\.elan"
$env:PATH = "$env:ELAN_HOME\bin;$env:PATH"
python -B -X utf8 audit_44/run.py
python -B -X utf8 audit_44/run.py --full
~~~

Die erste Zeile mit Python führt den Quellenabgleich, die Versionserfassung, die Graphrekonstruktion, die neuen rationalen Tests und den Vergleich gespeicherter Axiom- und Replayprotokolle aus. Die zweite beginnt mit einem vollständigen Neuaufbau der eigenen Bibliothek und startet die historischen Offline-Läufe neu. Das Audit schreibt seine Ergebnisse unter audit_44/data und erneuert den Satzindex. Zur Erhaltung ausgelieferter Protokolle einen separaten Klon verwenden. Die Zusatzoption --local38 verlangt die lokal vorhandenen, unversionierten Begleitdateien. Ein öffentlicher Klon benötigt sie für die Hauptprüfung nicht.

**Benutzte Umgebung.** Windows x86-64, Python 3.13.6, NumPy 2.3.2, SciPy 1.17.1, Matplotlib 3.10.8, Pillow 12.1.1, PyMuPDF 1.28.0. Die Textauswertung der PDFs dient der Bestandsaufnahme. Die mathematischen Fassungen werden über TeX und Berichte erschlossen. Für Lean siehe [Vertrauensgrenze](COLLATZ_RUNDE44_LEAN_GESAMTAUDIT.md).

## Was tatsächlich wiederholt wurde

| Verfahren | Ergebnis | Tragweite |
|---|---|---|
| [Offline-Replay](audit_44/data/replay.json) | 75 erfasste Dateien. 74 beenden die Ausführung mit Code 0. 62 davon am Referenzstand, zwölf ältere Audit- und Archivprogramme am letzten einschlägigen Commit. | Jedes Programm startet in einem eigenen temporären Baum mit bereits vorhandenen Daten. Das ist ein Regressionstest. Ein importiertes Modul ohne Hauptprogramm kann dabei nichts berechnen. |
| Dateivergleich | Nach Vereinheitlichen der Zeilenenden keine neuen Dateien und nur pilot37.py mit geänderter Ergebnisdatei. Ohne ms und bytes identische Werte. | Hashwerte von Konsolenprotokollen mit Laufzeiten sind nicht plattformstabil. |
| [Lokaler Nachtrag](audit_44/data/local38.json) | Sieben Programme erfolgreich. Vier Ergebnisdateien identisch, pilot.json bis auf ms gleich. | Lokale Eingaben sind durch Hashes dokumentiert, aber nicht mitveröffentlicht. Historische Abbruchgrenzen 51 und 58 sind keine vollständigen Stufenbeweise. Die Folgerechnung aus Runde 39 ist gesondert relevant. |
| [Neue Tests](audit_44/data/checks.json) | Alle 31 Teilmengen, drei symbolische affine Familien, 72 kleine CRT-Fälle mit vollständiger Suche über z<n, Faser- und Rangtests 4≤N≤60, N≤X≤600, rationale Schalenvergleiche | Die affinen Steigungen und Paritäten gelten identisch in t. Die Stichproben zu allgemeinen Sätzen belegen nur den geprüften Bereich. |
| Externe Quellen | Vier GitHub-Stände aus [quellen_runde32.py](quellen_runde32.py) im Textmodus abgerufen, mit 2, 9, 50 und 5 Lean-Dateien. Der separate [Zenodo-Abruf](audit_44/sources.py) bestätigte beide Metadatenprüfsummen und erzeugte [SHA-256-Werte](audit_44/data/zenodo.json). | Keine Ausführung fremder Downloads. Das historische [Fremdaudit](research/round32/external-audit.txt) bleibt von der eigenen Lean-Prüfung getrennt. |

## Exaktheit und Unabhängigkeit

* Die [direkte Optimierung](bounds42.py) und [duale Kontrolle](dual42.py) verwenden verschiedene Rechenwege für dieselbe mathematische Relaxation. Die Modellannahmen sind gemeinsam. Beide prüfen die rationalen Rechnungen zu 62 und 71. Ein Fehler im Kapazitätsargument könnte beiden entgehen.
* [research43.py](research43.py) arbeitet mit Wortpaaren und affinen Schwellen. [verify43.py](verify43.py) durchläuft einen Vertreterbereich rückwärts. Eine Aussage über alle Hebungen setzt zusätzlich den [Übertragungsbeweis](COLLATZ_RUNDE43_RESTKLASSEN.md) voraus. Für die Schnitte der Runde 41 wurden die beiden Programme research41 und verify41 erneut ausgeführt.
* entdecke_runde31.py verwendet MILP und search39.py lineare Optimierung über SciPy. Eine numerische Infeasibilitätsmeldung ist kein exaktes Zertifikat. Dezimal-, Gleitkomma- und Logarithmusausgaben der Visualisierungsstudien tragen keinen universellen Beweis. Die Felder numeric, division und asserts sind statische Warnhinweise, keine automatische Beurteilung jedes Ausdrucks.
* Die [H-Prüfung](COLLATZ_RUNDE39_NUMERISCHE_PRUEFUNG.md) ist eine endliche Modellrechnung. Die [Primkonflikte](research/round39/local38.txt) beziehen sich auf feste Listen. Der Neuaufbau von Lean beweist weder deren numerische Vollständigkeit außerhalb des formalisierten Umfangs noch die Korrektheit jeder historischen Schlussfolgerung.

## Störungen und Behebung

Der erste Remote-Lesezugriff scheiterte in der Sandbox. Der freigegebene Abruf bestätigte den Referenzstand. Beim früheren Fortsetzungslauf fehlte zunächst ELAN_HOME, danach war Lake/Reservoir.olean gesperrt. Der freigegebene Build mit explizitem Elan-Pfad gelang. Eine Verwechslung der reellen Konstante K mit dem Prädikat R43.K wurde durch qualifizierte Namen behoben. Der Inventurscan zeigte zunächst die historischen #print-Kommandos als Treffer. Nach deren Ausblendung verbleiben fünf harmlose Kommentar- oder Zeichenkettentreffer. Ein früher Leseversuch mit Windows-Standardkodierung scheiterte an Unicode. Die Prüfroutine verwendet UTF-8.

Das historische Downloadprogramm erreichte vier GitHub-Archive und scheiterte dann nach 60 Sekunden beim Abruf der Lean-Datei über die Zenodo-Webadresse. Die API-Alternative lieferte PDF und Lean-Datei vollständig. Das ursprüngliche Programm wird deshalb weder als erfolgreicher Offline-Test noch als unveränderter erfolgreicher Netzlauf gezählt. Direkter Webzugriff auf einige PDF- und GitHub-Adressen war zeitweilig eingeschränkt. Sekundärnachweise und nur indizierte Projektseiten wurden ausdrücklich gekennzeichnet.

Zur erneuten Quellprüfung dienen separat python -B -X utf8 quellen_runde32.py und python -B -X utf8 audit_44/sources.py. Zur Verpackung dient python -B -X utf8 audit_44/package.py. Das ZIP enthält den Referenzbaum einschließlich seiner historischen Archive mit den beiden aktualisierten Einstiegsdateien sowie sämtliche neuen Auditdateien. Ein internes SHA256SUMS.txt deckt alle Nutzdateien ab. Der ZIP-Link in den Einstiegsdokumenten bezeichnet das umgebende Archiv. Die Auslieferungsprüfung verwendet eine explizite Dateiliste und vergleicht den lokalen Commit mit refs/heads/main von origin.
