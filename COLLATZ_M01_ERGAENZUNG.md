DRINGENDE WISSENSCHAFTLICHE ERGÄNZUNG ZU M01

NUMERISCHE INTEGRITÄT UND ERHALTUNG STRENG POSITIVER
MATHEMATISCHER ABWEICHUNGEN

Die Projektleitung hat auf ein potenziell relevantes
Problem der numerischen Darstellung hingewiesen.

Bei IEEE-754-Gleitkommaarithmetik können mathematisch
streng positive Größen aufgrund von Unterlauf,
Rundungsverlust oder numerischer Auslöschung als
exakt null erscheinen.

ChatGPT hat unmittelbar folgende Kontrollrechnung
durchgeführt:

n = 2^73-1

x = 1/(3n)

x ≈ 3,529303946892918 · 10^(-23).

Gewöhnliche Berechnung:

log(1+x) = 0

bei verwendeter 64-Bit-Gleitkommaarithmetik.

Numerisch stabile Berechnung:

log1p(x) ≈ 3,529303946892918 · 10^(-23).

Exakte Ganzzahlprüfung:

(3n+1)-3n = 1.

Damit kann die für unsere Forschung wesentliche
positive Plus-eins-Korrektur bei ungeeigneter
numerischer Umsetzung vollständig verschwinden.

Führe deshalb zusätzlich zu M01 ein projektweites
numerisches Integritätsaudit durch.

Untersuche insbesondere sämtliche relevanten
Prüfroutinen der bisherigen 50 Forschungsrunden auf:

- Floating-Point Underflow
- Floating-Point Overflow
- Rundungsverluste
- Numerische Auslöschung
- Absorption kleiner Summanden
- Verlust signifikanter Stellen
- Ungeeignete Toleranzschwellen
- Verwechslung numerischer und exakter Null
- Unbeabsichtigte Umwandlung von Ganzzahlen in Float
- Überläufe festbreiter Ganzzahltypen

Besondere Prüfung folgender Ausdrücke:

ln(1+1/(3n))

exp(x)-1

1-exp(-x)

A ln 2-k ln 3

1-(3n+1)/(4n)

Differenzen nahezu identischer großer Potenzen

Streuungsberechnungen

Rückkehrabweichungen

Kompensationsschranken

Integral- und Transportberechnungen

Unterscheide ausdrücklich zwischen rein illustrativen
Berechnungen und beweisentscheidenden Berechnungen.

Verwende bevorzugt:

- Exakte Ganzzahlarithmetik beliebiger Größe
- Exakte rationale Arithmetik
- log1p
- expm1
- Kontrollierte Mehrfachpräzision
- Zertifizierte Intervallarithmetik
- Algebraisch bewiesene Vorzeichenbedingungen

Numerisch stabile Funktionen allein gelten nicht
als Zertifikat für mathematisch exakte Aussagen.

Entwickle Regressionstests insbesondere für
Größenordnungen von:

2^53
2^64
2^71
2^72
2^73
2^128
2^256
2^1024

sowie für geeignete kritische Größenordnungen
nahe der jeweiligen Darstellungsgrenzen.

Prüfe, ob bisherige mathematische Aussagen aufgrund
numerischer Effekte neu bewertet werden müssen.

Bei festgestellten Fehlern:

- Dokumentiere die genaue Ursache.
- Identifiziere sämtliche betroffenen Ergebnisse.
- Korrigiere die Berechnungsverfahren.
- Wiederhole die betroffenen Prüfungen.
- Bewerte die wissenschaftlichen Konsequenzen.
- Erhalte die historische Nachvollziehbarkeit.

Erstelle zusätzlich:

COLLATZ_M01_NUMERISCHES_INTEGRITAETSAUDIT.md

COLLATZ_M01_EXAKTE_NULL_UND_POSITIVITAET.md

pruefe_numerische_integritaet.py

Integriere die Ergebnisse vollständig in M01,
einschließlich Archiv, Git-Commit, Git-Push und
Verifikation.

Die übrigen Forschungsaufträge bleiben erhalten.